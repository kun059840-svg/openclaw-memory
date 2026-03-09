#!/bin/bash
# 一键安装 OpenClaw 记忆系统 v3.0
# 用法: curl -fsSL https://raw.githubusercontent.com/2golee/openclaw-memory/main/install.sh | bash

set -e

echo "🧠 OpenClaw Memory System v3.0"
echo "================================"

AGENT_DIR="${HOME}/.openclaw/agents/main"

# 检查 OpenClaw 目录
if [ ! -d "${HOME}/.openclaw" ]; then
    echo "❌ 未找到 OpenClaw 目录，请先安装 OpenClaw"
    exit 1
fi

# 创建目录
echo "📁 创建目录结构..."
mkdir -p "${AGENT_DIR}"/{memory,backups,scripts}

# 下载核心文件
echo "📥 下载记忆系统文件..."
BASE_URL="https://raw.githubusercontent.com/2golee/openclaw-memory/main"

cd "${AGENT_DIR}"

# 下载核心文件
for file in AGENTS.md IDENTITY.md USER.md SOUL.md MEMORY.md BOOTSTRAP.md HEARTBEAT.md TOOLS.md; do
    curl -fsSL "${BASE_URL}/core/${file}" -o "${file}" 2>/dev/null || echo "⚠️  ${file} 下载失败"
done

# 下载脚本
curl -fsSL "${BASE_URL}/scripts/memory-sync.sh" -o scripts/memory-sync.sh 2>/dev/null
chmod +x scripts/memory-sync.sh

# 初始化 Git
if [ ! -d ".git" ]; then
    echo "🌿 初始化 Git..."
    git init >/dev/null 2>&1
    git add . >/dev/null 2>&1
    git commit -m "Initial memory system setup" >/dev/null 2>&1
fi

# 检查状态
echo ""
echo "✅ 安装完成！"
echo ""
echo "📋 文件列表:"
ls -1 *.md 2>/dev/null | head -8

echo ""
echo "🚀 下一步:"
echo "1. 编辑 IDENTITY.md 设置你的身份"
echo "2. 编辑 USER.md 设置用户信息"
echo "3. 启动同步: ./scripts/memory-sync.sh start"
echo ""
echo "📖 详细说明: https://github.com/2golee/openclaw-memory"
