# Kettle 上传数据到 HDFS 说明

本目录用于保存 Kettle 阶段的作业文件、转换文件和操作说明。

课程要求是“利用 Kettle 上传数据到 HDFS”。为保证演示稳定，采用以下方案：

1. 安装并启动 Hadoop 单机伪分布式环境。
2. 在 HDFS 中创建 `/movie-recommend/input` 目录。
3. 在 Kettle Spoon 中打开 `kettle/upload_movielens_to_hdfs.kjb`。
4. 运行作业，作业会调用 `scripts/kettle_upload_hdfs.sh`。
5. 脚本将 CSV 上传到 `/movie-recommend/kettle-input`。
6. 使用 `hdfs dfs -ls /movie-recommend/kettle-input` 截图证明上传成功。

如果 Kettle 与本机 Java 版本或 Hadoop 插件存在兼容问题，保留命令行 `hdfs dfs -put` 作为备选方案，同时在报告中说明 Kettle 兼容性问题和解决思路。

## 已准备文件

- `kettle/upload_movielens_to_hdfs.kjb`
- `scripts/kettle_upload_hdfs.sh`
