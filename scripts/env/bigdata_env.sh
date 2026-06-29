#!/usr/bin/env bash

export PROJECT_HOME="/home/neo/Desktop/movie"
export JAVA_HOME="/usr/lib/jvm/java-8-openjdk-amd64"
export HADOOP_HOME="$PROJECT_HOME/tools/hadoop-2.7.7"
export SPARK_HOME="$PROJECT_HOME/tools/spark-2.4.8-bin-hadoop2.7"

export HADOOP_CONF_DIR="$HADOOP_HOME/etc/hadoop"
export PATH="$JAVA_HOME/bin:$HADOOP_HOME/bin:$HADOOP_HOME/sbin:$SPARK_HOME/bin:$SPARK_HOME/sbin:$PATH"

export HADOOP_SSH_OPTS="-o StrictHostKeyChecking=no"
