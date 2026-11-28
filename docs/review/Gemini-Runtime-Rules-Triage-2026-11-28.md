# Gemini runtime rules review (batch 2): triage, 2026-11-28

Raw report: `Gemini-Runtime-Rules-Raw-2026-11-28.txt`. Every finding was checked against the files, the dashboard code and the SRD before acting (`Gemini-Triage-Protocol.md`). Consistency check CLEAN after the fixes.

| # | Verdict | What was done |
|---|---|---|
| R-1 | Accepted | Boot §2, Core, `scene.js` header: never clear a banner in the same turn (the TV fires once per text and checks every 1.5 s); clear it in the next beat's write; 3.4 s, not 2.6 |
| R-2 | Accepted | Boot §2b and the `push.sh` header list the numbers and short keys the dashboard needs (faction 1–4 and standing = status + 3; Anchor status 0–5; harm slots; tells 1–9; the `taught` keys; the `subdue` clock). Dashboard: tells 7–9 added, Anchor status comment fixed, `SAVE_VERSION` → S0-v14 |
| R-3 | Accepted (as a clarification) | Boot §2: a cue at the top of a beat fires on the "go" that opens that beat, with the beat's text |
| R-4 | Accepted | "continue session N" now runs the full boot steps 1–6, plus the ledger and Night Log, and restores public clocks and music from the Pause snapshot; "resume" stays the mid-sitting reset. Ritual §0b wording made consistent |
| R-5 | Accepted | Running-Your-First-Score: SRD engagement roll (1d base; bold or daring is +1d; the roll sets position, not the GM; a critical carries past the first obstacle) |
| R-6 | Partly | GM-Rules-Reference: harm rows and SRD healing (healer rolls; Physicker; 1 Stress and 0d alone; a full clock lowers every harm; new harm clears ticks); Cheat Sheet Recover line. Not added: "Push Yourself to act at Level 3" (not in the SRD text checked) |
| R-7 | Accepted | `fade-switch.sh` refuses a missing file and leaves the music playing; Boot documents `once` and what to do on "Missing track" |
| R-8 | Accepted | Boot §6 heading: a mock rehearses the Ritual's Zoltar, XP and retrospective only; new "end the mock chain" command (reset `scene.js` and `feed.js`, bump `SAVE_VERSION`, delete mock pictures, reload) |
| R-9 | Accepted | Sting and acting leftovers removed from Boot §2a, Core, Comedy Playbook, Session-Writing-Rules, Zoltar deck and Cheat Sheet. Not added to `stale-phrases.txt` (Boot still names the dropped cue tags so old preps are skipped) |
| R-10 | Accepted | Core and GEMINI.md: no live music (Boot §2c); live images only on "make it"; GEMINI.md's prompt order and ending line now match the Image Style Guide |
| R-11 | Partly | GM-Rules-Reference: the player chooses the action (SRD); the GM may suggest one in S0–S1. Teaching Ladder card 8: the SRD bonus-dice limit. Not added: Trauma vice-skip, Armor, Protect/Set Up, Hold/Tier notes (just-in-time lookups the SRD already covers; revisit before S4) |
| R-12 | Accepted | Running-Your-First-Score and Player Reference: an Entanglement after every score (Player Reference PDF rebuilt, still 4 pages) |
| R-13 | Accepted | Boot §6 no longer asks the Night Log questions; the Ritual §1b is the one place |
| R-14 | Accepted | Boot step 6 asks whether the screens are open instead of opening duplicates (Ctrl+Cmd+F, not F11); the Cold Open line never writes the prep at boot |
| R-15 | Accepted | Boot asks the stop time and checks `date`; the Live Ledger logs Load, engagement position and held Entanglements; new "the TV is stuck" and "time check" commands |
| R-16 | Accepted | Cheat Sheet: the Anchor Cover Rule replaces "1d6 hours" |
| R-17 | Rejected | The absent-player rule is a GM house rule; Gemini's "flat 2 XP" would be a new rule. The −2 floor is already labelled a house rule inline |
| R-18 | Accepted | Banner time 3.4 s; `feed.js` has 3 comment lines |
| Trim plan | Partly | Done: dead sting rows, the duplicate rule 10, the duplicate Night Log step and §7 (now a pointer to `CLAUDE.md` and `File-Index.md`). Not done: moving §6 into the Ritual and making the Comedy Playbook on-demand (the GM's tone file stays a boot read) |
