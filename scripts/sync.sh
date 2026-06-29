#!/usr/bin/env bash
#
# 将本仓库 projects/<project>/<skill>/ 下的技能同步到本机 Cursor 个人技能目录。
# 遍历 projects/ 下每个项目文件夹（以 _ 开头的会被跳过，如 _template），
# 把每个技能文件夹复制到 ~/.cursor/skills/<skill>。
#
# 用法:
#   ./scripts/sync.sh            # 同步到 ~/.cursor/skills
#   ./scripts/sync.sh --codex    # 同时同步到 ~/.codex/skills
#   ./scripts/sync.sh --dry-run  # 只预演，不写入

set -euo pipefail

CODEX=0
DRYRUN=0
for arg in "$@"; do
  case "$arg" in
    --codex)   CODEX=1 ;;
    --dry-run) DRYRUN=1 ;;
    *) echo "未知参数: $arg" >&2; exit 1 ;;
  esac
done

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(dirname "$SCRIPT_DIR")"
PROJECTS_DIR="$REPO_ROOT/projects"

if [ ! -d "$PROJECTS_DIR" ]; then
  echo "找不到 projects 目录: $PROJECTS_DIR" >&2
  exit 1
fi

TARGETS=("$HOME/.cursor/skills")
if [ "$CODEX" -eq 1 ]; then
  TARGETS+=("$HOME/.codex/skills")
fi

for t in "${TARGETS[@]}"; do
  if [ ! -d "$t" ]; then
    echo "创建目录: $t"
    [ "$DRYRUN" -eq 0 ] && mkdir -p "$t"
  fi
done

count=0
for projdir in "$PROJECTS_DIR"/*/; do
  project="$(basename "$projdir")"
  case "$project" in _*) continue ;; esac
  for skilldir in "$projdir"*/; do
    [ -d "$skilldir" ] || continue
    skill="$(basename "$skilldir")"
    for t in "${TARGETS[@]}"; do
      dest="$t/$skill"
      echo "[$project] $skill  ->  $dest"
      if [ "$DRYRUN" -eq 0 ]; then
        rm -rf "$dest"
        cp -R "$skilldir" "$dest"
      fi
      count=$((count + 1))
    done
  done
done

echo ""
echo "完成，共同步 $count 个技能副本。重启 Cursor 后即可在 Customize -> Skills 看到。"
[ "$DRYRUN" -eq 1 ] && echo "（这是 --dry-run 预演，未实际写入）"
