---
name: agent-home
description: 在新设备上恢复用户的 AI Agent 环境：克隆 agent-home 仓库，安装全局指令和 Skills，并引导配置 MCP、CI 与带密钥的设置。Use when the user provides the agent-home repo link or asks to set up or restore their AI agent environment on a new machine.
---

# Agent Home Bootstrap

## 何时使用

- 用户在新设备上给出 `https://github.com/stophemo/agent-home`，要求恢复环境。
- 用户要求把 agent-home 里的配置、Skills、MCP、规则应用到当前机器。
- 用户换了电脑，想按原来的使用习惯快速搭好 Agent 环境。

## 原则

- **先读再执行**。不要直接运行没读过的脚本。
- **改前备份**。已有配置先备份，再建立 symlink。
- **不碰密钥**。不要生成、复制、猜测或提交 token、密码、cookie；带密钥的配置让用户手动填。
- **公开仓库**。不要把公司内部地址、客户数据、未公开项目信息写进仓库。
- **先确认再修改**。执行前告诉用户会改哪些路径，得到确认后再继续。

## 流程

1. 确认系统、`$HOME`、是否已经 clone 过 agent-home，以及本机安装了哪些 Agent（Pi / Claude Code / Codex）。
2. 读取仓库里的这些文件：
   - `README.md`
   - `bootstrap/install.sh`
   - `configs/README.md`
   - `mcp/README.md`
3. 如果还没有仓库，克隆到合适的位置；已经存在则先 `git pull`：

   ```bash
   git clone https://github.com/stophemo/agent-home.git ~/Documents/project/agent-home
   ```

4. 运行 bootstrap：

   ```bash
   ~/Documents/project/agent-home/bootstrap/install.sh
   ```

   脚本会备份已有文件，再为全局指令和 Skills 建立 symlink。

5. 验证链接：

   ```bash
   readlink -f ~/.pi/agent/AGENTS.md
   readlink -f ~/.claude/CLAUDE.md
   readlink -f ~/.codex/AGENTS.md
   readlink -f ~/.agents/skills/github-release
   ```

   这些路径应指向 agent-home 仓库内的文件。

6. 处理带密钥的配置。只列出字段和来源，不要写入真实值：
   - `settings.json` / `config.toml`
   - `auth.json`
   - `mcp.json`
   - 其他本机专用配置

7. 汇报：
   - 已恢复的配置和 Skills
   - 需要用户手动填写的配置
   - 未安装或跳过的 Agent

## 不要做

- 不要把整个 agent-home 仓库 symlink 到 `~/.agents/skills/agent-home`。根目录是 bootstrap skill，日常 Skill 在 `skills/` 下；整仓链接会造成嵌套 Skill 重复发现。
- 不要覆盖已有配置而不备份。
- 不要替用户填写或提交密钥。
- 不要在未确认的情况下修改 shell、编辑器或系统级配置。

## 相关文件

- 日常 Skills：`skills/`
- 全局指令：`configs/`
- MCP：`mcp/`
- CI：`ci/`
- 规则：`rules/`
