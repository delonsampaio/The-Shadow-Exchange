# Gemini Wiki Review Prompt: the post-Session-0 restructure (2026-11-30)

Paste the block into Gemini (it reads the files locally). Claude reads the answer from the Antigravity transcript, saves it as `docs/review/Gemini-Wiki-Restructure-Raw-2026-11-30.txt`, and triages it per `Gemini-Triage-Protocol.md`: Gemini suggests, Claude decides. Earlier today: `Gemini-Wiki-Post-S0-Review-Prompt-2026-11-30.md` and its triage `Gemini-Wiki-Post-S0-Triage-2026-11-30.md`.

````
ROLE
You are a senior UX/content designer and an experienced tabletop-RPG GM. Review a public player wiki for a Blades in the Dark campaign right after it was restructured from "onboarding for new players" to "the campaign in progress". The changes are local and not yet published.

WHAT YOU'RE REVIEWING (all local; paths are relative to the folder The-Shadow-Exchange/, and the wiki is the sibling folder ../The-Shadow-Exchange-Players/)
- The site (MkDocs Material, public): ../The-Shadow-Exchange-Players/mkdocs.yml and every page in ../The-Shadow-Exchange-Players/docs/. Run `git -C ../The-Shadow-Exchange-Players diff HEAD` and `git -C ../The-Shadow-Exchange-Players status` to see exactly what this restructure changed.
- What changed (GM decision, 2026-11-30): the Start Here tab is gone; "Before Session 0" and "What happens at Session 0" were deleted; Quick Start, "Build a New Character" (Character-Creation-Guide.md, rewritten for a replacement or new player's character, with the send-the-GM template folded in) and "Playbook Sheets & Resources" moved under The Rules; every "Next step →" box and the 3-step onboarding bar were removed; Home switched to campaign-first (hero buttons Latest recap + Our Map, three "The story so far" cards, the "This is not D&D" table moved to Quick Start); The Crew page now has one section per PC with that PC's Friend and Rival under it, jump links at the top, then the firm. Tabs: Home · The Campaign · The World · The Rules.
- The rules for maintaining the wiki: 00-Canon/Wiki-Update-Protocol.md (§3, §4) and ../The-Shadow-Exchange-Players/MAINTAINING.md.
- Earlier decisions (do not re-raise a rejected or deferred item unless it is still broken; say so if you think a decision was wrong): docs/review/Gemini-Wiki-Post-S0-Triage-2026-11-30.md and docs/review/Gemini-Wiki-Full-Triage-2026-11-28.md.
- What must never be public: the "Never publish" line and the spoiler checklist in 00-Canon/Wiki-Update-Protocol.md. For what the secrets are, read 05-Sessions/Campaign-Arc.md and 00-Canon/_Dictionary.md (GM-only; use them only to spot leaks, never quote them in a way that matters).
- For accuracy, the GM-side truth of Session 0: 05-Sessions/Session-Logs/Session-00-Log.md, 01-Crew/Crew-Sheet.md, 01-Crew/PCs/ (three PC files).

CONTEXT
- Three players, experienced with D&D-style games, new to Blades in the Dark. Session 0 was played on 2026-11-30 (crew creation, lair tour, one practice roll; no score); Session 1 is next. Weekly 2–3 hour sessions, about 80 sessions over three seasons.
- Players read the wiki between sessions, mostly on phones (assume 390 px wide). The AI Co-GM (Claude) updates it after each real session (a recap, Home's three cards, The Crew, Known Contacts, the Anchor Ledger, the Soundtrack, the map); the GM says when to publish.
- Each player keeps their own character sheet at the table; the wiki does not track live sheet state (Stress, Harm, XP). Cursed Heirlooms are deliberately not on the wiki.
- Constraints: MkDocs Material, plain Markdown/HTML/CSS, no JavaScript framework, no paid services; every change must survive `mkdocs build --strict`.

EVALUATE
1. UI/UX: the new nav and Home on a phone. What does a player look for between sessions (last session, who's who, the rules mid-game), and is each one reachable in two taps? Is Home's order right (hero, pitch quote, the three cards, Tone, Where to go next)? Is anything now orphaned, duplicated, or pointing at a retired page? Is there dead CSS for the removed onboarding bar and Next-step boxes (docs/stylesheets/extra.css) worth deleting?
2. CONTENT: what is still needed now that onboarding is over, and what is missing? Page by page: keep, trim, merge, or cut (What Kind of Game, Official Resources / Playbook Sheets & Resources, Downtime Guide, the Glossary, House Rules, Rules and Mechanics vs the Quick Start). Does any page still talk as if Session 0 hasn't happened? Is "Build a New Character" right for a replacement character joining mid-campaign?
3. THE CREW PAGE: does one page with per-PC sections and jump links work, or would one page per PC be better for these players? Recommend one, and say what each player would look for on it.
4. SPOILERS AND ACCURACY in the changed pages only: anything players should not know yet, or anything that contradicts the GM files above. Quote the exact line.
5. MAINTENANCE: is the after-every-session routine (Wiki-Update-Protocol §3–§4, MAINTAINING.md) clear and small enough to do every week without the site drifting?

DELIVERABLES (in this order)
1. A one-paragraph verdict and 1–10 scores for: Navigation, Home page, Content fit after Session 0, The Crew page, Phone readability, Spoiler safety, Maintainability.
2. A findings list, one line each, ranked: `W-<n> · BLOCKER/HIGH/MEDIUM/LOW · file:line or page · what is wrong · concrete fix` (exact Markdown/YAML/CSS when you can).
3. A proposed nav tree (indented text), only if you would change it.
4. "Do not change": what already works.

RULES
- Do not edit any file; only report. If you cannot open a file, say so instead of guessing.
- Quote the exact line for every content or spoiler finding.
- Judge as a player on a phone between sessions. Prefer fewer, high-impact changes.
- Never put a GM secret in a proposed fix.
````
