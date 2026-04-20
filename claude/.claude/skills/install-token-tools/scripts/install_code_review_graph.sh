#!/usr/bin/env bash
set -euo pipefail

method="auto"        # auto|pipx|pip
platform="auto"      # auto|codex|claude-code|both
build_now="no"       # yes|no

while [[ $# -gt 0 ]]; do
  case "$1" in
    --method) method="$2"; shift 2 ;;
    --platform) platform="$2"; shift 2 ;;
    --build) build_now="$2"; shift 2 ;;
    *) echo "Unknown arg: $1" >&2; exit 2 ;;
  esac
done

choose_method() {
  if [[ "$method" != "auto" ]]; then
    echo "$method"
    return
  fi
  if command -v pipx >/dev/null 2>&1; then
    echo pipx
  elif command -v python3 >/dev/null 2>&1; then
    echo pip
  else
    echo none
  fi
}

chosen="$(choose_method)"
case "$chosen" in
  pipx)
    pipx install code-review-graph 2>/dev/null || pipx upgrade code-review-graph
    ;;
  pip)
    python3 -m pip install --user code-review-graph
    ;;
  none)
    echo "Need pipx or python3/pip to install code-review-graph." >&2
    exit 1
    ;;
  *)
    echo "Unsupported method: $chosen" >&2
    exit 2
    ;;
esac

case "$platform" in
  auto)
    code-review-graph install
    ;;
  both)
    code-review-graph install
    ;;
  codex|claude-code)
    code-review-graph install --platform "$platform"
    ;;
  *)
    echo "Unsupported platform: $platform" >&2
    exit 2
    ;;
esac

if [[ "$build_now" == "yes" ]]; then
  code-review-graph build
fi

code-review-graph --help >/dev/null

echo "code-review-graph install flow completed."
