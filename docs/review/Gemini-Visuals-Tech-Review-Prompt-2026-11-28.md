# Gemini Visuals and Table-Tech Review Prompt (2026-11-28; batch 6 of the full review)

Paste the block into a **new** Gemini chat (it reads the files and images locally). Claude triages the result per `Gemini-Triage-Protocol.md`: Gemini suggests, Claude decides. Save Gemini's answer as `docs/review/Gemini-Visuals-Tech-Raw-<date>.txt`. Plan: `Gemini-Full-Review-Plan-2026-11-28.md`.

````
ROLE
You are an art director for a painted dark-fantasy comic, a front-end engineer who builds live-show tools (TV overlays, operator dashboards), and a code reviewer for small Python and shell scripts. Review the visual assets and the table technology of a tabletop campaign that is run live with a TV for the players and a dashboard for the GM.

WHAT YOU'RE REVIEWING (all local; paths are relative to the folder The-Shadow-Exchange/)
A. The images: every file in 11-Visuals/_Saved-Images/ (82 PNGs, plus _anchors/ reference images), the album covers in 11-Visuals/_Album-Covers/, and how they are meant to look: 11-Visuals/Image-Style-Guide.md, Image-Style-Migration.md, Living-Map.md (the city maps and their pins). The images cued in Sessions 0–3 were already compared with their read-aloud text in batches 3–4; here judge the WHOLE set: style consistency, stray or garbled text, borders and watermarks, faces that should match across images (the same NPC in a scene image, a wiki-* portrait and an _anchors/ image), spoilers, and the wiki-* portraits against the wiki rule (00-Canon/Wiki-Update-Protocol.md §3b: never reuse a TV image; no scene clues, no GM-secret props).
B. The asset lists and prompts: 11-Visuals/ASSET-TODO.md, Pre-Campaign-Image-Prompts.md, Session-01-Redo-Prompts.md, Session-Image-Log.md, Music-Prompts.md, Album-Cover-Prompts.md, Wiki-Soundtrack.md, and 11-Visuals/_Saved-Music/ (the track files). Do the lists match what exists on disk (files listed but missing, files present but listed nowhere, ✅/❌ marks that are wrong)? Which assets will Session 4 need that don't exist yet?
C. The table tech: 11-Visuals/Player-Screen.html (the TV) with 11-Visuals/player-screen/scene.js, 11-Visuals/GM-Dashboard.html with 11-Visuals/dashboard-feed/push.sh and feed.js, and 11-Visuals/fade-switch.sh (music). Screenshots: docs/review/table-tech-screenshots/ (tv-title, tv-scene-clocks, tv-contract, tv-fortune, tv-recap at 1600×900, rendered by docs/tools/render_player_screen.sh; dashboard-1080p and dashboard-full). How the Co-GM drives them: 00-Canon/Session-Boot.md §2–§2c and 00-Canon/CoGM-Core-Instructions.md (Player Screen section).
D. The printed handouts: 11-Visuals/handouts/ (Player-Reference, Table-Card, Hunter-Kit: HTML and PDF), built from 00-Canon/Player-Reference.md and 01-Crew/Hunter-Kit.md by docs/tools/make_handout_pdfs.py. Check them against the current rules (00-Canon/House-Rules.md, the SRD at 00-Canon/Blades-in-the-Dark-SRD.md) and for print layout.
E. The tools: docs/tools/gemini_image.py, gemini_music.py, map_pins.py, wiki_soundtrack.py, make_handout_pdfs.py, render_player_screen.sh, consistency_check.py.
- Earlier reviews and what was decided (do not re-raise a rejected or deferred item unless it is still broken; say so if you think a decision was wrong): docs/review/Gemini-UI-Triage-Log-2026-11-16.md, Gemini-UI-Second-Pass-Triage-Log-2026-11-17.md, Gemini-Dashboard-UI-Triage-Log-2026-11-17.md, Gemini-Player-Screen-Triage-Log-2026-11-18.md, and the batch 1–5 triage logs (Gemini-*-Triage-2026-11-28.md).

CONTEXT
- A Blades in the Dark campaign, weekly, three players. The players sit around a 75-inch TV that shows the Player Screen (scene art, a caption, public clocks, document cards, comic banners); they mostly watch the GM, who reads aloud. The GM has a laptop with the GM Dashboard (private: secrets, clocks, PC vitals) and a terminal with the AI Co-GM, which updates the TV by rewriting scene.js and the dashboard by appending to feed.js through push.sh, and plays music through fade-switch.sh (QuickTime on a Mac).
- Art style (2026-11-23): painted storybook noir, gouache and ink, thick outlines, amber and blue light; no readable text except exact words given; no borders or watermarks. Images are made with the Gemini API (gemini_image.py) by the Co-GM; the API key lives outside the repos and must never be printed, logged or committed.
- Recent decisions to respect: stings and sound effects were dropped; a track loops unless its cue says `once`; banners are cleared in the next write, never the same turn; the dashboard's op ids are numbers and short keys (documented in push.sh).
- Constraints: Player-Screen.html and GM-Dashboard.html stay single static HTML files (no server); scripts stay small and dependency-light.

EVALUATE
1. IMAGE SET: style drift (any image that still looks photographic or off-style), garbled or unwanted text, borders, watermarks, faces that don't match between versions of the same NPC, anything a player could read as a spoiler, wiki portraits that break the wiki rule.
2. ASSET BOOKKEEPING: lists vs files on disk; stale prompts (for retired files, or describing an old look); what Session 4 still needs (images, maps — `map-city-s04`, `map-region-s04` — and music).
3. TV (PLAYER SCREEN): legibility from 3–4 m on a 75-inch TV (caption, clocks, cards, the crew strip, the now-playing label), card overflow, what happens with a missing image, a broken scene.js, a slow image load, a repeated banner; anything that could show a secret.
4. GM DASHBOARD: glanceability mid-session, the privacy veil, how a feed op that fails is surfaced, localStorage and SAVE_VERSION behaviour, what the GM sees when the feed stalls.
5. MUSIC SCRIPT: fade-switch.sh behaviour (missing file, `once`, overlapping calls, QuickTime not running, volume restore).
6. HANDOUTS: rules accuracy against House-Rules.md and the SRD after this week's fixes (engagement roll, healing, entanglements, the bonus-dice limit), print fit, anything a new player would misread.
7. TOOLS: bugs, unhandled errors, edge cases, and safety (the API key never printed or written; files never overwritten without intent; mock state in scene.js and feed.js never touched by a tool).

DELIVERABLES (in this order)
1. Overall verdict and 1–10 scores for: Image consistency, Asset bookkeeping, TV, Dashboard, Music script, Handouts, Tools.
2. A findings list, one line each, ranked: `V-<n> · BLOCKER/HIGH/MEDIUM/LOW · file:line (or image file) · what is wrong (quote the line, or describe exactly what is in the image) · concrete fix (exact replacement text, code, or a one-line image prompt)`.
3. "Images to remake": a short table (file · problem · one-line fix prompt), most visible first.
4. "Session 4 asset gaps": what to make, with the prompt file it should come from.
5. "Before Session 0, test these": a 10-item tech checklist for the GM's living room (TV, laptop, music, dashboard).
6. "Do not change": what already works and should be left alone.

RULES
- Do not edit any file; only report. If you cannot open a file or image, say so instead of guessing.
- Quote the exact line for every text or code finding, with file:line.
- Judge the TV from the couch, the dashboard from the GM's chair mid-scene, and the tools as code that runs unattended.
- Prefer fewer, high-impact changes; keep Player-Screen.html and GM-Dashboard.html single-file and static.
- Never put a GM secret into a TV, wiki or handout fix.
````
