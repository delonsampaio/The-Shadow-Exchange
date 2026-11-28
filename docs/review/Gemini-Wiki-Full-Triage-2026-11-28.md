# Gemini wiki full review (batch 1): triage, 2026-11-28

Raw report: `Gemini-Wiki-Full-Raw-2026-11-28.txt`. Every finding was checked against the files before acting (`Gemini-Triage-Protocol.md`). Players' site strict build passes; consistency check CLEAN.

| # | Verdict | What was done |
|---|---|---|
| W-1 | Accepted | `MAINTAINING.md`: Markdown images use `assets/…`, raw HTML uses `../assets/…` |
| W-2 | Accepted | Protocol: one nav format: a *Session Recaps* section with the index first, recaps newest first, titles in double quotes |
| W-3 | Partly | `music-ashby-interior` cover now `outcome` (jars and clock are reveals). Rejected for the locker and fight covers: those tracks only play once the crew is in that scene, and the covers show what the read-aloud shows. `the-choice` was already `outcome` |
| W-4 | Accepted | Session 0 Agenda: two upgrades; the SRD reputation list (matches the prep) |
| W-5 | Accepted | Agenda's missing-a-night line now matches House Rules |
| W-6 | Accepted | Our Map template: tap for full size, pinch to zoom (district list skipped: the map labels them) |
| W-7 | Accepted | Phone CSS for track rows (small cover, full-width player); script adds `loading="lazy"`, and new sessions go on top |
| W-8 | Rejected | The only buttons are in the hero, which stays dark in both modes; no light-mode button exists |
| W-9 | Accepted | Protocol step 4: at the first recap, swap the hero buttons (Latest recap, Our Map), move the D&D table off Home, put Start Here last |
| W-10 | Accepted | Protocol: the Known Contacts text untangled from the Anchor Ledger step; "meets" = named or nicknamed and spoken with; unnamed glimpses never get an entry or a portrait |
| W-11 | Accepted | Rules page intro fixed (no repeat; dot placement → Character Creation Guide) |
| W-12 | Accepted | Our Lair: the van; Vance is the supervisor "on paper". Rules page: the Hunter's Kit table under Load |
| W-13 | Accepted | After Session 0: all crew mechanics go on `The-Crew.md`; Our Lair keeps only building canon |
| W-14 | Partly | Third hero button shortened to "Session 0 agenda" (no orphan "0"); the hero picture left as is (title readable) |
| W-15 | Accepted | Playbook names link to their free sheets; "early in the campaign"; Heirloom line asks all three parts |
| W-16 | Deferred | Next-step boxes stay while players onboard; removed from World and Rules pages at the first recap (protocol step 4) |
| W-17 | Accepted | Script: a placeholder box when a track has no cover; a repeats-only session exits cleanly |
| W-18 | Accepted | Recap template: banner line, "second person, present tense", clocks rule, Zoltar's card |
| W-19 | Accepted | Anchor Ledger rewritten in the crew's voice; Concerns above the ledger; newest first; owner named when known |
| W-20 | Deferred | Growth rule in the protocol: group Known Contacts at ~25 people |
| W-21 | Accepted | Glossary: anyone at the table can offer a Devil's Bargain |
| W-22 | Accepted | Agenda: the "invent together" list no longer re-asks Friend, Rival and Heirloom |
| W-23 | Accepted | Protocol: `git add` by name; `MAINTAINING.md` "After every session" synced |
| W-24 | Accepted | Spoiler word `hinge` → `hinge[- ]only`; the unused `consequence.jpg` removed from the site |
| §3 nav at Session 30 | Partly | Season grouping of recaps and a Soundtrack page per season added as growth rules; the rest follows from W-2, W-9 and W-13 |
