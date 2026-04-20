# Token Tools Installer 技能包

这个仓库提供 `install-token-tools` 技能的两套打包版本，分别面向
**Codex** 和 **Claude Code**。

这个技能帮助代理完成以下事情：
- 先询问一组简短的安装配置问题；
- 检测当前本地环境；
- 为 **RTK**、**code-review-graph**、**Repomix** 和 **Gitingest**
  选择文档中明确支持的安装路径；
- 在适用时应用配置变更；
- 最后执行安装验证。

英文说明见 [README.md](README.md)。

## 仓库结构

- `codex/.agents/skills/install-token-tools/`
- `claude/.claude/skills/install-token-tools/`
- `shared/examples/AGENTS.md.example`
- `shared/examples/CLAUDE.md.example`

每个技能打包目录都包含：
- `SKILL.md`
- `scripts/detect_env.sh`
- `scripts/install_rtk.sh`
- `scripts/install_code_review_graph.sh`
- `scripts/install_repomix.sh`
- `scripts/install_gitingest.sh`
- `scripts/verify_install.sh`
- `references/install-matrix.md`

`shared/examples/` 下的文件是可选模板。如果你希望目标仓库里的代理更快
发现并使用这个技能，可以把这些模板复制进去作为项目说明。

## 安装到项目仓库

### Codex

```bash
mkdir -p .agents/skills
cp -R codex/.agents/skills/install-token-tools .agents/skills/
```

Codex 会从 `.agents/skills` 目录发现项目技能。

可选模板：

```bash
cp shared/examples/AGENTS.md.example AGENTS.md
```

### Claude Code

```bash
mkdir -p .claude/skills
cp -R claude/.claude/skills/install-token-tools .claude/skills/
```

Claude Code 会从 `.claude/skills/<skill-name>/SKILL.md` 发现项目技能。

可选模板：

```bash
cp shared/examples/CLAUDE.md.example CLAUDE.md
```

## 安装到个人目录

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

## 推荐使用方式

复制到正确目录后：

- 在 **Codex** 中，可以直接按技能名调用，或者让 Codex 在相关任务中自动选用。
- 在 **Claude Code** 中，可以执行 `/install-token-tools`，也可以让 Claude 自动使用。

## 说明

- 打包后的脚本只走上游项目文档中明确支持的安装路径。
- 对 **Codex** 的 RTK 配置采取保守策略，因为公开文档明确写了
  `rtk init -g --codex`，但自动补丁相关说明主要集中在 Claude Code 场景。
- `code-review-graph` 的自动化安装体验最好，因为它的 `install` 命令可以识别
  支持的平台并写入对应的 MCP 配置。
