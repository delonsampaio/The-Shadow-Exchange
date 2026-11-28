# Gemini Session 0–1 Prep Review Prompt (2026-11-28; batch 3 of the full review)

Paste the block into Gemini (it reads the files and images locally). Claude triages the result per `Gemini-Triage-Protocol.md`: Gemini suggests, Claude decides. Save Gemini's answer as `docs/review/Gemini-S0-S1-Prep-Raw-<date>.txt`. Plan: `Gemini-Full-Review-Plan-2026-11-28.md`.

````
ROLE
You are a veteran Blades in the Dark GM and a script editor for live, read-aloud tabletop sessions. Review the first two session scripts of a campaign as if you had to run them next week, line by line, with three players waiting.

WHAT YOU'RE REVIEWING (all local; paths are relative to the folder The-Shadow-Exchange/)
- The scripts: 05-Sessions/Session-00-Prep.md and 05-Sessions/Session-01-Prep.md (read both in full, including the Run Sheets and every 🔒 GM ONLY block), and the template future preps start from: 05-Sessions/_Session-Template.md.
- The rules they must follow (batch 2 of this review just fixed these, so treat them as current): 00-Canon/Session-Boot.md (cue grammar §2, labels §3, hard rules §4), 00-Canon/Session-Writing-Rules.md, 00-Canon/House-Rules.md, 00-Canon/Mechanics-Teaching-Ladder.md, 00-Canon/Comedy-Playbook.md, 00-Canon/End-of-Session-Ritual.md, and 00-Canon/Blades-in-the-Dark-SRD.md for any rule a beat uses.
- What the scripts draw on: 05-Sessions/Campaign-Current-State.md, 04-Locations/Curios-and-Chronicles.md, the NPC files the two Run Sheets name in 03-NPCs/Active/ (Merton, Gerald, Elias Thorne, Greta Fenn, Bernard and any others), 01-Crew/Hunter-Kit.md, 07-Clocks/Heat-and-Entanglements.md, 05-Sessions/Campaign-Arc.md §4–§5 (triggers and Thorne tells).
- The pictures and music the two Run Sheets cue: every image named in an `[IMAGE CUE: …]` is in 11-Visuals/_Saved-Images/ (open each one and compare it with the text read while it is on the TV); the music prompts are in 11-Visuals/Music-Prompts.md (you can't hear the tracks; judge only the prompt vs the scene).
- Earlier reviews and what was decided (do not re-raise a rejected or deferred item unless it is still broken; say so if you think a decision was wrong): docs/review/Mock-0-Report-Triage-2026-11-24.md, docs/review/Mock-S0-S1-Report-Triage-2026-11-24.md (two full mock runs of these scripts, already applied), docs/review/Mock-Audit-Log-2026-11-21.md, docs/review/Gemini-Session-Writing-Triage-Log-2026-11-19.md, docs/review/Gemini-Runtime-Rules-Triage-2026-11-28.md.

CONTEXT
- Three players with 20+ years of tabletop experience, all new to Blades. Weekly 2–3 hour sessions. Session 0 builds the crew in their bookshop lair (Curios & Chronicles); Session 1 is the first score (a theater, a night watchman named Merton who is more than he seems, a bulldog named Gerald).
- At the table: the human GM reads only labelled lines (🔊 READ ALOUD, 🗣 SAY, ❓ ASK) and never acts anything out; the AI Co-GM presents one beat at a time, stops after each question (⏸ REACTION STOP), fires the image and music cues and updates the TV. Players mostly watch the GM, not the TV; every joke must work from the read-aloud alone.
- Nothing is ever cut: a session may take two evenings, stopping only at a marked safe stop. Comedy stings were dropped; banners carry the gags. The Menace Rule: monsters stay scary; the joke belongs to a person.
- The scripts were rehearsed in two mock runs and fixed (about 60 edits); look for what the mocks could not catch: a rule applied wrongly, a branch the mock players didn't take, a fact that contradicts another file, a beat that runs long, a picture that shows something the text doesn't.

EVALUATE
1. FLOW AND PACING: does each beat start, ask, stop and hand over cleanly? Compare the Run Sheet's time budget with what the beats really contain. Are the safe stops in the right places (never on a choice, a reveal or an Anchor decision)?
2. BRANCHES AND DEAD ENDS: every ❓ ASK and every roll: is each likely answer or result covered (6 / 4–5 / 1–3, critical where it matters), and does each branch lead somewhere? What happens if the players do something sensible the script didn't expect?
3. RULES IN PLAY: every roll, cost, Position/Effect, resistance, Stress, Harm, Load, Flashback, Devil's Bargain, Heat, Entanglement, XP and faction-status change: is it right by the SRD and House-Rules.md, and does it match what the Teaching Ladder says is taught in that session (at most 2 new mechanics per beat, 4 per session)?
4. CUE GRAMMAR AND LABELS: every line labelled; one question per response; nothing spoken outside a 🗣 SAY quote; read-aloud in second person present; cues placed and marked so Session-Boot §2 fires them at the right moment (paired image + music on one "go"; `once` where a track must not loop).
5. SPOILERS: anything in a READ ALOUD, a SAY, a TV card, a banner, a caption or an image that reveals GM-private information (Campaign-Arc.md, the Thorne tells as tells, what the Subway is) before its time.
6. CONTINUITY: facts that disagree between the two scripts, or with the NPC files, the lair file, Campaign-Current-State.md, the Hunter's Kit or the Campaign Arc (names, ages, objects, who knows what, the van, the coin code, the collar, Gerald).
7. IMAGES VS TEXT: for each cued image, does it match what the GM reads while it is up (people, objects, time of day, which door, what is visible)? Anything on screen the players would ask about that the text never explains?
8. THE TEMPLATE: does _Session-Template.md carry everything these two scripts needed (Run Sheet, time budget, safe stops, captions, cue grammar), so Session 4 can be written the same way?

DELIVERABLES (in this order)
1. Overall verdict and 1–10 scores for: Flow, Branch coverage, Rules accuracy, Cue grammar, Spoiler safety, Continuity, Images vs text, Template.
2. A findings list, one line each, ranked: `P-<n> · BLOCKER/HIGH/MEDIUM/LOW · file:line · what is wrong (quote the exact line) · concrete fix (exact replacement text when you can)`. Prefix each with S0, S1 or T (template).
3. "The 10 moments most likely to stall the table" across both sessions, each with file:line and a one-line fix or "already covered".
4. "Time check": your estimate per beat vs the Run Sheet budget, and whether each safe stop is reachable in a 2.5-hour evening.
5. "Do not change": what already works and should be left alone.

RULES
- Do not edit any file; only report. If you cannot open a file or image, say so instead of guessing.
- Quote the exact line for every finding, with file:line.
- Judge as the GM reading aloud to three people, not as an editor at a desk. Prefer fewer, high-impact changes; never propose cutting content (the campaign rule is that nothing is cut).
- Never put a GM secret into a proposed read-aloud, SAY line, card or caption.
````
