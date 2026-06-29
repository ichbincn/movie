# Spark 程序目录

本目录保存课程设计中的 Spark SQL 和 Spark MLlib ALS 程序。

## 已完成程序

| 文件 | 作用 |
|---|---|
| `examples/spark_sql_mysql_shell.scala` | Spark Shell 中交互式读取/写入 MySQL/MariaDB |
| `examples/als_shell.scala` | Spark Shell 中交互式运行 ALS 推荐 |
| `src/main/scala/com/movie/recommend/SparkSqlMysqlApp.scala` | 独立 Spark SQL 程序 |
| `src/main/scala/com/movie/recommend/AlsRecommendApp.scala` | 独立 ALS 推荐程序 |
| `build.sbt` | Spark 项目构建配置 |

## 构建与运行

```bash
bash scripts/build_spark_apps.sh
bash scripts/run_spark_sql_app.sh
bash scripts/run_als_app.sh
```

当前已验证结果：

- Spark SQL 能读取 `movies` 表并写入 `genre_stats` 表。
- ALS 程序能读取 `ratings` 表并写入 `recommendations` 表。
- `recommendations` 表共 6100 条结果，即 610 个用户每人 Top 10 推荐。
