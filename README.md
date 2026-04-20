# Token Tools Installer Skill Bundle

This repository packages the `install-token-tools` skill for both **Codex** and
**Claude Code**.

The skill helps an agent:
- ask a short setup questionnaire,
- detect the local environment,
- choose a documented installation path for **RTK**, **code-review-graph**,
  **Repomix**, and **Gitingest**,
- apply supported configuration when appropriate,
- verify the result.

For Chinese documentation, see [README.zh-CN.md](README.zh-CN.md).

## Repository layout

- `codex/.agents/skills/install-token-tools/`
- `claude/.claude/skills/install-token-tools/`
- `shared/examples/AGENTS.md.example`
- `shared/examples/CLAUDE.md.example`

Each packaged skill contains:
- `SKILL.md`
- `scripts/detect_env.sh`
- `scripts/install_rtk.sh`
- `scripts/install_code_review_graph.sh`
- `scripts/install_repomix.sh`
- `scripts/install_gitingest.sh`
- `scripts/verify_install.sh`
- `references/install-matrix.md`

The files under `shared/examples/` are optional templates you can copy into a
target repository if you want lightweight project instructions that point agents
to this skill.

## Quick install into a repository

### Codex

```bash
mkdir -p .agents/skills
cp -R codex/.agents/skills/install-token-tools .agents/skills/
```

Codex discovers repo skills from `.agents/skills`.

Optional project instruction template:

```bash
cp shared/examples/AGENTS.md.example AGENTS.md
```

### Claude Code

```bash
mkdir -p .claude/skills
cp -R claude/.claude/skills/install-token-tools .claude/skills/
```

Claude Code discovers project skills from `.claude/skills/<skill-name>/SKILL.md`.

Optional project memory template:

```bash
cp shared/examples/CLAUDE.md.example CLAUDE.md
```

## Personal install

### Codex

```bash
mkdir -p ~/.agents/skills
cp -R codex/.agents/skills/install-token-tools ~/.agents/skills/
```

### Claude Code

```bash
mkdir -p ~/.claude/skills
cp -R claude/.claude/skills/install-token-tools ~/.claude/skills/
```

## Recommended use

After copying the skill into the correct directory:

- In **Codex**, invoke the skill by name or let Codex pick it when the task
  matches.
- In **Claude Code**, run `/install-token-tools` or let Claude use it
  automatically.

## Notes

- The packaged scripts follow documented install paths from each upstream
  project.
- RTK setup stays conservative for **Codex** because the public docs clearly
  document `rtk init -g --codex`, while Claude-specific patch automation is
  better documented than Codex-specific patch automation.
- `code-review-graph` has the cleanest automated install flow of the four
  because its own `install` command can auto-detect supported platforms and
  write MCP configuration for them.
