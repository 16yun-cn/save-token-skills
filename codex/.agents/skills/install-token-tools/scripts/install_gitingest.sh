#!/usr/bin/env bash
set -euo pipefail

method="auto"      # auto|pipx|pip
server="no"        # yes|no

while [[ $# -gt 0 ]]; do
  case "$1" in
    --method) method="$2"; shift 2 ;;
    --server) server="$2"; shift 2 ;;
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
    pipx install gitingest 2>/dev/null || pipx upgrade gitingest
    ;;
  pip)
    if [[ "$server" == "yes" ]]; then
      python3 -m pip install --user 'gitingest[server]'
    else
      python3 -m pip install --user gitingest
    fi
    ;;
  none)
    echo "Need pipx or python3/pip to install Gitingest." >&2
    exit 1
    ;;
  *)
    echo "Unsupported method: $chosen" >&2
    exit 2
    ;;
esac

gitingest --help >/dev/null

echo "Gitingest install flow completed."
