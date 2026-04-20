#!/usr/bin/env bash
set -euo pipefail

json=false
if [[ "${1:-}" == "--json" ]]; then
  json=true
fi

os="$(uname -s | tr '[:upper:]' '[:lower:]')"
arch="$(uname -m)"

has() {
  command -v "$1" >/dev/null 2>&1 && echo true || echo false
}

claude_project_skill=".claude/skills"
codex_project_skill=".agents/skills"

cat_text() {
  cat <<TXT
OS: $os
Arch: $arch
brew: $(has brew)
cargo: $(has cargo)
curl: $(has curl)
python3: $(has python3)
pipx: $(has pipx)
pip: $(has pip)
npm: $(has npm)
npx: $(has npx)
bun: $(has bun)
docker: $(has docker)
claude command: $(has claude)
codex command: $(has codex)
claude project skill dir: $claude_project_skill
codex project skill dir: $codex_project_skill
TXT
}

cat_json() {
  cat <<JSON
{
  "os": "$os",
  "arch": "$arch",
  "commands": {
    "brew": $(has brew),
    "cargo": $(has cargo),
    "curl": $(has curl),
    "python3": $(has python3),
    "pipx": $(has pipx),
    "pip": $(has pip),
    "npm": $(has npm),
    "npx": $(has npx),
    "bun": $(has bun),
    "docker": $(has docker),
    "claude": $(has claude),
    "codex": $(has codex)
  },
  "paths": {
    "claude_project_skill_dir": "$claude_project_skill",
    "codex_project_skill_dir": "$codex_project_skill"
  }
}
JSON
}

if $json; then
  cat_json
else
  cat_text
fi
