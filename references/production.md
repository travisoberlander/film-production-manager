# Production (On-Set) Reference

Documents generated during or at the end of a shoot day. Read before generating any
on-set document. Always load the active client profile first.

The common thread across these documents: they create stakeholder visibility without
requiring the producer to write an essay at 10:30 PM after a 12-hour day. Keep them
structured, scannable, and fillable under 15 minutes.

---

## 1. Daily Production Report (DPR) → `.docx`

End-of-day summary sent to stakeholders. On brand shoots, this is typically emailed to
the client creative lead, producer, and post lead. This is how the client knows what
happened today without being on set.

### Required sections (in order)

1. **Header**
   - Client / brand · Project · Shoot day (`Day 2 of 3`) · Date · Prepared by

2. **Times**
   - Scheduled general call / Actual general call
   - Scheduled wrap / Actual wrap
   - Total shoot hours (exclude meal)
   - Meal breaks: times taken, duration each
   - Any overtime, turnaround violations, or safety incidents (flag explicitly)

3. **Weather actuals** (for exterior work)
   - Expected vs. actual — temp, precipitation, wind
   - Impact on schedule if any

4. **Scenes completed**
   - Table: Scene # | Slug | Scheduled | Completed | Pages Shot | Takes | Notes
   - Mark incomplete scenes as `PARTIAL` with shots remaining noted

5. **Scenes deferred / dropped**
   - What got pushed and to when
   - Risk assessment (what could compress out of later days)

6. **Pages shot today**
   - Total pages scheduled vs. total pages actual (in 1/8ths)
   - Running project total: `X of Y pages shot`

7. **Cast worked**
   - Talent | Call | Wrap | Meal breaks | Hours worked | Notes
   - Flag any talent who went over 10 hours, missed meal penalty, or had a wardrobe/continuity issue

8. **Footage captured**
   - Camera rolls / cards by camera (A-cam, B-cam, drone, etc.)
   - Total GB or TB captured
   - Where backed up (drive destination + offsite destination)
   - DIT sign-off (name, time)

9. **Audio notes**
   - Notes per scene if relevant (wild tracks, room tone, special mic setups)

10. **Issues / incidents / craft concerns**
    - Anything that happened that the client needs to know
    - Safety incidents (required — even near-misses)
    - Gear failures or replacements
    - Location issues
    - Talent concerns
    - Client/stakeholder issues

11. **Tomorrow's plan**
    - One-paragraph look-ahead
    - Notable risks or adjustments from the original schedule

12. **Footer**
    - Prepared by (name, role) · Time submitted
    - Distribution list

### Format & tone

- Plain prose where appropriate, tables where structural
- Terse, factual, no editorializing
- Never speculate on blame; describe what happened and what changed as a result
- Keep it under 2 pages

---

## 2. Continuity notes → `.xlsx`

On-set continuity log. Tracks scene/take/takes-printed plus any continuity details the
editor needs. Often filled by script supervisor, 1st AC, or producer on small crews.

### Sheet 1: "Takes Log"

**Columns:**

| Scene | Shot | Take | Time | Length | Lens | Framing | Action Notes | Circled Take? | Continuity Notes | Audio Notes |

- **Circled Take?** — boolean flag for preferred take (the one to cut to first)
- **Continuity Notes** — wardrobe state, prop positions, hair state, eyeline, cheat
- **Audio Notes** — wild tracks, line flubs, alt reads

### Sheet 2: "Continuity Reference"

Running reference for continuity elements that must match across scenes shot out of order.

**Columns:** `Element | Scene(s) | State / Details | Reference Still`

Examples: `Hero shirt — Scene 5, 8, 11 — Green knit, buttons up halfway, sleeve rolled left only`

### Sheet 3: "Inserts / Pickups Log"

Shots flagged during the day as needing pickups, inserts, or reshoots. Format:
`Scene | Shot | Reason | Scheduled for (day) | Status`

---

## 3. Wrap report → `.docx`

End-of-shoot summary. Delivered within 48 hours of final wrap. This is the handoff
document from production to post — and the reference that gets pulled up 6 months later
when someone asks "how did that shoot go?"

### Required sections

1. **Header**
   - Client · Project · Shoot dates (start–end) · Total shoot days · Prepared by

2. **Executive summary** (3–5 sentences)
   - What was shot, whether it came in on schedule/budget, any major story headlines

3. **Schedule performance**
   - Planned days vs. actual days
   - Total pages shot vs. scripted
   - Coverage completeness (% of shot list captured)

4. **Budget summary** (if data available)
   - Estimate vs. actuals at the category level
   - Flag overages > 15% with one-line explanation each
   - Note: defer detail to the Actuals-vs-Estimate worksheet

5. **Deliverables inventory**
   - Total footage captured (GB/TB)
   - Cards/drives delivered to post
   - Where masters live (primary drive + offsite)
   - Links to DIT reports

6. **Cast performance & usage confirmation**
   - Talent worked, total days each
   - Usage rights captured and their expiration dates
   - Any rights issues or open negotiations (flag for post lead)

7. **Crew notes**
   - Standout crew (for rebook)
   - Any crew not to rebook (with brief reason)
   - Vendor performance (gear houses, studios, locations, caterers)

8. **Incidents & learnings**
   - Safety incidents, near-misses, and what changed as a result
   - Unanticipated costs and what triggered them
   - Process issues worth fixing on the next shoot

9. **Post handoff checklist**
   - [ ] All footage backed up to primary + offsite
   - [ ] DIT reports delivered to post lead
   - [ ] Script supervisor notes delivered to editor
   - [ ] Continuity reference stills delivered
   - [ ] Audio wild tracks / room tone confirmed
   - [ ] Usage rights documents on file
   - [ ] Music cue sheets (if in-shoot music) delivered
   - [ ] Talent releases on file
   - [ ] Location releases on file
   - [ ] Client deliverable spec confirmed with post lead

10. **Open items / decisions still needed**
    - Any outstanding pickups, inserts, or reshoots
    - Decisions blocking handoff to edit

### Format & tone

- Prose-heavy for summary sections, tables for inventory
- Honest — it's a learning document, not a marketing piece
- Keep under 4 pages

---

## Universal on-set flags

Always surface these in the chat response when generating DPR or wrap:

- Any shoot day over 12 hours
- Any missed or late meal break
- Any incomplete scene
- Any safety incident or near-miss
- Any talent hours over 10 without flagged meal breaks
- Any backup or DIT gap (footage not confirmed redundant)
- Budget overage signals (if budget tracking is active for this engagement)
