# Gemini Screens Review Prompt: data and UI/UX of the TV and the GM Dashboard (2026-11-29)

Paste the block into a **new** Gemini chat (it reads the files and screenshots locally). Claude triages the result per `Gemini-Triage-Protocol.md`: Gemini suggests, Claude decides. Save Gemini's answer as `docs/review/Gemini-Screens-Data-UX-Raw-<date>.txt`.

Why this review: the 2026-11-28 batch 6 review only checked that both screens work and don't leak (legibility, failures, the veil, saves). The last "what should they show" questions were asked on 2026-11-17 (dashboard) and 2026-11-18 (TV), before the Session 0–3 preps were finished. This pass asks what data is missing and whether the look still fits.

Screenshots (rendered 2026-11-29 from scratch copies; the live files were not touched): `docs/review/ui-screenshots/2026-11-29/`. The "busy" dashboard uses invented demo values (PC names, stress, clocks) to show it mid-session.

````
ROLE
You are a UX designer who builds second-screen displays for tabletop role-playing (a shared living-room TV and a private GM console), a veteran Blades in the Dark GM who has run long campaigns, and a front-end engineer for small single-file React/Tailwind apps. Be a skeptic: a good table display adds almost nothing and gets out of the way. Every field you add costs the AI Co-GM a write and the GM a glance.

WHAT YOU'RE REVIEWING (all local; paths are relative to the folder The-Shadow-Exchange/)
A. The TV (the Player Screen): 11-Visuals/Player-Screen.html, driven by 11-Visuals/player-screen/scene.js (the header comment lists every field) and player-screen/track-titles.js.
B. The GM Dashboard: 11-Visuals/GM-Dashboard.html, driven by 11-Visuals/dashboard-feed/push.sh (its header lists every op and id) and feed.js.
C. Screenshots in docs/review/ui-screenshots/2026-11-29/:
   - TV at 1600×900: tv-title, tv-scene-clocks (scene + caption + two public clocks + now-playing), tv-crew (the Heat/Coin/Rep strip), tv-contract, tv-recap, tv-fortune, tv-banner.
   - Dashboard at 1920 wide: dashboard-clean-1080p and dashboard-clean-full (Session 0 start), dashboard-busy-1080p and dashboard-busy-full (an invented mid-Session-1 state).
D. How the Co-GM drives both screens and what the table does (read; don't review in depth): 00-Canon/Session-Boot.md §2–§2c and §6, 00-Canon/CoGM-Core-Instructions.md (the Player Screen section and "TV policy for unscripted cards"), 00-Canon/House-Rules.md, 00-Canon/Blades-in-the-Dark-SRD.md, 00-Canon/Mechanics-Teaching-Ladder.md, 00-Canon/End-of-Session-Ritual.md, 05-Sessions/Live-Ledger.md, 00-Canon/Change-Propagation-Map.md, 05-Sessions/Season-1-Plan.md, and the preps 05-Sessions/Session-00-Prep.md to Session-03-Prep.md (what actually happens at the table, beat by beat).
E. Earlier reviews and what was decided (do not re-raise a rejected item unless something has changed; say so if you think a decision was wrong): docs/review/Gemini-Dashboard-UI-Triage-Log-2026-11-17.md, Gemini-Player-Screen-Triage-Log-2026-11-18.md, Gemini-Visuals-Tech-Triage-2026-11-28.md.

CONTEXT
- Blades in the Dark campaign, industrial-occult noir with overt Supernatural / Scooby-Doo comedy. Weekly, 2–3 hours, three players with 20+ years of TTRPG experience who are new only to Blades. About 80 sessions over three seasons; preps exist for Sessions 0–3, and from Session 4 the GM runs more from generators, so the screens must hold up in looser play.
- The room: a 75-inch 4K TV about 10 ft from the table shows the Player Screen (the Mac should run it at the scaled "looks like 1920×1080" setting; say if native 3840×2160 would be better; scene images are 2752×1536, five are 1376×768 and wait for a 2K redo before Session 4); the players mostly watch the GM, who reads aloud. The GM has a laptop (1920×1080) with the GM Dashboard next to a terminal running the AI Co-GM. The Co-GM updates the TV by rewriting scene.js and the dashboard by appending ops to feed.js through push.sh; it can't see either screen, so it asks the GM "Does the dashboard match?" at score boundaries.
- The GM never acts anything out and should never have to type or click on the dashboard mid-session; clicks are for corrections only.
- Hard rules: nothing GM-private ever reaches the TV (who the Mimic is, the Architect, Kress, that Stalls is Apex, what the Omen is, what the Subway is, hidden clocks, roll results). The TV shows only documents the characters can read, public clocks, a caption, the now-playing public title, banners and the optional crew strip.
- Constraints: both pages stay single static HTML files (no server, works from file://, React/Tailwind/Babel vendored locally in 11-Visuals/vendor/); the feed protocol (window.DASH_FEED, push.sh validation, seq numbers) and localStorage with SAVE_VERSION must keep working; a new dashboard field needs a matching push.sh op/id and an INIT_* constant.
- Already rejected for the TV (2026-11-18): Position/Effect tag, "where we are" objective line, roll outcomes, Devil's Bargain marker, turn cue, initiative, per-PC Stress/Harm, NPC list, permanent map. Position/Effect lives on a printed Table Card instead.

CANDIDATES CLAUDE NOTICED (challenge each one: BUILD / MAYBE / SKIP, with one sentence of reasoning)
Dashboard:
 1. Faction standing has four rows (Ministry, Apex Aegis, Twice-Born, Subway); the rival firms (Harrow, Castellan, Meridian, the Hunter Underground) are only a free-text line under "Running gags & table canon". Do they need real rows before Session 4?
 2. The Live Ledger records each PC's Load, the engagement roll's position and any held Entanglement during a score, but the dashboard shows none of them.
 3. The current music loop (the Co-GM keeps `currentLoop` in its head; "music back" re-fires it) and tonight's stop time (Boot asks for it at the start; there is a safe-stop warning) are not on the dashboard.
 4. Crew Coin is one number; the lair vault holds 8 Coin (House-Rules). Crew upgrades, abilities and cohorts are only a free-text gag line.
 5. Downtime: no place for each PC's downtime activities used, long-term project clocks, or healing clocks.
TV:
 6. Is anything missing for Session 2+ (the Subway visits, contract cards, the recap card) or for downtime, given the rejected list above? Is the crew strip worth keeping?

EVALUATE
1. DATA GAPS: walk through Sessions 0–3 beat by beat (the preps) plus a typical Session 4+ night (a score, downtime, a faction turn). At each moment, what would the GM look for on the dashboard and not find? What does the dashboard show that the GM never uses (dead weight)? Same for the TV, from the players' side.
2. GLANCEABILITY AND LAYOUT: the 3-second test from the GM's chair mid-scene, using the busy screenshots. What is above the 1080p fold, what should be, what can collapse. The free-text "Running gags & table canon" panel is long: does it belong elsewhere?
3. VISUAL STYLE: does each screen still suit industrial-occult noir with a comic streak? Typography, colour, contrast, consistency between the TV and the dashboard, anything generic or garish. The TV art is painted storybook noir (gouache and ink); do the overlays sit well on it?
4. TV CARDS AND OVERLAYS: the contract, recap, fortune cards and the banner from the couch at 10 ft; style differences between card types; the crew strip; the clocks; the now-playing label.
5. COST: for every addition, say how many writes per session it costs the Co-GM and whether it can drift from the truth if a write is missed.

DELIVERABLES (in this order)
1. Overall verdict and 1–10 scores for: Dashboard data coverage, Dashboard layout, Dashboard style, TV data coverage, TV legibility, TV style.
2. The six candidates above: BUILD / MAYBE / SKIP, one sentence each.
3. A findings list, one line each, ranked: `S-<n> · BLOCKER/HIGH/MEDIUM/LOW · file:line (or screenshot + panel) · what is wrong or missing (quote the line) · concrete fix (exact JSX/Tailwind/CSS, plus the push.sh op/id and INIT_* constant if it adds data)`.
4. "A better dashboard layout": an ASCII wireframe of the 1920×1080 view with the must-see items above the fold, in Tailwind grid terms. Only if it is clearly better than the current one; otherwise say "keep the layout".
5. "Do not add": what to leave off either screen, and why.
6. "Do not change": what already works.

RULES
- Do not edit any file; only report. If you cannot open a file or screenshot, say so instead of guessing.
- Quote the exact line for every code finding, with file:line.
- Prefer fewer, high-impact changes. Fewer than five additions in total is a good result; zero is allowed.
- Never put a GM secret on the TV, and never suggest a TV element that needs a write on every roll.
- Do not invent canon (names, factions, clocks); check names against 03-NPCs/NPC-Index.md and the clock list in push.sh.
- The demo values in the busy screenshots (PC names, numbers) are invented; don't review them as content.
````
