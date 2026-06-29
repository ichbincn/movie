ThisBuild / scalaVersion := "2.11.12"
ThisBuild / organization := "com.movie"
ThisBuild / version := "1.0.0"

lazy val root = (project in file("."))
  .settings(
    name := "movie-recommend-spark",
    libraryDependencies ++= Seq(
      "org.apache.spark" %% "spark-sql" % "2.4.8" % "provided",
      "org.apache.spark" %% "spark-mllib" % "2.4.8" % "provided",
      "mysql" % "mysql-connector-java" % "8.0.33"
    )
  )
