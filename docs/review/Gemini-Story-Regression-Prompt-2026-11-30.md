# Gemini Story Regression Check Prompt (2026-11-30)

Checks the uncommitted story-editor rewrite (`Gemini-Story-Editor-Triage-2026-11-30.md`) for stale references, contradictions, double booking and canon breaks. Given to the GM inline in chat; the block below is the record. Claude reads the result from the Antigravity transcript and saves it as `Gemini-Story-Regression-Raw-2026-11-30.txt`.

The prompt asks Gemini to run `git diff HEAD`, read the triage log, and check: (1) stale references to the old plan, (2) contradictions between the edited plan files, (3) double booking and the one-reveal rule, (4) the new episodes and break points against the canon rules and NPC gates, (5) GM-private information reaching anything players see, (6) the consistency check. Deliverables: a verdict, `R-<n>` findings with file:line and exact fixes, and a "checked and fine" list. Report only; no new content.
