CREATE DATABASE IF NOT EXISTS movie_recommend DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE movie_recommend;

CREATE TABLE IF NOT EXISTS users (
  id INT PRIMARY KEY AUTO_INCREMENT,
  username VARCHAR(50) NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS movies (
  movie_id INT PRIMARY KEY,
  title VARCHAR(255) NOT NULL,
  genres VARCHAR(255) NOT NULL
);

CREATE TABLE IF NOT EXISTS ratings (
  user_id INT NOT NULL,
  movie_id INT NOT NULL,
  rating DOUBLE NOT NULL,
  rating_time BIGINT,
  PRIMARY KEY (user_id, movie_id),
  INDEX idx_ratings_movie_id (movie_id)
);

CREATE TABLE IF NOT EXISTS movie_tags (
  id INT PRIMARY KEY AUTO_INCREMENT,
  user_id INT NOT NULL,
  movie_id INT NOT NULL,
  tag VARCHAR(255) NOT NULL,
  tag_time BIGINT,
  INDEX idx_tags_movie_id (movie_id),
  INDEX idx_tags_tag (tag)
);

CREATE TABLE IF NOT EXISTS recommendations (
  id INT PRIMARY KEY AUTO_INCREMENT,
  user_id INT NOT NULL,
  movie_id INT NOT NULL,
  score DOUBLE NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  INDEX idx_recommendations_user_id (user_id),
  INDEX idx_recommendations_movie_id (movie_id)
);

CREATE TABLE IF NOT EXISTS genre_stats (
  genre VARCHAR(100) PRIMARY KEY,
  count BIGINT NOT NULL
);
