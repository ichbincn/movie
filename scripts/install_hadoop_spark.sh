#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DOWNLOAD_DIR="$ROOT_DIR/downloads"
TOOLS_DIR="$ROOT_DIR/tools"

HADOOP_VERSION="2.7.7"
SPARK_VERSION="2.4.8"

HADOOP_TGZ="hadoop-${HADOOP_VERSION}.tar.gz"
SPARK_TGZ="spark-${SPARK_VERSION}-bin-hadoop2.7.tgz"

HADOOP_URL="https://archive.apache.org/dist/hadoop/common/hadoop-${HADOOP_VERSION}/${HADOOP_TGZ}"
SPARK_URL="https://archive.apache.org/dist/spark/spark-${SPARK_VERSION}/${SPARK_TGZ}"

mkdir -p "$DOWNLOAD_DIR" "$TOOLS_DIR" "$ROOT_DIR/hadoop-data/namenode" "$ROOT_DIR/hadoop-data/datanode" "$ROOT_DIR/tmp"

download_if_missing() {
  local url="$1"
  local file="$2"
  if [ -f "$DOWNLOAD_DIR/$file" ] && ! tar -tzf "$DOWNLOAD_DIR/$file" >/dev/null 2>&1; then
    echo "== 发现不完整或损坏的 $file，删除后重新处理 =="
    rm -f "$DOWNLOAD_DIR/$file"
  fi

  if [ ! -f "$DOWNLOAD_DIR/$file" ]; then
    if [ "${SKIP_DOWNLOAD:-0}" = "1" ]; then
      echo "缺少 $DOWNLOAD_DIR/$file"
      echo "请先手动下载该文件到 downloads 目录，或不设置 SKIP_DOWNLOAD。"
      exit 1
    fi
    echo "== 下载 $file =="
    curl -L "$url" -o "$DOWNLOAD_DIR/$file"
  else
    echo "== 已存在 $file，跳过下载 =="
  fi
}

download_if_missing "$HADOOP_URL" "$HADOOP_TGZ"
download_if_missing "$SPARK_URL" "$SPARK_TGZ"

if [ ! -d "$TOOLS_DIR/hadoop-${HADOOP_VERSION}" ]; then
  echo "== 解压 Hadoop =="
  tar -xzf "$DOWNLOAD_DIR/$HADOOP_TGZ" -C "$TOOLS_DIR"
fi

if [ ! -d "$TOOLS_DIR/spark-${SPARK_VERSION}-bin-hadoop2.7" ]; then
  echo "== 解压 Spark =="
  tar -xzf "$DOWNLOAD_DIR/$SPARK_TGZ" -C "$TOOLS_DIR"
fi

echo "== 写入 Hadoop 配置 =="
cat > "$TOOLS_DIR/hadoop-${HADOOP_VERSION}/etc/hadoop/hadoop-env.sh" <<EOF
export JAVA_HOME=/usr/lib/jvm/java-8-openjdk-amd64
export HADOOP_HOME=$TOOLS_DIR/hadoop-${HADOOP_VERSION}
export HADOOP_CONF_DIR=\$HADOOP_HOME/etc/hadoop
EOF

cat > "$TOOLS_DIR/hadoop-${HADOOP_VERSION}/etc/hadoop/core-site.xml" <<EOF
<?xml version="1.0" encoding="UTF-8"?>
<?xml-stylesheet type="text/xsl" href="configuration.xsl"?>
<configuration>
  <property>
    <name>fs.defaultFS</name>
    <value>hdfs://localhost:9000</value>
  </property>
  <property>
    <name>hadoop.tmp.dir</name>
    <value>$ROOT_DIR/tmp/hadoop</value>
  </property>
</configuration>
EOF

cat > "$TOOLS_DIR/hadoop-${HADOOP_VERSION}/etc/hadoop/hdfs-site.xml" <<EOF
<?xml version="1.0" encoding="UTF-8"?>
<?xml-stylesheet type="text/xsl" href="configuration.xsl"?>
<configuration>
  <property>
    <name>dfs.replication</name>
    <value>1</value>
  </property>
  <property>
    <name>dfs.namenode.name.dir</name>
    <value>file://$ROOT_DIR/hadoop-data/namenode</value>
  </property>
  <property>
    <name>dfs.datanode.data.dir</name>
    <value>file://$ROOT_DIR/hadoop-data/datanode</value>
  </property>
  <property>
    <name>dfs.permissions.enabled</name>
    <value>false</value>
  </property>
</configuration>
EOF

cat > "$TOOLS_DIR/hadoop-${HADOOP_VERSION}/etc/hadoop/mapred-site.xml" <<EOF
<?xml version="1.0" encoding="UTF-8"?>
<?xml-stylesheet type="text/xsl" href="configuration.xsl"?>
<configuration>
  <property>
    <name>mapreduce.framework.name</name>
    <value>yarn</value>
  </property>
</configuration>
EOF

cat > "$TOOLS_DIR/hadoop-${HADOOP_VERSION}/etc/hadoop/yarn-site.xml" <<EOF
<?xml version="1.0" encoding="UTF-8"?>
<?xml-stylesheet type="text/xsl" href="configuration.xsl"?>
<configuration>
  <property>
    <name>yarn.nodemanager.aux-services</name>
    <value>mapreduce_shuffle</value>
  </property>
</configuration>
EOF

echo "== 写入 Spark 配置 =="
cat > "$TOOLS_DIR/spark-${SPARK_VERSION}-bin-hadoop2.7/conf/spark-env.sh" <<EOF
export JAVA_HOME=/usr/lib/jvm/java-8-openjdk-amd64
export HADOOP_CONF_DIR=$TOOLS_DIR/hadoop-${HADOOP_VERSION}/etc/hadoop
export SPARK_LOCAL_IP=127.0.0.1
EOF

echo "安装配置完成。运行：source scripts/env/bigdata_env.sh"
echo "Hadoop version:"
"$TOOLS_DIR/hadoop-${HADOOP_VERSION}/bin/hadoop" version
echo "Spark version:"
"$TOOLS_DIR/spark-${SPARK_VERSION}-bin-hadoop2.7/bin/spark-submit" --version
