# -*- coding: utf-8 -*-
"""
export_leetcode_to_static.py
----------------------------
把力扣 Hot 100 全部题解（99 篇 + 1 篇置顶索引）导出到静态站 star-rain-notes-site：
- 每篇生成 src/content-data/blogs/<slug>/meta.json 与 body.html
- 更新 src/content-data/catalog.json 中的 blogs 数组（按 slug 覆盖，置顶优先排序）

正文来源与主站一致：算法/batch-*/ 的 Markdown 题解 + gen_leetcode_seed.py 的索引生成逻辑。
Markdown → HTML：标题/粗体/行内代码/链接/表格/列表/引用/代码围栏（交给静态站 shiki 高亮）。
标签来自发布信息中的「标签」行（同时支持半角逗号与中文顿号分隔），短名复用静态站已有
tags.json / 文章 meta 中的映射，未知标签才由固定规则生成，保证重复导出稳定。
置顶索引文章带 pinned: true，静态站列表按置顶优先展示。
leetcode-20（有效的括号）已在静态站存在，跳过正文，保留其既有标签。
"""
import json
import os
import re
import sys
import hashlib

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gen_leetcode_seed as seed

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SITE = os.path.join(ROOT, "star-rain-notes-site", "src", "content-data")
BLOGS_DIR = os.path.join(SITE, "blogs")
CATALOG = os.path.join(SITE, "catalog.json")
TAGS = os.path.join(SITE, "tags.json")

PUBLISHED = "2026-11-04"
TOPIC = {"slug": "leetcode", "name": "力扣"}

# 文章正文中的图片地址到静态站本地资源的映射，由 md_to_html 的 image_map 参数设置。
_IMAGE_MAP = {}


def esc_html(s):
    return s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace('"', "&quot;")


def inline_html(md):
    """行内元素转换：先转义，再处理图片、行内代码、粗体、链接。"""
    s = esc_html(md)
    s = re.sub(
        r"!\[([^\]]*)\]\(([^)]+)\)",
        lambda m: '<img src="%s" alt="%s">' % (_IMAGE_MAP.get(m.group(2), m.group(2)), m.group(1)),
        s,
    )
    s = re.sub(r"`([^`]+)`", r"<code>\1</code>", s)
    s = re.sub(r"\*\*([^*]+)\*\*", r"<strong>\1</strong>", s)
    s = re.sub(r"\[([^\]]+)\]\(([^)]+)\)", r'<a href="\2">\1</a>', s)
    return s


def render_table(rows):
    """rows: 已按 | 拆分的二维原始文本；首行为表头，次行为分隔。"""
    out = ["<table>", "<thead><tr>"]
    for cell in rows[0]:
        out.append(f"<th>{inline_html(cell.strip())}</th>")
    out.append("</tr></thead>")
    out.append("<tbody>")
    for r in rows[2:]:
        out.append("<tr>")
        for cell in r:
            out.append(f"<td>{inline_html(cell.strip())}</td>")
        out.append("</tr>")
    out.append("</tbody></table>")
    return "\n".join(out)


def md_to_html(md, image_map=None):
    """把题解 Markdown 转为静态站可用的干净 HTML。image_map 用于把正文图片换成本地静态资源。"""
    global _IMAGE_MAP
    _IMAGE_MAP = dict(image_map or {})
    lines = md.split("\n")
    out = []
    para = []          # 当前段落
    table_rows = []    # 当前表格
    list_kind = None   # 'ul' | 'ol'
    list_items = []
    quote = []
    in_fence = False
    fence_lang = ""
    fence_buf = []
    fence_pending_label = None  # code-group 下一批代码的语言标签

    def flush_para():
        if para:
            out.append("<p>" + inline_html(" ".join(para)) + "</p>")
            para.clear()

    def flush_table():
        if table_rows:
            cells = [r.strip().strip("|").split("|") for r in table_rows]
            out.append(render_table(cells))
            table_rows.clear()

    def flush_list():
        nonlocal list_kind, list_items
        if list_kind:
            tag = "ul" if list_kind == "ul" else "ol"
            body = "".join(f"<li>{inline_html(t)}</li>" for t in list_items)
            out.append(f"<{tag}>{body}</{tag}>")
            list_kind, list_items = None, []

    def flush_quote():
        if quote:
            out.append("<blockquote><p>" + inline_html(" ".join(quote)) + "</p></blockquote>")
            quote.clear()

    def flush_all():
        flush_para(); flush_table(); flush_list(); flush_quote()

    for raw in lines:
        line = raw.rstrip("\n")

        # 代码围栏
        if in_fence:
            if line.strip().startswith("```"):
                code = esc_html("\n".join(fence_buf))
                cls = f' class="language-{fence_lang}"' if fence_lang else ""
                out.append(f"<pre><code{cls}>{code}\n</code></pre>")
                in_fence = False
                fence_buf = []
            else:
                fence_buf.append(raw)
            continue
        if line.strip().startswith("```"):
            flush_all()
            in_fence = True
            fence_lang = line.strip()[3:].strip().lower()
            continue

        # code-group 标记：忽略容器本身（静态站会把每个 pre 包装为独立代码块）
        if line.strip().startswith(":::"):
            flush_all()
            continue

        # 标题
        m = re.match(r"^(#{2,3})\s+(.*)$", line)
        if m:
            flush_all()
            level = len(m.group(1))
            out.append(f"<h{level}>{inline_html(m.group(2).strip())}</h{level}>")
            continue

        # 表格行
        if line.strip().startswith("|") and line.strip().endswith("|"):
            flush_para(); flush_list(); flush_quote()
            table_rows.append(line.strip())
            continue
        else:
            flush_table()

        # 引用
        if line.startswith("> "):
            flush_para(); flush_list()
            quote.append(line[2:].strip())
            continue
        else:
            flush_quote()

        # 无序列表
        m = re.match(r"^\s*[-*]\s+(.*)$", line)
        if m:
            flush_para()
            if list_kind != "ul":
                flush_list()
                list_kind = "ul"
            list_items.append(m.group(1).strip())
            continue

        # 有序列表
        m = re.match(r"^\s*\d+[.、]\s+(.*)$", line)
        if m:
            flush_para()
            if list_kind != "ol":
                flush_list()
                list_kind = "ol"
            list_items.append(m.group(1).strip())
            continue

        # 空行
        if not line.strip():
            flush_list(); flush_para()
            continue

        # 数学块 \[ ... \]（题解里少量出现，渲染为普通段落）
        if line.strip() == "\\[":
            flush_all()
            continue
        if line.strip() == "\\]":
            continue

        # 普通段落
        flush_list()
        para.append(line.strip())

    # 收尾
    if in_fence:
        code = esc_html("\n".join(fence_buf))
        cls = f' class="language-{fence_lang}"' if fence_lang else ""
        out.append(f"<pre><code{cls}>{code}\n</code></pre>")
    flush_all()
    return "\n".join(out)


def tag_slug(name):
    if name.lower() == "leetcode":
        return "leetcode"
    h = hashlib.md5(name.encode("utf-8")).hexdigest()[:6]
    return f"tag-{h}"


def load_tag_slugs():
    """已有标签名称到短名的映射：优先 tags.json，其次现有文章 meta。"""
    mapping = {}
    if os.path.exists(TAGS):
        with open(TAGS, encoding="utf-8") as f:
            for tag in json.load(f):
                mapping.setdefault(tag["name"], tag["slug"])
    if os.path.isdir(BLOGS_DIR):
        for slug in sorted(os.listdir(BLOGS_DIR)):
            meta_path = os.path.join(BLOGS_DIR, slug, "meta.json")
            if not os.path.exists(meta_path):
                continue
            with open(meta_path, encoding="utf-8") as f:
                meta = json.load(f)
            for tag in meta.get("tags", []):
                mapping.setdefault(tag["name"], tag["slug"])
    return mapping


def resolve_tag(name, tag_slugs):
    slug = tag_slugs.get(name)
    if slug:
        return {"slug": slug, "name": name}
    return {"slug": tag_slug(name), "name": name}


def read_meta_tags(batch_dir, stem):
    meta_path = os.path.join(seed.ALGO_DIR, batch_dir, stem + "-发布信息.md")
    tags = []
    if os.path.exists(meta_path):
        with open(meta_path, encoding="utf-8") as f:
            text = f.read()
        m = re.search(r"\*\*标签[：:]\*\*\s*(.+)", text)
        if m:
            # 发布信息里同时出现半角逗号与中文顿号，两种都要拆分。
            tags = [t.strip() for t in re.split(r"[,，、]", m.group(1)) if t.strip()]
    return tags


def make_entry(slug, title, summary, body_md, tag_names, tag_slugs, pinned=False):
    body_html = md_to_html(body_md)
    word_count = len(re.sub(r"\s", "", body_md))
    tags = [resolve_tag(name, tag_slugs) for name in tag_names]
    entry = {
        "slug": slug,
        "title": title,
        "description": summary,
        "publishedAt": PUBLISHED,
        "updatedAt": PUBLISHED,
        "wordCount": word_count,
        "tags": tags,
        "topics": [TOPIC],
        "path": f"/blog/posts/{slug}/",
    }
    if pinned:
        entry["pinned"] = True
    return entry, body_html


def main():
    # 读取现有 catalog 与已有标签短名映射
    with open(CATALOG, encoding="utf-8") as f:
        catalog = json.load(f)
    tag_slugs = load_tag_slugs()
    entries = []
    written = 0

    # 1) 置顶索引
    index_title = "LeetCode 热题 100｜题解索引（附全部 100 题跳转）"
    index_summary = ("力扣热题 100 完整题解索引：按哈希、双指针、滑动窗口、子串、普通数组、矩阵、"
                     "链表、二叉树、图论、回溯、二分查找、栈、堆、贪心、动态规划等专题收录全部 100 题，"
                     "每题同时给出力扣原题与本站题解入口。")
    index_tags = ["LeetCode", "数据结构与算法", "算法", "复杂度分析", "多语言实现"]
    entries.append(make_entry("leetcode-hot-100", index_title, index_summary,
                              seed.index_body(seed.PROBLEMS), index_tags, tag_slugs, pinned=True))

    # 2) 99 篇题解（跳过 leetcode-20 已存在）
    for p in seed.PROBLEMS:
        seq = p["seq"]
        if p["kind"] == "existing":
            continue
        if seq not in seed.BATCH_FILES:
            continue
        slug = f"leetcode-{p['lc']}"
        title, summary, body = seed.read_batch_article(seq)
        batch_dir, stem = seed.BATCH_FILES[seq]
        tag_names = read_meta_tags(batch_dir, stem)
        if not tag_names:
            tag_names = ["LeetCode", "数据结构与算法", p["cat"], "复杂度分析"]
        entries.append(make_entry(slug, title, summary, body, tag_names, tag_slugs))

    by_slug = {post["slug"]: index for index, post in enumerate(catalog["blogs"])}
    for entry, body_html in entries:
        slug = entry["slug"]
        out_dir = os.path.join(BLOGS_DIR, slug)
        os.makedirs(out_dir, exist_ok=True)
        with open(os.path.join(out_dir, "meta.json"), "w", encoding="utf-8") as f:
            json.dump(entry, f, ensure_ascii=False, indent=2)
            f.write("\n")
        with open(os.path.join(out_dir, "body.html"), "w", encoding="utf-8") as f:
            f.write(body_html)
        if slug in by_slug:
            catalog["blogs"][by_slug[slug]] = entry
        else:
            by_slug[slug] = len(catalog["blogs"])
            catalog["blogs"].append(entry)
        written += 1

    # 与 static 站 sync-catalog.mjs 相同的顺序：置顶优先，其次发布时间倒序。
    catalog["blogs"].sort(key=lambda post: (post["title"], post["slug"]))
    catalog["blogs"].sort(key=lambda post: post["publishedAt"], reverse=True)
    catalog["blogs"].sort(key=lambda post: 0 if post.get("pinned") else 1)
    with open(CATALOG, "w", encoding="utf-8") as f:
        json.dump(catalog, f, ensure_ascii=False, indent=2)
        f.write("\n")

    print(f"导出完成：{written} 篇（含置顶索引）")
    print(f"catalog.json 当前博客数：{len(catalog['blogs'])}")
    print("提示：静态站构建前仍会执行 scripts/sync-catalog.mjs 统一生成标签与统计文件。")


if __name__ == "__main__":
    main()
