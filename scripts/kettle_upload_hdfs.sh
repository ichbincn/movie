#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="/home/neo/Desktop/movie"
source "$ROOT_DIR/scripts/env/bigdata_env.sh"

TARGET_DIR="/movie-recommend/kettle-input"

echo "== Kettle upload demo: prepare HDFS directory =="
hdfs dfs -mkdir -p "$TARGET_DIR"

echo "== Kettle upload demo: upload MovieLens CSV files =="
hdfs dfs -put -f "$ROOT_DIR"/ml-latest-small/*.csv "$TARGET_DIR/"

echo "== Kettle upload demo: list uploaded files =="
hdfs dfs -ls "$TARGET_DIR"
