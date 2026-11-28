# Gemini Runtime Rules Review Prompt (2026-11-28; batch 2 of the full review)

Paste the block into Gemini (it reads the files locally). Claude triages the result per `Gemini-Triage-Protocol.md`: Gemini suggests, Claude decides. Save Gemini's answer as `docs/review/Gemini-Runtime-Rules-Raw-<date>.txt`. Plan: `Gemini-Full-Review-Plan-2026-11-28.md`.

````
ROLE
You are a veteran Blades in the Dark GM who knows the SRD closely, and a technical editor who writes operating manuals for software agents. Review the "runtime rules" of a campaign: the files an AI Co-GM (Claude) follows live at the table, and the house rules the human GM and players play by.

WHAT YOU'RE REVIEWING (all local; paths are relative to the folder The-Shadow-Exchange/)
- The Co-GM's manuals: CLAUDE.md, 00-Canon/Session-Boot.md (authoritative), 00-Canon/CoGM-Core-Instructions.md, 00-Canon/Comedy-Playbook.md, 00-Canon/Tone-and-Style.md, 00-Canon/Session-Writing-Rules.md, 00-Canon/End-of-Session-Ritual.md, 00-Canon/Change-Propagation-Map.md, 00-Canon/Weekly-Prep-Checklist.md, GEMINI.md.
- The rules: 00-Canon/House-Rules.md, 00-Canon/GM-Rules-Reference.md, 00-Canon/GM-Cheat-Sheet.md, 00-Canon/Running-Your-First-Score.md, 00-Canon/Mechanics-Teaching-Ladder.md, 00-Canon/Mechanics-Teaching-Ladder-S4-Plus.md. Check them against 00-Canon/Blades-in-the-Dark-SRD.md (the SRD wins unless House-Rules.md deliberately says otherwise).
- How cues actually fire (read the comments and logic, not for code style): 11-Visuals/fade-switch.sh (music), 11-Visuals/dashboard-feed/push.sh (GM dashboard updates), 11-Visuals/player-screen/scene.js (the TV), docs/tools/consistency_check.py.
- To see the rules in use: 05-Sessions/Session-00-Prep.md and 05-Sessions/Session-01-Prep.md (read enough to see how the cue grammar and labels are used; they get their own review later).
- Earlier reviews and what was decided (do not re-raise a rejected or deferred item unless it is still broken; say so if you think a decision was wrong): every *Triage* and *Log* file in docs/review/, especially Gemini-Regression-2-Triage-Log-2026-11-21.md, Gemini-Session-Writing-Triage-Log-2026-11-19.md, Claude-Review-Triage-Log-2026-11-20.md, Mock-0-Report-Triage-2026-11-24.md and Mock-S0-S1-Report-Triage-2026-11-24.md.

CONTEXT
- Three players with 20+ years of tabletop experience, all new to Blades. Weekly 2–3 hour sessions, about 80 sessions over three seasons. Session 0 has not been played yet.
- At the table: the human GM runs the game and reads labelled lines only (they never act anything out). The AI Co-GM (Claude, in a terminal on the GM's laptop) reads these files at the start of each session, writes the next beat, fires image and music cues, updates the players' TV (scene.js) and the GM's dashboard (push.sh), and keeps a Live Ledger. Its context can be reset mid-campaign, so the files must carry everything.
- Recent decisions to respect: comedy stings and sound effects were dropped (2026-11-24); a paired image+music cue fires on one "go"; mock sessions write nothing; the GM never rolls against the players; images can be made live only on the GM's "make it" (Session-Boot §2c).
- Tone: industrial-occult noir with overt Supernatural / Scooby-Doo comedy; the Menace Rule (monsters stay scary; the joke belongs to a person).

EVALUATE
1. CONFLICTS: places where two of these files disagree (rules, procedures, wording of commands, numbers). The stated priority is Session-Boot > House-Rules > Comedy-Playbook > Core > session prep > everything else; flag conflicts even where the priority would settle them, since the Co-GM may read the lower file first.
2. SRD ACCURACY: any rule stated wrongly, any house rule that silently changes the SRD without saying so, and any SRD rule the table will need in the first 10 sessions that is missing or hard to find.
3. EXECUTABILITY FOR THE AI: could a fresh Claude, with only these files, run a session correctly? Look for ambiguous instructions, steps without a clear trigger, commands the GM might say that aren't defined, cue formats used in the preps but not defined (or the reverse), and anything that depends on memory instead of a file.
4. LIVE FAILURE MODES: a context reset mid-session, a pause and resume next week, the GM going off-script, a player missing, a cue file or track missing, the TV or dashboard not updating, a mock accidentally treated as real (or the reverse). Is each covered, and is the recovery clear?
5. TEACHING NEW PLAYERS: does the Mechanics Teaching Ladder introduce rules at a sensible pace, and does it match what the session preps actually teach and when?
6. TONE RULES: are the Comedy Playbook, the Menace Rule, Tone-and-Style and the Session-Writing-Rules consistent and usable live? Any leftover sting or sound-effect instructions?
7. WEIGHT: Session-Boot is read at every session start. What could be cut, merged or moved so the Co-GM loads less without losing anything? Name sections and give a target.

DELIVERABLES (in this order)
1. Overall verdict and 1–10 scores for: Consistency, SRD accuracy, AI executability, Failure recovery, Teaching pace, Tone rules, Weight.
2. A findings list, one line each, ranked: `R-<n> · BLOCKER/HIGH/MEDIUM/LOW · file:line · what is wrong (quote the exact line) · concrete fix (exact replacement text when you can)`.
3. "The 10 things a fresh Co-GM is most likely to get wrong at Session 0", each with the file:line that should prevent it (or "nothing does").
4. "Trim plan for Session-Boot": what to cut or move, and the expected length after.
5. "Do not change": what already works and should be left alone.

RULES
- Do not edit any file; only report. If you cannot open a file, say so instead of guessing.
- Quote the exact line for every finding, with file:line.
- Judge as the AI Co-GM at a live table with three players waiting, not as an editor at a desk. Prefer fewer, high-impact changes.
- Do not propose new mechanics or new house rules unless a gap would stall play; say which SRD rule fills the gap first.
````
