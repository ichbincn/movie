package com.movie.recommend

import java.util.Properties

import org.apache.spark.ml.recommendation.ALS
import org.apache.spark.sql.{SaveMode, SparkSession}
import org.apache.spark.sql.functions._

object AlsRecommendApp {
  def main(args: Array[String]): Unit = {
    val spark = SparkSession.builder()
      .appName("Movie ALS Recommend")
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

    val ratings = spark.read.jdbc(jdbcUrl, "ratings", props)
      .select(
        col("user_id").cast("int").as("userId"),
        col("movie_id").cast("int").as("movieId"),
        col("rating").cast("float").as("rating")
      )

    val Array(training, test) = ratings.randomSplit(Array(0.8, 0.2), seed = 20260629L)

    val als = new ALS()
      .setUserCol("userId")
      .setItemCol("movieId")
      .setRatingCol("rating")
      .setRank(10)
      .setMaxIter(8)
      .setRegParam(0.1)
      .setColdStartStrategy("drop")

    val model = als.fit(training)

    val recommendations = model.recommendForAllUsers(10)
      .select(col("userId"), explode(col("recommendations")).as("rec"))
      .select(
        col("userId").as("user_id"),
        col("rec.movieId").as("movie_id"),
        col("rec.rating").as("score")
      )

    recommendations.write
      .mode(SaveMode.Overwrite)
      .option("truncate", "true")
      .jdbc(jdbcUrl, "recommendations", props)

    println(s"Training rows: ${training.count()}")
    println(s"Test rows: ${test.count()}")
    println(s"Recommendation rows: ${recommendations.count()}")

    spark.stop()
  }
}
