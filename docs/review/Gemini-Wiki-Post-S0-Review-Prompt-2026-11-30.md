# Gemini Wiki Review Prompt: after Session 0 (2026-11-30)

Paste the block into Gemini (it reads the files locally). Claude triages the result per `Gemini-Triage-Protocol.md`: Gemini suggests, Claude decides. Save Gemini's answer as `docs/review/Gemini-Wiki-Post-S0-Raw-2026-11-30.txt` (or Claude reads it from the Antigravity transcript). Earlier wiki reviews: `Gemini-Wiki-Full-Review-Prompt-2026-11-28.md` and its triage `Gemini-Wiki-Full-Triage-2026-11-28.md`.

````
ROLE
You are a senior UX/content designer and an experienced tabletop-RPG GM. Review how a public player wiki for a Blades in the Dark campaign is organised now that Session 0 has been played and its first post-session update has been made (not yet published).

WHAT YOU'RE REVIEWING (all local; paths are relative to the folder The-Shadow-Exchange/, and the wiki is the sibling folder ../The-Shadow-Exchange-Players/)
- The site (MkDocs Material, public): ../The-Shadow-Exchange-Players/mkdocs.yml and every page in ../The-Shadow-Exchange-Players/docs/. Run `git -C ../The-Shadow-Exchange-Players diff` and `git -C ../The-Shadow-Exchange-Players status` to see exactly what the Session 0 update changed.
- New after Session 0: docs/Session-00-Recap.md (and its line in docs/Session-Recaps.md), docs/The-Crew.md, docs/Our-Map.md, docs/Soundtrack.md (with docs/assets/music/ and docs/assets/map-city.jpg). Changed: docs/Our-Lair.md, docs/What-Kind-of-Game.md, docs/Glossary.md, docs/Rules-and-Mechanics.md, mkdocs.yml (nav).
- The rules for updating the wiki: 00-Canon/Wiki-Update-Protocol.md (especially "After Session 0", steps 3–4 and 3c–3d).
- The last full review and what was decided (do not re-raise a rejected or deferred item unless it is still broken; say so if you think a decision was wrong): docs/review/Gemini-Wiki-Full-Triage-2026-11-28.md.
- What must never be public: the "Never publish" line and the spoiler checklist in 00-Canon/Wiki-Update-Protocol.md. For what the secrets are, read 05-Sessions/Campaign-Arc.md and 00-Canon/_Dictionary.md (GM-only; use them only to spot leaks, never quote them in a way that matters).
- For accuracy, the GM-side truth of what happened at Session 0: 01-Crew/Crew-Sheet.md, 01-Crew/PCs/ (three PC files), 04-Locations/Curios-and-Chronicles.md ("Table canon from Session 0").

CONTEXT
- Three players, experienced with D&D-style games, new to Blades in the Dark. Weekly 2–3 hour sessions, about 80 sessions over three seasons. Session 0 was played on 2026-11-30 (crew creation, lair tour, one practice roll; no score). Session 1 is next.
- Players read the wiki between sessions, mostly on phones. The AI Co-GM (Claude) updates it after each real session; the GM says when to publish.
- By the protocol, after Session 0: The Crew page is new, Our Lair gets the table's building canon, the Home page stays the onboarding version until Session 1 for now, and (GM decision 2026-11-30) every session gets a recap page, Session 0 included. Friends and Rivals (backstory characters, not yet met on screen) were put on The Crew page on purpose, not on Known Contacts.
- Constraints: MkDocs Material, plain Markdown/HTML/CSS, no JavaScript framework, no paid services; every change must survive `mkdocs build --strict`.

EVALUATE
1. ORGANISATION: the nav order and page names after the update (Start Here · The Rules · The World: Our Lair, The Crew, Our Map, Known Contacts, What Kind of Game · The Campaign: Session Recaps, The Anchor Ledger, Soundtrack). Is each new page in the right place? Is anything now duplicated between The Crew, Our Lair, Known Contacts and the Glossary? What does a player look for first after Session 0, and can they find it in two taps on a phone?
2. THE CREW PAGE: structure and length on a phone (the Friends and Rivals table has three columns: does it work at 390 px, or should it be per-PC sections?), and whether anything on it belongs elsewhere.
3. START HERE NOW THAT SESSION 0 IS DONE: pages like "Before Session 0" and "What happens at Session 0" are now past. Should they move, be retitled, or stay until Session 1's Home-page switch? Recommend one option.
4. SPOILERS AND ACCURACY in the changed and new pages only: anything players should not know yet, or anything that contradicts the GM files listed above. Quote the exact line.
5. CONSISTENCY: the city name (Brackwater) and the present-day setting across all pages; tone and voice of the new pages against the old ones.

DELIVERABLES (in this order)
1. A one-paragraph verdict and 1–10 scores for: Organisation, The Crew page, Phone readability, Spoiler safety, Consistency.
2. A findings list, one line each, ranked: `P-<n> · BLOCKER/HIGH/MEDIUM/LOW · file:line or page · what is wrong · concrete fix` (exact Markdown/YAML when you can).
3. A proposed nav tree for the site as it should look right now (indented text), only if you would change it.
4. "Do not change": what already works.

RULES
- Do not edit any file; only report. If you cannot open a file, say so instead of guessing.
- Quote the exact line for every content or spoiler finding.
- Judge as a player on a phone between sessions. Prefer fewer, high-impact changes.
- Never put a GM secret in a proposed fix.
````
