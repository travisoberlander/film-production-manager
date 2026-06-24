# Local Runtime Adapter (Claude Code on your Mac)

This skill was authored for the Claude.ai cloud agent runtime. When running in **local
Claude Code**, the following cloud-only references do NOT exist — use these local
equivalents instead. The skill's formats, terminology, and flags all still apply unchanged.

## Path / tool substitutions

| Skill says (cloud) | Use locally instead |
|--------------------|---------------------|
| Read `/mnt/skills/public/docx/SKILL.md` | Generate `.docx` with **python-docx** (no helper skill needed) |
| Read `/mnt/skills/public/xlsx/SKILL.md` | Generate `.xlsx` with **openpyxl** |
| Save to `/mnt/user-data/outputs/` | Save to the relevant vault project folder, e.g. `Projects/<Project>/`, or the session scratchpad if it's a throwaway |
| Present with `present_files` | Just report the saved file path(s) as clickable links |

## Permanent venv (already installed)

A persistent virtualenv with `openpyxl` + `python-docx` lives at:

```
~/.claude/skills/film-production-manager/.venv
```

Run generation scripts with its interpreter — no per-session install:

```bash
~/.claude/skills/film-production-manager/.venv/bin/python your_script.py
```

If the venv is ever missing (fresh machine), rebuild it:

```bash
python3 -m venv ~/.claude/skills/film-production-manager/.venv
~/.claude/skills/film-production-manager/.venv/bin/pip install openpyxl python-docx
```

## Naming convention (unchanged)

`[Client or Brand]_[DocumentType]_[ShootDate or ProjectName].[ext]` —
e.g. `Acme_ShotList_SpotA.xlsx`.
