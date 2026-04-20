---
name: install-token-tools
description: Install and configure RTK, code-review-graph, Repomix, and Gitingest for Claude Code, Codex, or both. Use this when the user wants an agent to ask a short setup questionnaire, detect the environment, choose documented installation commands, apply supported config changes, and verify the result. Do not use this for unrelated package troubleshooting.
---

# Install Token Tools

This skill installs and configures a token-saving toolchain built around:
- RTK
- code-review-graph
- Repomix
- Gitingest

You can invoke it directly with `/install-token-tools` or let Claude use it automatically when relevant.

## Trigger conditions

Use this skill when the user asks to:
- install any of the four tools,
- set them up for Claude Code, Codex, or both,
- automate the installation process,
- patch supported config files or hooks,
- verify the installation.

Do not use this skill for general package troubleshooting unless it directly blocks one of the four target tools.

## What you must ask first

If the user has not already answered them, ask these questions in one compact block:

1. Which agent target should I configure: `Claude Code`, `Codex`, or `both`?
2. Do you want `global/user-level` setup or `project-local` setup?
3. Installation style: `auto/recommended`, `prefer existing package managers only`, or `no global installs when possible`?
4. May I automatically patch supported config or hook files where the upstream installer supports it? `yes` or `no`
5. Should I build `code-review-graph` immediately after install? `yes` or `no`

If the user says “auto”, treat that as:
- target = both
- scope = global/user-level
- style = auto/recommended
- patch = yes
- build code-review-graph = no

## How to locate the bundled scripts

Before doing anything else, find the skill directory. Check these paths in order and use the first one that exists:

```bash
for d in \
  ./.claude/skills/install-token-tools \
  ./.agents/skills/install-token-tools \
  "$HOME/.claude/skills/install-token-tools" \
  "$HOME/.agents/skills/install-token-tools"
do
  if [ -d "$d" ]; then
    echo "$d"
    break
  fi
done
```

Save it as `SKILL_ROOT` and use:
- `"$SKILL_ROOT/scripts/detect_env.sh"`
- `"$SKILL_ROOT/scripts/install_rtk.sh"`
- `"$SKILL_ROOT/scripts/install_code_review_graph.sh"`
- `"$SKILL_ROOT/scripts/install_repomix.sh"`
- `"$SKILL_ROOT/scripts/install_gitingest.sh"`
- `"$SKILL_ROOT/scripts/verify_install.sh"`

## Required workflow

### 1. Detect the environment

Run:

```bash
"$SKILL_ROOT/scripts/detect_env.sh" --json
```

Use that output to decide which documented installer path is valid.

### 2. Choose installation methods conservatively

Use these rules.

#### RTK

Preferred documented order:
1. `brew install rtk`
2. `cargo install --git https://github.com/rtk-ai/rtk`
3. `curl -fsSL https://raw.githubusercontent.com/rtk-ai/rtk/refs/heads/master/install.sh | sh`

After installing the binary:
- verify with `rtk --version`
- for Claude Code global setup, prefer `rtk init -g`
- for Codex global setup, use `rtk init -g --codex`
- for Claude project-local setup, use `rtk init`
- for Codex project-local setup, the public RTK quick-start explicitly documents the global Codex form; if the user requested project-local Codex setup, explain that limitation and stop after binary install unless the user tells you to proceed experimentally

If automatic patching is allowed and the installed `rtk init --help` exposes `--auto-patch`, you may use it. Otherwise, use the documented init flow and handle prompts carefully.

#### code-review-graph

Preferred documented order:
1. `pipx install code-review-graph`
2. `python3 -m pip install --user code-review-graph`

Then configure:
- `code-review-graph install` for auto-detect / both
- `code-review-graph install --platform codex` for Codex only
- `code-review-graph install --platform claude-code` for Claude Code only

If the user asked to build immediately, run:

```bash
code-review-graph build
```

#### Repomix

If the user asked for “no global installs when possible”, prefer:

```bash
npx repomix@latest
```

Otherwise prefer documented installs in this order when available:
1. `brew install repomix`
2. `npm install -g repomix`
3. `bun add -g repomix`

Do not invent Python- or uv-based Repomix install paths.

#### Gitingest

Preferred documented order:
1. `pipx install gitingest`
2. `python3 -m pip install --user gitingest`

Only use `gitingest[server]` or Docker self-host instructions when the user explicitly asks for server mode.

### 3. Prefer the bundled helper scripts when they fit

Use the bundled scripts for deterministic steps.

Examples:

```bash
"$SKILL_ROOT/scripts/install_rtk.sh" --agent both --scope global --method auto --patch yes
"$SKILL_ROOT/scripts/install_code_review_graph.sh" --platform auto --method auto --build no
"$SKILL_ROOT/scripts/install_repomix.sh" --mode global --method auto
"$SKILL_ROOT/scripts/install_gitingest.sh" --method auto --server no
```

Adjust flags based on the user’s answers.

### 4. Verify everything

Always finish with:

```bash
"$SKILL_ROOT/scripts/verify_install.sh"
```

Also summarize:
- which package managers were used,
- which config files or hooks were modified,
- any tool that was only installed but not configured,
- any documented limitation you hit.

## Known caveats you should communicate

- RTK’s docs clearly document Claude Code global init and Codex global init, but the Claude-specific patch flow is better documented than the Codex-specific patch flow.
- `code-review-graph install` is the most automation-friendly step because it auto-detects supported platforms and writes MCP configuration for them.
- Repomix is often better left in ephemeral `npx` mode when the user dislikes global Node installs.
- Gitingest is a Python CLI first; only switch to server or Docker mode if the user explicitly asks.

## Output format

At the end, report in this format:

```markdown
## Installed
- RTK: <status>
- code-review-graph: <status>
- Repomix: <status>
- Gitingest: <status>

## Configuration changes
- <file or hook change>

## Verification
- <command result summary>

## Follow-up needed
- <anything manual or unresolved>
```
