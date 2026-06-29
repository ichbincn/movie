#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$ROOT_DIR/scripts/env/bigdata_env.sh"

if [ ! -d "$ROOT_DIR/hadoop-data/namenode/current" ]; then
  echo "== 格式化 HDFS NameNode =="
  hdfs namenode -format -force
else
  echo "== NameNode 已格式化，跳过 =="
fi

echo "== 启动 HDFS =="
start-dfs.sh

echo "== 创建 HDFS 目录并上传数据 =="
hdfs dfs -mkdir -p /movie-recommend/input
hdfs dfs -put -f "$ROOT_DIR"/ml-latest-small/*.csv /movie-recommend/input/
hdfs dfs -ls /movie-recommend/input

echo "HDFS 数据上传完成。"

