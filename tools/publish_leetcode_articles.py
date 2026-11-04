# -*- coding: utf-8 -*-
"""
publish_leetcode_articles.py
----------------------------
把 算法/batch-*/ 下已完成的题解「发布」到数据库：为已完成题目生成 UPDATE，
刷新 sr_blog_post 的 title / summary / body_markdown，把占位模板替换为完整正文。

读取 gen_leetcode_seed.py 的 PROBLEMS 清单（seq -> lc/slug）与 BATCH_FILES（seq -> 批次目录/文件名），
以及 read_batch_article / esc。输出 SQL 到 tools/.publish_updates.sql，供 mysql 客户端执行。

用法：
  python tools/publish_leetcode_articles.py   # 生成 SQL 文件
"""
import os

import gen_leetcode_seed as seed

OUT_PATH = os.path.join(os.path.dirname(os.path.abspath(__file__)), ".publish_updates.sql")


def main():
    statements = []
    # 按博客序号顺序输出，保证可重复执行。
    for seq in sorted(seed.BATCH_FILES.keys()):
        p = seed.PROBLEMS[seq - 1]
        slug = f"leetcode-{p['lc']}"
        title, summary, body = seed.read_batch_article(seq)
        statements.append(
            "UPDATE sr_blog_post\n"
            f"SET title = {seed.esc(title)},\n"
            f"    summary = {seed.esc(summary)},\n"
            f"    body_markdown = {seed.esc(body)},\n"
            f"    updated_at = NOW()\n"
            f"WHERE slug = '{slug}';"
        )

    header = [
        "-- 发布已完成题解：把占位模板更新为完整正文。幂等，可重复执行。",
        f"-- 共 {len(statements)} 篇。",
        "",
    ]
    content = "\n".join(header) + "\n" + "\n\n".join(statements) + "\n"
    with open(OUT_PATH, "w", encoding="utf-8") as f:
        f.write(content)

    print(f"生成完成：{OUT_PATH}")
    print(f"共 {len(statements)} 篇 UPDATE")


if __name__ == "__main__":
    main()
