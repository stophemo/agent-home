#!/usr/bin/env bash
# 把 agent-home 里的全局指令和 Skills 链接到本机 Agent 配置目录。

set -euo pipefail

REPO_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." >/dev/null 2>&1 && pwd -P)"

link_path() {
    local source="$1"
    local target="$2"

    mkdir -p "$(dirname -- "$target")"

    if [[ -L "$target" ]]; then
        ln -sfn "$source" "$target"
        printf '更新链接：%s -> %s\n' "$target" "$source"
    elif [[ -e "$target" ]]; then
        local backup="${target}.bak.$(date +%Y%m%d-%H%M%S)"
        mv -- "$target" "$backup"
        ln -s "$source" "$target"
        printf '备份并链接：%s -> %s（原文件：%s）\n' "$target" "$source" "$backup"
    else
        ln -s "$source" "$target"
        printf '创建链接：%s -> %s\n' "$target" "$source"
    fi
}

link_path "$REPO_DIR/configs/pi/AGENTS.md" "$HOME/.pi/agent/AGENTS.md"
link_path "$REPO_DIR/configs/claude/CLAUDE.md" "$HOME/.claude/CLAUDE.md"
link_path "$REPO_DIR/configs/codex/AGENTS.md" "$HOME/.codex/AGENTS.md"

mkdir -p "$HOME/.agents/skills" "$HOME/.claude/skills" "$HOME/.codex/skills"

for skill_dir in "$REPO_DIR"/skills/*/; do
    [[ -f "$skill_dir/SKILL.md" ]] || continue
    skill_dir="${skill_dir%/}"
    name="$(basename -- "$skill_dir")"

    link_path "$skill_dir" "$HOME/.agents/skills/$name"
    link_path "$HOME/.agents/skills/$name" "$HOME/.claude/skills/$name"
    link_path "$HOME/.agents/skills/$name" "$HOME/.codex/skills/$name"
done

cat <<'EOF'

完成。还需要手动处理：
- configs/README.md：带密钥的 settings / auth 配置
- mcp/README.md：MCP server 凭据和本机专用地址
- ci/README.md：按项目复制 CI 模板
EOF
