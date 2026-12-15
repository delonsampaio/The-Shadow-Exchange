---
entity_type: Core_Canon
authority_level: absolute
purpose: "Exactly how Claude updates the PLAYER-FACING wiki after every session — what to add, what to never copy, and how to publish."
last_updated: 2026-11-24
---

# Wiki Update Protocol (after every session)

The player-facing guide is now a **website**: **https://delonsampaio.github.io/The-Shadow-Exchange-Players/** — built with MkDocs Material and published by GitHub Pages from the repo **`The-Shadow-Exchange-Players`** (sibling folder). Players read the site; they never see this private repo.

| Place | What it is | Who sees it |
|---|---|---|
| **`The-Shadow-Exchange-Players/docs/`** (its own public git repo → GitHub Pages) | **The one maintained player guide.** Edit the Markdown here; a push rebuilds the site in ~1 minute. | Everyone with the link |
| `The-Shadow-Exchange/Public-Wiki/` | A **staging area** in the private repo: recap drafts. | GM only until copied |
| ~~`The-Shadow-Exchange.wiki/`~~ (the old GitHub wiki) | **Removed.** The wiki feature was disabled on the main repo (2026-11-16); the local `.wiki` folder, if still present, is a dead copy — do not edit it. | — |

**Never publish anything from a 🔒 GM ONLY block, any `GM-Private/` file, `Campaign-Arc.md`, the Casting Mask, the Architect, Kress, Stalls = Apex, the Thorne tells (all nine), or the Omen's cause.**

---

## Steps (do these *after* the GM confirms the session's results; skip all if mock)

**0. Gate.** Run only if the GM said the session was real (not "mock") and **finished** (after a Pause, wait until the session is finished at the next sitting; one recap per session). Take PC names and table canon from the GM's confirmed end-of-session snapshot, never from dashboard state left over from a mock. If unsure, ask.

**Every update ends with the propagation map and the check:** `00-Canon/Change-Propagation-Map.md`, then `python3 -I docs/tools/consistency_check.py` (it also sweeps the players' site for secret words).

**After Session 0:** (a) add `docs/The-Crew.md` with everything about the crew in one place: per PC name, playbook, look and nickname (no Heirloom pattern, no closing answers), then the firm reputation, crew abilities (Double Bookkeeping in one plain line with no Audit wording, plus the pick), both upgrades and the hunting ground; add it to the nav under The World; each PC is one section (`## Name { #first-name }`) with their own Friend and Rival under it, jump links at the top, then the firm; (b) `Our-Lair.md` gets only building canon: the coin code and any Wall-of-Rules rule a PC claimed; (c) **a Session 0 recap** (GM, 2026-11-30: every session gets a recap page, Session 0 included): `Session-00-Recap.md`, steps 1–3 below, with no banner; (d) Home switches to the campaign-first version (§4; done 2026-11-30 after Session 0); (e) start the Soundtrack page (§3c; each session's heading uses that session's recap title, so S0 is "Session 0 — The Bookshop Existed Before You Did") and the map page (§3d, `map-city-s00`; now `Maps.md`). No recap banner and no Anchor card for Session 0 (the recap page itself is published). Never publish the players' closing-question answers.

**Recap naming:** file `Session-NN-Recap.md` (two digits). Nav label `"Session N — Title"` (always in double quotes: titles can contain colons), added newest-first inside the *Session Recaps* section (format in step 3.2); index line at the top; strip the template's front matter except `title`; keep staging `status: Draft` until the GM confirms.

### 1. Draft the recap (staging)
Create `The-Shadow-Exchange/Public-Wiki/Session-Recaps/Session-NN-Recap.md` from `_Session-Recap-Template.md`:
- **Second person, present tense, prose.** What the crew did, in order. 2–4 paragraphs.
- **Choices Made** — the decisions that matter later (the collar returned; the thimble kept; Gerald adopted).
- **Mechanical Outcomes** — Coin, Heat, Rep, only clocks the GM has shown on the TV by name; *never* the Omen, Subway Decay or the tells.
- **Open Questions** — only things the *players* are wondering. **No answers.**
- **Who You Met** — one sentence each, from the crew's perspective.
- Tone: plain words with a quiet unease (no noir voice, GM 2026-12-08), with the funny parts left funny (only the funny parts that actually happened this session).

### 2. Spoiler check (mandatory)
Before copying anything to the wiki, scan for these and **remove** them:
- [ ] The Understudied / the Casting Mask / "Thorne is…" / any tell labelled as a tell
- [ ] The Omen as a clock (symptoms only, written as "odd things the crew noticed")
- [ ] The Architect, Kress, Stalls Holdings = Apex, the V&L contract chain
- [ ] What the Subway *is* (the crew still doesn't know) — you may write "the crew found a place beneath the city…" once they've been there
- [ ] Any NPC's secret (Mabel's Thomas, Emmerich's naming secret, Thorne's ring) **unless the crew learned it in play**
- [ ] Anything the crew did **not** actually see or hear

### 3. Publish to the player site
In `The-Shadow-Exchange-Players/` (it has its own `MAINTAINING.md` and `CLAUDE.md` for anyone working inside that repo; the spoiler check stays **here**, in the private repo):
1. **Add** `docs/Session-NN-Recap.md` (copy the reviewed draft). Use **normal Markdown links** — `[Text](Page-Name.md)` — **not** `[[wiki links]]`.
2. **Add the page to the nav** in `mkdocs.yml`. On the first recap, turn the *Session Recaps* entry into a section whose first item is the index page (the site has `navigation.indexes` on), then add each recap newest-first right under it:
   ```
     - The Campaign:
         - Session Recaps:
             - Session-Recaps/index.md
             - "Session 2 — Title": Session-02-Recap.md
             - "Session 1 — Title": Session-01-Recap.md
         - The Anchor Ledger: The-Anchor-Ledger.md
   ```
3. **Update** `docs/Session-Recaps/index.md` (the index; it sits in a folder so the menu's *Session Recaps* label opens it): add one line — `- [Session N Recap](../Session-NN-Recap.md) — **Title** — one-sentence hook.`
4. **Update** `docs/The-Anchor-Ledger.md`: add one row per Anchor transaction — *Date · Location · Anchor Description · Status* (exactly one of Seized / Destroyed / Returned / Refused; "kept" means Seized). On the first entry, replace the *"(No entries yet…)"* line under **## The Ledger** with the table; rows go **newest first**; *Date* = the session played (`S1`); *Description* = what the crew saw, naming whose Anchor it was when the crew learned it. **Do not** include GM-private consequences; use the *player-known* description.
5. **Update** `docs/Known-Contacts.md`: add NPCs the crew has *actually met*: **named (or given a clear crew nickname, animals included) and spoken with on screen**. Never an unnamed glimpse or background figure. `### Name`, one paragraph in-world from the crew's perspective, then `*Where to find them.*`; no secrets. Edit existing backstory entries (Harlan, Greta) on first appearance instead of duplicating them; for pre-cast NPCs (e.g. Thorne) surface behaviour only. **Shop residents** (Consequence, Zoltar, and any cohort or creature that comes to live at the shop) go on `docs/Around-the-Shop.md` instead, with their portrait. **Every session:** add Zoltar's card to *Zoltar's cards* there (newest first, `- **Session N:** *"CARD TEXT"*`), the same text as the recap's Zoltar's Card.
5a. **Update** `docs/The-Vault.md` (GM, 2026-11-30): Coin in the vault (`N of 8`, and who carries the rest), each kept Biological (Cold Storage) and Relic (the Lead-Lined Vault) with what the crew knows it does and roughly what it's worth, and anything spent, sold or spoiled (remove it). Mirror `08-Loot-and-Anchors/Inventory.md`, **minus** the GM side: never the Audit clock, Resonance leaks or what a Relic will do that the crew hasn't seen. Anchors stay on the Anchor Ledger.
5b. **Update** `docs/The-Hunters-Journal.md` (GM, 2026-11-30): one entry per creature the crew faced on screen, newest first (format in the file's comment): what the crew *thinks* it is, the signs, what worked and what didn't, how it ended, and whether it's on the Trophy Wall (+1d Study). **Only what the crew saw or learned at the table**: a true form, a real name or a weakness goes in only after they saw or found it; never a tell as a tell, never a Twice-Born the crew hasn't unmasked, never a GM name for a creature they didn't name. Things that look human never get a Trophy Wall type. **Picture (GM, 2026-12-01):** each entry gets one once the crew has seen the creature at the table: the form they actually saw, ending as it actually ended (collar returned, kept or destroyed), alone on a plain background, 3:2, saved as `wiki-creature-<name>.png` and resized to ~900 px as `assets/creatures/<name>.jpg`, shown with `{ .portrait }` under the entry's heading. Never a TV scene image unless it passes the §3b location test (nothing unseen, no clue); usually make a wiki version from the TV image as the reference. A form the crew never saw (a true form behind a mask, a later stage) never goes up early.
5c. **Update** `docs/The-Factions.md` (GM, 2026-12-01) when the crew first runs into a faction (a rival firm, a new power) or learns something new about one: Tier, a few sentences from the crew's side, who they know there (people met on screen only). Standings only when the table has been told them; never the GM tracker's numbers or a faction's clocks and plans.
6. **Update** `docs/Our-Lair.md` **only** if the building changed (new upgrade, room, van, a new rule on the Wall). It holds the building only: the firm is on The Crew, the work on What Kind of Game, the factions on The Factions.
7. **Refresh Home** (`docs/index.md`, §4): point **both** the hero's Latest recap button and the Latest recap card at `Session-NN-Recap.md`, and rewrite *Where we left off* and *What we're wondering*. Update `docs/Maps.md`'s "Last updated after Session N" line when the map changes. `mkdocs.yml` changes only for a new recap or a new page.
8. **Check the build (mandatory):** `mkdocs build --strict` — it fails on broken links, and the site's CI builds with `--strict`, so a broken link means it silently does not publish. **Spoiler sweep:** run `grep -n -i -E "architect|kress|casting|understud|mimic|omen|decay|stalls|subway|tell" <changed files>`; every hit needs a reason the crew saw it, or it goes; no NPC from an unplayed session may be named.

### 3b. Wiki images — dedicated portraits only *(rule adopted 2026-11-17)*
**Never reuse a session/TV image on the wiki.** Table images are *scenes* — they carry props, clues and reveals (Greta's has a shape in the window; Harlan's has the Wall of the Missing) and the crew should first see them *at the table*.
- **Every NPC the crew meets on screen gets a wiki portrait — one-scene cameos included (GM decision, 2026-11-17; no tiers).** "Meets" means the same test as Known Contacts (step 3.5): named or nicknamed and spoken with. An unnamed glimpse (a figure in an alley, a face in a crowd) never gets a portrait or an entry. Cheapest workflow: generate the portrait right after the NPC's table image, in the *same* Gemini chat, and hold it until the crew has met them. If the chat is gone, attach the saved table image as the face reference.
- **Each NPC gets a separate wiki portrait** — head-and-shoulders or full-body, **plain/neutral setting, no scene clues, no GM-secret props**. A **true form** (e.g. Merton's Barghest) may get a portrait **only after the crew has seen it at the table**, and it must show the *outcome as it actually ended* (e.g. whether the collar was returned, kept or destroyed) — including the shop cat (Consequence).
- **Publish an NPC's portrait only after the crew has met them on screen** (for backstory contacts like Greta and Harlan: after their first appearance). Until then the Known Contacts entry is text only.
- **Format:** 3:2 landscape, subject centered, head about one-third from the top (so the site's float-right desktop card *and* the cropped phone banner both work). Save as `wiki-<name>.png` in `11-Visuals/_Saved-Images/`; resize to ~900 px wide JPG into the players repo's `docs/assets/`.
- **A portrait may also go on the Player Screen** at the NPC's introduction — it is spoiler-free by construction. The reverse is never allowed.
- Location images follow the same test: fine for the wiki only if they show nothing the crew hasn't visited and no clue (the shop exterior is fine).

### 3c. Soundtrack page *(GM decision 2026-11-24: public, small covers, first live after Session 0)*
1. List the tracks that **actually played**, in order, from the Live Ledger's `S<N> · music · <file>` lines (not the prep's plan). Generic backup tracks count if they played.
2. Check each one in `11-Visuals/Wiki-Soundtrack.md`: it needs a row (public title). Any **Track hold** other than `—` must be cleared by the GM first: a `listen` track is a vocal one with generated words, so ask *"Did you listen to [title]? Anything in the words that gives something away?"* For a **Cover hold** of `outcome`, check the cover against how the scene really ended.
3. Run `~/.config/shadow-exchange/venv/bin/python docs/tools/wiki_soundtrack.py --session N --title "<recap title>" --tracks <file,file,…> [--covers-ok <file,…>]` (add `--dry-run` first). It compresses the tracks to 128 kbps, makes 300 px covers, skips tracks already on the page, and adds the section and the nav entry. About 2 MB a track.
4. The public titles get the same spoiler check as the recap.

### 3d. Maps page *(first live after Session 0; renamed from Our Map 2026-12-01, GM)*
- Publish the **newest city map that was on the TV this session** (`map-city-sNN.png`, pins drawn by `docs/tools/map_pins.py`), never a later stage. Resize to 1600 px wide JPG as the players' `docs/assets/map-city.jpg`, replacing the last one.
- The page is `docs/Maps.md` (`- Maps: Maps.md` under *The World* in `mkdocs.yml`); the city map is its first section:
  ```
  # Maps

  *Every map the crew has seen. Each new one gets its own section here as it's shown.*

  ## Brackwater { #brackwater }

  The city as the crew knows it. New places are marked as we learn them: red for the newest, brown for the ones before.

  [![The city: tap for full size](assets/map-city.jpg){ .figure }](assets/map-city.jpg)

  *Tap the map to open it full size, then pinch to zoom. Last updated after Session N.*
  ```
- Each session after that: replace the JPG (only if a newer map was shown) and update the last line. A regional or zoom map gets its own `##` section on the same page once it has been shown (newest after the city map), and from the second map on, add jump links under the title.

### 3e. Recap banner *(one per recap, from Session 1)*
- One wiki-only picture per recap, made **after** the session from the confirmed recap text: a neutral moment the crew lived (the van outside the theater, the crew round the bookshop counter). **No reveal, no true form, no clue, no hidden figure, no NPC the crew hasn't met, no text.**
- Make it with `docs/tools/gemini_image.py` (Flash, `--aspect 16:9 --size 1K`, the painted-style block, "Full-bleed, no border. No readable text. No watermark."). For faces, use only the `wiki-*` portraits as references, **never a TV scene image** (they carry props and clues).
- Save as `wiki-recap-sNN.png` in `11-Visuals/_Saved-Images/`; resize to 1400 px wide JPG as the players' `docs/assets/recap-sNN.jpg`; put `![](assets/recap-sNN.jpg)` right under the recap's title. It gets the §2 spoiler check like the text.

### 3f. Anchor cards *(when an Anchor row is added)*
- For each new Anchor Ledger row, one picture of the object **as the crew last saw it** (mended, broken, kept), alone on a plain dark surface, no scene, no hands, no text. Flash, `--aspect 1:1 --size 1K`, the painted-style block.
- Save as `wiki-anchor-<name>.png`; resize to 400 px JPG as the players' `docs/assets/anchors/<name>.jpg`. In `The-Anchor-Ledger.md`, under the table, keep an `## Anchor cards` section: `<div class="anchor-cards">` holding one `<figure><img src="../assets/anchors/<name>.jpg" alt="" loading="lazy"><figcaption>Session N · Description</figcaption></figure>` per Anchor, newest first.

### 4. Refresh the Home page *(every session)*
Home (`docs/index.md`) is the site's front door. **Since Session 0 (GM, 2026-11-30) it is campaign-first**; the onboarding pages are retired (*Before Session 0* and the *Session 0 Agenda* are deleted; the Start Here tab is gone; Quick Start and *Build a New Character* live under The Rules; *Official Resources* is folded in (sheet links on Build a New Character and The Crew, official-rules links at the end of Rules and Mechanics); no "Next step →" boxes anywhere).
- **Keep** the hero (buttons: `[Latest recap](Session-NN-Recap.md){ .md-button .md-button--primary }`, `[The Crew](The-Crew.md){ .md-button }`, `[Quick Start](Quick-Start.md){ .md-button }`), then the three cards, then the pitch quote (with the What Kind of Game link) and "Where to go next".
- **Refresh the three "The story so far" cards** (template in the players repo's `MAINTAINING.md`):
  1. **Latest recap** — link to the newest `Session-NN-Recap.md` + a one-sentence hook; also point the hero's Latest recap button at it.
  2. **Where we left off** — 2–3 sentences from the **crew's perspective** (what they carry into the next session).
  3. **What we're wondering** — 2–4 open questions the *players* have, **no answers** (take them from the recap's Open Questions).
- Tabs stay Home · The Campaign · The World · The Rules.
- **Optional "Crew status" table** (Coin, Heat, Rep and any clock the players have actually *seen*; only clocks the GM has shown on the TV by name).
- The cards get the **same spoiler check** as the recap.

### 5. Build check (mandatory)
Run `mkdocs build --strict` and fix every error before reporting.

### 5b. Wiki completeness list *(GM, 2026-12-14: "the end of session didn't do everything")*
Before reporting, tick every line, or name it as **waiting on the GM**. Say each one in the report.
- [ ] Recap (`Session-NN-Recap.md`), nav, `Session-Recaps/index.md`, Home (hero button, three cards)
- [ ] Anchor Ledger row **and its Anchor card picture** (§3f)
- [ ] Known Contacts: a text entry **and a portrait for every NPC met on screen** (§3b). First look in `11-Visuals/_Saved-Images/wiki-*.png`: most already exist; resize to a 900 px JPG, no corner logo
- [ ] The Vault (Coin and kept items), The Hunter's Journal (each creature faced, with its picture, §3b), The Factions (each new faction), Our Lair and Around the Shop (if they changed; Zoltar's card)
- [ ] **Maps:** the newest city map shown at the table (`sips -Z 1600`), plus the "Last updated after Session N" line
- [ ] **Soundtrack:** run `wiki_soundtrack.py` with the tracks from the Live Ledger's `music` lines, in the order they played; check each cover hold against the ending
- [ ] **Recap banner** (§3e)
- [ ] `mkdocs build --strict` and the spoiler sweep
Pictures that need Gemini are named in the report as one question to the GM (about $0.07 to $0.13 each); do not skip them silently.

### 6. Report to the GM
`GM ONLY — WIKI UPDATED: [files changed]. Spoiler check: passed/flagged X.`

---

### 7. Commit & push *(only when the GM asks)*
The players repo's branch is `main`. **A push publishes the site automatically** (GitHub Actions → Pages, ~1 minute).
```
cd "…/The-Shadow-Exchange-Players"
git status
git add docs/<changed files> mkdocs.yml && git commit -m "docs: session N recap and updates" && git push
```
Never copy the private repo's `Public-Wiki/` staging folder to the site wholesale.
Run `git status` first, add files by name (not `-A`), then `gh run list -L1` to confirm the deploy succeeded. If the GM did not ask to push, end the report with: **NOT PUSHED — say "push the wiki" to publish.**

## As the site grows *(from the Gemini wiki review, 2026-11-28)*
- **~10 Journal creatures (around mid-Season 1):** add a thumbnail grid at the top of `The-Hunters-Journal.md` (like the Anchor cards: tap a picture to jump to its entry); creature pictures stay inside their entries, no separate gallery page (GM, 2026-12-01). Split the Journal by season only if it outgrows one page.
- **~25 contacts (around Session 8–10):** group `Known-Contacts.md` under player-known `##` headings (the crew's circle and allies · the Ministry · other firms · cases and one-offs); later, fold one-scene cameos into a collapsible `??? note "Past cases"` block (add `pymdownx.details` to `mkdocs.yml` then).
- **Season 2 starts:** group the recap nav by season (`- "Season 1":` holding its recaps, current season first) and move the finished season's Soundtrack sections to `Soundtrack-Season-1.md` (one page per season keeps the page light on a phone).
- **Regional or zoom maps:** each gets its own section on Maps, after the city map.

## What *to* publish every time (quick list)
✅ Recap (with its banner) · ✅ Anchor Ledger rows (with their cards) · ✅ New contacts met · ✅ Public clocks that moved · ✅ A "What the crew is thinking about" line · ✅ The Zoltar fortune card text *(players saw it)* · ✅ The session's tracks (Soundtrack) · ✅ The newest map shown · ✅ The Vault (Coin and kept items) · ✅ The Hunter's Journal (creatures faced) · ✅ Zoltar's card on Around the Shop

## What *never* to publish
🚫 Anything in `GM-Private/` · 🚫 `Campaign-Arc.md` · 🚫 Thorne's tells as tells · 🚫 Omen/Decay *causes* · 🚫 Unlearned NPC secrets · 🚫 The dashboard's GM-secret panel

---

## Mock sessions
**Skip the whole protocol.** Do not draft, copy, or commit. Mock canon (PC names, nicknames, the coin code) can persist in the dashboard — never carry it into a real recap or the site.
