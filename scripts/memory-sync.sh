#!/bin/bash
# 记忆同步脚本
# 用法: ./memory-sync.sh [start|stop|status|sync]

AGENT_DIR="${HOME}/.openclaw/agents/main"
MEMORY_DIR="${AGENT_DIR}/memory"
BACKUP_DIR="${AGENT_DIR}/backups"
LOG_FILE="${HOME}/.openclaw/logs/memory-sync.log"
PID_FILE="${HOME}/.openclaw/logs/memory-sync.pid"

# iCloud 路径 (Mac)
ICLOUD_DIR="${HOME}/Library/Mobile Documents/com~apple~CloudDocs/OpenClaw备份"

mkdir -p "$(dirname "$LOG_FILE")" "$BACKUP_DIR"

log() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" | tee -a "$LOG_FILE"
}

start_daemon() {
    if [ -f "$PID_FILE" ] && kill -0 "$(cat "$PID_FILE")" 2>/dev/null; then
        log "已在运行 (PID: $(cat "$PID_FILE"))"
        return 0
    fi
    
    (
        echo $$ > "$PID_FILE"
        log "启动同步守护进程"
        while true; do
            if [ -d "$MEMORY_DIR" ]; then
                latest=$(ls -t "$MEMORY_DIR"/*.md 2>/dev/null | head -1)
                if [ -n "$latest" ]; then
                    cp "$latest" "$BACKUP_DIR/" 2>/dev/null
                    [ -d "$ICLOUD_DIR" ] && cp "$latest" "$ICLOUD_DIR/" 2>/dev/null
                    cd "$AGENT_DIR" && git add -A && git commit -m "sync: $(date '+%Y-%m-%d %H:%M:%S')" 2>/dev/null
                fi
            fi
            sleep 60
        done
    ) &
    log "守护进程已启动"
}

stop_daemon() {
    if [ -f "$PID_FILE" ]; then
        PID=$(cat "$PID_FILE")
        if kill -0 "$PID" 2>/dev/null; then
            kill "$PID" && rm -f "$PID_FILE"
            log "已停止"
        else
            rm -f "$PID_FILE"
            log "未运行"
        fi
    fi
}

status_daemon() {
    if [ -f "$PID_FILE" ] && kill -0 "$(cat "$PID_FILE")" 2>/dev/null; then
        log "运行中 (PID: $(cat "$PID_FILE"))"
    else
        log "未运行"
    fi
}

sync_now() {
    log "手动同步..."
    [ -d "$MEMORY_DIR" ] && cp "$MEMORY_DIR"/*.md "$BACKUP_DIR/" 2>/dev/null
    [ -d "$ICLOUD_DIR" ] && cp "$MEMORY_DIR"/*.md "$ICLOUD_DIR/" 2>/dev/null
    cd "$AGENT_DIR" && git add -A && git commit -m "manual: $(date)" 2>/dev/null
    log "完成"
}

case "$1" in
    start) start_daemon ;;
    stop) stop_daemon ;;
    status) status_daemon ;;
    sync) sync_now ;;
    *) echo "用法: $0 {start|stop|status|sync}" ;;
esac
