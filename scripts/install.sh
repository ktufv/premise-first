#!/usr/bin/env bash
# 把 premise-first skill 安装到各 AI 工具的 skills 目录（macOS / Linux）。
# 用法：
#   ./scripts/install.sh                      # 全部工具（用户级）
#   ./scripts/install.sh claude codex         # 只装指定的
#   ./scripts/install.sh --project [路径]     # 装到项目目录（默认当前目录）
#   ./scripts/install.sh --force workbuddy    # 覆盖已有安装（默认先备份）
# 目标：claude codex antigravity antigravity-legacy deepseek workbuddy universal all
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC="$SCRIPT_DIR/../skills/premise-first"
[ -f "$SRC/SKILL.md" ] || { echo "找不到 skill 源文件：$SRC/SKILL.md（请在解压后的仓库根目录运行）" >&2; exit 1; }

PROJECT=0; PROJECT_PATH="."; FORCE=0; TARGETS=()
while [ $# -gt 0 ]; do
  case "$1" in
    --project) PROJECT=1; if [ $# -gt 1 ] && [[ "$2" != --* ]]; then PROJECT_PATH="$2"; shift; fi ;;
    --force) FORCE=1 ;;
    *) TARGETS+=("$1") ;;
  esac
  shift
done
[ ${#TARGETS[@]} -eq 0 ] && TARGETS=(all)
for t in "${TARGETS[@]}"; do
  if [ "$t" = "all" ]; then TARGETS=(claude codex antigravity deepseek workbuddy); break; fi
done

dest_root() {
  if [ "$PROJECT" -eq 1 ]; then
    case "$1" in
      claude) echo "$PROJECT_PATH/.claude/skills" ;;
      codex|antigravity|universal) echo "$PROJECT_PATH/.agents/skills" ;;
      antigravity-legacy) echo "$PROJECT_PATH/.agent/skills" ;;
      deepseek) echo "$PROJECT_PATH/.dsh/skills" ;;
      workbuddy) echo "$PROJECT_PATH/.workbuddy/skills" ;;
      *) return 1 ;;
    esac
  else
    case "$1" in
      claude) echo "$HOME/.claude/skills" ;;
      codex|universal) echo "$HOME/.agents/skills" ;;
      antigravity) echo "$HOME/.gemini/config/skills" ;;
      antigravity-legacy) echo "$HOME/.gemini/antigravity/skills" ;;
      deepseek) echo "$HOME/.dsh/skills" ;;
      workbuddy) echo "$HOME/.workbuddy/skills" ;;
      *) return 1 ;;
    esac
  fi
}

hint() {
  case "$1" in
    claude) echo "Claude Code 里输入 /skills 查看，或 /premise-first 调用" ;;
    codex) echo "Codex 里输入 /skills 查看，或 \$premise-first 调用" ;;
    antigravity) echo "反重力里新开对话，输入 /premise-first 调用" ;;
    deepseek) echo "DeepSeek Harness 输入 /premise-first 调用" ;;
    workbuddy) echo "重启 WorkBuddy 后在技能已安装列表确认；也可界面上传 premise-first-skill.zip" ;;
    *) echo "" ;;
  esac
}

DONE=""
for t in "${TARGETS[@]}"; do
  if ! ROOT="$(dest_root "$t")"; then
    echo "未知目标：$t，跳过" >&2; continue
  fi
  DEST="$ROOT/premise-first"
  case " $DONE " in *" $DEST "*) echo "[$t] 与已安装目标共用目录，跳过：$DEST"; continue ;; esac
  DONE="$DONE $DEST"
  mkdir -p "$ROOT"
  if [ -e "$DEST" ]; then
    if [ "$FORCE" -eq 1 ]; then rm -rf "$DEST";
    else BAK="$DEST.bak-$(date +%Y%m%d-%H%M%S)"; mv "$DEST" "$BAK"; echo "[$t] 已有安装已备份到：$BAK"; fi
  fi
  cp -R "$SRC" "$DEST"
  echo "[$t] 已安装 -> $DEST"
  H="$(hint "$t")"; [ -n "$H" ] && echo "       验证：$H"
done
echo "完成。"
