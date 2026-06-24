# Pre-Production Reference

Full spec for every pre-production document this skill generates. Read this file before
generating any pre-pro document. Always load the active client profile first — client
conventions override anything here.

Before generating, read:
- `/mnt/skills/public/docx/SKILL.md` if producing `.docx`
- `/mnt/skills/public/xlsx/SKILL.md` if producing `.xlsx`

---

## 1. Call sheet → `.docx`

The single most important production document. It is the source of truth for a shoot
day — crew, call times, location, weather, contingencies, emergencies. Get this wrong
and people show up late, lost, or not at all.

### Required elements (in order)

1. **Header block**
   - Client/brand name (brand-correct spelling, umlauts included)
   - Project name
   - Shoot day (e.g., `Day 2 of 3`)
   - Date (full: `Wednesday, April 15, 2026`)
   - Version (`v1`, `v2 — [date]`)

2. **Times block**
   - General call time
   - Shooting call (first shot)
   - Estimated wrap
   - Sunrise / sunset (for any exterior work)
   - Weather forecast (temp high/low, precipitation %, wind) — prompt user or mark TBD if
     truly unknown, but never omit

3. **Location block**
   - Primary location: name + full address
   - Parking instructions
   - Holding / basecamp if different
   - Crew entrance / load-in notes
   - Nearest hospital: name + address + phone (required for emergency)
   - Any special access, PPE, or badging notes

4. **Scenes shooting today**
   - Table: Scene # | Description | INT/EXT | D/N | Pages | Cast
   - Order matches shoot schedule, not script order

5. **Crew list**
   - Table: Name | Role | Call Time | Contact
   - Group by department (Production · Camera · Lighting · G&E · Sound · Art · Wardrobe/HMU · Post on-set · Other)
   - If a call time matches general call, leave blank or write "GC"

6. **Talent / cast**
   - Table: Name | Role | Call Time | Hair/Makeup Call | Contact
   - Include talent rep/contact if available

7. **Equipment summary**
   - One-paragraph or bulleted overview by department
   - Special gear called out (gimbal, drone, underwater, jib, etc.)

8. **Safety / COVID / site-specific notes**
   - Always include a section, even if it says "No special requirements."
   - Flag high-noise, stunt, heights, water, animal, pyro, weapons work

9. **Emergency block (required, bottom of doc)**
   - Nearest hospital (name, address, phone)
   - On-set medic / first-aider name + contact
   - Production emergency contact (usually producer)
   - Non-911 safety line if applicable

### Non-union format (default)

Omit SAG/DGA-specific fields: performer contract table, turnaround guarantees, meal
penalty tracking, N/D/ND/G per-talent designations. Keep it clean and fast.

### Union format (when requested)

Add:
- SAG-AFTRA performer info block (local, role code, rate, fringe)
- DGA turnaround language (second meal, forced call warning)
- Meal period tracking with hard times
- N (night work), D (day work), ND (day-for-night), G (general)
- Stunt coordinator sign-off block if applicable

### Layout

- One page preferred. Two pages OK if genuinely needed (large crew + long locations).
- Tables use thin borders, bold header rows.
- Brand/client logo placeholder at top (mark as `{LOGO}` in body text).

---

## 2. Shot list → `.xlsx`

The shot-by-shot coverage plan for the shoot. Lives on set — print or tablet.

### Sheet 1: "Shot List"

**Columns (in this order):**

| # | Scene | Shot ID | Description | Shot Type | Angle | Movement | Lens/Equipment | Notes | ✓ |

- **#** — sequential shot number across the whole shoot
- **Scene** — scene number matching breakdown
- **Shot ID** — scene-shot pair (e.g., `12A`, `12B`)
- **Description** — one-line action (e.g., "Hero pours gummies from jar into hand")
- **Shot Type** — use abbreviations from `terminology.md` (WS, MS, CU, etc.)
- **Angle** — Eye level, Low, High, Dutch, Bird's eye
- **Movement** — Static, Pan, Tilt, Dolly, Handheld, Gimbal, Drone, Zoom
- **Lens/Equipment** — e.g., `50mm`, `24-70`, `Gimbal`, `Drone — DJI Mini`
- **Notes** — lighting, product placement, talent direction, continuity cue
- **✓** — checkbox column for on-set tracking (on a shot or row completion)

### Formatting

- **Scene header rows** — bold, light gray fill, merged across all columns with scene #
  + slug line (e.g., `SCENE 12 · INT. KITCHEN · DAY`)
- **Priority shots** — yellow highlight in Notes column if it's a hero/product beat
- **Tricky shots** — red highlight if permit, special gear, or weather-dependent
- **Totals row** at bottom: `Total shots: X`

### Sheet 2: "Coverage Notes"

Any flagged gaps in coverage, risky assumptions, or shots that could be dropped if running
long. One row per note. Columns: `Scene | Concern | Mitigation`.

---

## 3. Script breakdown → `.xlsx`

Scene-element inventory. Every scene × every production element.

### Sheet 1: "Breakdown"

**Columns:**

| Scene # | INT/EXT | Location | D/N | Pages | Cast | Extras | Props | Wardrobe | Hair/Makeup | SFX/VFX/GFX | Vehicles | Animals | Sound | Notes |

- **Cast** — comma-separated list of named speaking roles
- **Extras** — counts and types (e.g., `4 background — office workers`)
- **Props** — specific hero props (product, practicals)
- **SFX/VFX/GFX** — practical effects, post VFX, and on-screen graphics noted separately
- **Notes** — anything that doesn't fit another column (permits, stunts, wire work, etc.)

### Highlighting

- **Yellow:** scenes with product hero shots or key beats
- **Red:** scenes requiring permits, special equipment, or multiple locations
- **Green:** scenes locked / approved

### Sheet 2: "Summary"

Summary metrics for producer:

- Total scenes
- Total pages (whole + eighths)
- Cast day count per named talent (feeds into DOOD)
- Location count (unique)
- Number of INT scenes / EXT scenes
- Number of D / N / ND scenes
- Count of scenes with VFX, stunts, SFX, animals, vehicles

---

## 4. Shooting schedule + Day-Out-of-Days → `.xlsx`

One workbook, two tabs.

### Sheet 1: "Shooting Schedule"

**Columns:**

| Day | Date | Scene # | Slug line | Location | INT/EXT | D/N | Pages | Cast | Notes |

- Sort by shoot day, then by intended shooting order within a day
- Add day-header rows with shoot day total pages, total hours, location count
- Banner / highlight any **company moves** within a day
- Flag **meal breaks** as a row (type: `MEAL` at the 6-hour mark)
- Flag **wrap** as a row at end of day

### Sheet 2: "Day-Out-of-Days (DOOD)"

**Rows:** one per named talent
**Columns:** Talent Name | Role | D1 | D2 | D3 | ... | Total Days | Fitting? | Rehearsal?

Cell values use notation from `terminology.md`:
- `SW` start work · `W` work · `WF` work, finish · `SWF` start, work, finish (one day)
- `H` hold · `R` rehearsal · `T` travel

### Auto-flag rules (surface in chat response)

- Any talent with non-consecutive work days and a `H` between → "Hold cost — consider rescheduling."
- Any talent working 4+ consecutive days without a break → flag fatigue
- Any day over 12 scheduled hours → flag DGA/SAG turnaround concern
- Any day with 2+ company moves → flag logistical risk

---

## 5. Crew list / contact sheet → `.xlsx`

Single-sheet, full-crew directory for the project.

**Columns:**

| Department | Role | Name | Rate | Rate Type | Day Count | Phone | Email | Agent/Rep | Notes |

- **Rate Type:** Day, Hour, Flat, Weekly
- **Day Count:** total shoot days booked
- Group visually by department using a filled header row
- Include a totals row at the bottom with crew count and estimated labor total

Use this to feed the budget top sheet labor section.

---

## 6. Equipment list → `.xlsx`

Gear inventory for the shoot. One sheet per department if large; otherwise a single sheet
with department grouping rows.

**Columns:**

| Department | Category | Item | Qty | Vendor | Rental Rate | Days | Subtotal | Notes |

Departments: Camera · Lighting · G&E · Sound · Art/Props · Wardrobe · HMU · Special (drone, gimbal, jib, etc.) · Expendables

Add a "Vendor Summary" second sheet: one row per vendor with contact + total spend.

---

## 7. Pre-pro package → `.docx` (combined overview for leadership)

A one-doc summary that can be shown to the client's executive stakeholder (CEO, CMO, brand
lead) without overwhelming them. Used especially on first engagement with a new client.

### Sections (in order)

1. **Cover:** Client, project, shoot date(s), prepared by, version
2. **One-paragraph creative summary** — what we're shooting and why
3. **Logistics at a glance:** shoot days, locations, crew count, budget top line
4. **Key crew + talent:** director, DP, producer, hero talent
5. **Schedule at a glance:** day-by-day bullet summary, not full schedule
6. **Budget top line:** total estimate, above/below the line split, contingency
7. **Deliverables preview:** what comes out of this shoot (link to asset delivery matrix)
8. **Risks and mitigations:** 3–5 bullets max, things leadership should know
9. **Open questions / decisions needed** — the list of things blocking green light

Keep it under 6 pages. This is the doc that gets forwarded — make it forwardable.

---

## Universal checks before delivering

- Client brand name spelled correctly (umlauts / diacritics intact)
- Scene numbers consistent across call sheet, shot list, breakdown, schedule
- Cast names consistent (first name + last name, same spelling everywhere)
- Contact info present where required (call sheet, crew list, emergency block)
- Dates consistent across all docs in the package
- Proactive flags surfaced in chat response, not just buried in the doc
