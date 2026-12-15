---
entity_type: Session
session_number: "NN"
title: "{Session Title}"
status: Prep          # Prep | Recap
runtime: "one or more sittings (nothing is cut)"
---

<!-- Follow 00-Canon/Session-Writing-Rules.md. Delete these comments when done. -->

# Session {NN} — {Title}

> **Tone for tonight:** 🟢/🟡/🔴/🔵 — {one line on the comedy/mystery dial and why}.

## RUN SHEET (read this first)

**Time budget:** {beat} {min} → … → buffer. **Safe stops (nothing is cut):** {where a night may end; never on a Choice, a reveal or an Anchor decision}.

| # | Beat | Trigger | 🎵 Music (every beat names one) | 🖼 Image | 🎭 Comedy | Purpose / mechanics taught |
|---|---|---|---|---|---|---|
| 1 | {name} | start / "go" / inline | `music-…` ✅/❌ | `…` ✅/❌ | — | {…} |

**Asset status:** {list the ❌ items; prompts are in 11-Visuals/}.

### Tech checklist
- [ ] Dashboard + Player Screen open (full screen: Ctrl+Cmd+F). - [ ] QuickTime allowed to be controlled. - [ ] Table Cards printed (`11-Visuals/handouts/Table-Card.pdf`).

## Pre-Session GM Checklist
> 🔒 **GM ONLY:** {what to confirm, reserved NPCs, decisions the GM must make before play}.

## Session Cold Open *(Session 2+)*
*Player-facing only. Written from the public recap. The TV shows a short `recap` card ("Previously…") at the same time; Beat 1 clears it.*
> 🔊 **READ ALOUD:** "[2–3 plain sentences in second person (no noir voice). End on what the crew carries into tonight.]"
> **Remember:** • {load-bearing fact} • {something they may have forgotten: a detail a player caught and questioned, or an open thread; never an uncaught tell}
> 🔒 **GM ONLY — fallback if the Cold Open was not generated:** read the recap card's lines aloud as the Cold Open.

---

## Beat 1 — {Name}
**[MUSIC CUE: music-….mp3]** *(inline — fire first; add **`once`** if the track must not loop)* **[IMAGE CUE: ….png]** *(caption "{place or name}"; with no picture: `image: null`, caption only)*
*(Optional, never a pop-up banner: `[PLAYER SCREEN: card style contract/note/newspaper, title, lines]` for a document the players hold.)*
> 🔊 **READ ALOUD:** "…" *(description only: room, object, person, arrival, reveal)*
> 🎭 **COMEDY BEAT ({dial}):** one `READ ALOUD` block — what the NPC does and says. *(No acting directions.)*

🔒 **{NPC or action}** — {how they sound}; wants {…} *(knows / hides, if they can speak)*

★ {first: a Devil's Bargain · a new clock in one line · why a clue matters} · **Say it exactly:** "…" *(only when the wording matters)*

**If they →**
- {say or do this, in a player's words} → {what happens, enough to run it}
- {…} → {…}

**Rolls:** {action} · {Position} / {Effect} · **6** … · **4–5** … · **1–3** … · resist: {attribute}

**Exit:** {what comes next}

> 🔒 **GM ONLY:** {what it seeds, what NOT to say}.

**→ GM MOVE: STOP.** *(⏸ PAUSE — say "go" before Beat 2.)*

---

## Score close (required blocks, in this order)
- **Payoff:** Coin and Rep numbers per outcome (Rep 2 ± the target's Tier; 0 if completely quiet, half with **No Traces**). 🔒 one table. Check the crew's ability (Death Veil: no kill Heat; No Traces: quiet Rep, +1 Rep at Heat 0).
- **🔒 HEAT (the single rule):** `07-Clocks/Heat-and-Entanglements.md` §1 terms only; do not restate Heat anywhere else in the file.
- **Entanglement:** dice = Wanted level (Wanted 0: two dice, keep the lowest); picks for every cell; the cue from `10-Generators/Entanglement-and-Complication-Cues.md`; Ministry rows tick the Audit silently.
- **🔒 IF THEY FIGHT TO KILL:** position/effect, their harm, the clock if any, the kill cost, the other doors (`05-Sessions/Lethal-Path-Quick-Table.md`).
- **Downtime** (one step per reply; check Coin overflow at the end): two free activities, SRD one-liners (Recover's 4-segment healing clock, Reduce Heat 1/2/3/5, Train once per track).
- **Session close (only when the session is finished):** Zoltar's card → PC XP, then crew XP (teach card 22 if a track fills) → Faction Turn → Night Log.
- **Safe stops and the Pause:** list the safe stops; a sitting that ends mid-session runs only the Pause (`End-of-Session-Ritual.md` §0b).

## After this session
- Update state files, dashboard `INIT_*` (and reset `feed.js`), write `Session-NN-Log.md`, do every line of the wiki completeness list (`Wiki-Update-Protocol.md` §5b); add the next map pins (`docs/tools/map_pins.py`, `11-Visuals/Living-Map.md`) and name the map on the next Run Sheet; generate the next Cold Open; work the Live Ledger through `Change-Propagation-Map.md` and run `docs/tools/consistency_check.py` until CLEAN; reset the screens.
