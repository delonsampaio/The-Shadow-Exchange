---
entity_type: Procedure
status: ADOPTED 2026-11-20 (from the gap list; checked against the SRD XP rules)
purpose: "The last minutes of every session: Zoltar's card, XP, and the log. No retrospective or 'more of' questions (GM, 2026-12-01: the players say so when they want something). Taught at the close of Session 1 and run every session after."
---

# End-of-Session Ritual (≈5 minutes)

**The Zoltar card fires at the close (Boot §2a) before XP.** **Order:** the session's last beat → Zoltar → XP → Co-GM logs → the Faction Turn (`02-Factions/Faction-Turn-Procedure.md`, GM-only). XP runs **at the end of every finished session from Session 1** (Session 0 has no score). **There is no retrospective** (GM, 2026-12-01): the table says what it wants or what is wrong when it happens. In a mock, rehearse XP like a real session (XP is a Session 1 lesson), but skip the logs (§1b, §3, §4).

## 0b. The Pause (a sitting ends mid-session)
When the evening ends at a safe stop and the session is **not** finished: show the "To be continued" card (see `scene.js` below), say one line of recap for next time (where the story stands, no spoilers), append the Night Log row (`05-Sessions/Night-Log.md`), and make sure the Live Ledger is current. **Do not** reset `feed.js`, edit `INIT_*`, bump `SAVE_VERSION` or clear `Live-Ledger.md`. Set `scene.js` to `card:{style:'note', title:'To be continued'}`, `clocks:[]`, `crew:null`. Ask for the dashboard's end-of-session snapshot and paste it into the Live Ledger together with the GM-private resume state (Load and engagement Position, live clock values, held results, who has which item). Write the recap line player-safe; it is the source of the next sitting's "Previously" card. **No Zoltar card, no XP tally and no Faction Turn** until the session is finished. The next sitting opens with a "Previously" recap card and continues at the saved beat.

## 1. XP (SRD)
Per PC, for each **XP trigger** on their sheet: **1 XP if it happened, 2 if it happened a lot**; mark it on **any track** (an attribute or the playbook track). Desperate-roll XP was already marked on the attribute in the moment. Then the **crew XP triggers** (`GM-Rules-Reference.md` Part 3): 1 each, 2 if multiple or major.
- ★ *(first time, S1 only; one plain line)*: "At the end of every session you mark **XP** from three triggers: your playbook's trigger, expressing your beliefs, drives, heritage or background, and struggling with your vice or a trauma. One XP each, two if it happened a lot. Fill a track and you advance. It's levelling up, but spread across what you actually did."
- ★ *Indulging a vice alone earns no XP (unless you overindulge); struggling with it does.*
- **One trigger per reply** *(GM, 2026-12-14)*: the card line link, what happened for that trigger this session (from the ledger), a recommended 0 / 1 / 2, then wait; the GM's call wins. Read each trigger out, because new players don't know them. **(1) their playbook's trigger**, read from their sheet, e.g. *"Rufus, did you address a challenge with deception or influence this session: no, once, or a lot?"* **(2)** *"Did you express your beliefs, drives, heritage or background: no, once, or a lot?"* **(3)** *"Did you struggle with your vice or a trauma: no, once, or a lot?"* *Playbook triggers (address a challenge with…): Cutter violence or coercion · Hound tracking or violence · Leech technical skill or mayhem · Lurk stealth or evasion · Slide deception or influence · Spider calculation or conspiracy · Whisper knowledge or arcane power.* *(If it took two sittings: first read the first sitting's highlights from the Live Ledger in one SAY, and count both evenings.)*
- ★ *(crew XP, the four SRD triggers; first time and whenever asked; then one trigger per reply)*: "The firm marks XP too: **(1)** you did what this firm is for (an Anchor, Relic or Biological job); **(2)** you took on something above your station; **(3)** you built or bolstered the firm's reputation; **(4)** something showed what kind of firm this is." Then ask about each in turn: "Did this happen: no, once, or a lot?" *(1 crew XP each, 2 if it happened a lot; up to 8. The crew track is 8.)* **If any track is full: teach Ladder card 22 (one plain line), clear it, and take the advance.**
- Co-GM keeps the tally; the GM confirms. Log it on the advancement note in the crew file (what was taken, when, and the one-sentence "how we got it").

## 1b. Night log (every sitting)
On a finished session, after XP (on a Pause, as part of §0b), append the night's row to `05-Sessions/Night-Log.md` (beat reached, finished or not, natural stop or out of time, and the GM's one word: dragged, right, or rushed). No clock.

## 2. No questions to the table (GM, 2026-12-01)
Claude asks the players nothing at the close beyond XP. If the GM says what the table wants more or less of (the players tell the GM unprompted), use it when picking the next episode slot in `06-Scores/Score-Catalog.md`; otherwise follow the plan. Claude corrects nothing and does not argue.

## 3. Co-GM logs (before the GM closes the laptop)
- XP tally, Heat, Wanted, Coin, Rep (`crew` op), stress/trauma, clocks moved, NPCs met (update `03-NPCs/NPC-Index.md`).
- The dread of what was played (Score-Catalog §E) and the next lead.
- One **table-invented detail** that goes into canon (House Rules C8).
- The Zoltar card for next time, and the recap card.
- Then the normal checklist in `Session-Boot.md` §6 and the players' site steps in `Wiki-Update-Protocol.md`.

## 4. Next session's Cold Open *(moved from CoGM-Core-Instructions, 2026-11-20)*
At the end of every session, generate a **Session Cold Open** for the next session's prep file. It is read aloud by the GM before anything else — before mechanics, before the opening scene, before the bookshop lamp is on.

**When the Co-GM shows it at the start of a session, label the whole block `🔊 READ ALOUD`, including the "Remember:" bullets: the GM reads all of it (the paragraph, then "Remember:", then each bullet).**

**Format:**
```
> "[2–3 sentences. What the crew did last time — specific choices, not general events. Written in second person, plain words, quiet unease voice. End on the thing they are carrying into this session.]"
>
> **Remember:**
> * [One load-bearing fact — an NPC state, a clock position, a choice that will matter tonight]
> * [One thing the players may have forgotten — a detail a player caught and questioned, or an open thread; never an uncaught tell]
```

**Rules for writing it:**
- Name the choices, not just the events. "You warned him" lands harder than "there was a warning."
- The read-aloud is the campaign's voice — dry, specific, no over-explanation. It does not editorialize.
- The "Remember:" bullets are player-facing, practical, and brief. One sentence each.
- Do not surface GM-only information (Mimic identity, Omen cause). Surface only what the players already know or should be tracking.
- If a clock moved last session and is relevant tonight, name it and its current state.
- If a faction standing changed, name it.

**Example (hypothetical Session 1 recap, read at Session 2 start):**
> "Last time: The Ministry sent a job. A politician's dog with human hands — pest control authorized, payout minimal. You went to a theater basement and found a bulldog named Gerald on a stool, and below him Merton: eleven years a night watchman, two hundred years something else. The collar was on a nail. You made a choice about the gland, and about the dog."
>
> **Remember:**
> * Elias Thorne met you after the job and offered to be your friendly voice inside the Ministry. *(Add a specific "detail that was wrong" **only** if a player explicitly caught and questioned it — never spoil an uncaught tell.)*
> * If you kept anything off the books, it is still in the shop, and it is humming.

**Where it lives:** At the top of the next session's prep file, under `## Session Cold Open`, before `## Prep`. The GM reads it to the players as the session opens. It is the only section in the prep file that is player-facing in its entirety.
