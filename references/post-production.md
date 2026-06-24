# Post-Production Reference

Documents generated post-wrap: tracking edit cycles, managing deliverables across
platforms, auditing usage rights, and confirming final QC before handoff. Read before
generating any post-phase document. Always load the active client profile first — the
deliverable spec list and usage rights standards come from the profile.

---

## 1. Edit tracker → `.xlsx`

The workbook that answers "what version is this, who has it, and when do we get notes?"
Essential once multiple cuts are in play across multiple stakeholders.

### Sheet 1: "Versions"

**Columns:**

| Version | Deliverable | Editor | Date Uploaded | Review Platform | Status | Notes Due | Notes Received | Next Step |

- **Version** — `v1`, `v1.1`, `v2`, `Final`, `Final_v2` (yes, it happens)
- **Deliverable** — which output this cut is for (e.g., `YouTube — Hero 60s`)
- **Status** — `Draft · Internal Review · Client Review · Revisions · Approved · Delivered`
- **Review Platform** — Frame.io / Vimeo Review / Dropbox Replay
- **Notes Due** — expected turnaround date for notes
- **Next Step** — what happens when notes are in

### Sheet 2: "Review Distribution"

Who is on each review cycle.

**Columns:** `Deliverable | Reviewer | Role | Approval Authority | Contact`

- **Approval Authority:** `Final · Review only · FYI` — only Final reviewers can approve
  a version as Approved on the Versions sheet

### Sheet 3: "Notes Log"

Consolidated notes log across versions. Useful when the same note keeps coming up.

**Columns:** `Version | Reviewer | Timecode | Note | Status | Addressed In |`

- **Status:** `Open · Addressing · Done · Declined`
- **Addressed In:** which next version resolves the note

### Auto-flags (surface in chat response)

- Any version in `Client Review` status for > 3 business days with no notes received
- Any note marked `Declined` without a reason in the notes field
- Any deliverable in `Approved` state that hasn't moved to `Delivered` within 24 hours
- Version numbers skipping a step (e.g., jumping `v1` to `v3`) — prompt for `v2` status

---

## 2. Asset delivery matrix → `.xlsx`

The master inventory of every final deliverable × every platform × every spec. This is
the doc that ensures nothing is missed at delivery.

The deliverable spec list should come from the **active client profile** (section 6).
If the profile has no spec list, prompt user and update the profile.

### Sheet 1: "Deliverables Matrix"

**Columns:**

| # | Deliverable Name | Platform | Aspect Ratio | Duration | Codec | Audio | Captions | Filename Convention | Due Date | Status | Delivered File Path | QC'd By | Notes |

- **Deliverable Name** — internal name (e.g., `Project A — Hero`)
- **Platform** — Meta / TikTok / YouTube / Broadcast / OOH / Owned / Other
- **Aspect Ratio / Duration / Codec** — pull from client profile's deliverable spec list
- **Audio** — mix standard (e.g., `-16 LUFS stereo`, `CALM-compliant broadcast`)
- **Captions** — `Burned + SRT` / `SRT only` / `None`
- **Filename Convention** — project-level naming standard (set at top of sheet)
- **Status** — `Not started · In edit · In review · Approved · Delivered · Rejected`
- **Delivered File Path** — where the final file lives (Drive / Dropbox / etc.)
- **QC'd By** — person who confirmed spec compliance

### Sheet 2: "QC Checklist"

Per-deliverable QC items that must pass before marking `Delivered`.

**Standard checks (always include):**

- [ ] Correct aspect ratio
- [ ] Correct duration (±0.1 sec)
- [ ] Correct codec / container
- [ ] Audio levels meet spec (LUFS, broadcast-safe if applicable)
- [ ] Captions present and synced (if required)
- [ ] Brand marks / logo usage approved
- [ ] No watermarks, timecodes, or review burn-ins
- [ ] Title slate / end card correct
- [ ] Metadata populated (if platform requires)
- [ ] File naming matches convention

### Sheet 3: "Distribution List"

Who gets notified when deliverables land.

**Columns:** `Platform | Recipient | Role | Contact | Delivery Method`

- **Delivery Method:** Email link, WeTransfer, Dropbox, direct upload, Frame.io send, etc.

### Auto-flags

- Any deliverable `Approved` but not `Delivered` past its due date
- Missing spec fields (aspect, duration, codec) — cannot QC without these
- Any deliverable in the matrix not listed in the client profile's standard spec list
  (either add to profile or confirm it's project-specific)
- Platform listed without a recipient on the Distribution List

---

## 3. Usage rights tracker → `.xlsx`

The most often-forgotten document. Tracks every usage right captured during the shoot
and its expiration. Prevents the 6-months-later phone call: *"Can we re-run the holiday spot
spot for the holidays?"* — *"Not unless you want a lawsuit."*

### Sheet 1: "Rights Log"

**Columns:**

| Category | Asset / Talent | Project | Shoot Date | Rights Granted | Territory | Media | Duration | Start Date | Expiration Date | Renewal Terms | Contract Path | Contact | Status | Notes |

- **Category** — Talent / Music / Stock / Location / SFX / VFX element / Product placement / Other
- **Rights Granted** — "Paid social + organic social, 1 year" / "All media in perpetuity" / etc.
- **Territory** — US only / North America / Worldwide / etc.
- **Media** — Paid social / Broadcast / OOH / Web / All
- **Duration** — `1 year`, `90 days`, `In perpetuity`, `Single use`
- **Start Date / Expiration Date** — actual dates
- **Renewal Terms** — cost or process to extend (e.g., `+25% of original fee`)
- **Contract Path** — where the signed doc lives
- **Status** — `Active · Expiring Soon · Expired · Renewal in progress · Terminated`

### Sheet 2: "Expiration Calendar"

Auto-sorted view: everything expiring in the next 90 days at the top, then 180, then
everything beyond.

### Sheet 3: "Renewal Decisions"

Running log of decisions about whether to renew, drop, or renegotiate each right as it
approaches expiration. Format: `Asset | Expires | Recommended Action | Rationale | Decision | Decided By`.

### Auto-flags (critical — never skip)

- Any right expiring within **30 days** that still has an active campaign running
- Any right marked `Expired` but still appearing in the Asset Delivery Matrix as in use
- Any `Renewal Terms` marked `TBD` on an active right
- Any asset in use without a corresponding rights row (flag as `NEEDS CONTRACT AUDIT`)

**Treat these flags as urgent — they are the ones that create actual legal exposure.**

---

## 4. Deliverable checklist → `.xlsx`

Final QC checklist before handoff. Lighter-weight than the asset delivery matrix —
used as the pre-flight check the hour before delivering to the client.

### Single sheet

**Columns:**

| # | Deliverable | Spec Met? | Naming Correct? | Uploaded to Correct Folder? | Client Notified? | Notes |

All boolean checks. If any are `No`, don't deliver. Simple and strict.

---

## Post-production session patterns

If the user is running a multi-project engagement, these documents should accumulate
rather than regenerate each time. Convention:

- **Edit Tracker** — one workbook per project
- **Asset Delivery Matrix** — one workbook per project
- **Usage Rights Tracker** — one workbook per **client** (cumulative across all projects)
- **Deliverable Checklist** — one workbook per delivery moment (can be per-project or per-milestone)

When re-opening a project, the user can say "update the edit tracker for Project A with
v3 of the hero cut" and the skill should append rather than overwrite.

---

## Universal post-delivery flags

Always surface in chat response:

- Any usage right with expiration inside the known campaign run window
- Any deliverable approved internally but not yet client-approved at T-minus-24h to launch
- Any missing platform deliverable compared to the client profile's standard spec list
- Any rights expiring within 30 days on live deliverables
