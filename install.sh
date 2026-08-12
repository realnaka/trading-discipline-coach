#!/usr/bin/env bash
#
# 交易纪律教练 Skill 安装脚本
# https://github.com/<your-name>/trading-discipline-coach
#
set -euo pipefail

SKILL_NAME="trading-discipline-coach"
SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/skills/${SKILL_NAME}"

# 默认装到全局 skills 目录；传入 --project 则装到当前项目
if [[ "${1:-}" == "--project" ]]; then
  DEST_ROOT=".cursor/skills"
  SCOPE="当前项目"
else
  DEST_ROOT="${HOME}/.cursor/skills"
  SCOPE="全局（所有项目可用）"
fi
DEST="${DEST_ROOT}/${SKILL_NAME}"

echo "交易纪律教练 · 安装"
echo "────────────────────────────────"
echo "  来源  : ${SRC}"
echo "  目标  : ${DEST}"
echo "  范围  : ${SCOPE}"
echo

if [[ ! -f "${SRC}/SKILL.md" ]]; then
  echo "✗ 找不到 ${SRC}/SKILL.md" >&2
  echo "  请在仓库根目录运行本脚本。" >&2
  exit 1
fi

if [[ -d "${DEST}" ]]; then
  read -r -p "目标目录已存在，覆盖？[y/N] " reply
  [[ "${reply}" =~ ^[Yy]$ ]] || { echo "已取消。"; exit 0; }
  rm -rf "${DEST}"
fi

mkdir -p "${DEST_ROOT}"
cp -R "${SRC}" "${DEST_ROOT}/"

echo "✓ 安装完成"
echo
echo "下一步："
echo "  1. 重启 Cursor（或新开一个会话）"
echo "  2. 试着说：「我想买 XX，现在能进吗」"
echo
echo "它问的第一个问题永远是：这一笔你最多愿意亏多少钱？"
echo
echo "⚠ 本 Skill 不构成投资建议。"
