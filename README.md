# Agent Skills

个人 Agent Skills 与跨项目规则仓库。

## 目录

```text
skills/
  github-release/   GitHub Release 标题、安装说明和更新内容模板
rules/              跨项目通用规则
```

## 安装 Skill

Pi 直接扫描 `~/.agents/skills`；Claude Code 和 Codex 通过 symlink 共享同一份文件。

```bash
git clone https://github.com/stophemo/agent-skills.git ~/Documents/project/agent-skills

ln -s ~/Documents/project/agent-skills/skills/github-release ~/.agents/skills/github-release
ln -s ~/.agents/skills/github-release ~/.claude/skills/github-release
ln -s ~/.agents/skills/github-release ~/.codex/skills/github-release
```

clone 路径可以改，symlink 对准实际位置即可。不要分别克隆到 `~/.claude/skills` 或 `~/.codex/skills`，那里只放 symlink。

## 全局触发规则

把下面这段加入各 Agent 的全局指令：

- Pi：`~/.pi/agent/AGENTS.md`
- Claude Code：`~/.claude/CLAUDE.md`
- Codex：`~/.codex/AGENTS.md`

```markdown
## GitHub Release

发布或修改 GitHub Release 前，先加载 `github-release` skill（`~/.agents/skills/github-release/SKILL.md`）。Release 标题、安装说明和更新内容结构以该 skill 为准；用户未明确确认前，不要发布、删除或覆盖资产。
```

## 新增 Skill

1. 新建 `skills/<name>/SKILL.md`，按 Agent Skills 规范写 frontmatter。
2. 在 `~/.agents/skills/<name>` 建 symlink 指向该目录。
3. 需要时在 `~/.claude/skills/<name>` 和 `~/.codex/skills/<name>` 建同样的 symlink。
4. 如果该 skill 需要“每次都要先加载”的触发条件，再把一小段规则加到各 Agent 的全局指令里。

## 规则

`rules/` 放跨项目规则。每条规则一个 Markdown 文件，文件名使用英文短横线。规则不会自动生效，需要时在各 Agent 的全局指令中引用。

## 更新

```bash
git -C ~/Documents/project/agent-skills pull
```
