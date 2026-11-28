# Gemini Wiki Full Review Prompt (2026-11-28; batch 1 of the full review)

Paste the block into Gemini (it reads the files and screenshots locally). Claude triages the result per `Gemini-Triage-Protocol.md`: Gemini suggests, Claude decides. Save Gemini's answer as `docs/review/Gemini-Wiki-Full-Raw-<date>.txt`. Earlier, narrower wiki prompts: `Gemini-Wiki-Review-Prompt.md` (clarity) and `Gemini-Wiki-Organization-Review-Prompt.md`.

````
ROLE
You are a senior UX/content designer and an experienced tabletop-RPG GM. Review a public player wiki for a Blades in the Dark campaign: its content, spoiler safety, UI/UX on desktop and phone, how it is organised now, and how it will grow over about 80 sessions.

WHAT YOU'RE REVIEWING (all local; paths are relative to the folder The-Shadow-Exchange/, and the wiki is the sibling folder ../The-Shadow-Exchange-Players/)
- The site (MkDocs Material, built by GitHub Actions, public): ../The-Shadow-Exchange-Players/mkdocs.yml, every page in ../The-Shadow-Exchange-Players/docs/, its stylesheet docs/stylesheets/extra.css, and its MAINTAINING.md and CLAUDE.md.
- Screenshots of the site today, in docs/review/wiki-screenshots/: now-desktop-*.png (1440 px wide) and now-phone-*.png (390 px wide).
- Screenshots of planned pages built on a test copy (not live yet): future-*-soundtrack.png (a Soundtrack page after two sessions) and future-*-our-map.png (an Our Map page after Session 1).
- How the wiki is updated after each session: 00-Canon/Wiki-Update-Protocol.md (read all of it, especially "After Session 0", steps 1–4 and 3b–3f), Public-Wiki/_Session-Recap-Template.md (the recap template), 11-Visuals/Wiki-Soundtrack.md (public track titles and holds), docs/tools/wiki_soundtrack.py (adds a session's tracks), 11-Visuals/Living-Map.md (how the city map grows).
- Earlier wiki reviews and what was decided (do not re-raise a rejected or deferred item unless it is still broken; say so if you think a decision was wrong): docs/review/Gemini-Triage-Log-2026-11-16.md and docs/review/Gemini-Wiki-Organization-Triage-Log-2026-11-17.md.
- What must never be public: the "Never publish" line and the spoiler checklist in 00-Canon/Wiki-Update-Protocol.md. For what the secrets actually are, read 05-Sessions/Campaign-Arc.md and 00-Canon/_Dictionary.md (GM-only; never quote them in a way that matters, just use them to spot leaks).

CONTEXT
- Three players, all experienced with D&D-style games but new to Blades in the Dark. Weekly 2–3 hour sessions, about 80 sessions over three seasons. Session 0 has not been played yet.
- Players read the wiki between sessions, mostly on phones. The GM never edits it by hand; the AI Co-GM (Claude) updates it after each real session through the protocol above, and the GM says when to publish.
- Tone: industrial-occult noir with overt Supernatural / Scooby-Doo comedy, and a mysterious "Subway" whose nature is the campaign's central secret.
- Planned growth (decided): a recap page per session with one wiki-only banner image; Known Contacts grows with each NPC the crew meets (with portraits); an Anchor Ledger with a picture card per Anchor; a Soundtrack page (one section per session, track players with small covers); an Our Map page showing the newest pinned city map. Crew portraits were declined.
- Constraints: stay on MkDocs Material and plain Markdown/HTML/CSS; no server, no JavaScript framework, no paid services; every change must survive `mkdocs build --strict`.

EVALUATE
1. SPOILERS AND ACCURACY: anything on the site today that the players should not know yet, or that contradicts the GM files (rules, house rules, lair, contacts). Name the page and line.
2. ONBOARDING: can a new player go from the Home page to a finished character and "ready for Session 0" without confusion? Order, length, duplication, dead ends, missing steps.
3. ORGANISATION NOW: the nav tabs and their order, page names, what lives where, anything duplicated or misplaced, what a player looks for first.
4. ORGANISATION LATER: picture the site after Session 10, 30 and 80. Recaps in the nav (newest first, one entry each), a Known Contacts page with 40+ people, a long Anchor Ledger, a Soundtrack page with 80 sections, the Home page's three current-state cards. What breaks or gets unusable, and what structure fixes it (e.g. recaps grouped by season, contacts split by faction or district, Soundtrack per season, search, tags)? Say when each change should happen.
5. UI/UX ON DESKTOP AND PHONE: hierarchy, readability, contrast (dark and light mode), the hero, cards, tables on a phone, the planned Soundtrack and Our Map pages (is a small map readable? should it open full size?), audio players on a phone, image weight.
6. THE UPDATE PROCESS: gaps or contradictions in the protocol steps, the recap template, or the Soundtrack rules (titles, holds, ordering) that would cause a spoiler, a broken build, or inconsistent pages over time.
7. TONE AND VOICE: does the site feel like this campaign, and is the writing consistent from page to page?

DELIVERABLES (in this order)
1. Overall verdict and 1–10 scores for: Spoiler safety, Onboarding, Organisation now, Organisation later, Desktop UI, Phone UI, Update process, Tone.
2. A findings list, one line each, ranked: `W-<n> · BLOCKER/HIGH/MEDIUM/LOW · file:line or page · what is wrong · concrete fix` (exact Markdown/CSS/YAML when you can).
3. "The site at Session 30": a short proposed nav tree (indented text) and when to switch to it.
4. "5 quick wins" (each under 15 minutes).
5. "Do not change": what already works and should be left alone.

RULES
- Do not edit any file; only report. If you cannot open a file or screenshot, say so instead of guessing.
- Quote the exact line for every content or spoiler finding.
- Judge as a player on a phone between sessions, not as a designer at a desk. Prefer fewer, high-impact changes.
- Never put a GM secret in a proposed fix.
````
