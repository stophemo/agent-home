# Configs

各 Agent 的全局配置。`bootstrap/install.sh` 会建立这些链接：

```text
configs/pi/AGENTS.md       -> ~/.pi/agent/AGENTS.md
configs/claude/CLAUDE.md   -> ~/.claude/CLAUDE.md
configs/codex/AGENTS.md    -> ~/.codex/AGENTS.md
```

只提交不含密钥的指令文件。以下文件不提交，需要时用 `.example` 或在本机手动配置：

- `settings.json`
- `auth.json`
- `config.toml`
- 带凭据的 `mcp.json`

如果是换设备后需要恢复的配置，在 README 里写清字段和来源，不要把真实 token 写进去。
