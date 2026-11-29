# Gemini Generators and Scores Review Prompt (2026-11-28; batch 7 of the full review)

Paste the block into a **new** Gemini chat (it reads the files locally). Claude triages the result per `Gemini-Triage-Protocol.md`: Gemini suggests, Claude decides. Save Gemini's answer as `docs/review/Gemini-Generators-Scores-Raw-<date>.txt`. Plan: `Gemini-Full-Review-Plan-2026-11-28.md`.

````
ROLE
You are a veteran Blades in the Dark GM who runs long campaigns mostly from improv tables, a horror-comedy writer (the Supernatural / Scooby-Doo tone), and a continuity editor. Review the improv generators and the score files of a tabletop campaign. The question is: when the table goes off-script at 10 pm, can the GM grab one of these tables and read it straight out, and does it agree with the rest of the canon?

WHAT YOU'RE REVIEWING (all local; paths are relative to the folder The-Shadow-Exchange/)
A. The generators, every file in 10-Generators/:
   - Bestiary.md (40 one-session creatures; adopted 2026-11-20 from an earlier Gemini pass, source-checked against Wikipedia),
   - Urban-Legends.md (the ten Urban Legend leads, the AM Host fragments, the facilitation directives) and Urban-Legend-Clippings.md (one public cover-story handout per legend),
   - Improv-Kit.md (street scenes, rumours, downtime events, Ministry gags, "the table zigs", cover-story twists, the no-prep score),
   - Entanglement-and-Complication-Cues.md, Resonance-Complications.md,
   - Three-Layer-Monster.md (the monster scaffold) and Names-and-Looks.md.
B. The scores, every file in 06-Scores/: Score-Catalog.md (the GM's master list), Bounty-Board.md (the in-fiction list the crew sees), Score-01-Merton.md, Score-02-Emmerich.md, _Score-Template.md.
C. What they must agree with (read, don't review in depth):
   - the runtime rules: 00-Canon/Session-Boot.md (cue grammar, label legend, hard rules, the GM command table that points into these files), 00-Canon/House-Rules.md, 00-Canon/Comedy-Playbook.md (the Menace Rule), 00-Canon/Session-Writing-Rules.md;
   - the mechanics: 00-Canon/Blades-in-the-Dark-SRD.md and 07-Clocks/Heat-and-Entanglements.md, 07-Clocks/Active-Clocks.md;
   - the canon: 00-Canon/Campaign-Bible.md, 00-Canon/_Dictionary.md, 03-NPCs/NPC-Index.md and NPC-Bench.md, 04-Locations/The-Subway/Living-Subway.md, 05-Sessions/Season-1-Plan.md, 05-Sessions/Evergreen-Episodes.md;
   - the session preps that run these scores: 05-Sessions/Session-01-Prep.md (Merton) and Session-02-Prep.md (Emmerich).
D. Earlier reviews and what was decided (do not re-raise a rejected or deferred item unless it is still broken; say so if you think a decision was wrong): docs/review/Gemini-Bestiary-Raw-2026-11-20.txt and Gemini-Bestiary-Slips-Raw-2026-11-21.txt, and the batch 1–6 triage logs (docs/review/Gemini-*-Triage-2026-11-28.md).

CONTEXT
- A Blades in the Dark campaign: industrial-occult noir with overt Supernatural / Scooby-Doo comedy and a mysterious Subway. Weekly, 2–3 hours, three players with 20+ years of TTRPG experience who are new only to Blades; about 80 sessions in three seasons. Preps exist for Sessions 0–3 only; from Session 4 the GM leans on these generators and the score catalog.
- The table is run with an AI Co-GM: it reads these files mid-session and hands the GM labelled lines (🔊 READ ALOUD, 🗣 SAY for an NPC, ❓ ASK, ⏸ REACTION STOP). The GM never acts anything out; they only read labelled lines aloud. So every improv entry should be readable as it stands, or easy for the Co-GM to turn into those lines.
- Hard rules that every entry must respect:
  - Menace Rule: monsters stay scary; no joke while a real threat is on screen; the funny line belongs to a person. No jokes during an Anchor choice, a trauma, a death, or the Mimic's emotional reveal, and never inside the Subway on the first visit.
  - Never reveal GM-private information to the players: who the Mimic is, the Architect, Kress, that Stalls is Apex, what the Omen is, what the Subway is. The Bounty Board and the clippings are player-facing.
  - Canon: the city has no subway system (high water table); the Subway is magical, has no address and can't be boarded before Arc IV; nothing is dug deeper than one storey; Decay stays at 3 or less in Season 1; Subway material only after the crew's first Subway visit (Session 2).
  - Content: anything goes (gore, violence, cursing); the only hard line is nothing racist and nothing that mocks a culture or religion. Folklore creatures from real cultures are fine; mocking the culture they come from is not.
  - Mechanics: the SRD wins unless House-Rules.md says otherwise; the players roll, and the GM never rolls against them.

EVALUATE
1. TABLE-READINESS: for each generator, can the GM roll or pick and read within ten seconds? Entries that are just a premise with no read-aloud line, rows too long to read aloud, missing ⏸ REACTION STOP, missing dice ranges, tables that need a second file open to work.
2. CANON AND CONTINUITY: names, factions, places, clocks, dates and forms that contradict canon or the NPC index; reserved or future NPCs used too early; Subway material before Session 2; anything dug deeper than one storey; Decay above 3; things a player-facing item (Bounty Board, clippings, rumours) gives away.
3. MENACE RULE AND TONE: comic rows that would fire during a real threat; creatures whose scary layer gets undercut; jokes that land on a culture or religion rather than on a person; sections that are flat (no fun, or no dread).
4. MECHANICS: positions, effects, clocks, Entanglements, Heat, payouts, Resonance complications against the SRD and House-Rules.md; any row where the GM rolls against a player or takes a decision away from the players.
5. SCORES: do Score-01 and Score-02 match what Session-01-Prep and Session-02-Prep actually run (payout, client, target, location, outcomes)? Which file is out of date, or are the score files redundant now? Is the Score Catalog's status and dread marking current? Does _Score-Template.md still match Session-Writing-Rules.md?
6. COVERAGE: what the GM will reach for and not find from Session 4 on (for example: a district with no street scenes, a faction with no complication row, a dread level with too few creatures, out-of-town scenes). Name at most five gaps, each with a one-line fix.
7. DUPLICATION AND STALENESS: rows repeated across files, older-format files (for example the "AI Generation Protocol" / "AI Facilitation Directives" sections) that no longer match how the Co-GM works, and wording an earlier batch retired.

DELIVERABLES (in this order)
1. Overall verdict and 1–10 scores for: Table-readiness, Canon continuity, Menace Rule and tone, Mechanics, Scores, Coverage.
2. A findings list, one line each, ranked: `G-<n> · BLOCKER/HIGH/MEDIUM/LOW · file:line · what is wrong (quote the line) · concrete fix (exact replacement text)`.
3. "Rewrite these rows": up to 10 rows or entries rewritten in full, ready to paste (each with its file:line and the full new text in the house format: 🔊 / 🗣 SAY / ❓ / ⏸).
4. "Session 4+ gaps": at most five, each with what to add and where.
5. "Do not change": what already works and should be left alone.

RULES
- Do not edit any file; only report. If you cannot open a file, say so instead of guessing.
- Quote the exact line for every finding, with file:line.
- Prefer fewer, high-impact changes over rewriting everything; keep entries short enough to read aloud.
- Never put a GM secret into anything player-facing (the Bounty Board, the clippings, rumours, READ ALOUD lines).
- Do not invent new canon (names, factions, places) in a fix unless the finding is a gap and you say so; check every name you suggest against 03-NPCs/NPC-Index.md.
````
