#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SQL_FILE="$ROOT_DIR/sql/.import_runtime.sql"
DB_USER="${DB_USER:-movie_app}"
DB_PASSWORD="${DB_PASSWORD:-movie_pass}"

cat > "$SQL_FILE" <<SQL
SOURCE $ROOT_DIR/sql/schema.sql;

USE movie_recommend;

SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE recommendations;
TRUNCATE TABLE movie_tags;
TRUNCATE TABLE ratings;
TRUNCATE TABLE movies;
SET FOREIGN_KEY_CHECKS = 1;

LOAD DATA LOCAL INFILE '$ROOT_DIR/ml-latest-small/movies.csv'
INTO TABLE movies
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(movie_id, title, genres);

LOAD DATA LOCAL INFILE '$ROOT_DIR/ml-latest-small/ratings.csv'
INTO TABLE ratings
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(user_id, movie_id, rating, rating_time);

LOAD DATA LOCAL INFILE '$ROOT_DIR/ml-latest-small/tags.csv'
INTO TABLE movie_tags
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(user_id, movie_id, tag, tag_time);

SELECT 'movies' AS table_name, COUNT(*) AS row_count FROM movies
UNION ALL
SELECT 'ratings', COUNT(*) FROM ratings
UNION ALL
SELECT 'movie_tags', COUNT(*) FROM movie_tags;
SQL

echo "== 创建数据库并导入 MovieLens 数据 =="
mysql --local-infile=1 -u"$DB_USER" -p"$DB_PASSWORD" < "$SQL_FILE"

echo "== 数据库初始化完成 =="
