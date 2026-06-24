# Proposals Reference

Generator logic for discovery briefs, full proposals, and sample deliverables used in
fractional and project-based engagement pitches. Read before generating any prospect-
facing business document. Always load in this order:

1. `operator-bio.md` (source of truth for credentials — never bypass)
2. Active `client-profiles/[prospect].md` (even if sparse — use TEMPLATE.md to spin up)
3. Relevant `engagement-profiles/[type].md` (see routing below)
4. This file (format spec + assembly)

---

## Routing: which document does the user want?

| User says… | Generate |
|----|----|
| "Draft a discovery brief for [prospect]" / "summary after the first call" | **Discovery Brief** (§1) |
| "Build a proposal for [prospect]" / "send them a proposal" | **Full Proposal** (§2) |
| "Send them a sample deliverable" / "build them a mock call sheet" | **Sample Deliverable** (§3) |
| "What should I send after the first call?" | Ask: "Discovery brief (1 page) or full proposal (4–6 pages)?" Default to discovery brief if unclear. |

**Engagement type routing.** If the user hasn't specified, infer from context and confirm:

| Prospect signals | Engagement profile |
|----|----|
| Ongoing retainer, monthly leadership, "VP-level without full-time" | `fractional-head-of-production.md` |
| "Build us a production function" / "90 days" / post-raise / fixed outcome | `production-build.md` |
| One specific problem / decision support / shoot post-mortem / hiring spec | `strategic-advisory.md` |
| Unclear | Ask: "Fractional retainer, production build, or advisory?" |

Never generate a full proposal without a confirmed engagement type.

---

## Before generating anything — the pre-flight check

Confirm you have, at minimum:

1. **Prospect name** and **commonly-used brand name**
2. **Point of contact** (name, role)
3. **Context of the opportunity** — how did this lead originate? (referral, inbound,
   warm intro, cold)
4. **Engagement type** — fractional, build, or advisory
5. **Problem statement** — what they told you they're trying to solve
6. **Any verified prospect details** — revenue size, team size, content cadence, etc.

If 3 or more are missing, generate a pre-meeting briefing note instead and ask clarifying
questions. Don't fabricate prospect context.

---

## 1. Discovery Brief → `.docx`

**Purpose:** Sent within 24 hours of the first discovery call. Confirms what was heard,
proposes a next step, and gives the prospect something concrete to circulate internally
before committing.

**Why it works:** 90% of fractional pitches die in the silence between the first call and
the next one. A 1-page doc kills that silence.

### Length target

**Strictly one page.** Two pages only if genuinely complex. Format for forwardability —
the prospect's boss will see this before they see you.

### Required structure

```
[Prospect Brand] × the operator
Discovery Brief · [Date]

WHAT I HEARD
[2–3 sentences restating the problem in the prospect's language, not your.
The prospect should read this and think "yes, exactly that."]

WHERE I CAN HELP
[2–4 bullets, each one a specific thing you can do, mapped to the problem.
Bullets should feel concrete and credible, not generic.]

WHAT I'D PROPOSE AS A FIRST STEP
[One paragraph recommending a specific next move. Almost always one of three things:
 - A 30-day paid pilot (for Fractional)
 - A project-scoped advisory engagement (for Advisory)
 - A scoped Production Build phase (for Build)
State price range. Be specific.]

WHY ME
[2–3 sentences. Pull from operator-bio.md. Match proof to the prospect's context.
Never overclaim. Never use a fact not in operator-bio.md.]

WHAT I'D NEED FROM YOU TO MOVE FORWARD
[3–5 bullets, short. E.g., "Intro to the producer currently running shoots,"
"Access to last 3 shoot debriefs," "30-min working session to map current workflow."]

— the operator
[phone · email · portfolio]
```

### Tone

- Direct, operator voice, no fluff
- Mirror the prospect's language for the problem — if they said "our content operation
  is a mess," don't translate it to "your production function requires optimization"
- Confident but not salesy
- No exclamation points
- No "excited to," "passionate about," or similar filler

### Auto-flags (surface in chat response)

- If `operator-bio.md` doesn't contain a credibility fact relevant to the prospect's category,
  flag to the user and ask before including any substitute claim
- If the "What I'd need from you" asks for anything that implies significant prospect
  effort (>2 hours), flag that and propose a lighter alternative
- If the engagement type implies a minimum commitment the brief doesn't mention, flag to
  user — the brief should either mention the minimum or explicitly defer to the proposal

---

## 2. Full Proposal → `.docx`

**Purpose:** The document that closes the engagement. Sent after the discovery brief
either confirms fit or after a second discovery call. Length: 4–6 pages.

### Required structure

```
[Prospect Brand]
Engagement Proposal — [Engagement Type]
Prepared by the operator · [Date]
[version if revised]

1. EXECUTIVE SUMMARY
[4–6 sentences. What we're doing, why, over what time, for what investment.
Should be readable in 45 seconds by an executive stakeholder.]

2. CONTEXT
[What you told me. What I observed. Why this matters now.
2–3 paragraphs. This is the section the prospect nods through — they're checking
that you heard them. Get it right and the rest of the proposal reads as earned.]

3. PROPOSED ENGAGEMENT
[Name the engagement type explicitly. E.g., "90-Day Production Build — Standard."
Pull scope directly from the relevant engagement-profiles/[type].md.
Include:
  - What's included (from engagement profile)
  - What's NOT included (from engagement profile — set expectations)
  - Timeline / phase breakdown
  - Deliverables inventory
]

4. APPROACH
[How I actually work. This is the section where the skill becomes the differentiator.
Mention:
  - The production operating system (the skill + custom client profile encoded for them)
  - AI/automation layer (from operator-bio.md AI tools section)
  - Communication cadence (weekly sync, monthly scorecard, etc.)
  - How decisions get made and how I stay out of your way
]

5. WHY ME
[Pull from operator-bio.md. Match credits to prospect's category.
Structure this as 3–5 bullets max, each tied to a specific proof point.
Never overclaim. Never use a fact not in operator-bio.md.]

6. INVESTMENT
[Price, structure, payment terms. Pull from engagement profile pricing section.
Be specific. Don't hedge. If offering multiple tiers, list them clearly.
Include: what's included in the fee vs. what's reimbursable (expenses, travel, etc.)]

7. TERMS
[Pull from engagement profile term sheet section.
Payment schedule · Start date · Commitment period · Termination · IP / work product ·
Confidentiality · Conflict of interest · Governing law]

8. NEXT STEPS
[3 bullets max. What needs to happen for us to start.
Almost always:
  - Signed engagement letter (attached / to follow)
  - Kickoff call scheduled
  - First-phase deliverable committed
]

— the operator
[full contact block]
```

### Page length targets

- §1 Executive Summary: ~1/2 page
- §2 Context: ~3/4 page
- §3 Proposed Engagement: ~1 1/2 pages (most of the detail)
- §4 Approach: ~3/4 page
- §5 Why Me: ~1/2 page
- §6 Investment: ~1/2 page
- §7 Terms: ~1/2 page
- §8 Next Steps: ~1/4 page

Target: 4–6 pages total. If it's creeping past 6, cut §4 first.

### Formatting

- **Font:** Calibri 11pt body, 14pt section headers
- **Margins:** 1" all sides (proposals should feel premium, not dense)
- **Color:** Single accent color for section headers only — match client brand if
  brand color is in their profile; otherwise default to a deep neutral (charcoal)
- **Tables:** Use sparingly — proposals read better as prose. Use tables only for
  pricing tier comparisons or deliverable inventory.
- **Headers:** Bold, no underline
- **Cover page:** Optional. If used, keep minimal — prospect logo + "Engagement Proposal"
  + date. No stock photos. No gradients.

### Auto-flags (surface in chat response)

- **Red flag:** any credibility claim not in `operator-bio.md` — refuse to include, ask
  user to confirm/verify
- **Yellow flag:** any investment figure outside the range in the engagement profile — 
  confirm with user before generating (may be intentional, but worth a check)
- **Yellow flag:** no conflict-of-interest disclosure when prospect is in a known-adjacent
  category
- **Yellow flag:** engagement type doesn't match prospect's stated problem well — suggest
  alternative type

### Voice and tone reminders

- No "we" unless explicit — you are a solo operator. Use "I."
- No "synergy," "leverage" (as a verb), "holistic," "solutions," "drive," "unlock,"
  "optimize," "align," "journey." If one slips in, rewrite.
- Short sentences when it counts. Long sentences only for real complexity.
- Active voice. "I'll build the production system." Not "the production system will be built."
- Numbers over adjectives. Don't say "significant budget oversight" — say "$280K in
  managed contractor payroll."

---

## 3. Sample Deliverable (the closer)

**Purpose:** Generate a proof-of-capability artifact tailored to the prospect's brand,
delivered alongside or shortly after the discovery brief or proposal. This is the thing
that separates you from every other fractional operator.

### When to generate a sample deliverable

- After a discovery call where the prospect seemed warm but skeptical
- Attached to a full proposal as an appendix
- As a follow-up if a proposal has been out for 3+ business days with no response

### What to generate (pick one — don't overload)

| Prospect's stated problem | Suggested sample deliverable |
|----|----|
| "Our call sheets / pre-pro is a mess" | Mock call sheet for their next known shoot |
| "We don't know what our production costs us" | Sample budget top sheet for a typical shoot at their scale |
| "Our edit cycles drag on forever" | Edit tracker template populated with their platform specs |
| "We can't track deliverables across platforms" | Asset delivery matrix pre-populated with their spec list |
| "We don't know what we're allowed to re-use" | Usage rights tracker template |
| "We need to make a decision about building a studio" | Studio investment memo framework |
| "We're thinking about hiring a Head of Production" | Head of Production hiring spec |

Generate exactly ONE of these. Picking too many feels desperate and dilutes the close.

### Process

1. Use the prospect's in-progress client profile to populate brand name, known specs,
   known stakeholders
2. Generate the deliverable per the appropriate reference file (pre-production.md,
   post-production.md, etc.)
3. In the chat response accompanying the file, include:
   - One-sentence framing: "Here's what a [document type] looks like for [prospect
     brand] inside the system I'd build for you."
   - Flag any assumptions you made (so the prospect can correct and engage)
   - A call-to-action: "Happy to iterate on this on a follow-up call."

### What NOT to do

- Don't generate 5 sample deliverables. One, focused.
- Don't fill every field — leave some "TBD (confirmed in kickoff)" entries so the
  prospect sees there's a working session required, not magic
- Don't include one client's confidential details in a sample for another
- Don't misrepresent effort — a sample is a signal of capability, not the full deliverable

---

## File delivery

Save to `/mnt/user-data/outputs/` using naming convention:

- Discovery brief: `[Prospect]_DiscoveryBrief_[YYYY-MM-DD].docx`
- Full proposal: `[Prospect]_Proposal_[EngagementType]_[YYYY-MM-DD].docx`
- Sample deliverable: standard document naming from its phase reference

Present with `present_files`. If multiple docs generated in one pass (e.g., proposal +
sample deliverable), bundle in the same present_files call.

---

## Universal checks before delivering any proposal document

- [ ] Every credibility claim appears in `operator-bio.md`
- [ ] No confidential client data (revenue, CAC, acquisition price, customer count)
- [ ] Prospect brand name spelled correctly (umlauts, special chars)
- [ ] Prices / terms match the engagement profile (or user-confirmed override)
- [ ] Contact block uses your own professional email (never a soon-to-expire employer address)
- [ ] Document version noted if this is a revision
- [ ] No AI-tells ("I'm excited," "journey," "synergy," etc.)
- [ ] Length hits target (discovery brief ≤1pg, proposal 4–6pg)
- [ ] Proactive flags surfaced in chat response, not buried

Proposals that fail these checks damage credibility worse than sending nothing. Always
run the checks.
