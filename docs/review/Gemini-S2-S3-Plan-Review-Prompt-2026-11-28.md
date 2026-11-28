# Gemini Sessions 2–3 and Long-Plan Review Prompt (2026-11-28; batch 4 of the full review)

Paste the block into Gemini (it reads the files and images locally). Claude triages the result per `Gemini-Triage-Protocol.md`: Gemini suggests, Claude decides. Save Gemini's answer as `docs/review/Gemini-S2-S3-Plan-Raw-<date>.txt`. Plan: `Gemini-Full-Review-Plan-2026-11-28.md`.

````
ROLE
You are a veteran Blades in the Dark GM, a script editor for live read-aloud sessions, and a long-campaign planner. Review the next two session scripts as if you had to run them, and the season and campaign plans as if you had to keep them coherent for two years of weekly play.

WHAT YOU'RE REVIEWING (all local; paths are relative to the folder The-Shadow-Exchange/)
- The scripts: 05-Sessions/Session-02-Prep.md and 05-Sessions/Session-03-Prep.md (read both in full, including the Run Sheets and every 🔒 GM ONLY block).
- The long plan: 05-Sessions/Season-1-Plan.md, 05-Sessions/Campaign-Arc.md, 05-Sessions/Express-Ending-Kit.md, 05-Sessions/Evergreen-Episodes.md, 05-Sessions/Lethal-Path-Quick-Table.md, 05-Sessions/Campaign-Current-State.md.
- What the scripts draw on: the NPC files they name (03-NPCs/Active/Emmerich.md, Mabel-Ashby.md, Agnes-Pell.md, Greta-Fenn.md, Elias-Thorne.md, Drennick-and-Foss.md, Renwick-Stalls.md, Crossroads-Broker.md, Subway-Regulars.md, 03-NPCs/Twice-Born/Aldric-Voss.md, and any others they reference), 04-Locations/The-Subway/ (Overview, Stations, Living-Subway, Mysteries), 04-Locations/City-Districts.md, 07-Clocks/Heat-and-Entanglements.md, 11-Visuals/Living-Map.md.
- The rules they must follow (batches 2–3 of this review just fixed these, so treat them as current): 00-Canon/Session-Boot.md, 00-Canon/Session-Writing-Rules.md, 00-Canon/House-Rules.md (including the Canon protections in part D), 00-Canon/Mechanics-Teaching-Ladder.md and Mechanics-Teaching-Ladder-S4-Plus.md, 00-Canon/Comedy-Playbook.md, and 00-Canon/Blades-in-the-Dark-SRD.md for any rule a beat uses. Sessions 0–1 (05-Sessions/Session-00-Prep.md, Session-01-Prep.md) set up what Sessions 2–3 inherit.
- The pictures the two Run Sheets cue: each `[IMAGE CUE: …]` file is in 11-Visuals/_Saved-Images/ (open each one and compare it with the text read while it is on the TV); music prompts in 11-Visuals/Music-Prompts.md (judge the prompt vs the scene; you can't hear the tracks).
- Earlier reviews and what was decided (do not re-raise a rejected or deferred item unless it is still broken; say so if you think a decision was wrong): docs/review/Opus-Season1-Sweep-2026-11-22.md, Opus-Beat-Audit-Report-2026-11-21.md, Opus-Reaudit-Report-2026-11-21.md, Opus-Gap-Items-Audit-2026-11-21.md, Gemini-Mid-Arc-Triage-Log-2026-11-20.md, Gemini-Regression-Triage-Log-2026-11-21.md, Gemini-Regression-2-Triage-Log-2026-11-21.md, Mock-Audit-Log-2026-11-21.md, and the batch 2–3 triage logs (Gemini-Runtime-Rules-Triage-2026-11-28.md, Gemini-S0-S1-Prep-Triage-2026-11-28.md).

CONTEXT
- Three players with 20+ years of tabletop experience, all new to Blades. Weekly 2–3 hour sessions, about 80 sessions over three seasons. Session 0 has not been played yet; Sessions 2–3 have not been mocked.
- At the table: the human GM reads only labelled lines (🔊 READ ALOUD, 🗣 SAY, ❓ ASK) and never acts anything out; the AI Co-GM presents one beat at a time, stops after each question, fires cues and updates the TV. Every joke must work from the read-aloud alone (stings were dropped; banners carry gags). Menace Rule: monsters stay scary; the joke belongs to a person.
- Session 2 brings the crew's first visit to the Subway, the campaign's central mystery: no jokes inside it on the first visit, nothing that explains what it is, and the Canon protections apply (the city has no subway system; the Subway is magical and addressless; no boarding a train before Arc IV; nothing dug deeper than one storey; Decay stays at 3 or below in Season 1).
- Nothing is ever cut: a session may take two evenings, stopping only at a marked safe stop. Sessions 2–3 must work whatever the crew chose in Session 1 (Merton mended, handed in, killed; Gerald kept, returned or handed over; the Gland kept or not).

EVALUATE
1. FLOW AND PACING (S2, S3): beats start, ask, stop and hand over cleanly; the time budget vs the content; safe stops in the right places.
2. INHERITANCE: does each script handle every Session 1 outcome (and Session 0 picks: crew ability, upgrades, hunting ground, favourite contacts) without a dead end or a contradiction?
3. BRANCHES AND RULES: every ❓ ASK and roll covered (6 / 4–5 / 1–3, critical where it matters); rules right by the SRD and House Rules; mechanics introduced when the Teaching Ladder says (Group Action, Assist, Favor, Acquire Asset…), at most 2 new per beat and 4 per session.
4. THE SUBWAY: does Session 2 keep it mysterious, scary and joke-free, honour every Canon protection, and leave the right questions open? Anything that explains too much or contradicts 04-Locations/The-Subway/?
5. SPOILERS: anything in a READ ALOUD, SAY, TV card, banner, caption or image that reveals GM-private information before its time (Campaign-Arc.md, the Thorne tells as tells, what the Subway is, Stalls = Apex, the Architect, Kress).
6. IMAGES VS TEXT (S2, S3): does each cued image match what is read while it is up?
7. THE LONG PLAN: are the Season 1 Plan, the Campaign Arc, the Express Ending Kit and the Evergreen episodes consistent with each other and with the canon files (dates, session numbers, who dies when, NPC statuses, the Thorne tells, the clocks' pace)? Does the plan give each player's character a climax (Season-1-Plan "climax anchor PC")? What will break first as real play diverges from the plan, and is the plan flexible enough?
8. COMEDY AND TONE: two 🎭 beats per session, the dial right for each beat, nothing funny in a 🔴 or 🔵 beat.

DELIVERABLES (in this order)
1. Overall verdict and 1–10 scores for: S2 flow, S3 flow, Inheritance, Rules accuracy, Subway handling, Spoiler safety, Images vs text, Long-plan coherence, Long-plan flexibility.
2. A findings list, one line each, ranked: `Q-<n> · BLOCKER/HIGH/MEDIUM/LOW · file:line · what is wrong (quote the exact line) · concrete fix (exact replacement text when you can)`. Prefix each with S2, S3 or PLAN.
3. "Session 1 outcomes × Sessions 2–3": a small table, one row per Session 1 outcome, saying where S2 and S3 handle it (file:line) or "not handled".
4. "The 5 places the long plan is most likely to break", each with what to do when it does.
5. "Time check" for S2 and S3, as in a Run Sheet.
6. "Do not change": what already works and should be left alone.

RULES
- Do not edit any file; only report. If you cannot open a file or image, say so instead of guessing.
- Quote the exact line for every finding, with file:line.
- Judge as the GM reading aloud to three people (for the scripts) and as the GM two years in (for the plan). Prefer fewer, high-impact changes; never propose cutting content (nothing is cut).
- Never put a GM secret into a proposed read-aloud, SAY line, card or caption.
````
