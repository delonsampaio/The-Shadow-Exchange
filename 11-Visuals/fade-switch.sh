#!/bin/bash
# fade-switch.sh — fade out the playing track, switch track in QuickTime Player, fade the new one in.
# Usage: bash fade-switch.sh "path/to/track.mp3" [once]
#        bash fade-switch.sh stop      (fade the music out and leave silence; the GM's "stop the music")
# Every track LOOPS until the next fade-switch, unless the cue says `once` (plays one time, then silence).
# The fade uses QuickTime's own player volume, never the Mac's system volume: an HDMI/TV output has no
# system volume, and an interrupted fade can't leave the Mac muted. Set the room volume on the TV/speakers.
# (Stings and sound effects were dropped 2026-11-24, so there is no overlay mode any more.)

[ -n "$1" ] || { echo "Usage: bash fade-switch.sh <track.mp3> [once] | stop" >&2; exit 2; }
if [ "$1" = "stop" ]; then
  NEW_TRACK=""; LOOP=false
else
  [ -f "$1" ] || { echo "Missing track: $1 (the current music keeps playing)" >&2; exit 1; }
  NEW_TRACK="$(cd "$(dirname "$1")" && pwd)/$(basename "$1")"   # QuickTime needs an absolute path
  LOOP=true; [ "$2" = "once" ] && LOOP=false
fi

# One switch at a time: a newer call stops an older one that is still fading.
PIDF="${TMPDIR:-/tmp}/shadow-fade-switch.pid"
OLD=$(cat "$PIDF" 2>/dev/null)
if [ -n "$OLD" ] && [ "$OLD" != "$$" ]; then pkill -P "$OLD" 2>/dev/null; kill "$OLD" 2>/dev/null; fi
echo $$ > "$PIDF"
trap '[ "$(cat "$PIDF" 2>/dev/null)" = "$$" ] && rm -f "$PIDF"' EXIT

# Tell remote players' browsers what is playing (player-screen/audio.js; read by docs/tools/remote_screen.py).
# Git ignores this file. Written for every switch and stop, whether or not the remote link is running.
AUDIO_JS="$(cd "$(dirname "$0")" && pwd)/player-screen/audio.js"
if [ -n "$NEW_TRACK" ]; then T="\"$(basename "$NEW_TRACK" .mp3)\""; else T=null; fi
printf 'window.AUDIO = {"rev": %s, "track": %s, "loop": %s};\n' "$(date +%s)$$" "$T" "$LOOP" > "$AUDIO_JS.tmp" && mv "$AUDIO_JS.tmp" "$AUDIO_JS"

# Stop with QuickTime not running: nothing is playing, so there is nothing to fade.
if [ -z "$NEW_TRACK" ] && ! pgrep -x "QuickTime Player" >/dev/null; then echo "Nothing playing."; exit 0; fi

# Make sure QuickTime Player is running (AppleScript alone can fail with -600 if it was quit)
if ! pgrep -x "QuickTime Player" >/dev/null; then open -g -a "QuickTime Player"; sleep 2; fi

osascript - "$NEW_TRACK" "$LOOP" <<'APPLESCRIPT'
on run argv
  set trackPath to item 1 of argv
  set doLoop to ((item 2 of argv) is "true")
  if trackPath is not "" then set trackFile to POSIX file trackPath   -- outside the tell block, or QuickTime misreads it
  tell application "QuickTime Player"
    if (count of documents) > 0 then
      try
        set v to audio volume of document 1
        repeat with i from 7 to 0 by -1
          set audio volume of document 1 to v * i / 8
          delay 0.08
        end repeat
      end try
    end if
    close every document saving no
    if trackPath is "" then return
    open trackFile
    repeat 50 times   -- a cold QuickTime can take a few seconds to open the file
      if (count of documents) > 0 then exit repeat
      delay 0.1
    end repeat
    delay 0.3
    set looping of document 1 to doLoop
    set audio volume of document 1 to 0
    play document 1
    try
      set miniaturized of window 1 to true
    end try
    repeat with i from 1 to 8
      set audio volume of document 1 to i / 8
      delay 0.08
    end repeat
  end tell
end run
APPLESCRIPT
