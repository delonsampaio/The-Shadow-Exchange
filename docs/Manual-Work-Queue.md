# Manual Work Queue (things that need the GM's hands)

Updated 2026-11-28. Anything I recommend that only you can do (generate an image or audio, print, test hardware, run Gemini, push) goes here, in the order it is needed. Tick items off here; the detailed asset list is `11-Visuals/ASSET-TODO.md`.

**Map images:** none are needed before Session 0 or Session 1 — `map-city-s00` and `map-city-s01` exist and are cued. No new map images are being generated now (GM decision 2026-11-20); the map roadmap in `11-Visuals/Living-Map.md` is a planning list only.

## Before Session 0 (required)
- [ ] **Image style change (photoreal to cartoon): run Phase 1 (the style test) in `11-Visuals/Image-Style-Migration.md`, then tell the Co-GM the style letter.** The Co-GM then rewrites all prompts, and we regenerate the images one at a time.
- [ ] Print the Table Card (`11-Visuals/handouts/Table-Card.pdf`) ×4 (one per player + a spare), plus `11-Visuals/handouts/Player-Reference.pdf` ×3 (3 pages; all three PDFs rebuilt 2026-11-28 with rules-wording fixes, so print these, not older copies) and `11-Visuals/handouts/Hunter-Kit.pdf` ×3 (1 page; made 2026-11-23 with `docs/tools/make_handout_pdfs.py`; reprint: the Kit gained a free *Instant camera* line, and the Session 1 collar / thimble lines changed), and keep `GM-Cheat-Sheet.md` at your elbow.
- [ ] Share the free playbook PDFs from the players' site (*Official Resources*); confirm the three players have read Quick Start and sent their 8 things.
- [x] Open `GM-Dashboard.html` (F11) and `Player-Screen.html` on the TV (F11 on Windows; Cmd-Ctrl-F on a Mac). The Player Screen should show the title card. *(The dashboard's libraries are now vendored locally in `11-Visuals/vendor/`, so it works offline. Open it once to confirm.)* *(done in the mocks, 2026-11-22/23)*
- [x] Test `fade-switch.sh` once (QuickTime Player must be allowed to be controlled; macOS may prompt). *(done in the mocks, 2026-11-22/23)*
- [x] After the mock: reset `player-screen/scene.js` to the title card and `dashboard-feed/feed.js` to its header, and stop the music (the end-of-mock reset). *(done after mock 0 and mock 1)*
- [x] *(done 2026-11-24: both fine)* **Listen to the two vocal tracks** before they go on the public Soundtrack page: `music-vocal-scanner-station` (Session 0) and `music-vocal-fairground` (Session 1). Their words were generated, so check they give nothing away, then tell the Co-GM to clear them (`11-Visuals/Wiki-Soundtrack.md`, "Track hold"). (`music-vocal-bookshop-radio` is a spare that no session cues; listen to it only if it ever gets played.)
- [x] *(done 2026-11-29: all seven steps passed; "stop the music" now fades)* **Living-room tech check (batch 6 review, 2026-11-28).** The music script and the dashboard changed, so run these once:
  1. Laptop to TV as an **extended** display (not mirrored); turn off display sleep for the night (or run `caffeinate -d` in a spare terminal).
  2. `Player-Screen.html` on the TV, full screen (Cmd-Ctrl-F); from the couch, check that no edge is cut off.
  3. Ask the Co-GM for one test scene (image + caption + card + banner), then the reset to the title card.
  4. Set the Mac's sound output to the TV or speakers you'll use. Ask the Co-GM to play `music-bookshop-loop`, then `music-s00-zoltar-opens once` straight after: the fade is now QuickTime's own volume (it never touches the Mac's volume), so set the room level on the TV/speakers. Allow the macOS prompt if it appears.
  5. Read two lines aloud over `music-vocal-scanner-station` at table volume: can everyone hear you?
  6. **Reload `GM-Dashboard.html`** (now `S0-v17`; it starts clean). Press `P`: secret clocks and their log lines blur.
  7. Click *Copy end-of-session snapshot* once (macOS may ask about the clipboard).

- [ ] **Reload `GM-Dashboard.html` once** (Cmd-R): it is now `S0-v18` (2026-11-29: Twice-Born Favor, the four firm rows, new clocks from the feed). It should start clean.

- [x] *(done 2026-11-29)* **Remote players' link** tested end to end from a phone over the internet (picture, clock, music switch). At the table: the Co-GM asks "Is anyone joining remotely tonight?" and gives you the link (Boot §1 step 6).

## Optional before Session 0 (nice to have)
- [ ] A fairground street image for the Session 1 approach (prompt drafted in the chat; optional — the map and the theater image already cover it).
- [ ] `location-merton-locker.png` (optional; Session 1 beat 5, the emotional centre; prompt in `Pre-Campaign-Image-Prompts.md` → *Merton's Locker*; until then the TV shows the caption "Locker 7").
- [ ] `item-hunters-journal.png` close-up (optional; the corkboard image covers it).
- [x] *(done 2026-11-22)* `location-curios-interior.png` (optional; the shop floor: ATM gag, S1 Beat 1 and Downtime, every recap; prompt in `Pre-Campaign-Image-Prompts.md` → *The Shop Floor*; until then a caption).
- [x] *(done 2026-11-22)* `location-annex.png` (optional; the upstairs room for Session 0 beat 3f and every downtime scene; prompt in `11-Visuals/Pre-Campaign-Image-Prompts.md` → *The Annex*; until then the TV shows the title card with the caption "The Annex").
- [x] *(closed 2026-11-22)* Zoltar voice and spoken fortunes: **dropped** (the cards are enough). Foley stings were dropped too (2026-11-24).

## Before Session 1
- [ ] Nothing required: all images and music exist.
- [x] *(dropped 2026-11-24: no stings are made)* ~~Optional stings:~~ `music-sting-bernard-scream`, `music-sting-lever-trapdoor`, `music-sting-fortune-card`, `music-sting-shop-bell`, `music-sting-zoltar-whirr`. *(The Zoltar spoken fortunes are dropped.)*
- [ ] After Session 1: generate the wiki portraits for the NPCs the crew met (Thorne, Bernard, Gerald, and Merton once the collar's fate is known), then publish with the recap.

## Before Session 2
- [ ] Nothing required: images (incl. `map-city-s02`, Aldric, the Broker) and music exist.
- [x] *(done; stings dropped 2026-11-24)* `map-subway-schematic.png`.

## Before Session 3
- [x] *(done 2026-11-24; the sting was dropped)* **Required music:** `music-ashby-approach.mp3`, `music-ashby-interior.mp3` (prompts in `Music-Prompts.md`). *These are the only required assets still missing for Sessions 0–3.*
- [ ] Images are done (`map-city-s03`, exterior, Mabel ×2, Agnes, jars; optional interior, needle, Stalls).

## Gemini second looks (run when you are ready; Claude triages the results)
- [x] **Bestiary** — `docs/review/Gemini-Bestiary-Ideas-Prompt.md` (run; raw result saved as `docs/review/Gemini-Bestiary-Raw-2026-11-20.txt`).
- [x] **Bestiary source check** (done 2026-11-20: all 40 links live; folklore details marked as adaptations) — `docs/review/Gemini-Bestiary-Source-Check-Prompt.md` (Gemini verified the 40 sources and the living-faith cautions).
- [x] **World atlas and venues** — `docs/review/Gemini-World-Atlas-Ideas-Prompt.md` (run 2026-11-20; built into `04-Locations/Venues-Bank.md` and `Gazetteer.md`).
- [x] *(done 2026-11-21; report `Opus-Beat-Audit-Report-2026-11-21.md`)* **Opus beat-by-beat audit of Sessions 0–3** (plan and ready prompt: `docs/review/Opus-Beat-Audit-Plan.md`; run after the Session 1 mock; GM approves the cost first).
- [x] *(done 2026-11-21; `Gemini-Regression-Triage-Log-2026-11-21.md`)* **Regression check** of the fixed Sessions 0–3 — `docs/review/Gemini-Regression-Check-Prompt.md` (drafted 2026-11-21; run it next).
- [x] **Bestiary slips** (the Anchor Cover Rule for all 40 entries): run 2026-11-21 and applied to `10-Generators/Bestiary.md`; raw result in `docs/review/Gemini-Bestiary-Slips-Raw-2026-11-21.txt`.
- [x] *(done 2026-11-21; `Gemini-Content-Bank-Triage-Log-2026-11-21.md`)* **Content-bank cross-check** (NPC bench, Improv Kit, Venues Bank, Gazetteer, Bestiary, Zoltar deck, procedures, and the five draft catalogs) — `docs/review/Gemini-Content-Bank-Cross-Check-Prompt.md` (drafted 2026-11-21; run it next).
- [x] *(done 2026-11-21; `Opus-Gap-Items-Audit-2026-11-21.md`, 30 findings fixed)* **Opus final audit of the gap-item files**
- [x] *(done 2026-11-21; report `Opus-Reaudit-Report-2026-11-21.md`, 20 findings fixed)* **Opus (or higher) re-audit of the files changed since the beat audit** (verify the ~100 fixes did not break anything): run after the content-bank cross-check; no per-token cost (monthly plan).

- [x] *(done 2026-11-21; `Gemini-Regression-2-Triage-Log-2026-11-21.md`)* **Gemini regression check #2** — `docs/review/Gemini-Regression-Check-2-Prompt.md`; paste the block into Gemini and bring the result back for triage.
- [x] **Listen once to `music-vocal-scanner-station`** for any Subway or Aldric Voss detail (its prompt asks for "locations of things that haven't happened yet"). Found by the S0 simulation. *(done in the mocks, 2026-11-22/23)*
- [x] *(done 2026-11-22)* **Make `location-curios-interior`**.

## Parked ideas (not started; revisit when the GM asks)
- **End-of-night transcript** (GM, 2026-11-21): record the night, transcribe with a free tool that can tell voices apart (e.g. WhisperX with speaker labels, Buzz, or MacWhisper's free tier; get the friends' OK first), then hand the transcript to the Co-GM at close-out to mine for table-invented canon (names, nicknames, Friends, Rivals, Heirlooms, cover stories), exact quotes for the recap, and the Night Log. A live feed was considered and set aside (side talk, several voices, theories leaking into canon).

## Decisions waiting on you
- [x] *(closed 2026-11-21)* Review the draft content in `docs/review/draft-content/`: drafts 05, 06, 08 and 09 were promoted, 07 retired, 04 marked done, and 01–03 are superseded by the adopted files.
- [ ] Any NPC deaths you want to lock in beyond the defaults in `05-Sessions/Season-1-Plan.md` §4.
