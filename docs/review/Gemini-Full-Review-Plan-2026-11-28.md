# Gemini full review with the new model: plan (2026-11-28)

The GM wants everything re-reviewed with Gemini's newer model. One prompt per batch, run in order. After each batch: Claude triages the report per `Gemini-Triage-Protocol.md` (verify every point against the files; Gemini suggests, Claude decides), applies the fixes, runs the consistency check, and only then starts the next batch, so later batches review fixed files. Save each raw report as `docs/review/Gemini-<Batch>-Raw-<date>.txt` and the triage as `Gemini-<Batch>-Triage-<date>.md`.

Order: the batches that touch Session 0 come first.

| # | Batch | What it covers | Prompt |
|---|---|---|---|
| 1 | **Players' wiki** | Every page of `../The-Shadow-Exchange-Players` (content, spoilers, UX/UI on desktop and phone, organisation), plus how it grows: `00-Canon/Wiki-Update-Protocol.md`, `Public-Wiki/`, the Soundtrack, Our Map, recap banner and Anchor card plans | `Gemini-Wiki-Full-Review-Prompt-2026-11-28.md` |
| 2 | **Runtime rules** | `00-Canon/` engine files: Session-Boot, House-Rules, CoGM-Core-Instructions, Comedy-Playbook, Session-Writing-Rules, End-of-Session-Ritual, Change-Propagation-Map, both Mechanics-Teaching-Ladders, GM-Rules-Reference, GM-Cheat-Sheet, Running-Your-First-Score; checked against the SRD | `Gemini-Runtime-Rules-Review-Prompt-2026-11-28.md` |
| 3 | **Sessions 0–1** | `05-Sessions/Session-00-Prep.md`, `Session-01-Prep.md`, `_Session-Template.md` (fresh after the two mocks) | `Gemini-S0-S1-Prep-Review-Prompt-2026-11-28.md` |
| 4 | **Sessions 2–3 and the long plan** | `Session-02-Prep.md`, `Session-03-Prep.md`, `Season-1-Plan.md`, `Campaign-Arc.md`, `Express-Ending-Kit.md`, `Evergreen-Episodes.md`, `Lethal-Path-Quick-Table.md` | `Gemini-S2-S3-Plan-Review-Prompt-2026-11-28.md` |
| 5 | **World canon and continuity** | `Campaign-Bible.md` + Appendix, `_Dictionary.md`, `01-Crew` to `09-Threads`, Heirloom patterns, Running-Gags register, Zoltar deck | `Gemini-World-Canon-Review-Prompt-2026-11-28.md` |
| 6 | **Visuals and table tech** | Every image a prep cues, checked against its text (the mocks found 15 mismatches this way), `11-Visuals/` prompts and guides, Player Screen, GM Dashboard, handouts (Player Reference, Table Card, Hunter Kit), `docs/tools/` | `Gemini-Visuals-Tech-Review-Prompt-2026-11-28.md` |
| 7 | **Generators and improv** | `10-Generators/` (Bestiary, Urban Legends, Improv Kit, names), `06-Scores/` | `Gemini-Generators-Scores-Review-Prompt-2026-11-28.md` |

Batches 1–3 matter before Session 0. Batches 4–7 can follow before Session 2.
