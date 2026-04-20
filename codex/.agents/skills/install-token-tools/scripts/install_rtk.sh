#!/usr/bin/env bash
set -euo pipefail

method="auto"      # auto|brew|cargo|curl
agent="both"       # claude|codex|both
scope="global"     # global|project
patch="ask"        # yes|no|ask

while [[ $# -gt 0 ]]; do
  case "$1" in
    --method) method="$2"; shift 2 ;;
    --agent) agent="$2"; shift 2 ;;
    --scope) scope="$2"; shift 2 ;;
    --patch) patch="$2"; shift 2 ;;
    *) echo "Unknown arg: $1" >&2; exit 2 ;;
  esac
done

choose_method() {
  if [[ "$method" != "auto" ]]; then
    echo "$method"
    return
  fi
  if command -v brew >/dev/null 2>&1; then
    echo brew
  elif command -v cargo >/dev/null 2>&1; then
    echo cargo
  elif command -v curl >/dev/null 2>&1; then
    echo curl
  else
    echo none
  fi
}

install_binary() {
  local chosen
  chosen="$(choose_method)"
  case "$chosen" in
    brew)
      if command -v rtk >/dev/null 2>&1; then
        brew upgrade rtk || true
      else
        brew install rtk
      fi
      ;;
    cargo)
      cargo install --git https://github.com/rtk-ai/rtk
      ;;
    curl)
      curl -fsSL https://raw.githubusercontent.com/rtk-ai/rtk/refs/heads/master/install.sh | sh
      ;;
    none)
      echo "No supported RTK install method found. Need one of: brew, cargo, curl." >&2
      exit 1
      ;;
    *)
      echo "Unsupported RTK method: $chosen" >&2
      exit 2
      ;;
  esac
}

supports_auto_patch() {
  rtk init --help 2>/dev/null | grep -q -- '--auto-patch'
}

configure_claude() {
  if [[ "$scope" == "global" ]]; then
    if [[ "$patch" == "yes" ]] && supports_auto_patch; then
      rtk init -g --auto-patch
    elif [[ "$patch" == "no" ]]; then
      if supports_auto_patch; then
        rtk init -g --no-patch
      else
        rtk init -g
      fi
    else
      rtk init -g
    fi
  else
    rtk init
  fi
}

configure_codex() {
  if [[ "$scope" != "global" ]]; then
    echo "RTK's public docs explicitly document Codex with the global form: rtk init -g --codex" >&2
    echo "Skipping Codex project-local config. Binary install still completed." >&2
    return 0
  fi

  if [[ "$patch" == "yes" ]] && supports_auto_patch; then
    rtk init -g --codex --auto-patch || rtk init -g --codex
  else
    rtk init -g --codex
  fi
}

install_binary
rtk --version

case "$agent" in
  claude) configure_claude ;;
  codex) configure_codex ;;
  both)
    configure_claude
    configure_codex
    ;;
  *) echo "Unsupported agent: $agent" >&2; exit 2 ;;
esac

echo "RTK install flow completed."
