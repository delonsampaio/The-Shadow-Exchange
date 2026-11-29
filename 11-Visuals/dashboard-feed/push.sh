#!/bin/bash
# Append one or more ops to the live dashboard feed (seq numbers are assigned automatically).
# usage:  bash push.sh '{"op":"clock","id":"det","value":1,"note":"Detection 1/4"}' '{"op":"stress","pc":2,"value":2,"note":"Inez Stress 2"}'
# ops:    crew{key:heat|coin|rep|wanted|tier|xp,value|delta}  clock{id,value|delta}  stress{pc,value}  harm{pc,slot,value}
#         pc{pc,name,role}  pcinfo{pc,vice,purveyor,heirloom,pattern,stage,friend,rival,trauma,xp}  scene{beat,title,next}
#         tell{id,state}  taught{id,state}  gag{id,note,label?}  faction{id,standing}  anchor_add{name,status}  anchor_status{name,status}  npc_add{name,faction,note,status}
# ids:    clock det|surge|bio|sub|omen|aud|subdue|cor · faction id 1 Ministry|2 Apex|3 Twice-Born|4 Subway, standing = status+3 (0..6, 3 = neutral)
#         anchor status 0 In Vault|1 Active|2 Seized|3 Destroyed|4 Returned|5 Refused · harm slot 0-2, value 0-3 · tell id 1-9, state 0|1|2
#         taught id dice|pos|eff|str|res|fb|devil|vice|group|assist|favor|ent|acq|push|load|clocks|xptally|despxp|harm, state 0|1|2 (unknown ids are ignored)
DIR="$(cd "$(dirname "$0")" && pwd)"
python3 -I - "$DIR/feed.js" "$@" <<'PY'
import sys, re, json
f = sys.argv[1]; ops = sys.argv[2:]
s = open(f, encoding="utf-8").read()
seqs = [int(x) for x in re.findall(r'"?seq"?\s*:\s*(\d+)', s)]
n = max(seqs) if seqs else 0
IDS = {  # keep in step with the INIT_* constants in GM-Dashboard.html and the comment above
    "crew": ("key", {"heat", "coin", "rep", "wanted", "tier", "xp", "hold"}),
    "clock": ("id", {"det", "surge", "bio", "sub", "omen", "aud", "subdue", "cor"}),
    "stress": ("pc", {1, 2, 3}), "harm": ("pc", {1, 2, 3}), "pc": ("pc", {1, 2, 3}), "pcinfo": ("pc", {1, 2, 3}),
    "tell": ("id", set(range(1, 10))), "faction": ("id", {1, 2, 3, 4}),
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
    n += 1; d = {"seq": n, **d}
    out.append("DASH_FEED.ops.push(" + json.dumps(d, ensure_ascii=False) + ");\n")
if bad:
    print("NOT PUSHED (nothing was written):\n  " + "\n  ".join(bad), file=sys.stderr); sys.exit(1)
open(f, "a", encoding="utf-8").write("".join(out))
print("pushed", len(out), "op(s); last seq", n)
PY
