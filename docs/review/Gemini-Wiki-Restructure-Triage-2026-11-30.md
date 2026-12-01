# Gemini Wiki Restructure Review — Triage (2026-11-30)

Prompt: `Gemini-Wiki-Restructure-Prompt-2026-11-30.md`. Raw: `Gemini-Wiki-Restructure-Raw-2026-11-30.txt` (from the Antigravity transcript). Every quote was checked against the files (all real). Scores: Navigation 8, Home 7, Content fit 7, The Crew 8, Phone 8, Spoiler safety 10, Maintainability 8. Gemini agreed with the restructure and recommended keeping **one** Crew page with per-PC sections (not one page per PC).

| # | Finding | Decision | Applied |
|---|---|---|---|
| W-1 | Static pitch quote above the weekly cards; who's-who and rules more than 2 taps away; Tone repeats the hero; duplicate cards | ADOPT | The story so far moved directly under the hero; hero buttons Latest recap · The Crew · Quick Start; pitch quote below the cards, ending with the What Kind of Game link; Tone cut; Where to go next gains Known Contacts and Downtime Guide, loses the Quick Start, The Crew and Official Resources duplicates |
| W-2 | Build a New Character still assumes pre-Session-1 creation; nested bold breaks "Brackwater" | ADOPT (adapted) | Heading renamed; "someone joining" intro (starts like any new character: playbook dots plus four, one ability; joins the firm as it is now); Friend/Rival and question lines reworded. Gemini's "7 action dots" phrasing not used |
| W-3 | Double Bookkeeping omits the Sway roll | ADOPT | Sway roll and "minor Biological, Relic or Anchor item" added; still no Audit wording (protocol: the clock is GM-private) |
| W-4 | What Kind of Game still coaches character creation | ADAPT | Four pre-S0 lines reworded; the cover-up and selling sections kept (tone guidance, not a copy of Our Lair) |
| W-5 | Merge Official Resources into Build a New Character and delete it | ADOPT (GM clarified 2026-11-30: keep the content, not the page) | Sheet links, phone tip and the what-to-ignore list → Build a New Character; official-rules links and the buy-the-book credit → end of Rules and Mechanics; Core Play Sheets → Quick Start; each PC's sheet already on The Crew; page and nav entry removed |
| W-6 | The Crew lacks Vices, playbook links, the hunting-ground payoff | ADOPT | Playbook names link to the PDFs; one Vice line per PC (from the PC files); Old City Extraction: +1d to gather info and a free downtime activity (Crew-Sheet) |
| W-7 | Protocol step 7 says don't touch index.md; no Pause gate; Active Crew Concerns duplicates Home | ADOPT | Step 7 = Refresh Home (button + card) and the Our Map date; the gate waits for a finished session; Active Crew Concerns removed from the Anchor Ledger and the protocol; MAINTAINING's after-session list updated |
| W-8 | "Cards are long gone" vs Zoltar's S0 card; "as of Session 0" and S1-bound lines | ADOPT (own wording) | Zoltar "should have no cards left… gave you one anyway"; "as of Session 0" dropped from Our Lair and The Crew; Downtime Guide and Rules lines generalised |
| W-9 | Quick Start lacks Push/Assist costs and Load; "weak hold" and Wanted undefined | ADOPT | Push 2 Stress, Assist 1 Stress, Load 3/5/6 on the Quick Start; Glossary defines Hold (12 Rep → strong; next 12 Rep + new Tier × 8 Coin → Tier, per Season-1-Plan) and Wanted at Heat 9 |
| W-10 | Dead CSS (next-step, onboarding bar, task-list checkboxes) | ADOPT | Removed; no page uses task lists any more |
| W-11 | Manual image resizing; "Session 00 Recap" label | ADAPT | Label → "Session 0 Recap" (and the format comment); resizer script REJECTED (one `sips` line per image, already in the protocol) |

Checks after: `mkdocs build --strict` passes; spoiler sweep clean (only innocent substrings); `consistency_check.py` CLEAN. NOT PUSHED.
