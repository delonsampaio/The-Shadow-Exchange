# Gemini Wiki Post-Session-0 Review — Triage (2026-11-30)

Prompt: `Gemini-Wiki-Post-S0-Review-Prompt-2026-11-30.md`. Gemini's answer was pasted by the GM. Every quote was checked against the files (all real). Scores: Organisation 8, The Crew 8, Phone 8, Spoiler safety 10, Consistency 8. No nav change (Start Here stays until Session 1).

| # | Finding | Decision | Applied |
|---|---|---|---|
| P-1 | Friends/Rivals 3-column table cramped at 390 px | ADOPT | Per-PC sections with Friend/Rival lines (The-Crew.md) |
| P-2 | Home still pushes the S0 checklist/agenda; new pages not linked | ADOPT | Hero buttons → The Crew, Session 0 recap; Our Map + Soundtrack in "Where to go next"; protocol, MAINTAINING and CLAUDE.md: Home switches at Session 1's recap |
| P-3 | Our Map promises red/brown pins the S0 map doesn't have | ADAPT | "The shop is the dot in Old City. New places get pinned…" (not Gemini's "X's") |
| P-4 | "same diner" reads as Harlan's; no cross-links | ADOPT | "same city diner"; links between The Crew and Known Contacts |
| P-5 | Trophy Wall types unclear; Doppelganger missing | ADAPT (GM chose option a) | +1d types listed; Doppelganger listed as a past job only, with no reason given for the missing +1d (Gemini's "nothing left to pin" was invented) |
| P-6 | Older pages say "a different city" | ADOPT | Official-Resources, Character-Creation-Guide name present-day Brackwater |
| P-7 | Phones section inside the dice rules | ADOPT | Moved to the end of Rules-and-Mechanics (above the Next-step footer) |
| P-8 | UK spellings in new text; stale Our Lair subtitle | ADOPT | US spelling; subtitle "as of Session 0"; tighter Brackwater line |
| P-9 | S0 has two titles (Soundtrack vs recap) | ADOPT | Soundtrack heading = recap title; protocol + wiki_soundtrack.py example updated; stale phrase added |

Checks after: `mkdocs build --strict` passes; spoiler sweep clean; `consistency_check.py` CLEAN. NOT PUSHED.
