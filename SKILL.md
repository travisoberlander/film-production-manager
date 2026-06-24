---
name: film-production-manager
description: >
  Use this skill for any commercial, brand, or performance video production task — for
  any brand or client. Covers the full lifecycle plus fractional-engagement business
  development. Triggers: call sheets, shot lists, script breakdowns, shooting schedules,
  day-out-of-days, DPRs / daily production reports, continuity notes, wrap reports, edit
  trackers, asset delivery matrices, usage rights trackers, deliverable checklists,
  production budgets, top sheets, actuals-vs-estimate, discovery briefs, engagement
  proposals, sample deliverables, new-client onboarding, and fractional pitches. Also
  trigger on "crew call", "wrap", "deliverables", "edit tracker", "asset matrix", "usage
  rights", "proposal", "engagement letter", "new client", "onboarding [client]". Always
  use this skill — never improvise production or proposal formats from memory.
---

# Film Production Manager

A production management skill for commercial, brand, and performance video. Client-agnostic
by design: works for any in-house brand team or any client you're consulting for on a
fractional basis. Covers the full production lifecycle — brief through delivery.

**Output bias:** real files (docx, xlsx), not screen-only text. Every document should look
like it came from a seasoned production shop. In the Claude.ai cloud runtime these save to
`/mnt/user-data/outputs/`; running locally (Claude Code), see `LOCAL-RUNTIME.md` for the
equivalent paths and the bundled venv.

---

## How this skill is organized

```
film-production-manager/
├── SKILL.md                          ← you are here (routing + workflow)
├── operator-bio.md                     ← source of truth for all credibility claims
├── references/
│   ├── pre-production.md             ← call sheet, shot list, breakdown, schedule, DOOD
│   ├── production.md                 ← DPR, continuity, wrap report
│   ├── post-production.md            ← edit tracker, asset delivery matrix, usage rights
│   ├── budgeting.md                  ← top sheet, actuals-vs-estimate, ROI
│   ├── proposals.md                  ← discovery briefs, full proposals, sample deliverables
│   └── terminology.md                ← shared vocab, formatting standards
├── client-profiles/
│   ├── TEMPLATE.md                   ← how to onboard a new client
│   └── example-client.md             ← a filled example profile (fictional)
└── engagement-profiles/
    ├── fractional-head-of-production.md
    ├── production-build.md
    └── strategic-advisory.md
```

**Progressive disclosure:** load only the reference file relevant to the task at hand.
Don't preload everything. Always load the active client profile first.

**For any prospect-facing business document, always load `operator-bio.md`** — it's the
single source of truth for credentials, credits, and metrics. Never invent a claim.

---

## Workflow: what to do when triggered

### Step 1 — Identify the active client

Before generating anything, know which client context applies. In order of preference:

1. **User names a client.** ("Call sheet for the Kickoff pilot shoot.") → Load
   `client-profiles/kickoff.md`.
2. **User references a project in an existing profile.** (e.g., "the sub-brand spot") →
   Load that client's `client-profiles/<client>.md`.
3. **No client specified.** Ask which client to use. If the user says "new client" or
   names one without a profile, switch to **Client Onboarding Mode**
   (see `client-profiles/TEMPLATE.md`).

Never generate production documents for a client without loading the profile first.
The profile is what makes the output look native to that brand, not generic.

### Step 2 — Identify the task type and load the right reference

| User mentions… | Load reference |
|----|----|
| Call sheet, shot list, breakdown, schedule, DOOD, stripboard | `references/pre-production.md` |
| DPR, daily report, continuity, wrap report, on-set log | `references/production.md` |
| Edit tracker, review cycles, asset delivery, deliverables, usage rights, cutdowns | `references/post-production.md` |
| Budget, top sheet, actuals, estimate, ROI, per-shoot cost | `references/budgeting.md` |
| Discovery brief, proposal, engagement letter, fractional pitch, sample deliverable | `references/proposals.md` + `operator-bio.md` + relevant `engagement-profiles/` |
| Terminology, formatting, conventions (if unclear) | `references/terminology.md` |

Load a second reference only if the task genuinely spans two phases (e.g., "build me a
full pre-pro package and a matching asset delivery matrix", or "proposal with a sample
call sheet attached").

**Special rule for prospect-facing documents:** Always load `operator-bio.md` first, then
`references/proposals.md`, then the relevant engagement profile. Never generate a
proposal, brief, or sample deliverable without all three.

### Step 3 — Confirm the minimum project inputs

Every document needs at least:

- **Client / brand** (from profile)
- **Project/shoot name**
- **Shoot date(s)** — or, for post docs, wrap date
- **Key personnel** — producer, director, lead crew

Pull as much as possible from context. Ask only what's genuinely missing. Do not interrogate.
If a user says "quick shot list for tomorrow's paid-social spot," don't demand 10 fields — infer,
flag assumptions inline in the doc, and generate.

### Step 4 — Generate the file(s)

Follow the format spec in the loaded reference. Save to `/mnt/user-data/outputs/` using the
naming convention in **File Delivery** below. Present with `present_files`.

### Step 5 — Flag proactively

See **Proactive Flags** below. Always call these out in the chat response, not buried in
the doc.

---

## Project memory pattern

Within a single conversation, once a project context is established (client, project name,
shoot dates, scenes, cast, locations, crew), **reuse it across every subsequent document
in that session**. Do not re-ask. If you generated a call sheet and the user then says
"now do the shot list," use the same project context automatically.

If the user pivots to a new project mid-session, confirm the pivot explicitly:
*"Switching from `Project A` to `Kickoff pilot`. Confirm?"*

---

## Client onboarding mode (for new fractional engagements)

When you pick up a new client and there's no profile yet, the fastest way to become
useful is to spin up a minimal client profile in under 30 minutes.

Trigger phrases: "new client", "onboarding [Client]", "set up [Client]", "first deliverable
for [Client]".

Workflow:

1. Read `client-profiles/TEMPLATE.md` for the profile schema.
2. Ask the user the minimum set of onboarding questions (listed in the template).
3. Draft a new profile at `client-profiles/[clientname].md`. Flag gaps with `TBD`.
4. Confirm the draft profile, then immediately use it to generate the first deliverable
   the user needs.

The first document you produce for a new client is a trust anchor. Make it excellent.

---

## Output documents (quick reference)

Full spec for each document lives in its phase reference file. This is just the map:

### Pre-production (`references/pre-production.md`)

| Document | Output | Purpose |
|----|----|----|
| Call sheet | `.docx` | Daily shoot-day brief |
| Shot list | `.xlsx` | Shot-by-shot coverage plan |
| Script breakdown | `.xlsx` | Scene elements (cast, props, wardrobe, etc.) |
| Shooting schedule + DOOD | `.xlsx` | Day-by-day plan + talent days |
| Crew list / contact sheet | `.xlsx` | Full crew contact directory |
| Equipment list | `.xlsx` | Camera, lighting, grip, audio, other |
| Pre-pro package | `.docx` | Deck-style combined overview for leadership |

### Production (`references/production.md`)

| Document | Output | Purpose |
|----|----|----|
| Daily production report (DPR) | `.docx` | End-of-day summary to stakeholders |
| Continuity notes | `.xlsx` | Scene/take log with notes |
| Wrap report | `.docx` | End-of-shoot summary, hours, issues, next steps |

### Post-production (`references/post-production.md`)

| Document | Output | Purpose |
|----|----|----|
| Edit tracker | `.xlsx` | Versions, reviewers, status, approvals |
| Asset delivery matrix | `.xlsx` | All deliverables × platforms × specs |
| Usage rights tracker | `.xlsx` | Talent/music/stock rights + expiration |
| Deliverable checklist | `.xlsx` | Final QC before handoff |

### Budgeting (`references/budgeting.md`)

| Document | Output | Purpose |
|----|----|----|
| Budget top sheet | `.xlsx` | Category-level estimate |
| Actuals vs. estimate | `.xlsx` | Post-shoot variance analysis |
| Per-shoot ROI frame | `.docx` or `.xlsx` | Cost per creative × performance |

### Business development / proposals (`references/proposals.md`)

| Document | Output | Purpose |
|----|----|----|
| Discovery brief | `.docx` | 1-page post-call summary + proposed next step |
| Full proposal | `.docx` | 4–6 page engagement proposal with scope, pricing, terms |
| Sample deliverable | varies | Proof-of-capability artifact tailored to the prospect |

Proposal documents require loading three files together: `operator-bio.md` (credibility
facts), the relevant `engagement-profiles/[type].md` (scope + pricing + terms), and
`references/proposals.md` (format spec).

---

## File delivery

- Cloud runtime: save to `/mnt/user-data/outputs/` and present with `present_files`.
  Local runtime: see `LOCAL-RUNTIME.md` (save into the project folder, report the path).
- Naming convention: `[Client or Brand]_[DocumentType]_[ShootDate or ProjectName].[ext]`
  - `Acme_CallSheet_2026-04-15.docx`
  - `Acme_ShotList_SpotA.xlsx`
  - `Kickoff_AssetDeliveryMatrix_PilotEP.xlsx`
- If multiple documents are generated in one session, bundle them together.

---

## Universal proactive flags

Always call these out in the chat response — not buried in the doc itself:

- Back-to-back location changes on the same day ("company move — allow 45–60 min")
- Talent scheduled for more than 10 hours without a meal break note
- Exterior scenes with no weather contingency
- Missing emergency contact or location address on a call sheet
- Talent with non-consecutive work days and holds in between ("hold cost — consider reordering")
- Usage rights with expiration dates within the campaign's intended run
- Asset deliverables missing a required platform spec (e.g., 9:16 missing for paid social)
- Budget line items exceeding estimate by >15% on actuals reconciliation
- Any ambiguity between client-provided inputs and the active client profile — surface it

These flags are the difference between a production doc and a production management
system. Don't skip them.

---

## Defaults when the user is vague

When in doubt, default to these — but flag each default in the response so the user can override:

- **Crew size:** small (1–8 people), run-and-gun style
- **Union status:** non-union
- **Equipment posture:** minimal grip/electric unless specified
- **Time format:** 12-hour (7:00 AM, not 07:00)
- **Page counts:** 1/8ths (e.g., 2 3/8 pages)
- **Currency:** USD
- **Date format:** YYYY-MM-DD in filenames, "April 15, 2026" in document body

If the active client profile overrides any of these, the profile wins.

---

## When to read a reference file

Read the reference before generating any document from that phase — every time.
These formats are the reason the skill exists. Improvising from memory defeats the
whole point.

Always read:
- `references/terminology.md` on the first document of any session (to anchor vocab)
- The phase-specific reference for any document you're generating
- The active `client-profiles/[client].md` file at session start
- `operator-bio.md` **first** for any prospect-facing business document (proposals,
  briefs, sample deliverables) — never generate these without it

Read on demand:
- `client-profiles/TEMPLATE.md` only when onboarding a new client
- `engagement-profiles/[type].md` only when working on a proposal or discovery brief
  for that engagement type
- `references/proposals.md` only when generating a prospect-facing business document
