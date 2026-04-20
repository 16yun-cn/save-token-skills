#!/usr/bin/env bash
set -euo pipefail

method="auto"      # auto|brew|npm|bun|npx
mode="global"      # global|ephemeral

while [[ $# -gt 0 ]]; do
  case "$1" in
    --method) method="$2"; shift 2 ;;
    --mode) mode="$2"; shift 2 ;;
    *) echo "Unknown arg: $1" >&2; exit 2 ;;
  esac
done

if [[ "$mode" == "ephemeral" ]]; then
  command -v npx >/dev/null 2>&1 || { echo "Need npx for ephemeral Repomix usage." >&2; exit 1; }
  npx repomix@latest --version
  echo "Repomix ephemeral mode is ready. Use: npx repomix@latest"
  exit 0
fi

choose_method() {
  if [[ "$method" != "auto" ]]; then
    echo "$method"
    return
  fi
  if command -v brew >/dev/null 2>&1; then
    echo brew
  elif command -v npm >/dev/null 2>&1; then
    echo npm
  elif command -v bun >/dev/null 2>&1; then
    echo bun
  elif command -v npx >/dev/null 2>&1; then
    echo npx
  else
    echo none
  fi
}

chosen="$(choose_method)"
case "$chosen" in
  brew)
    if command -v repomix >/dev/null 2>&1; then
      brew upgrade repomix || true
    else
      brew install repomix
    fi
    repomix --version || repomix --help >/dev/null
    ;;
  npm)
    npm install -g repomix
    repomix --version || repomix --help >/dev/null
    ;;
  bun)
    bun add -g repomix
    repomix --version || repomix --help >/dev/null
    ;;
  npx)
    npx repomix@latest --version
    echo "Repomix is available via npx only. Use: npx repomix@latest"
    ;;
  none)
    echo "Need one of: brew, npm, bun, or npx for Repomix." >&2
    exit 1
    ;;
  *)
    echo "Unsupported method: $chosen" >&2
    exit 2
    ;;
esac

echo "Repomix install flow completed."
