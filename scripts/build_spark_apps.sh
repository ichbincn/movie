#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$ROOT_DIR/scripts/env/bigdata_env.sh"

TARGET_DIR="$ROOT_DIR/spark/target"
CLASSES_DIR="$TARGET_DIR/classes"
JAR_FILE="$TARGET_DIR/movie-recommend-spark.jar"
MYSQL_JAR="$ROOT_DIR/tools/jars/mysql-connector-j-8.0.33.jar"

mkdir -p "$CLASSES_DIR"
find "$CLASSES_DIR" -type f -delete

SPARK_JARS="$(find "$SPARK_HOME/jars" -name '*.jar' | tr '\n' ':')"
COMPILE_CP="${SPARK_JARS}${MYSQL_JAR}"

echo "== 编译 Spark Scala 程序 =="
java -cp "$SPARK_HOME/jars/scala-compiler-2.11.12.jar:$SPARK_HOME/jars/scala-library-2.11.12.jar:$SPARK_HOME/jars/scala-reflect-2.11.12.jar" \
  scala.tools.nsc.Main \
  -classpath "$COMPILE_CP" \
  -d "$CLASSES_DIR" \
  "$ROOT_DIR"/spark/src/main/scala/com/movie/recommend/*.scala

echo "== 打包 jar =="
jar cf "$JAR_FILE" -C "$CLASSES_DIR" .

echo "构建完成：$JAR_FILE"

