#!/usr/bin/env bash
set -euo pipefail

check() {
  local label="$1"
  shift
  if "$@" >/dev/null 2>&1; then
    echo "OK    $label"
  else
    echo "MISS  $label"
  fi
}

check "rtk command" command -v rtk
if command -v rtk >/dev/null 2>&1; then
  rtk --version || true
  rtk init --show || true
fi

check "code-review-graph command" command -v code-review-graph
if command -v code-review-graph >/dev/null 2>&1; then
  code-review-graph --help >/dev/null || true
  code-review-graph status || true
fi

if command -v repomix >/dev/null 2>&1; then
  echo "OK    repomix command"
  repomix --version || repomix --help >/dev/null || true
elif command -v npx >/dev/null 2>&1; then
  echo "INFO  repomix may be available via npx"
  npx repomix@latest --version || true
else
  echo "MISS  repomix command"
fi

check "gitingest command" command -v gitingest
if command -v gitingest >/dev/null 2>&1; then
  gitingest --help >/dev/null || true
fi
