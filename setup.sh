#!/usr/bin/env bash
# Sets up local file-generation for the Film Production Manager skill.
# Safe to re-run.
set -euo pipefail
cd "$(dirname "$0")"

echo "==> Creating Python venv at .venv (openpyxl + python-docx)"
python3 -m venv .venv
./.venv/bin/pip install --quiet --upgrade pip
./.venv/bin/pip install --quiet openpyxl python-docx
./.venv/bin/python -c "import openpyxl, docx; print('    ok: openpyxl', openpyxl.__version__, '| python-docx', docx.__version__)"

if [ ! -f operator-bio.md ]; then
  cp operator-bio.example.md operator-bio.md
  echo "==> Created operator-bio.md from the example — edit it with your real bio (it's gitignored)."
else
  echo "==> operator-bio.md already exists — leaving it untouched."
fi

echo "==> Done. Run generation scripts with: ./.venv/bin/python <script>.py"
