#!/usr/bin/env python3
"""Serve the Player Screen to remote players (a web link instead of a Discord screen share).

    python3 -I docs/tools/remote_screen.py [--port 8765] [--dir 11-Visuals/player-screen]

Binds to 127.0.0.1 only; docs/tools/remote_screen.sh puts a Cloudflare quick tunnel in front of it.
Remote players open the link and get Player-Screen.html in remote mode (music plays in their browser).

What it hands out, and nothing else (no file lists, everything else is 404):
  - the page, the scene file and the music state (player-screen/scene.js, audio.js), and track titles;
  - a picture only once scene.js has named it (so unshown pictures can't be guessed), as the original
    file (or, with --small for a slow connection, a 1920 px JPEG copy made with macOS `sips`, cached in $TMPDIR);
  - a track only once audio.js (written by fade-switch.sh) has named it.
Track file names never reach the players: they are replaced by opaque tokens, and the title list
only holds tracks already played. The GM Dashboard, its feed and every other file are never served.
"""
import argparse, hashlib, http.server, json, os, re, subprocess, sys, tempfile, threading

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
VIS = os.path.join(ROOT, "11-Visuals")
IMG_DIR = os.path.join(VIS, "_Saved-Images")
MUS_DIR = os.path.join(VIS, "_Saved-Music")
CACHE = os.path.join(tempfile.gettempdir(), "shadow-remote-cache")
NAME = re.compile(r"^[A-Za-z0-9][A-Za-z0-9._-]*$")

lock = threading.Lock()
shown_images = set()     # picture file names scene.js has named since the server started
played = {}              # token -> track base name (no .mp3), for tracks audio.js has named


def token(track):
    return "t" + hashlib.sha1(("shadow:" + track).encode()).hexdigest()[:12]


def read(path):
    try:
        with open(path, encoding="utf-8") as f:
            return f.read()
    except OSError:
        return None


def titles():
    """{track base name: public title} from the generated track-titles.js."""
    s = read(os.path.join(VIS, "player-screen", "track-titles.js")) or ""
    m = re.search(r"window\.TRACK_TITLES\s*=\s*(\{.*\})\s*;", s, re.S)
    try:
        return json.loads(m.group(1)) if m else {}
    except ValueError:
        return {}


def remember_track(track):
    track = re.sub(r"\.mp3$", "", track)
    if NAME.match(track) and os.path.isfile(os.path.join(MUS_DIR, track + ".mp3")):
        with lock:
            played[token(track)] = track
        return token(track)
    return None


def scene_js(scene_dir):
    """scene.js with every track name swapped for its token; remembers the picture it names."""
    s = read(os.path.join(scene_dir, "scene.js"))
    if s is None:
        return None
    for img in re.findall(r"_Saved-Images/([A-Za-z0-9._-]+)", s):
        with lock:
            shown_images.add(img)
    def swap(m):
        t = remember_track(m.group(1))
        return t if t else ""
    s = re.sub(r"(music-[A-Za-z0-9-]+)(?:\.mp3)?", swap, s)
    s = re.sub(r"^\s*//.*$", "", s, flags=re.M)          # drop the GM comments at the top
    return s


def audio_js(scene_dir):
    """audio.js ({rev, track, loop}, written by fade-switch.sh) with the track as a token."""
    s = read(os.path.join(scene_dir, "audio.js"))
    a = {"rev": 0, "track": None, "loop": True}
    if s:
        m = re.search(r"window\.AUDIO\s*=\s*(\{.*\})\s*;", s, re.S)
        try:
            a.update(json.loads(m.group(1)) if m else {})
        except ValueError:
            pass
    a["track"] = remember_track(a["track"]) if a.get("track") else None
    return "window.AUDIO = " + json.dumps({"rev": a.get("rev", 0), "track": a["track"], "loop": bool(a.get("loop"))}) + ";\n"


def titles_js():
    t = titles()
    with lock:
        out = {tok: t[name] for tok, name in played.items() if name in t}
    return "window.TRACK_TITLES = " + json.dumps(out, ensure_ascii=False) + ";\n"


def jpeg_for(name):
    src = os.path.join(IMG_DIR, name)
    os.makedirs(CACHE, exist_ok=True)
    out = os.path.join(CACHE, os.path.splitext(name)[0] + ".jpg")
    if not os.path.exists(out) or os.path.getmtime(out) < os.path.getmtime(src):
        tmp = out + ".part.jpg"
        r = subprocess.run(["sips", "-Z", "1920", "-s", "format", "jpeg", "-s", "formatOptions", "82", src, "--out", tmp],
                           stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
        if r.returncode != 0 or not os.path.exists(tmp):
            return src, "image/png"              # conversion failed: send the original
        os.replace(tmp, out)
    return out, "image/jpeg"


class Handler(http.server.BaseHTTPRequestHandler):
    server_version = "ShadowScreen"
    sys_version = ""

    def log_message(self, fmt, *args):
        if self.server.verbose:
            sys.stderr.write("%s %s\n" % (self.command, self.path))

    def send_text(self, body, ctype, code=200):
        b = body.encode("utf-8")
        self.send_response(code)
        self.send_header("Content-Type", ctype)
        self.send_header("Content-Length", str(len(b)))
        self.send_header("Cache-Control", "no-store")
        self.send_header("X-Content-Type-Options", "nosniff")
        self.send_header("Referrer-Policy", "no-referrer")
        self.end_headers()
        if self.command != "HEAD":
            self.wfile.write(b)

    def not_found(self):
        self.send_text("Not found\n", "text/plain; charset=utf-8", 404)

    def send_file(self, path, ctype, cache=True):
        size = os.path.getsize(path)
        start, end, code = 0, size - 1, 200
        rng = self.headers.get("Range")
        m = re.match(r"bytes=(\d*)-(\d*)$", rng or "")
        if m and (m.group(1) or m.group(2)):          # Safari needs byte ranges for audio
            if m.group(1):
                start = int(m.group(1)); end = int(m.group(2)) if m.group(2) else size - 1
            else:
                start = max(0, size - int(m.group(2)))
            end = min(end, size - 1)
            if start > end:
                self.send_response(416); self.send_header("Content-Range", "bytes */%d" % size); self.end_headers(); return
            code = 206
        self.send_response(code)
        self.send_header("Content-Type", ctype)
        self.send_header("Accept-Ranges", "bytes")
        self.send_header("Content-Length", str(end - start + 1))
        if code == 206:
            self.send_header("Content-Range", "bytes %d-%d/%d" % (start, end, size))
        self.send_header("Cache-Control", "private, max-age=3600" if cache else "no-store")
        self.send_header("X-Content-Type-Options", "nosniff")
        self.end_headers()
        if self.command == "HEAD":
            return
        with open(path, "rb") as f:
            f.seek(start)
            left = end - start + 1
            try:
                while left > 0:
                    chunk = f.read(min(65536, left))
                    if not chunk:
                        break
                    self.wfile.write(chunk); left -= len(chunk)
            except (BrokenPipeError, ConnectionResetError):
                pass

    def do_HEAD(self):
        self.do_GET()

    def do_GET(self):
        path = self.path.split("?", 1)[0]
        sd = self.server.scene_dir
        if path == "/":
            self.send_response(302); self.send_header("Location", "/Player-Screen.html?remote"); self.send_header("Content-Length", "0"); self.end_headers(); return
        if path == "/Player-Screen.html":
            return self.send_file(os.path.join(VIS, "Player-Screen.html"), "text/html; charset=utf-8", cache=False)
        if path == "/player-screen/scene.js":
            s = scene_js(sd)
            return self.send_text(s, "text/javascript; charset=utf-8") if s is not None else self.not_found()
        if path == "/player-screen/audio.js":
            return self.send_text(audio_js(sd), "text/javascript; charset=utf-8")
        if path == "/player-screen/track-titles.js":
            return self.send_text(titles_js(), "text/javascript; charset=utf-8")
        m = re.match(r"^/_Saved-Images/([^/]+)$", path)
        if m:
            name = m.group(1)
            with lock:
                ok = name in shown_images
            if not (ok and NAME.match(name) and os.path.isfile(os.path.join(IMG_DIR, name))):
                return self.not_found()
            if self.server.small:
                f, ctype = jpeg_for(name)
            else:
                f, ctype = os.path.join(IMG_DIR, name), ("image/png" if name.lower().endswith(".png") else "image/jpeg")
            return self.send_file(f, ctype)
        m = re.match(r"^/_Saved-Music/(t[0-9a-f]{12})\.mp3$", path)
        if m:
            with lock:
                track = played.get(m.group(1))
            if not track:
                return self.not_found()
            return self.send_file(os.path.join(MUS_DIR, track + ".mp3"), "audio/mpeg")
        if path == "/favicon.ico":
            self.send_response(204); self.end_headers(); return
        return self.not_found()


def main():
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--port", type=int, default=8765)
    ap.add_argument("--dir", default=os.path.join(VIS, "player-screen"), help="folder with scene.js and audio.js (tests use a scratch copy)")
    ap.add_argument("--small", action="store_true", help="send 1920 px JPEG copies instead of the original pictures")
    ap.add_argument("--verbose", action="store_true")
    a = ap.parse_args()
    srv = http.server.ThreadingHTTPServer(("127.0.0.1", a.port), Handler)
    srv.scene_dir = os.path.abspath(a.dir); srv.verbose = a.verbose; srv.small = a.small
    print("Player Screen for remote players on http://127.0.0.1:%d/  (Ctrl-C stops it)" % a.port, flush=True)
    try:
        srv.serve_forever()
    except KeyboardInterrupt:
        pass


if __name__ == "__main__":
    main()
