# Install Matrix

This file summarizes the documented installation paths used by the skill.

## RTK

Sources:
- https://github.com/rtk-ai/rtk
- https://github.com/rtk-ai/rtk/blob/master/INSTALL.md
- https://github.com/rtk-ai/rtk/blob/master/hooks/README.md

Documented paths used by this skill:
- Homebrew: `brew install rtk`
- Quick install: `curl -fsSL https://raw.githubusercontent.com/rtk-ai/rtk/refs/heads/master/install.sh | sh`
- Cargo: `cargo install --git https://github.com/rtk-ai/rtk`
- Claude Code global init: `rtk init -g`
- Codex global init: `rtk init -g --codex`
- Verify: `rtk --version`, `rtk init --show`

## code-review-graph

Sources:
- https://github.com/tirth8205/code-review-graph

Documented paths used by this skill:
- Install: `pip install code-review-graph`
- Alternative: `pipx install code-review-graph`
- Configure supported platforms: `code-review-graph install`
- Specific platform: `code-review-graph install --platform codex` or `--platform claude-code`
- Build graph: `code-review-graph build`

## Repomix

Sources:
- https://github.com/yamadashy/repomix
- https://github.com/yamadashy/repomix/blob/main/README.md
- https://github.com/yamadashy/repomix/blob/main/llms-install.md

Documented paths used by this skill:
- No-install usage: `npx repomix@latest`
- npm: `npm install -g repomix`
- bun: `bun add -g repomix`
- Homebrew: `brew install repomix`
- MCP style launch: `npx -y repomix --mcp`

## Gitingest

Sources:
- https://github.com/coderamp-labs/gitingest

Documented paths used by this skill:
- Install: `pip install gitingest`
- Self-host extras: `pip install gitingest[server]`
- Preferred isolated install: `pipx install gitingest`
- CLI usage: `gitingest /path/to/directory`
- URL usage: `gitingest https://github.com/coderamp-labs/gitingest`
- Docker self-host: `docker build -t gitingest . && docker run -d --name gitingest -p 8000:8000 gitingest`
