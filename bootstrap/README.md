# Bootstrap

新设备初始化脚本。

如果用户把仓库链接发给 AI，AI 应先读取根目录的 `SKILL.md`，按那里的步骤确认和执行，不要直接运行脚本。

```bash
git clone https://github.com/stophemo/agent-home.git ~/Documents/project/agent-home
~/Documents/project/agent-home/bootstrap/install.sh
```

脚本会：

- 把 `configs/` 里的全局指令链接到各 Agent 的配置目录。
- 把 `skills/*` 链接到 `~/.agents/skills`、`~/.claude/skills` 和 `~/.codex/skills`。
- 遇到已存在的真实文件或目录时，先备份为 `.bak.<时间>`，再创建链接。

不会自动恢复带密钥的配置；按 `configs/README.md` 和 `mcp/README.md` 手动处理。
