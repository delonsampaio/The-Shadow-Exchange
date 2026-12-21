# Gemini prompt: Session 3 clarity, continuity and Session 2 agreement review (2026-12-20)

Record of the prompt given to Gemini (model: Carbon, big review). The reply is read from the Antigravity transcript (`transcript_full.jsonl`, or `chunks/transcript_full/`; if the answer is missing there, from the conversation `.db` under `~/.gemini/antigravity/conversations/`); Claude verifies every finding against the files, the pictures and the SRD before changing anything (`Gemini-Triage-Protocol.md`). Review only: Gemini edits no file.

---

You are reviewing a tabletop RPG session prep. Review only: do not edit, create or delete any file in this repository. Read the files with your file tools; do not ask me to paste them.

CONTEXT
This is a private Blades in the Dark campaign ("The Shadow Exchange"). Three experienced players (20+ years of D&D, new to Blades) play with a human GM, who reads boxed text ("READ ALOUD") and runs short GM cards in their own words. After a test run of Session 2 the GM found the prep foggy: players could not tell what NPCs meant, what they were being offered, whether they had to decide something, or how they got from one place to the next. Session 2 has since been rewritten and reviewed. Session 3 now needs the same treatment, and it must agree with Session 2.

FILES TO READ (repo-relative)
- 05-Sessions/Session-03-Cards.md (the file the GM runs from; it wins over the prep)
- 05-Sessions/Session-03-Prep.md (the full prep; secondary, may lag the cards)
- 05-Sessions/Session-02-Cards.md (Session 2 as it now stands: Session 3 depends on how it ends)
- 00-Canon/Session-Writing-Rules.md (section 4b: the clarity standard)
- 00-Canon/Session-Boot.md (sections 3a and 4: card mode and hard rules)
- 00-Canon/House-Rules.md
- 03-NPCs/Active/PTOLEMY.md, 03-NPCs/Active/Emmerich.md, 03-NPCs/Twice-Born/Cosma-Linden.md, and the NPC files for Mabel Ashby, Agnes Pell and Renwick Stalls if they exist under 03-NPCs/
- docs/review/Gemini-Adventure-Style-Research-Triage-2026-12-20.md (the style patterns we adopted)

WHAT CHANGED ON 2026-12-20 IN SESSION 3 (check each one)
1. Table-decision lines (what is happening, whether the table must decide or roll, what hangs on it) were added at g2 (Greta's pages and the exit), g4 (Acquire Assets), g6 (the way in), g9c, g10b and g11.
2. The Form 88-D contract card now says "PAYOUT: 4 COIN"; the g11 decision line states the Ministry's pay.
3. Plain explanations were added for the grief jars, Foss's "unlicensed extraction" flag, and Form 31.
4. Thorne now gives his name at the start of his call (g15). The Apex men's caption is "Apex Aegis".
5. Walking text was added: reaching the coffee shop (g3), the climb to the Overhang (g5), and the trip back (g12).
6. New branches for a crew that TALKED Emmerich round in Session 2 (the thimble taken after a warning, Twice-Born standing 0, 0 Favor): the opening (g0) and the second Subway visit (gs). Also PTOLEMY's second charge now follows Session 2's rules (agree, refuse or argue; collected later as a small favor; never Coin).
7. Hidden on purpose (do not flag as foggy): Stalls Holdings is Apex; Thorne's Tell 5; why the clock stopped at 11:47; Mara at the window; the serial Agnes quotes; why the crew can reach the Subway; what the Omen is.

WHAT I WANT, IN THIS ORDER
A. CLARITY. List every READ ALOUD line, spoken line or card line where a player could not say in one sentence what is being asked, offered, priced, or what just happened. Mystery the GM chose to keep (item 7) is allowed; confusion about what to do is not. Pay attention to the comedy beats (Cosma's pockets, Officer Bram, Agnes's serial, Mabel's posture scoring): the joke is fine, but the players must still understand what is happening and what they can do.
B. CONTINUITY. List every place where the fiction jumps (someone is somewhere new with no read-aloud or card line getting them there), where a picture or caption does not match the text (look at the picture files named in the cue lines under 11-Visuals/_Saved-Images/), or where an NPC speaks before the players know who they are.
C. DECISIONS. For each scene where the players choose or roll, check that the card says plainly what is happening, that they must decide, roll or answer, and what hangs on it. List the ones that do not.
D. AGREEMENT WITH SESSION 2. Check that Session 3 agrees with how Session 2 now ends: Emmerich (seized by force, talked round, warned, killed), the Twice-Born standing and Favor totals (the partial earns 0 Favor), PTOLEMY's charges and collection rule, Cosma's lines, Greta's forms, Thorne's Tells 3 to 5, the pier, the clock, the Heat and Entanglement procedure. List every contradiction or stale reference.
E. RULES. Check the mechanics against the Blades in the Dark SRD (00-Canon/Blades-in-the-Dark-SRD.md) and House-Rules.md: Acquire Asset (the dice and quality), Push Yourself, Devil's Bargain, Assist, Resistance, group actions, Engagement, Flashback, harm and Resistance against a ghost, Heat, Entanglement, Double Bookkeeping, advancement. For every rules claim, cite the SRD section or House-Rules line; if you cannot verify it, say so.
F. SECRETS. List any READ ALOUD, TV card or caption that gives away a GM-only fact (see the "GM ONLY" and "🔒" markers). Session 3 may plant that Stalls is Apex but must never explain it.
G. TONE. Check the comedy and Menace rules (no jokes from "Why are you here?" onward, never joke with the November 1991 jar, no jokes in a fight with Mabel) and the read-aloud voice rules in Session-Writing-Rules.md section 4 (second person, present tense, never narrates what a player does or feels).

HOW TO ANSWER
- Rank every finding "must fix" or "polish".
- For each: the file, the line number or an exact short quote, what is wrong, and a suggested rewrite in the same plain style.
- Say "no issues" for any section A-G that is clean. Do not invent findings to fill space.
- Do not list the files you opened or describe your process. Start with section A.
- Use plain words and short sentences.
