import java.util.Properties
import org.apache.spark.sql.SaveMode
import org.apache.spark.sql.functions._

val jdbcUrl = "jdbc:mysql://127.0.0.1:3306/movie_recommend?useSSL=false&serverTimezone=Asia/Shanghai&allowPublicKeyRetrieval=true"
val props = new Properties()
props.put("user", "movie_app")
props.put("password", "movie_pass")
props.put("driver", "com.mysql.cj.jdbc.Driver")

// Spark SQL 读取 MySQL
val movies = spark.read.jdbc(jdbcUrl, "movies", props)
movies.createOrReplaceTempView("movies")
spark.sql("SELECT COUNT(*) AS movie_count FROM movies").show(false)
spark.sql("SELECT movie_id, title, genres FROM movies ORDER BY movie_id LIMIT 10").show(false)

// Spark SQL 写 MySQL
val genreStats = movies
  .select(explode(split(col("genres"), "\\|")).as("genre"))
  .groupBy("genre")
  .count()
  .orderBy(desc("count"))

genreStats.write.mode(SaveMode.Overwrite).option("truncate", "true").jdbc(jdbcUrl, "genre_stats", props)
