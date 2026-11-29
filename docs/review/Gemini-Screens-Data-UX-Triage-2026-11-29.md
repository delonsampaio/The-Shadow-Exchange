# Gemini screens review (TV and GM Dashboard: data and UI/UX): triage, 2026-11-29

Prompt: `Gemini-Screens-Data-UX-Review-Prompt-2026-11-29.md`. Raw report: `Gemini-Screens-Data-UX-Raw-2026-11-29.txt` (verbatim; the ASCII wireframe is kept as a short outline). Every finding was checked against the code and the screenshots before anything changed (`Gemini-Triage-Protocol.md`). Tested on scratch copies, never the live `scene.js` / `feed.js`: `push.sh` against a scratch feed (new clock without a total refused; create and update in one call; update in a later call; update after `clock_del` refused; faction 9 refused), the TV rendered (recap, fortune, clocks, and a scene file that changes between polls for the title-card bug), the dashboard rendered mid-session at 1080p and full height with the new ops. Consistency check CLEAN.

**Scores (Gemini):** dashboard data 6.5 · dashboard layout 6.5 · dashboard style 8 · TV data 9.5 · TV legibility 8 · TV style 8.5.

| # | Verdict | What was done |
|---|---|---|
| Candidate 1 (firm rows) | Accepted | Faction Standing has rows 5–8: Hunter Underground, Harrow & Sons, Castellan Retrieval, Meridian Group (names as `02-Factions/Faction-Tracker.md`); the `firms` gag is gone; Boot §2b, Session 0 (3f and the contact step) and the Faction Tracker point to the rows. Old wording added to `stale-phrases.txt` |
| Candidates 2, 3 (Load, engagement, Entanglement; music loop, stop time) | Rejected, as Gemini said | They cost writes and drift; the Live Ledger keeps Load and position for a reset. The track is now visible anyway in the "On the TV" line (S-4), with no extra write |
| Candidate 4 (caps, perks) | Partly | Caps beside the crew numbers: Heat /9, Coin /8 (the vault, House-Rules), Rep /12, Favor /3; red when over. **Not done:** a crew-perks strip in the header (the `crewdef` gag already holds it) |
| Candidate 5 (downtime) | Partly | No per-PC activity counters. New clocks can be created mid-session (S-1) for healing, long-term projects and goal clocks |
| Candidate 6 (TV) | Agreed | No new TV fields; the crew strip stays |
| S-1 | Accepted (own version) | `clock` with a new `id` plus `name` and `total` creates a clock (optional `secret`, `fill`); `clock_del` removes one. `push.sh` now reads the clock ids from `INIT_CLOCKS` in the dashboard itself, plus clocks created earlier in the feed, so the two lists can't drift. Gemini's code would have read a stale clock list inside the poll (it is set up once), so the dashboard checks each batch against a live list instead |
| S-2 | Accepted | TV: the title card no longer stays dim after a caption-only scene clears (tested with a scene file that changes between polls); it hides under any card, so the title no longer ghosts through the recap card. The recap background was left as it is (the ghost came from the title card, now hidden) |
| S-3 | Accepted | Twice-Born Favor is a crew number (`crew` key `favor`, 0–3; House-Rules: max 3 held). Firm rows as candidate 1 |
| S-4 | Accepted | "On the TV" shows clock values, the crew strip's numbers and the track, so drift between TV and dashboard is visible |
| S-5 | Accepted | Clock names shortened (The Surge, Ministry Audit, Subdue; the notes moved to code comments, the SECRET badge already marks the Audit); a clock that has started reads bright, an empty one stays dim |
| S-6 | Partly | Snapshot and reset buttons moved to the header; NPC Intel scrolls after about four NPCs; the rules quick reference folds (open by default, remembered); clocks fit as many per row as there is room for (nine fit in one row). Result at 1080p: clocks, all eight factions and NPCs are on the first screen. **Not done:** Gemini's full re-layout (its fold arithmetic was a guess); Thorne Tells and the Anchor Ledger start just below the fold, or on screen with the rules box folded |
| S-7 | Accepted | TV clocks get a dark disc behind the slices; Subdue is amber `#f59e0b` on the dashboard, and the Co-GM uses the dashboard colour on the TV (Core) |
| S-8 | Accepted | Snapshot includes `purveyor` and the current beat; `crew` `hold` takes true/false (or "strong"/"weak") instead of being treated as a number; Tier and Hold flash when changed; `npc_add` / `anchor_add` with a name that exists update it (an NPC's status can now change from the feed) instead of adding a duplicate row |
| S-9 | Partly | Gag notes wrap (they used to clip); understood mechanics fold into "Understood (n/19)". **Not done:** splitting the gags into two panels (cosmetic) |
| S-10 | Partly | Card text is balanced (no one-word last lines). **Rejected:** the fortune card's colours (taste; it reads fine), the note card's font (the Mac has Bradley Hand, so it renders as handwriting, which is the point), the sign card (no prep uses it; Gemini's "Line 0 transit green" isn't canon) |
| S-11 | Accepted | Stress and Harm line up across the three player cards; the VICE label reads as a label |
| Wireframe | Not adopted | See S-6 |

**Live state:** `SAVE_VERSION` is now `S0-v18` (new crew key and faction rows). `feed.js` was already empty, so nothing to reset; the GM reloads the dashboard once.
