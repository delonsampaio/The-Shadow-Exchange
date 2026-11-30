# Gemini Story-Editor Review Prompt: is the future story the best it can be? (2026-11-30)

Paste the block into a **new** Gemini chat (it reads the files locally). Claude triages the result per `Gemini-Triage-Protocol.md`: Gemini suggests, Claude verifies against the files, the GM decides anything that changes the story. Save Gemini's answer as `docs/review/Gemini-Story-Editor-Raw-<date>.txt`.

Why this review: every earlier pass checked the story for **consistency** (batch 4 item 7, batch 5, the regression checks, the Opus Season 1 sweep). Only one pass asked whether the story is **good**: the Mid-Arc review of 2026-11-20 (`Gemini-Mid-Arc-Triage-Log-2026-11-20.md`), which shaped today's Season 1 Plan. Since then: two mock sessions, seven review batches and many GM rulings. This pass asks the story-editor questions again. Character arcs wait for a later, smaller pass: the player characters are made in Session 0.

The same block can also be given to an Opus reviewer for a second, independent opinion (report-only, written into `docs/review/`).

````
ROLE
You are the story editor of a long-running serialized horror-comedy TV show (think Supernatural's monster-of-the-week episodes woven around a season mythology, with a Scooby-Doo streak), a veteran Blades in the Dark GM who has run multi-year campaigns, and a mystery writer who cares about fair-play clues. Review the future story of a tabletop campaign: is it the strongest version of itself, what is weak, what is missing, what should be cut?

WHAT YOU'RE REVIEWING (all local; paths are relative to the folder The-Shadow-Exchange/)
A. The plan: 05-Sessions/Campaign-Arc.md (the spine, the Truth Table, trigger rules, the nine Thorne tells, the endgame, beyond Session 13), 05-Sessions/Season-1-Plan.md (season map, pacing map for Sessions 4–30, mid and mini arcs, NPC mortality, world turns, ten episodes, design notes, the S4 design decisions), 05-Sessions/Express-Ending-Kit.md, 05-Sessions/Evergreen-Episodes.md.
B. The threads: 09-Threads/Plot-Threads.md, Foreshadowing.md, Secrets-and-Reveals-Schedule.md.
C. The world the story runs on (read for context; don't review for consistency, that was done): 00-Canon/Campaign-Bible.md and Campaign-Bible-Appendix.md, 00-Canon/_Dictionary.md, 02-Factions/ (all files, including Rival-Firms.md and Faction-Tracker.md), 03-NPCs/NPC-Index.md, NPC-Bench.md and 03-NPCs/Active/, 04-Locations/The-Subway/, 07-Clocks/Active-Clocks.md and Faction-Clocks.md, 08-Loot-and-Anchors/Anchor-Ledger.md, 00-Canon/Heirloom-Degradation-Patterns.md, 00-Canon/Running-Gags-and-Forms-Register.md, 00-Canon/Comedy-Playbook.md, 10-Generators/Urban-Legends.md and Bestiary.md (skim).
D. What is already locked in play: 05-Sessions/Session-00-Prep.md to Session-03-Prep.md (written and reviewed; treat them as fixed unless a story problem can only be solved there).
E. Earlier decisions (do not re-raise a rejected or deferred item unless it is still broken; say so if you think a decision was wrong): docs/review/Gemini-Mid-Arc-Triage-Log-2026-11-20.md, docs/review/Gemini-S2-S3-Plan-Triage-2026-11-28.md, docs/review/Gemini-World-Canon-Triage-2026-11-28.md, docs/review/Opus-Season1-Sweep-2026-11-22.md, and the GM decisions in Season-1-Plan.md §0 and "S4 design decisions" and Campaign-Arc.md §5 (all nine tells are planted).

CONTEXT
- Blades in the Dark: a crew of supernatural "pest control" hunters runs a licensed firm out of an old bank turned curio shop, working Ministry contracts in an industrial-occult noir city with a mysterious Subway. Overt Supernatural / Scooby-Doo comedy; the monsters stay scary.
- The table: three friends with 20+ years of TTRPG experience, new only to Blades. Weekly, 2–3 hours. Their past campaigns ran 2–3 years, so the plan is about 80 sessions in three seasons. Preps exist for Sessions 0–3; from Session 4 the GM runs from this plan, the generators and the score catalog, with an AI Co-GM.
- You are reading GM-private material (who the Mimic is, Thorne, the Architect, Kress, Stalls, the Omen, what the Subway is). That is fine here; never suggest putting it in front of the players early.
- Hard rules every suggestion must keep: the Menace Rule (monsters stay scary; the joke belongs to a person; no jokes during an Anchor choice, a trauma, a death, the Mimic's emotional reveal, or inside the Subway on the first visit); the city has no subway system and nothing is dug deeper than one storey; the Subway has no address and can't be boarded before Arc IV; Decay stays at 3 or less in Season 1; the SRD wins for mechanics unless House-Rules.md says otherwise; the GM never rolls against the players. Content: anything goes except racism or mocking a culture or religion.
- The player characters don't exist yet (made in Session 0). Don't invent PCs; say where the plan leaves room for them.

EVALUATE
1. THE SPINE AND THE MYSTERY: is the central mystery (the Mimic / Thorne, the Architect, Kress, the Omen, the Subway) compelling over ~30 sessions? Is the reveal schedule paced so experienced players can suspect but not solve too early, and will the big reveals feel earned (fair-play clues) rather than arbitrary? Where would this table guess too soon, or never?
2. SETUPS AND PAYOFFS: list every plant that never pays off and every payoff that was never planted (across the preps, Foreshadowing, Secrets-and-Reveals-Schedule, the Plan and the Arc). Also threads opened and dropped.
3. ARC STRENGTH: rank the mid arcs, mini arcs and the ten episodes from strongest to weakest, with one line each on why. Which should be rewritten, merged or cut?
4. WHAT'S MISSING: arcs, recurring antagonists, faction arcs (the Ministry, Apex Aegis, the Twice-Born, the Subway Community, the rival firms Harrow & Sons, Castellan Retrieval, Meridian Group and the Hunter Underground), NPC arcs, a monster-of-the-week vs mythology balance (is there enough standalone fun between mythology sessions?), a midseason turn, a finale that lands.
5. PLAYER AGENCY: do the arcs end in real choices with costs, or does the plot happen to the crew? Where does the plan break if the table does something likely but unplanned (kills or exposes Thorne early, sides with Apex, refuses the Ministry, keeps an Anchor, never goes back to the Subway)? Is there a fallback for each?
6. TONE OVER THE LONG RUN: does the comedy-and-dread balance hold over 30+ sessions? Running gags that will wear out, and when to retire or escalate them; stretches with no dread or no fun; escalation of stakes.
7. NPC ARCS: do recurring NPCs change over the season? Are the planned deaths the right ones, at the right time, and will they hurt? Any NPC who is set up but has no arc?
8. SEASON SHAPE: Season 1's finale strength; the seeds for Seasons 2 and 3; whether the Express Ending Kit gives a satisfying ending at any point if the campaign must stop early.
9. ROOM FOR THE PLAYERS: where the plan should plug in PC hooks once the characters exist (Heirlooms and their degradation, vices, friends and rivals, the firm's reputation and hunting ground), and whether those slots exist in the pacing map.

DELIVERABLES (in this order)
1. Overall verdict and 1–10 scores for: Spine, Mystery fairness, Setups and payoffs, Arc strength, Player agency, Long-run tone, NPC arcs, Season shape, Flexibility.
2. The ranked arc table (mid arcs, mini arcs, episodes): rank · name · file:line · one-line why · keep / rewrite / merge / cut.
3. A findings list, one line each, ranked: `ST-<n> · BLOCKER/HIGH/MEDIUM/LOW · file:line · what is wrong (quote the line) · concrete fix`.
4. The setup-and-payoff ledger: orphaned plants (plant · where · suggested payoff and when) and unplanted payoffs (payoff · where · where to plant it, at least two sessions earlier).
5. "What's missing": at most five pitches (a new arc, episode or antagonist), each with: premise in two sentences, its three layers (cover story / the monster / the human truth), the choice with a cost it ends in, what it plants or pays off, and where it goes in the pacing map. Mark every new name NEW and check it against 03-NPCs/NPC-Index.md and NPC-Bench.md (prefer an existing bench NPC).
6. "Cut or merge": what to drop, and what it frees up.
7. "Break points": the five likeliest player moves the plan doesn't survive, each with a one-paragraph fallback.
8. "Do not change": what already works and should be left alone.

RULES
- Do not edit any file; only report. If you cannot open a file, say so instead of guessing.
- Quote the exact line for every finding, with file:line.
- Prefer fewer, high-impact changes over rewriting the plan; a strong plan that needs five fixes is a good result.
- Do not change what Sessions 0–3 establish unless a story problem can only be solved there, and say so explicitly.
- Do not invent canon except in the "What's missing" pitches, marked NEW.
````
