# GitHub Release Skill

私有 Agent Skill：统一 GitHub Release 的标题、安装说明和更新内容结构。

## 新设备安装

```bash
git clone git@github.com:stophemo/github-release-skill.git ~/.agents/skills/github-release
ln -s ~/.agents/skills/github-release ~/.claude/skills/github-release
ln -s ~/.agents/skills/github-release ~/.codex/skills/github-release
```

Pi 直接扫描 `~/.agents/skills`，不需要额外链接。不要分别克隆到 `~/.claude/skills` 或 `~/.codex/skills`，那里只放 symlink，保持单一来源。

## 全局触发规则

把下面这段加入各 Agent 的全局指令：

- Pi：`~/.pi/agent/AGENTS.md`
- Claude Code：`~/.claude/CLAUDE.md`
- Codex：`~/.codex/AGENTS.md`

```markdown
## GitHub Release

发布或修改 GitHub Release 前，先加载 `github-release` skill（`~/.agents/skills/github-release/SKILL.md`）。Release 标题、安装说明和更新内容结构以该 skill 为准；用户未明确确认前，不要发布、删除或覆盖资产。
```

## 更新

```bash
git -C ~/.agents/skills/github-release pull
```

## 文件

```text
SKILL.md
references/release-notes-template.md
```
