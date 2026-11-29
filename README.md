# Agent Home

我的 AI Agent 环境仓库：跨设备保存配置、Skills、MCP、规则和可复用 CI。

目标：换电脑时 clone + bootstrap，快速恢复自己的工作方式。

## 目录

```text
SKILL.md     新设备恢复环境的 bootstrap skill
configs/     各 Agent 的全局配置
skills/      Agent Skills
mcp/         MCP server 说明与无凭据模板
rules/       跨项目通用规则
ci/          可复用 CI 模板
bootstrap/   新设备安装脚本
```

当前已有：

- `skills/github-release/`：GitHub Release 标题、安装说明和更新内容模板。

## 新设备

```bash
git clone https://github.com/stophemo/agent-home.git ~/Documents/project/agent-home
~/Documents/project/agent-home/bootstrap/install.sh
```

脚本会为全局指令和 Skills 建立 symlink。带密钥的配置不会自动恢复，按下面两个文件手动处理：

- `configs/README.md`
- `mcp/README.md`

## 用 AI 恢复环境

仓库根目录的 `SKILL.md` 是 bootstrap skill。新设备上可以直接把仓库链接发给 AI，让它按 skill 读取并恢复：

```text
这是我的 AI Agent 环境仓库：
https://github.com/stophemo/agent-home

请先读取仓库根目录的 SKILL.md，然后在这台新设备上帮我恢复环境。
执行前先说明会改哪些文件；涉及密钥的配置让我手动填。
```

也可以直接读取：

```text
https://raw.githubusercontent.com/stophemo/agent-home/main/SKILL.md
```

日常 Skill 在 `skills/` 下，不包含这个 bootstrap skill；不要整仓链接到 `~/.agents/skills/agent-home`。

## 安全边界

这是公开仓库，不要提交：

- API key、token、cookie、私钥
- `auth.json`、`.env`、带凭据的 `mcp.json`
- 公司内部地址、客户数据、未公开项目信息

需要记录带密钥的配置时，提交 `.example` 或只写说明，实际值留在本机密钥管理器。

## 全局触发规则

`configs/` 里的全局指令已经包含 GitHub Release 的触发规则。核心内容是：

```markdown
## GitHub Release

发布或修改 GitHub Release 前，先加载 `github-release` skill（`~/.agents/skills/github-release/SKILL.md`）。Release 标题、安装说明和更新内容结构以该 skill 为准；用户未明确确认前，不要发布、删除或覆盖资产。
```

## 新增 Skill

1. 新建 `skills/<name>/SKILL.md`，按 Agent Skills 规范写 frontmatter。
2. 执行 `bootstrap/install.sh`，或手动把该目录 symlink 到 `~/.agents/skills/<name>`。
3. 需要 Claude Code / Codex 也能用时，再链接到各自的 `skills/` 目录。
4. 如果该 skill 需要“每次都要先加载”的触发条件，把一小段规则写进 `configs/` 里对应的全局指令。

## 新增规则

`rules/` 放跨项目规则。每条规则一个 Markdown 文件，文件名使用英文短横线。规则不会自动生效，需要时写进 `configs/` 或在项目里按需加载。

## 更新

```bash
git -C ~/Documents/project/agent-home pull
```

因为本机使用的是 symlink，拉取后各 Agent 会直接读到新内容。
