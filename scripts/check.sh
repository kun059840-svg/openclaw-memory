#!/bin/bash
# 记忆系统状态检查

AGENT_DIR="${HOME}/.openclaw/agents/main"

echo "🧠 记忆系统状态"
echo "================"

# 检查核心文件
echo ""
echo "📄 核心文件:"
for f in AGENTS.md IDENTITY.md USER.md SOUL.md MEMORY.md; do
    [ -f "${AGENT_DIR}/${f}" ] && echo "  ✅ $f" || echo "  ❌ $f"
done

# 检查目录
echo ""
echo "📁 目录:"
for d in memory backups scripts; do
    [ -d "${AGENT_DIR}/${d}" ] && echo "  ✅ $d/" || echo "  ❌ $d/"
done

# 统计记忆文件
echo ""
echo "📝 记忆文件:"
count=$(ls -1 "${AGENT_DIR}/memory"/*.md 2>/dev/null | wc -l)
echo "  共 ${count} 个"
ls -t "${AGENT_DIR}/memory"/*.md 2>/dev/null | head -3 | while read f; do
    echo "    - $(basename $f)"
done

# Git 状态
echo ""
echo "🌿 Git:"
cd "$AGENT_DIR" 2>/dev/null && git log --oneline -1 2>/dev/null || echo "  未初始化"

# 同步状态
echo ""
echo "☁️ 同步:"
[ -f "${HOME}/.openclaw/logs/memory-sync.pid" ] && kill -0 "$(cat ${HOME}/.openclaw/logs/memory-sync.pid)" 2>/dev/null && echo "  运行中" || echo "  未运行"

echo ""
echo "================"
