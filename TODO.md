# TODO

## 阶段 1：环境检查与项目规划

- [x] 检查系统版本
- [x] 检查开发工具安装情况
- [x] 确认数据集
- [x] 生成项目书初稿
- [x] 建立基础文档

## 阶段 2：安装缺失软件

- [x] 初始化 Git 仓库
- [x] 准备 Deepin 安装脚本
- [x] 安装 Java
- [x] 安装 Node.js 和 npm
- [x] 安装 MariaDB/MySQL 客户端
- [x] 启动 MariaDB 服务
- [x] 使用 Spark 自带 Scala 2.11.12
- [x] 记录安装命令与截图

## 阶段 3：数据集检查与预处理

- [x] 检查 `movies.csv`
- [x] 检查 `ratings.csv`
- [x] 检查 `tags.csv`
- [x] 检查 `links.csv`
- [x] 生成数据检查脚本
- [x] 生成数据检查报告
- [x] 生成预处理脚本
- [x] 导出 MySQL 可导入数据

## 阶段 4：MySQL 配置

- [x] 准备数据库建表脚本
- [x] 准备数据导入脚本
- [x] 准备数据库专用用户脚本
- [x] 创建数据库
- [x] 创建用户表
- [x] 创建电影表
- [x] 创建评分表
- [x] 创建推荐结果表
- [x] 导入 MovieLens 数据
- [x] 测试 Spark SQL 读写 MySQL

## 阶段 5：Hadoop 与 HDFS

- [x] 准备 Hadoop/Spark 安装脚本
- [x] 准备 Hadoop/Spark 手动下载说明
- [x] 下载 Hadoop 安装包
- [x] 下载 Spark 安装包
- [x] 配置单机伪分布式 Hadoop
- [x] 配置 SSH localhost 免密登录
- [x] 启动 HDFS
- [x] 创建项目目录
- [x] 上传数据集
- [x] 准备 Kettle 上传流程说明
- [x] 准备 Kettle 作业文件
- [x] 验证 Kettle 上传脚本写入 HDFS
- [x] 准备 Kettle 离线安装脚本
- [x] 安装 Kettle 并截图 GUI
- [x] 验证 Kettle/Spoon 作业上传数据到 HDFS

## 阶段 6：Spark 配置

- [x] 配置 Spark
- [x] 运行 Spark Shell
- [x] 读取 HDFS 数据

## 阶段 7：Spark SQL 示例

- [x] 准备 Spark SQL 读取 MySQL 交互式示例
- [x] 准备 Spark SQL 写入 MySQL 交互式示例
- [x] 准备 Spark SQL 独立程序源码
- [x] 运行 Spark SQL 读取 MySQL
- [x] 运行 Spark SQL 写入 MySQL
- [x] 运行 Spark SQL 独立程序

## 阶段 8：ALS 推荐程序

- [x] 准备交互式 ALS 示例
- [x] 准备独立 Scala 程序源码
- [x] 构建 Spark 独立程序 jar
- [x] 运行交互式 ALS 示例
- [x] 运行独立 Scala 程序
- [x] 推荐结果写入 MySQL

## 阶段 9：Node.js 网站

- [x] 创建 Express + Pug 项目骨架
- [x] 安装 npm 依赖
- [x] 首页
- [x] 注册
- [x] 登录
- [x] 选择观影历史
- [x] 推荐页面
- [x] 测试推荐页面
- [x] 推荐结果展示
- [x] 词频统计页面
- [x] 数据库联调注册登录
- [x] 数据库联调电影列表
- [x] 数据库联调推荐结果展示

## 阶段 10：整体联调

- [x] 网页调用词频统计程序
- [x] 网页展示推荐结果
- [x] MySQL 保存用户信息和推荐结果
- [x] 演示流程验证

## 阶段 11：文档

- [x] 项目报告
- [x] 用户手册
- [x] 截图清单
- [x] 答辩演示说明
