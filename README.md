# 基于大数据的电影推荐系统

课程：大数据基础编程

项目目标：围绕 MovieLens 电影数据，完成一个覆盖 MySQL/MariaDB、Hadoop/HDFS、Spark SQL、Spark MLlib ALS、Kettle、Node.js、Express 和 Pug 的课程设计系统。

## 当前完成状态

当前项目主体功能已完成，包含：

- Java 8、Node.js、npm、MariaDB 基础环境。
- Hadoop 2.7.7 单机伪分布式环境。
- Spark 2.4.8 for Hadoop 2.7 环境。
- Pentaho Data Integration/Kettle 9.3。
- MovieLens Latest Small 数据集检查与导入。
- MariaDB 数据库 `movie_recommend`。
- HDFS 数据目录 `/movie-recommend/input` 与 `/movie-recommend/kettle-input`。
- Spark SQL 读写 MariaDB。
- Spark MLlib ALS 推荐程序，推荐结果写入 `recommendations` 表。
- Node.js + Express + Pug 网站，支持注册、登录、观影历史、推荐结果、测试推荐和词频统计页面。

## 数据规模

当前数据库核心表数据量：

| 表名 | 行数 |
|---|---:|
| `movies` | 9742 |
| `ratings` | 100836 |
| `movie_tags` | 3683 |
| `recommendations` | 6100 |

ALS 推荐结果说明：MovieLens 数据集中评分用户数为 610，程序为每个用户生成 Top 10 推荐，因此推荐结果共 6100 条。

## 技术路线

- Java 8
- Hadoop 2.7.7 / HDFS
- Spark 2.4.8 / Scala 2.11.12
- Spark SQL
- Spark MLlib ALS
- MariaDB（MySQL 兼容）
- Kettle / Pentaho Data Integration
- Node.js
- Express
- Pug（Jade 后继模板引擎）

## 目录说明

| 目录或文件 | 说明 |
|---|---|
| `ml-latest-small/` | MovieLens Latest Small 数据集 |
| `sql/` | MariaDB 建库建表脚本 |
| `scripts/` | 环境安装、HDFS 上传、Spark 构建运行、Kettle 上传脚本 |
| `spark/` | Spark SQL 与 ALS 推荐程序源码 |
| `web/` | Node.js + Express + Pug 网站 |
| `kettle/` | Kettle 作业文件 |
| `docs/` | 项目报告、用户手册、安装说明、截图清单 |
| `data/processed/` | 数据检查报告 |
| `project-book/` | 课程设计项目书 |
| `tools/` | Hadoop、Spark、Kettle 等本地工具目录 |

## 常用命令

初始化数据库：

```bash
bash scripts/bootstrap_mysql_user.sh
bash scripts/setup_mysql.sh
```

启动并上传 HDFS 数据：

```bash
bash scripts/start_hdfs_and_upload.sh
```

构建和运行 Spark 程序：

```bash
bash scripts/build_spark_apps.sh
bash scripts/run_spark_sql_app.sh
bash scripts/run_als_app.sh
```

运行 Kettle 上传作业：

```bash
tools/data-integration/kitchen.sh -file=/home/neo/Desktop/movie/kettle/upload_movielens_to_hdfs.kjb -level=Basic
```

启动网站：

```bash
cd web
npm start
```

浏览器访问：

```text
http://127.0.0.1:3000
```

## 主要文档

- `docs/项目报告.md`
- `docs/用户手册.md`
- `docs/截图清单.md`
- `docs/Spark程序说明.md`
- `docs/Kettle上传HDFS说明.md`
- `docs/MySQL配置说明.md`
