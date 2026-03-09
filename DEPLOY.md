# 单 Agent 记忆系统 - 部署指南

## 步骤1: 准备目录

```bash
# 创建 Agent 目录结构
mkdir -p ~/.openclaw/agents/main/{memory,backups,scripts}
```

## 步骤2: 复制核心文件

```bash
# 复制核心记忆文件
cp core/AGENTS.md ~/.openclaw/agents/main/
cp core/IDENTITY.md ~/.openclaw/agents/main/
cp core/USER.md ~/.openclaw/agents/main/
cp core/SOUL.md ~/.openclaw/agents/main/
cp core/MEMORY.md ~/.openclaw/agents/main/
cp core/BOOTSTRAP.md ~/.openclaw/agents/main/
cp core/HEARTBEAT.md ~/.openclaw/agents/main/
cp core/TOOLS.md ~/.openclaw/agents/main/

# 复制脚本
cp scripts/*.sh ~/.openclaw/agents/main/scripts/
chmod +x ~/.openclaw/agents/main/scripts/*.sh
```

## 步骤3: 配置身份

编辑 `~/.openclaw/agents/main/IDENTITY.md`：

```markdown
# IDENTITY.md - Who Am I?

- **Name:** [你的名字]
- **Creature:** AI助手
- **Vibe:** [性格特点]
- **Emoji:** [表情符号]
```

编辑 `~/.openclaw/agents/main/USER.md`：

```markdown
# USER.md - About Your Human

- **Name:** [用户名]
- **Timezone:** GMT+8
- **Notes:** [备注]
```

## 步骤4: 初始化 Git

```bash
cd ~/.openclaw/agents/main
git init
git add .
git commit -m "Initial memory system setup"
```

## 步骤5: 配置 iCloud 同步 (Mac 可选)

```bash
# 创建 iCloud 目录
mkdir -p ~/Library/Mobile\ Documents/com~apple~CloudDocs/OpenClaw备份

# 编辑 scripts/memory-sync.sh，设置 ICLOUD_DIR 路径
```

## 步骤6: 启动同步

```bash
cd ~/.openclaw/agents/main
./scripts/memory-sync.sh start

# 验证状态
./scripts/check.sh
```

## 验证清单

- [ ] 8个核心文件存在
- [ ] memory/ 目录可写
- [ ] backups/ 目录可写
- [ ] scripts/ 脚本可执行
- [ ] Git 已初始化
- [ ] 同步脚本运行中

部署完成！
