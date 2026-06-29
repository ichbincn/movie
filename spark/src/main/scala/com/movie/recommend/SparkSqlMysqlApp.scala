package com.movie.recommend

import java.util.Properties

import org.apache.spark.sql.{SaveMode, SparkSession}
import org.apache.spark.sql.functions._

object SparkSqlMysqlApp {
  def main(args: Array[String]): Unit = {
    val spark = SparkSession.builder()
      .appName("Spark SQL MySQL Demo")
      .master(sys.env.getOrElse("SPARK_MASTER", "local[*]"))
      .getOrCreate()

    val jdbcUrl = sys.env.getOrElse(
      "MYSQL_URL",
      "jdbc:mysql://127.0.0.1:3306/movie_recommend?useSSL=false&serverTimezone=Asia/Shanghai&allowPublicKeyRetrieval=true"
    )

    val props = new Properties()
    props.put("user", sys.env.getOrElse("MYSQL_USER", "movie_app"))
    props.put("password", sys.env.getOrElse("MYSQL_PASSWORD", "movie_pass"))
    props.put("driver", "com.mysql.cj.jdbc.Driver")

    val movies = spark.read.jdbc(jdbcUrl, "movies", props)
    movies.createOrReplaceTempView("movies")

    val movieCount = spark.sql("SELECT COUNT(*) AS movie_count FROM movies")
    movieCount.show(false)

    val genreStats = movies
      .select(explode(split(col("genres"), "\\|")).as("genre"))
      .groupBy("genre")
      .count()
      .orderBy(desc("count"))

    genreStats.show(20, truncate = false)

    genreStats.write
      .mode(SaveMode.Overwrite)
      .option("truncate", "true")
      .jdbc(jdbcUrl, "genre_stats", props)

    spark.stop()
  }
}
