#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$ROOT_DIR/scripts/env/bigdata_env.sh"

spark-submit \
  --master local[*] \
  --jars "$ROOT_DIR/tools/jars/mysql-connector-j-8.0.33.jar" \
  --class com.movie.recommend.SparkSqlMysqlApp \
  "$ROOT_DIR/spark/target/movie-recommend-spark.jar"

