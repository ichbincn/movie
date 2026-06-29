#!/usr/bin/env python3
import csv
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
DATA_DIR = ROOT / "ml-latest-small"
OUT_DIR = ROOT / "data" / "processed"
OUT_DIR.mkdir(parents=True, exist_ok=True)

FILES = {
    "movies": DATA_DIR / "movies.csv",
    "ratings": DATA_DIR / "ratings.csv",
    "tags": DATA_DIR / "tags.csv",
    "links": DATA_DIR / "links.csv",
}


def read_rows(path):
    with path.open("r", encoding="utf-8", newline="") as f:
        reader = csv.DictReader(f)
        rows = list(reader)
    return reader.fieldnames or [], rows


def main():
    lines = []
    lines.append("# 数据集检查报告")
    lines.append("")
    lines.append("数据集：`ml-latest-small`")
    lines.append("")

    for name, path in FILES.items():
        fields, rows = read_rows(path)
        empty_cells = sum(1 for row in rows for value in row.values() if value == "")
        lines.append(f"## {path.name}")
        lines.append("")
        lines.append(f"- 字段：{', '.join(fields)}")
        lines.append(f"- 数据行数：{len(rows)}")
        lines.append(f"- 空单元格数量：{empty_cells}")
        lines.append("")

    movie_fields, movie_rows = read_rows(FILES["movies"])
    rating_fields, rating_rows = read_rows(FILES["ratings"])
    tag_fields, tag_rows = read_rows(FILES["tags"])

    movie_ids = {row["movieId"] for row in movie_rows}
    rating_movie_ids = {row["movieId"] for row in rating_rows}
    tag_movie_ids = {row["movieId"] for row in tag_rows}
    user_ids = {row["userId"] for row in rating_rows}

    genres = Counter()
    for row in movie_rows:
        for genre in row["genres"].split("|"):
            genres[genre] += 1

    ratings = Counter(row["rating"] for row in rating_rows)
    tags = Counter(row["tag"].strip().lower() for row in tag_rows if row["tag"].strip())

    lines.append("## 汇总")
    lines.append("")
    lines.append(f"- 电影数量：{len(movie_rows)}")
    lines.append(f"- 评分数量：{len(rating_rows)}")
    lines.append(f"- 标签数量：{len(tag_rows)}")
    lines.append(f"- 评分用户数量：{len(user_ids)}")
    lines.append(f"- 评分表中未匹配电影数：{len(rating_movie_ids - movie_ids)}")
    lines.append(f"- 标签表中未匹配电影数：{len(tag_movie_ids - movie_ids)}")
    lines.append("")

    lines.append("## 电影类型 Top 10")
    lines.append("")
    for genre, count in genres.most_common(10):
        lines.append(f"- {genre}: {count}")
    lines.append("")

    lines.append("## 评分分布")
    lines.append("")
    for rating, count in sorted(ratings.items(), key=lambda item: float(item[0])):
        lines.append(f"- {rating}: {count}")
    lines.append("")

    lines.append("## 标签词频 Top 20")
    lines.append("")
    for tag, count in tags.most_common(20):
        lines.append(f"- {tag}: {count}")
    lines.append("")

    report = OUT_DIR / "dataset_check_report.md"
    report.write_text("\n".join(lines), encoding="utf-8")
    print(f"数据集检查完成：{report}")


if __name__ == "__main__":
    main()

