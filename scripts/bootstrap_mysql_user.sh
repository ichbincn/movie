#!/usr/bin/env bash
set -euo pipefail

# MariaDB on Deepin commonly protects root with unix_socket auth.
# Run this script in a normal terminal and enter the sudo password once.

sudo mysql <<'SQL'
CREATE DATABASE IF NOT EXISTS movie_recommend DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

CREATE USER IF NOT EXISTS 'movie_app'@'localhost' IDENTIFIED BY 'movie_pass';
GRANT ALL PRIVILEGES ON movie_recommend.* TO 'movie_app'@'localhost';

SET GLOBAL local_infile = 1;
FLUSH PRIVILEGES;

SELECT User, Host FROM mysql.user WHERE User = 'movie_app';
SQL

echo "MySQL/MariaDB project user is ready: movie_app / movie_pass"

