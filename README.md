# Film Production Manager — a Claude skill

A production-management [skill](https://docs.claude.com/en/docs/agents-and-tools/agent-skills/overview)
for commercial, brand, and performance video. It encodes real production document
formats — call sheets, shot lists, script breakdowns, shooting schedules / day-out-of-days,
DPRs, wrap reports, edit trackers, asset delivery matrices, usage-rights trackers, budgets —
plus a fractional-engagement business-development layer (discovery briefs, proposals, sample
deliverables).

Client-agnostic by design: works for any in-house brand team or any client you consult for.
The point is to stop improvising production paperwork from memory and generate it to a
consistent, professional house standard every time.

## What's inside

```
film-production-manager/
├── SKILL.md                     # routing + workflow (the entry point)
├── LOCAL-RUNTIME.md             # how to run outside the Claude.ai cloud (e.g. Claude Code)
├── operator-bio.example.md      # template → copy to operator-bio.md (your verified bio)
├── references/                  # the document format specs (the core value)
│   ├── pre-production.md         #   call sheet, shot list, breakdown, schedule, DOOD
│   ├── production.md             #   DPR, continuity, wrap report
│   ├── post-production.md        #   edit tracker, asset matrix, usage rights
│   ├── budgeting.md              #   top sheet, actuals-vs-estimate, ROI
│   ├── proposals.md              #   discovery briefs, proposals, sample deliverables
│   └── terminology.md            #   shared vocab + formatting standards
├── client-profiles/
│   ├── TEMPLATE.md               #   schema for onboarding a new client
│   └── example-client.md         #   a fictional filled example
└── engagement-profiles/         # fractional engagement frameworks (set your own rates)
    ├── fractional-head-of-production.md
    ├── production-build.md
    └── strategic-advisory.md
```

## Install

**Claude Code (or any local Claude skills host):**

```bash
git clone https://github.com/travisoberlander/film-production-manager.git \
  ~/.claude/skills/film-production-manager
cd ~/.claude/skills/film-production-manager
./setup.sh            # creates the venv + your private operator-bio.md
```

**Claude.ai (cloud):** upload the folder as a skill. In the cloud runtime the document
generators (`/mnt/skills/public/docx`, `/mnt/skills/public/xlsx`) and `present_files` are
available natively, so no venv is needed.

## Setup: make it yours

1. `cp operator-bio.example.md operator-bio.md` and fill in your **real** verified bio —
   credits, metrics, systems you've shipped. This is the single source of truth the skill
   uses for any prospect-facing document; it's gitignored so it stays private.
2. For each client, `cp client-profiles/TEMPLATE.md client-profiles/<client>.md` and fill
   it in. These are gitignored too — only the template and the fictional example are tracked.
3. In the engagement profiles, replace every `$[RATE]` placeholder with your own pricing.

## Local file generation

`SKILL.md` is written for the Claude.ai cloud runtime. Running locally, `LOCAL-RUNTIME.md`
maps the cloud helpers to local equivalents: documents are generated with
[`openpyxl`](https://openpyxl.readthedocs.io/) (xlsx) and
[`python-docx`](https://python-docx.readthedocs.io/) (docx) from a venv that `setup.sh`
creates at `.venv/`, and saved into your project folder instead of `/mnt/user-data/outputs/`.

## License

MIT — see [LICENSE](LICENSE). The skill engine is free to use and adapt. Bring your own bio,
clients, and rates.
