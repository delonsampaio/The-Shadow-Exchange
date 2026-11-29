#!/bin/bash
# Append one or more ops to the live dashboard feed (seq numbers are assigned automatically).
# usage:  bash push.sh '{"op":"clock","id":"det","value":1,"note":"Detection 1/4"}' '{"op":"stress","pc":2,"value":2,"note":"Inez Stress 2"}'
# ops:    crew{key:heat|coin|rep|wanted|tier|xp|favor,value|delta}  crew{key:hold,value:true|false}  stress{pc,value}  harm{pc,slot,value}
#         clock{id,value|delta}  clock{id,name,total,value?,secret?,fill?} (a NEW clock: healing, long-term project, a score's goal)  clock_del{id}
#         pc{pc,name,role}  pcinfo{pc,vice,purveyor,heirloom,pattern,stage,friend,rival,trauma,xp}  scene{beat,title,next}
#         tell{id,state}  taught{id,state}  gag{id,note,label?}  faction{id,standing}  anchor_add{name,status}  anchor_status{name,status}
#         npc_add{name,faction,note,status} (the same name again updates that NPC: status, note, faction)
# ids:    clock = the INIT_CLOCKS ids in GM-Dashboard.html (det|surge|bio|sub|omen|aud|subdue|cor) or one created earlier in feed.js
#         faction id 1 Ministry|2 Apex|3 Twice-Born|4 Subway|5 Hunter Underground|6 Harrow & Sons|7 Castellan Retrieval|8 Meridian Group,
#         standing = status+3 (0..6, 3 = neutral) · favor 0-3 · npc status 0 Loyal|1 Neutral|2 Wary|3 Hostile|4 Compromised|5 Missing
#         anchor status 0 In Vault|1 Active|2 Seized|3 Destroyed|4 Returned|5 Refused · harm slot 0-2, value 0-3 · tell id 1-9, state 0|1|2
#         taught id dice|pos|eff|str|res|fb|devil|vice|group|assist|favor|ent|acq|push|load|clocks|xptally|despxp|harm, state 0|1|2 (unknown ids are ignored)
DIR="$(cd "$(dirname "$0")" && pwd)"
python3 -I - "$DIR/feed.js" "$@" <<'PY'
import sys, re, json, os
f = sys.argv[1]; ops = sys.argv[2:]
s = open(f, encoding="utf-8").read()
seqs = [int(x) for x in re.findall(r'"?seq"?\s*:\s*(\d+)', s)]
n = max(seqs) if seqs else 0
# Clock ids: the dashboard's INIT_CLOCKS, plus clocks created (op with a total) earlier in this feed or in this call.
dash = open(os.path.join(os.path.dirname(f), "..", "GM-Dashboard.html"), encoding="utf-8").read()
m = re.search(r"const INIT_CLOCKS = \[(.*?)\];", dash, re.S)
clock_ids = set(re.findall(r"id:\s*'([^']+)'", m.group(1))) if m else set()
if not clock_ids:
    print("NOT PUSHED: could not read INIT_CLOCKS from GM-Dashboard.html", file=sys.stderr); sys.exit(1)
for line in s.splitlines():
    if line.startswith("DASH_FEED.ops.push("):
        try:
            d0 = json.loads(line[len("DASH_FEED.ops.push("):].rstrip().rstrip(";").rstrip(")"))
        except ValueError:
            continue
        if d0.get("op") == "clock" and d0.get("total"):
            clock_ids.add(d0.get("id"))
        elif d0.get("op") == "clock_del":
            clock_ids.discard(d0.get("id"))
IDS = {  # keep in step with the INIT_* constants in GM-Dashboard.html and the comment above
    "crew": ("key", {"heat", "coin", "rep", "wanted", "tier", "xp", "hold", "favor"}),
    "clock": ("id", None), "clock_del": ("id", None),
    "stress": ("pc", {1, 2, 3}), "harm": ("pc", {1, 2, 3}), "pc": ("pc", {1, 2, 3}), "pcinfo": ("pc", {1, 2, 3}),
    "tell": ("id", set(range(1, 10))), "faction": ("id", set(range(1, 9))),
    "taught": ("id", set("dice pos eff str res fb devil vice group assist favor ent acq push load clocks xptally despxp harm".split())),
    "gag": ("id", None), "anchor_add": ("name", None), "anchor_status": ("name", None), "npc_add": ("name", None), "scene": (None, None),
}
out, bad = [], []
for o in ops:
    try:
        d = json.loads(o)
    except ValueError as e:
        bad.append("not JSON (%s): %s" % (e, o)); continue
    rule = IDS.get(d.get("op"))
    if rule is None:
        bad.append("unknown op %r: %s" % (d.get("op"), o)); continue
    field, allowed = rule
    if field and field not in d:
        bad.append("missing %r: %s" % (field, o)); continue
    if allowed is not None and d[field] not in allowed:
        bad.append("unknown %s %r for op %s: %s" % (field, d[field], d["op"], o)); continue
    if d["op"] == "clock" and d["id"] not in clock_ids:
        if not (d.get("name") and isinstance(d.get("total"), int) and d["total"] > 0):
            bad.append("unknown clock id %r (a new clock needs name and total): %s" % (d["id"], o)); continue
        clock_ids.add(d["id"])
    if d["op"] == "clock_del" and d["id"] not in clock_ids:
        bad.append("unknown clock id %r for clock_del: %s" % (d["id"], o)); continue
    if d["op"] == "clock_del":
        clock_ids.discard(d["id"])
    n += 1; d = {"seq": n, **d}
    out.append("DASH_FEED.ops.push(" + json.dumps(d, ensure_ascii=False) + ");\n")
if bad:
    print("NOT PUSHED (nothing was written):\n  " + "\n  ".join(bad), file=sys.stderr); sys.exit(1)
open(f, "a", encoding="utf-8").write("".join(out))
print("pushed", len(out), "op(s); last seq", n)
PY
