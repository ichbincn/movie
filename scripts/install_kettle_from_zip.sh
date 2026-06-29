#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DOWNLOAD_DIR="$ROOT_DIR/downloads"
TOOLS_DIR="$ROOT_DIR/tools"

ZIP_FILE="$(find "$DOWNLOAD_DIR" -maxdepth 1 -type f \( -iname 'pdi-ce-*.zip' -o -iname '*data-integration*.zip' -o -iname '*kettle*.zip' \) | head -n 1)"

if [ -z "${ZIP_FILE:-}" ]; then
  echo "未找到 Kettle/PDI 安装包。"
  echo "请将 pdi-ce-*.zip 或 data-integration*.zip 放到 downloads/ 目录后重试。"
  exit 1
fi

echo "== 使用安装包：$ZIP_FILE =="
unzip -q "$ZIP_FILE" -d "$TOOLS_DIR"

if [ -x "$TOOLS_DIR/data-integration/spoon.sh" ]; then
  echo "Kettle/PDI 安装完成：$TOOLS_DIR/data-integration"
  echo "启动命令："
  echo "cd $TOOLS_DIR/data-integration && ./spoon.sh"
else
  echo "已解压，但没有找到 $TOOLS_DIR/data-integration/spoon.sh"
  echo "请检查 zip 包内部目录名称。"
  find "$TOOLS_DIR" -maxdepth 3 -name spoon.sh -print
fi

