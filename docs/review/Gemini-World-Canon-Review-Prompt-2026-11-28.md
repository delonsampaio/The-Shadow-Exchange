# Gemini World Canon and Continuity Review Prompt (2026-11-28; batch 5 of the full review)

Paste the block into Gemini (it reads the files locally). Claude triages the result per `Gemini-Triage-Protocol.md`: Gemini suggests, Claude decides. Save Gemini's answer as `docs/review/Gemini-World-Canon-Raw-<date>.txt`. Plan: `Gemini-Full-Review-Plan-2026-11-28.md`.

````
ROLE
You are a continuity editor for a long-running tabletop campaign (think: the script coordinator on a multi-season TV show) who also knows Blades in the Dark well. Review the campaign's world canon for contradictions, gaps and drift, so an AI Co-GM can rely on any single file without being misled by another.

WHAT YOU'RE REVIEWING (all local; paths are relative to the folder The-Shadow-Exchange/)
- The bible: 00-Canon/Campaign-Bible.md, 00-Canon/Campaign-Bible-Appendix.md, 00-Canon/_Dictionary.md (GM-only glossary), 00-Canon/Heirloom-Degradation-Patterns.md, 00-Canon/Running-Gags-and-Forms-Register.md, 00-Canon/Zoltar-Card-Deck.md, 00-Canon/Tone-and-Style.md, 00-Canon/File-Index.md.
- The world, all of it: 01-Crew/ (crew sheet, contacts, cohorts, downtime menu, Hunter's Kit, playbook hooks, PC template), 02-Factions/ (every faction file, Faction-Tracker, Faction-Turn-Procedure, Ministry-Org-Chart), 03-NPCs/ (NPC-Index, NPC-Bench, Season-1B-Cast-Cards, Wall-of-the-Missing-Roster, and every file in Active/, Twice-Born/ and GM-Private/), 04-Locations/ (Gazetteer, City-Districts, Venues-Bank, Curios-and-Chronicles, Sites-of-Interest/, The-Subway/), 07-Clocks/, 08-Loot-and-Anchors/, 09-Threads/.
- The plan these must agree with (reviewed in batch 4; treat as current): 05-Sessions/Campaign-Arc.md, 05-Sessions/Season-1-Plan.md, 05-Sessions/Campaign-Current-State.md, and the Session 0–3 preps (05-Sessions/Session-0N-Prep.md) as the record of what the table will actually meet first.
- The rules of canon: 00-Canon/House-Rules.md part D (Canon protections), CLAUDE.md "Non-negotiables", 00-Canon/Change-Propagation-Map.md (how a change is meant to reach every file), docs/tools/stale-phrases.txt (retired wording) and docs/tools/consistency_check.py (what is already checked automatically).
- Earlier reviews and what was decided (do not re-raise a rejected or deferred item unless it is still broken; say so if you think a decision was wrong): docs/review/Canon-Change-Log-2026-11-20.md, Gemini-Content-Bank-Triage-Log-2026-11-21.md, Gemini-Spoiler-Triage-Log-2026-11-17.md, Opus-Player-Facing-Spoiler-Check-2026-11-22.md, Opus-Season1-Sweep-2026-11-22.md, and the batch 1–4 triage logs (Gemini-Wiki-Full-Triage-2026-11-28.md, Gemini-Runtime-Rules-Triage-2026-11-28.md, Gemini-S0-S1-Prep-Triage-2026-11-28.md, Gemini-S2-S3-Plan-Triage-2026-11-28.md).

CONTEXT
- A Blades in the Dark campaign of about 80 weekly sessions over three seasons, run by a human GM with an AI Co-GM (Claude) that reads these files cold, often after a context reset. If two files disagree, the Co-GM may pick the wrong one at the table. The players' public wiki is built from the files, so a GM secret in the wrong file can leak.
- Recent GM decisions to respect (2026-11-28): Thorne tells 7–9 are always planted, and before S12 a caught Thorne sows doubt instead of accelerating; the Express Ending fallback follows the Anchor Ledger; the lair's old bank vault holds 8 Coin; climax anchor PCs rotate A/B/C across the six Season 1 climaxes. Stings were dropped. The Subway is magical, has no fixed address, and cannot be boarded before Arc IV; the city has no subway system and nothing is dug deeper than one storey; Decay stays at 3 or below in Season 1.
- Tone: industrial-occult noir with overt Supernatural / Scooby-Doo comedy. Every monster has a human cost (the Three-Layer rule; the Anchor Ledger names the victim).

EVALUATE
1. CONTRADICTIONS: the same fact stated differently in two places (names and spellings, ages, dates and years, who knows what, NPC status alive/dead/protected, faction standings and tiers, clock sizes and starting values, prices and Coin amounts, which session something happens in). Quote both lines.
2. TIMELINE: the in-world history (when the Subway appeared, Merton's 1823 summoning and 1852 photo, Mabel 1986/1991/1994, the firm's two years in the shop, the Wall of the Missing, the Architect, Kress) and the campaign timeline (what happens in which session) — any order that can't be true, or two files placing the same event differently?
3. NPC CANON: NPC-Index vs the NPC files vs the preps — statuses (PROTECTED / HINGE / CAN DIE), "met" flags, voices and looks, reserved names, bench NPCs that collide with established ones, NPCs referenced but never written, files that exist but are in no index.
4. FACTIONS AND CLOCKS: do Faction-Tracker, the faction files, Faction-Clocks, Active-Clocks, Clocks-Calendar and the Campaign Arc agree on starting values, tiers, clock sizes and what fills or empties them? Does the Faction Turn procedure produce the arc the plan expects?
5. ANCHORS, HEIRLOOMS AND LOOT: the Anchor Ledger, Anchor-and-Heirloom-Catalog, Inventory, Heirloom-Degradation-Patterns and the Bestiary/NPC Anchor lines — consistent rules (the Anchor Cover Rule), consistent items, and every Anchor the preps hand out accounted for?
6. THE SUBWAY: Overview, Stations, Living-Subway and Mysteries vs the preps and the Canon protections — anything that answers a mystery the campaign keeps open, or contradicts the "no address / no boarding / no digging" rules?
7. SPOILER PLACEMENT: GM-private facts sitting in files that feed the players' site or the TV (the crew sheet, contacts, Our Lair source, player-facing handouts) rather than in GM-Private or GM-only blocks.
8. STALE WORDING AND INDEXES: retired rules still stated (stings, Heat replacing Wanted, "optional" tells, the 4-Coin cap…), File-Index or _Dictionary entries pointing at missing files or missing terms, and anything the consistency check could catch automatically but doesn't (propose the check).

DELIVERABLES (in this order)
1. Overall verdict and 1–10 scores for: Internal consistency, Timeline, NPC canon, Factions and clocks, Anchors and loot, Subway canon, Spoiler placement, Index health.
2. A findings list, one line each, ranked: `C-<n> · BLOCKER/HIGH/MEDIUM/LOW · file:line (and the other file:line it contradicts) · what is wrong (quote both lines) · concrete fix (which file is right, and the exact replacement text)`.
3. "Canon facts the Co-GM is most likely to get wrong": the 10 facts most often stated inconsistently, each with the one file that should be the source of truth.
4. "New automatic checks": up to 5 checks to add to docs/tools/consistency_check.py (what to search, which files, what counts as a failure).
5. "Do not change": what already works and should be left alone.

RULES
- Do not edit any file; only report. If you cannot open a file, say so instead of guessing.
- Quote the exact line for every finding, with file:line, and for a contradiction quote both sides.
- Prefer fixing the file that is not the source of truth; say which file is the source of truth for each fact.
- Judge as the Co-GM reading one file cold mid-session. Prefer fewer, high-impact changes; do not propose new lore unless a gap would stall play.
- Never put a GM secret into a player-facing file in a proposed fix.
````
