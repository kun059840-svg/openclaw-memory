# OpenClaw 记忆系统 v3.0 - 单 Agent 版

**适用**: 单个 Agent 配置  
**来源**: 01号派大星系统  
**版本**: v3.0 (Single Agent)  
**日期**: 2026-03-09

---

## 📦 包内容

```
memory-system-single/
├── README.md                 # 本说明文档
├── DEPLOY.md                 # 部署指南
├── core/                     # 核心记忆文件
│   ├── AGENTS.md            # 执行标准
│   ├── IDENTITY.md          # Agent 身份
│   ├── USER.md              # 用户信息
│   ├── SOUL.md              # 性格/行为准则
│   ├── MEMORY.md            # 长期记忆
│   ├── BOOTSTRAP.md         # 首次启动引导
│   ├── HEARTBEAT.md         # 周期检查清单
│   └── TOOLS.md             # 工具配置
├── scripts/                  # 同步脚本
│   ├── memory-sync.sh       # 记忆同步
│   └── check.sh             # 状态检查
└── example/                  # 示例
    └── 2026-03-09.md
```

---

## 🚀 快速部署

### 1. 复制到 Agent 目录

```bash
# 假设你的 Agent 目录是 main
cp -r memory-system-single/core/* ~/.openclaw/agents/main/
mkdir -p ~/.openclaw/agents/main/{memory,backups,scripts}
cp memory-system-single/scripts/* ~/.openclaw/agents/main/scripts/
chmod +x ~/.openclaw/agents/main/scripts/*.sh
```

### 2. 个性化配置

编辑 `IDENTITY.md`：
```markdown
- **Name:** 你的Agent名字
- **Creature:** AI助手
- **Vibe:** 性格描述
- **Emoji:** ⭐
```

编辑 `USER.md`：
```markdown
- **Name:** 用户名
- **Timezone:** GMT+8
```

### 3. 启动同步

```bash
cd ~/.openclaw/agents/main
./scripts/memory-sync.sh start
```

---

## 📋 核心原则

1. **文件即记忆** — 没有 mental notes
2. **主动不等待** — 先检查后行动
3. **效率优先** — API > CLI > Skill > 浏览器
4. **安全第一** — 私有数据不外泄

---

## 🛡️ 记忆保护

| 层级 | 位置 | 方式 |
|------|------|------|
| L1 | `~/.openclaw/agents/main/` | 本地工作区 |
| L2 | `backups/` | 本地备份 |
| L3 | `.git/` | Git版本 |
| L4 | `~/Library/Mobile Documents/...` | iCloud同步 (Mac) |

---

## 🔧 管理命令

```bash
# 检查记忆状态
./scripts/check.sh

# 手动同步
./scripts/memory-sync.sh sync

# 查看同步日志
tail -f ~/.openclaw/logs/memory-sync.log
```

---

详细部署步骤见 `DEPLOY.md`

*打包: 2026-03-09 by 派大星*
