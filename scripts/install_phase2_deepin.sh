#!/usr/bin/env bash
set -euo pipefail

# 阶段 2：Deepin/Debian 基础软件安装脚本
# 需要在普通终端中手动执行，并输入当前用户 sudo 密码。
# 本脚本不安装 Hadoop、Spark、Kettle；它们后续按课程版本单独配置。

echo "== 更新软件源索引 =="
sudo apt-get update

echo "== 安装基础开发环境 =="
sudo apt-get install -y \
  git \
  openjdk-8-jdk \
  nodejs \
  npm \
  mariadb-server \
  unzip \
  wget \
  curl

echo "== 启动 MariaDB 服务 =="
sudo systemctl enable mariadb
sudo systemctl start mariadb

echo "== 版本检查 =="
git --version
java -version
javac -version
node -v
npm -v
mysql --version

echo "阶段 2 基础软件安装完成。请截图保存版本检查结果。"

