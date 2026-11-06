-- V2_052: 力扣热题 100 文章标签补齐。
--
-- 应用侧 V2_050/V2_051 建题解时只写了标题、摘要、正文与专题关系，没有补标签；
-- 静态站按题解发布信息中的标签渲染。本迁移把 100 篇题解（含置顶索引）的标签
-- 与文章标签关系补到数据库，使主应用与静态站的博客分类保持一致。
--
-- 标签名来自 算法/batch-*/<article>-发布信息.md；标签行同时包含半角逗号与中文顿号
-- 两种分隔符，导出脚本已按两种分隔符拆分。
--
-- 幂等：标签按名称/短名判断后插入，文章标签关系使用 INSERT IGNORE，可安全重跑。

-- 1) 补齐缺失的标签（按应用既有规则生成短名）
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'leetcode', 'LeetCode', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = 'LeetCode')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'leetcode');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'leetcode-2', 'LeetCode', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = 'LeetCode')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'leetcode-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'leetcode-3', 'LeetCode', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = 'LeetCode')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'leetcode-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-3pbk8y', '数据结构与算法', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '数据结构与算法')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-3pbk8y');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-46a793ce01d7', '数据结构与算法', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '数据结构与算法')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-46a793ce01d7');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-46a793ce01d7-2', '数据结构与算法', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '数据结构与算法')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-46a793ce01d7-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-685bb17fdb2b', '数组', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '数组')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-685bb17fdb2b');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-685bb17fdb2b-2', '数组', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '数组')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-685bb17fdb2b-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-685bb17fdb2b-3', '数组', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '数组')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-685bb17fdb2b-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-4d604b278f2d', '哈希表', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '哈希表')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-4d604b278f2d');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-4d604b278f2d-2', '哈希表', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '哈希表')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-4d604b278f2d-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-4d604b278f2d-3', '哈希表', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '哈希表')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-4d604b278f2d-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-19z1z6g', '暴力枚举', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '暴力枚举')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-19z1z6g');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-c09248f8d2e8', '暴力枚举', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '暴力枚举')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-c09248f8d2e8');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-c09248f8d2e8-2', '暴力枚举', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '暴力枚举')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-c09248f8d2e8-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-9d486d64e6aa', '时间复杂度', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '时间复杂度')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-9d486d64e6aa');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-9d486d64e6aa-2', '时间复杂度', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '时间复杂度')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-9d486d64e6aa-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-9d486d64e6aa-3', '时间复杂度', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '时间复杂度')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-9d486d64e6aa-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'java', 'Java', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = 'Java')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'java');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'java-5', 'Java', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = 'Java')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'java-5');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'java-6', 'Java', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = 'Java')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'java-6');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-e37a40dfa984', '二叉树', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '二叉树')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-e37a40dfa984');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-e37a40dfa984-2', '二叉树', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '二叉树')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-e37a40dfa984-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-e37a40dfa984-3', '二叉树', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '二叉树')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-e37a40dfa984-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-bd4300058311', '递归', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '递归')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-bd4300058311');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-bd4300058311-2', '递归', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '递归')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-bd4300058311-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-bd4300058311-3', '递归', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '递归')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-bd4300058311-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-eba15810a9cb', '迭代', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '迭代')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-eba15810a9cb');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-eba15810a9cb-2', '迭代', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '迭代')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-eba15810a9cb-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-eba15810a9cb-3', '迭代', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '迭代')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-eba15810a9cb-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-e842a0ad3266', '队列', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '队列')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-e842a0ad3266');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-e842a0ad3266-2', '队列', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '队列')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-e842a0ad3266-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-e842a0ad3266-3', '队列', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '队列')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-e842a0ad3266-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-177g4f2', '复杂度分析', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '复杂度分析')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-177g4f2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-4508bf8457b4', '复杂度分析', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '复杂度分析')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-4508bf8457b4');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-4508bf8457b4-2', '复杂度分析', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '复杂度分析')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-4508bf8457b4-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-a0a4c78ee7a9', '广度优先搜索', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '广度优先搜索')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-a0a4c78ee7a9');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-a0a4c78ee7a9-2', '广度优先搜索', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '广度优先搜索')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-a0a4c78ee7a9-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-a0a4c78ee7a9-3', '广度优先搜索', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '广度优先搜索')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-a0a4c78ee7a9-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-ebf9af0793cd', '深度优先搜索', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '深度优先搜索')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-ebf9af0793cd');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-ebf9af0793cd-2', '深度优先搜索', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '深度优先搜索')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-ebf9af0793cd-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-ebf9af0793cd-3', '深度优先搜索', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '深度优先搜索')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-ebf9af0793cd-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-3563f4227d79', '分治', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '分治')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-3563f4227d79');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-3563f4227d79-2', '分治', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '分治')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-3563f4227d79-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-3563f4227d79-3', '分治', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '分治')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-3563f4227d79-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-7bb7424ac2fc', '二叉搜索树', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '二叉搜索树')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-7bb7424ac2fc');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-7bb7424ac2fc-2', '二叉搜索树', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '二叉搜索树')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-7bb7424ac2fc-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-7bb7424ac2fc-3', '二叉搜索树', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '二叉搜索树')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-7bb7424ac2fc-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-d30f3ac2398e', '双指针', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '双指针')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-d30f3ac2398e');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-d30f3ac2398e-2', '双指针', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '双指针')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-d30f3ac2398e-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-d30f3ac2398e-3', '双指针', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '双指针')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-d30f3ac2398e-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-6b6254703fa6', '对撞指针', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '对撞指针')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-6b6254703fa6');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-6b6254703fa6-2', '对撞指针', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '对撞指针')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-6b6254703fa6-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-6b6254703fa6-3', '对撞指针', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '对撞指针')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-6b6254703fa6-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-060d2c1ad1d4', '贪心', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '贪心')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-060d2c1ad1d4');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-060d2c1ad1d4-2', '贪心', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '贪心')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-060d2c1ad1d4-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-060d2c1ad1d4-3', '贪心', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '贪心')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-060d2c1ad1d4-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-761de4e25673', '正确性证明', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '正确性证明')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-761de4e25673');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-761de4e25673-2', '正确性证明', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '正确性证明')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-761de4e25673-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-761de4e25673-3', '正确性证明', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '正确性证明')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-761de4e25673-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-cb99d06aa246', '链表', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '链表')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-cb99d06aa246');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-cb99d06aa246-2', '链表', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '链表')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-cb99d06aa246-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-cb99d06aa246-3', '链表', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '链表')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-cb99d06aa246-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-1fbe99ea339d', '原地修改', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '原地修改')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-1fbe99ea339d');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-1fbe99ea339d-2', '原地修改', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '原地修改')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-1fbe99ea339d-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-1fbe99ea339d-3', '原地修改', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '原地修改')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-1fbe99ea339d-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-f88d89498b87', '动态规划', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '动态规划')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-f88d89498b87');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-f88d89498b87-2', '动态规划', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '动态规划')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-f88d89498b87-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-f88d89498b87-3', '动态规划', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '动态规划')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-f88d89498b87-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-wpjlja', '字符串', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '字符串')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-wpjlja');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-6aaf0b1804f9', '字符串', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '字符串')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-6aaf0b1804f9');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-6aaf0b1804f9-2', '字符串', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '字符串')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-6aaf0b1804f9-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-288594347e0e', '哈希集合', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '哈希集合')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-288594347e0e');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-288594347e0e-2', '哈希集合', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '哈希集合')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-288594347e0e-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-288594347e0e-3', '哈希集合', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '哈希集合')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-288594347e0e-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-a96c9a854190', '排序', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '排序')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-a96c9a854190');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-a96c9a854190-2', '排序', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '排序')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-a96c9a854190-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-a96c9a854190-3', '排序', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '排序')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-a96c9a854190-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-cc1e35bd3706', '回溯', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '回溯')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-cc1e35bd3706');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-cc1e35bd3706-2', '回溯', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '回溯')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-cc1e35bd3706-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-cc1e35bd3706-3', '回溯', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '回溯')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-cc1e35bd3706-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-6ff1f524db62', '回文', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '回文')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-6ff1f524db62');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-6ff1f524db62-2', '回文', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '回文')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-6ff1f524db62-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-6ff1f524db62-3', '回文', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '回文')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-6ff1f524db62-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-ee0cb00cfd4b', '位运算', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '位运算')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-ee0cb00cfd4b');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-ee0cb00cfd4b-2', '位运算', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '位运算')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-ee0cb00cfd4b-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-ee0cb00cfd4b-3', '位运算', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '位运算')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-ee0cb00cfd4b-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-529ac9d5af09', '深拷贝', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '深拷贝')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-529ac9d5af09');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-529ac9d5af09-2', '深拷贝', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '深拷贝')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-529ac9d5af09-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-529ac9d5af09-3', '深拷贝', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '深拷贝')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-529ac9d5af09-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-022abde1e1a6', '指针', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '指针')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-022abde1e1a6');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-022abde1e1a6-2', '指针', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '指针')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-022abde1e1a6-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-022abde1e1a6-3', '指针', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '指针')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-022abde1e1a6-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-c4ab808339fa', '快慢指针', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '快慢指针')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-c4ab808339fa');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-c4ab808339fa-2', '快慢指针', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '快慢指针')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-c4ab808339fa-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-c4ab808339fa-3', '快慢指针', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '快慢指针')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-c4ab808339fa-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-56c255e19858', '设计', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '设计')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-56c255e19858');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-56c255e19858-2', '设计', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '设计')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-56c255e19858-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-56c255e19858-3', '设计', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '设计')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-56c255e19858-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-a0dfc9694a5d', '双向链表', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '双向链表')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-a0dfc9694a5d');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-a0dfc9694a5d-2', '双向链表', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '双向链表')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-a0dfc9694a5d-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-a0dfc9694a5d-3', '双向链表', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '双向链表')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-a0dfc9694a5d-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'lru', 'LRU', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = 'LRU')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'lru');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'lru-2', 'LRU', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = 'LRU')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'lru-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'lru-3', 'LRU', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = 'LRU')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'lru-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-d79c21d3598e', '归并排序', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '归并排序')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-d79c21d3598e');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-d79c21d3598e-2', '归并排序', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '归并排序')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-d79c21d3598e-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-d79c21d3598e-3', '归并排序', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '归并排序')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-d79c21d3598e-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-67ffaa97d5a1', '三数之和', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '三数之和')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-67ffaa97d5a1');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-67ffaa97d5a1-2', '三数之和', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '三数之和')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-67ffaa97d5a1-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-67ffaa97d5a1-3', '三数之和', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '三数之和')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-67ffaa97d5a1-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-8548b6f8787c', '去重', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '去重')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-8548b6f8787c');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-8548b6f8787c-2', '去重', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '去重')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-8548b6f8787c-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-8548b6f8787c-3', '去重', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '去重')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-8548b6f8787c-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-38c0085ccac6', '剪枝', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '剪枝')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-38c0085ccac6');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-38c0085ccac6-2', '剪枝', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '剪枝')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-38c0085ccac6-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-38c0085ccac6-3', '剪枝', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '剪枝')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-38c0085ccac6-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-664717aaf9ce', '二分查找', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '二分查找')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-664717aaf9ce');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-664717aaf9ce-2', '二分查找', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '二分查找')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-664717aaf9ce-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-664717aaf9ce-3', '二分查找', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '二分查找')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-664717aaf9ce-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-3rqqwn', '栈', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '栈')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-3rqqwn');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-903a5fdfcc73', '栈', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '栈')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-903a5fdfcc73');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-903a5fdfcc73-2', '栈', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '栈')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-903a5fdfcc73-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'hot-100', 'Hot 100', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = 'Hot 100')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'hot-100');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'hot-100-2', 'Hot 100', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = 'Hot 100')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'hot-100-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'hot-100-3', 'Hot 100', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = 'Hot 100')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'hot-100-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-wbprbg', '数据结构', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '数据结构')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-wbprbg');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-3c48d8ed4137', '数据结构', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '数据结构')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-3c48d8ed4137');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-3c48d8ed4137-2', '数据结构', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '数据结构')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-3c48d8ed4137-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-e021a7287c14', '节点引用', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '节点引用')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-e021a7287c14');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-e021a7287c14-2', '节点引用', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '节点引用')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-e021a7287c14-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-e021a7287c14-3', '节点引用', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '节点引用')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-e021a7287c14-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-0293a92ef9f5', '算法题解', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '算法题解')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-0293a92ef9f5');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-0293a92ef9f5-2', '算法题解', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '算法题解')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-0293a92ef9f5-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-0293a92ef9f5-3', '算法题解', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '算法题解')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-0293a92ef9f5-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-1f27ed1a5670', '摩尔投票', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '摩尔投票')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-1f27ed1a5670');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-1f27ed1a5670-2', '摩尔投票', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '摩尔投票')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-1f27ed1a5670-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-1f27ed1a5670-3', '摩尔投票', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '摩尔投票')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-1f27ed1a5670-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-7c2e337505c9', '轮转数组', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '轮转数组')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-7c2e337505c9');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-7c2e337505c9-2', '轮转数组', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '轮转数组')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-7c2e337505c9-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-7c2e337505c9-3', '轮转数组', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '轮转数组')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-7c2e337505c9-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-b227bf2019d8', '循环置换', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '循环置换')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-b227bf2019d8');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-b227bf2019d8-2', '循环置换', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '循环置换')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-b227bf2019d8-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-b227bf2019d8-3', '循环置换', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '循环置换')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-b227bf2019d8-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-1110bd6e094f', '三次反转', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '三次反转')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-1110bd6e094f');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-1110bd6e094f-2', '三次反转', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '三次反转')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-1110bd6e094f-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-1110bd6e094f-3', '三次反转', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '三次反转')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-1110bd6e094f-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-4470320fc836', '原地算法', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '原地算法')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-4470320fc836');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-4470320fc836-2', '原地算法', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '原地算法')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-4470320fc836-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-4470320fc836-3', '原地算法', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '原地算法')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-4470320fc836-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-121d32c9f19d', '虚拟头节点', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '虚拟头节点')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-121d32c9f19d');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-121d32c9f19d-2', '虚拟头节点', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '虚拟头节点')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-121d32c9f19d-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-121d32c9f19d-3', '虚拟头节点', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '虚拟头节点')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-121d32c9f19d-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-0b4949e73c84', '模拟', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '模拟')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-0b4949e73c84');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-0b4949e73c84-2', '模拟', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '模拟')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-0b4949e73c84-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-0b4949e73c84-3', '模拟', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '模拟')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-0b4949e73c84-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-3c8ff508ec4b', '进位', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '进位')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-3c8ff508ec4b');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-3c8ff508ec4b-2', '进位', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '进位')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-3c8ff508ec4b-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-3c8ff508ec4b-3', '进位', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '进位')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-3c8ff508ec4b-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-0ebf210677d1', '图论', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '图论')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-0ebf210677d1');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-0ebf210677d1-2', '图论', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '图论')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-0ebf210677d1-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-0ebf210677d1-3', '图论', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '图论')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-0ebf210677d1-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-aacb82fb4bb6', '连通分量', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '连通分量')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-aacb82fb4bb6');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-aacb82fb4bb6-2', '连通分量', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '连通分量')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-aacb82fb4bb6-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-aacb82fb4bb6-3', '连通分量', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '连通分量')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-aacb82fb4bb6-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-ae5946b02eac', '三指针', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '三指针')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-ae5946b02eac');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-ae5946b02eac-2', '三指针', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '三指针')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-ae5946b02eac-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-ae5946b02eac-3', '三指针', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '三指针')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-ae5946b02eac-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-04bf5c81a44c', '拓扑排序', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '拓扑排序')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-04bf5c81a44c');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-04bf5c81a44c-2', '拓扑排序', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '拓扑排序')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-04bf5c81a44c-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-04bf5c81a44c-3', '拓扑排序', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '拓扑排序')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-04bf5c81a44c-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-b1076ea2a0f3', '有向图', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '有向图')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-b1076ea2a0f3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-b1076ea2a0f3-2', '有向图', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '有向图')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-b1076ea2a0f3-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-b1076ea2a0f3-3', '有向图', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '有向图')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-b1076ea2a0f3-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-bc9754f4cae8', '字典树', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '字典树')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-bc9754f4cae8');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-bc9754f4cae8-2', '字典树', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '字典树')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-bc9754f4cae8-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-bc9754f4cae8-3', '字典树', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '字典树')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-bc9754f4cae8-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-7de4047d3f60', '前缀树', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '前缀树')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-7de4047d3f60');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-7de4047d3f60-2', '前缀树', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '前缀树')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-7de4047d3f60-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-7de4047d3f60-3', '前缀树', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '前缀树')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-7de4047d3f60-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-b21e79007459', '堆', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '堆')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-b21e79007459');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-b21e79007459-2', '堆', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '堆')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-b21e79007459-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-b21e79007459-3', '堆', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '堆')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-b21e79007459-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-825f27026631', '快速选择', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '快速选择')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-825f27026631');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-825f27026631-2', '快速选择', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '快速选择')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-825f27026631-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-825f27026631-3', '快速选择', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '快速选择')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-825f27026631-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-5fbc02b248f7', '卡特兰数', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '卡特兰数')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-5fbc02b248f7');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-5fbc02b248f7-2', '卡特兰数', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '卡特兰数')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-5fbc02b248f7-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-5fbc02b248f7-3', '卡特兰数', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '卡特兰数')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-5fbc02b248f7-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-c63a1da7b7ad', '归并', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '归并')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-c63a1da7b7ad');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-c63a1da7b7ad-2', '归并', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '归并')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-c63a1da7b7ad-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-c63a1da7b7ad-3', '归并', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '归并')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-c63a1da7b7ad-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-c52d392ce7b3', '中序遍历', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '中序遍历')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-c52d392ce7b3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-c52d392ce7b3-2', '中序遍历', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '中序遍历')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-c52d392ce7b3-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-c52d392ce7b3-3', '中序遍历', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '中序遍历')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-c52d392ce7b3-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-262b5eb5173a', '对撞双指针', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '对撞双指针')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-262b5eb5173a');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-262b5eb5173a-2', '对撞双指针', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '对撞双指针')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-262b5eb5173a-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-262b5eb5173a-3', '对撞双指针', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '对撞双指针')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-262b5eb5173a-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-1bdbf6d50ba2', '链表反转', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '链表反转')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-1bdbf6d50ba2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-1bdbf6d50ba2-2', '链表反转', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '链表反转')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-1bdbf6d50ba2-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-1bdbf6d50ba2-3', '链表反转', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '链表反转')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-1bdbf6d50ba2-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-dd4640bff0b3', '前缀积', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '前缀积')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-dd4640bff0b3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-dd4640bff0b3-2', '前缀积', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '前缀积')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-dd4640bff0b3-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-dd4640bff0b3-3', '前缀积', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '前缀积')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-dd4640bff0b3-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-f7dd7c890fac', '后缀积', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '后缀积')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-f7dd7c890fac');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-f7dd7c890fac-2', '后缀积', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '后缀积')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-f7dd7c890fac-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-f7dd7c890fac-3', '后缀积', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '后缀积')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-f7dd7c890fac-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-492caa18bde5', '前后缀分解', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '前后缀分解')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-492caa18bde5');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-492caa18bde5-2', '前后缀分解', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '前后缀分解')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-492caa18bde5-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-492caa18bde5-3', '前后缀分解', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '前后缀分解')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-492caa18bde5-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-c661544b86ba', '空间优化', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '空间优化')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-c661544b86ba');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-c661544b86ba-2', '空间优化', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '空间优化')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-c661544b86ba-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-c661544b86ba-3', '空间优化', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '空间优化')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-c661544b86ba-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-565e86af8f02', '滑动窗口', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '滑动窗口')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-565e86af8f02');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-565e86af8f02-2', '滑动窗口', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '滑动窗口')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-565e86af8f02-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-565e86af8f02-3', '滑动窗口', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '滑动窗口')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-565e86af8f02-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-502dcafa0285', '单调队列', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '单调队列')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-502dcafa0285');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-502dcafa0285-2', '单调队列', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '单调队列')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-502dcafa0285-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-502dcafa0285-3', '单调队列', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '单调队列')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-502dcafa0285-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-0a68ace0026f', '双端队列', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '双端队列')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-0a68ace0026f');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-0a68ace0026f-2', '双端队列', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '双端队列')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-0a68ace0026f-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-0a68ace0026f-3', '双端队列', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '双端队列')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-0a68ace0026f-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'deque', 'Deque', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = 'Deque')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'deque');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'deque-2', 'Deque', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = 'Deque')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'deque-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'deque-3', 'Deque', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = 'Deque')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'deque-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-5acf791e98fa', '区间最大值', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '区间最大值')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-5acf791e98fa');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-5acf791e98fa-2', '区间最大值', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '区间最大值')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-5acf791e98fa-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-5acf791e98fa-3', '区间最大值', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '区间最大值')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-5acf791e98fa-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-3017600140de', '指针重连', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '指针重连')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-3017600140de');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-3017600140de-2', '指针重连', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '指针重连')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-3017600140de-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-3017600140de-3', '指针重连', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '指针重连')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-3017600140de-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-639d3bce83d3', '二维矩阵', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '二维矩阵')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-639d3bce83d3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-639d3bce83d3-2', '二维矩阵', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '二维矩阵')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-639d3bce83d3-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-639d3bce83d3-3', '二维矩阵', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '二维矩阵')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-639d3bce83d3-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-d560b447e1bc', '单调性', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '单调性')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-d560b447e1bc');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-d560b447e1bc-2', '单调性', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '单调性')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-d560b447e1bc-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-d560b447e1bc-3', '单调性', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '单调性')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-d560b447e1bc-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-eed79827f8b5', '阶梯搜索', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '阶梯搜索')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-eed79827f8b5');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-eed79827f8b5-2', '阶梯搜索', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '阶梯搜索')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-eed79827f8b5-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-eed79827f8b5-3', '阶梯搜索', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '阶梯搜索')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-eed79827f8b5-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-146058800b1c', '矩阵搜索', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '矩阵搜索')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-146058800b1c');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-146058800b1c-2', '矩阵搜索', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '矩阵搜索')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-146058800b1c-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-146058800b1c-3', '矩阵搜索', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '矩阵搜索')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-146058800b1c-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-c466f5891d4c', '分组翻转', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '分组翻转')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-c466f5891d4c');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-c466f5891d4c-2', '分组翻转', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '分组翻转')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-c466f5891d4c-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-c466f5891d4c-3', '分组翻转', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '分组翻转')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-c466f5891d4c-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-872c1fa141b5', '数学', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '数学')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-872c1fa141b5');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-872c1fa141b5-2', '数学', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '数学')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-872c1fa141b5-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-872c1fa141b5-3', '数学', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '数学')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-872c1fa141b5-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-0c19e048f1aa', '完全背包', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '完全背包')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-0c19e048f1aa');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-0c19e048f1aa-2', '完全背包', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '完全背包')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-0c19e048f1aa-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-0c19e048f1aa-3', '完全背包', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '完全背包')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-0c19e048f1aa-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-178443f4b4ce', '稳定性', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '稳定性')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-178443f4b4ce');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-178443f4b4ce-2', '稳定性', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '稳定性')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-178443f4b4ce-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-178443f4b4ce-3', '稳定性', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '稳定性')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-178443f4b4ce-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-a103f6460c5f', '数据流', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '数据流')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-a103f6460c5f');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-a103f6460c5f-2', '数据流', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '数据流')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-a103f6460c5f-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-a103f6460c5f-3', '数据流', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '数据流')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-a103f6460c5f-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-1961784db559', '中位数', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '中位数')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-1961784db559');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-1961784db559-2', '中位数', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '中位数')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-1961784db559-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-1961784db559-3', '中位数', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '中位数')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-1961784db559-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'hashset', 'HashSet', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = 'HashSet')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'hashset');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'hashset-2', 'HashSet', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = 'HashSet')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'hashset-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'hashset-3', 'HashSet', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = 'HashSet')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'hashset-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'hashmap', 'HashMap', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = 'HashMap')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'hashmap');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'hashmap-2', 'HashMap', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = 'HashMap')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'hashmap-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'hashmap-3', 'HashMap', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = 'HashMap')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'hashmap-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-bf4cf6798207', '子串', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '子串')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-bf4cf6798207');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-bf4cf6798207-2', '子串', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '子串')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-bf4cf6798207-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-bf4cf6798207-3', '子串', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '子串')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-bf4cf6798207-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-70473d8ed97e', '排列', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '排列')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-70473d8ed97e');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-70473d8ed97e-2', '排列', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '排列')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-70473d8ed97e-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-70473d8ed97e-3', '排列', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '排列')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-70473d8ed97e-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-c117ee2bc33f', '桶排序', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '桶排序')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-c117ee2bc33f');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-c117ee2bc33f-2', '桶排序', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '桶排序')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-c117ee2bc33f-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-c117ee2bc33f-3', '桶排序', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '桶排序')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-c117ee2bc33f-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-ce3df931927b', '组合', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '组合')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-ce3df931927b');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-ce3df931927b-2', '组合', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '组合')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-ce3df931927b-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-ce3df931927b-3', '组合', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '组合')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-ce3df931927b-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-402d4c27eb86', '原地哈希', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '原地哈希')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-402d4c27eb86');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-402d4c27eb86-2', '原地哈希', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '原地哈希')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-402d4c27eb86-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-402d4c27eb86-3', '原地哈希', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '原地哈希')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-402d4c27eb86-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-ef5b0e6a6d90', '索引映射', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '索引映射')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-ef5b0e6a6d90');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-ef5b0e6a6d90-2', '索引映射', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '索引映射')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-ef5b0e6a6d90-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-ef5b0e6a6d90-3', '索引映射', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '索引映射')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-ef5b0e6a6d90-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-7264da14bd33', '循环排序', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '循环排序')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-7264da14bd33');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-7264da14bd33-2', '循环排序', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '循环排序')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-7264da14bd33-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-7264da14bd33-3', '循环排序', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '循环排序')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-7264da14bd33-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT '0-1', '0-1背包', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '0-1背包')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = '0-1');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT '0-1-2', '0-1背包', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '0-1背包')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = '0-1-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT '0-1-3', '0-1背包', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '0-1背包')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = '0-1-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-bdb7f9f6e57b', '接雨水', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '接雨水')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-bdb7f9f6e57b');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-bdb7f9f6e57b-2', '接雨水', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '接雨水')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-bdb7f9f6e57b-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-bdb7f9f6e57b-3', '接雨水', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '接雨水')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-bdb7f9f6e57b-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-64299c5a67f0', '前缀和', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '前缀和')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-64299c5a67f0');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-64299c5a67f0-2', '前缀和', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '前缀和')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-64299c5a67f0-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-64299c5a67f0-3', '前缀和', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '前缀和')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-64299c5a67f0-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-db05328868e5', '定长窗口', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '定长窗口')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-db05328868e5');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-db05328868e5-2', '定长窗口', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '定长窗口')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-db05328868e5-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-db05328868e5-3', '定长窗口', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '定长窗口')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-db05328868e5-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-98baea89058a', '字符频次', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '字符频次')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-98baea89058a');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-98baea89058a-2', '字符频次', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '字符频次')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-98baea89058a-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-98baea89058a-3', '字符频次', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '字符频次')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-98baea89058a-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-d0c95b9151cb', '差分计数', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '差分计数')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-d0c95b9151cb');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-d0c95b9151cb-2', '差分计数', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '差分计数')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-d0c95b9151cb-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-d0c95b9151cb-3', '差分计数', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '差分计数')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-d0c95b9151cb-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'hash', 'Hash', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = 'Hash')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'hash');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'hash-2', 'Hash', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = 'Hash')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'hash-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'hash-3', 'Hash', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = 'Hash')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'hash-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-ef43b27468fe', '矩阵转置', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '矩阵转置')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-ef43b27468fe');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-ef43b27468fe-2', '矩阵转置', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '矩阵转置')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-ef43b27468fe-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-ef43b27468fe-3', '矩阵转置', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '矩阵转置')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-ef43b27468fe-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-bf7fb10c0f59', '坐标变换', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '坐标变换')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-bf7fb10c0f59');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-bf7fb10c0f59-2', '坐标变换', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '坐标变换')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-bf7fb10c0f59-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-bf7fb10c0f59-3', '坐标变换', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '坐标变换')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-bf7fb10c0f59-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-d9929d951139', '原地操作', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '原地操作')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-d9929d951139');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-d9929d951139-2', '原地操作', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '原地操作')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-d9929d951139-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-d9929d951139-3', '原地操作', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '原地操作')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-d9929d951139-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-cddebc20664b', '字符计数', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '字符计数')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-cddebc20664b');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-cddebc20664b-2', '字符计数', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '字符计数')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-cddebc20664b-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-cddebc20664b-3', '字符计数', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '字符计数')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-cddebc20664b-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-399ee6934772', '分组', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '分组')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-399ee6934772');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-399ee6934772-2', '分组', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '分组')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-399ee6934772-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-399ee6934772-3', '分组', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '分组')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-399ee6934772-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-7b5683af36a8', '约束满足', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '约束满足')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-7b5683af36a8');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-7b5683af36a8-2', '约束满足', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '约束满足')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-7b5683af36a8-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-7b5683af36a8-3', '约束满足', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '约束满足')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-7b5683af36a8-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-2b0e376b7e11', '最大子数组和', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '最大子数组和')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-2b0e376b7e11');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-2b0e376b7e11-2', '最大子数组和', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '最大子数组和')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-2b0e376b7e11-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-2b0e376b7e11-3', '最大子数组和', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '最大子数组和')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-2b0e376b7e11-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'kadane', 'Kadane', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = 'Kadane')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'kadane');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'kadane-2', 'Kadane', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = 'Kadane')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'kadane-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'kadane-3', 'Kadane', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = 'Kadane')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'kadane-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-cd0d7e9a1bc6', '连续子数组', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '连续子数组')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-cd0d7e9a1bc6');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-cd0d7e9a1bc6-2', '连续子数组', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '连续子数组')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-cd0d7e9a1bc6-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-cd0d7e9a1bc6-3', '连续子数组', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '连续子数组')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-cd0d7e9a1bc6-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-257a538bd56b', '螺旋矩阵', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '螺旋矩阵')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-257a538bd56b');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-257a538bd56b-2', '螺旋矩阵', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '螺旋矩阵')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-257a538bd56b-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-257a538bd56b-3', '螺旋矩阵', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '螺旋矩阵')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-257a538bd56b-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-1eb6206f941a', '边界模拟', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '边界模拟')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-1eb6206f941a');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-1eb6206f941a-2', '边界模拟', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '边界模拟')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-1eb6206f941a-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-1eb6206f941a-3', '边界模拟', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '边界模拟')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-1eb6206f941a-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-2110a02e3567', '方向数组', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '方向数组')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-2110a02e3567');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-2110a02e3567-2', '方向数组', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '方向数组')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-2110a02e3567-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-2110a02e3567-3', '方向数组', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '方向数组')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-2110a02e3567-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-6d21b5c3951f', '区间合并', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '区间合并')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-6d21b5c3951f');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-6d21b5c3951f-2', '区间合并', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '区间合并')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-6d21b5c3951f-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-6d21b5c3951f-3', '区间合并', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '区间合并')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-6d21b5c3951f-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-139c3b4b281a', '子数组', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '子数组')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-139c3b4b281a');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-139c3b4b281a-2', '子数组', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '子数组')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-139c3b4b281a-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-139c3b4b281a-3', '子数组', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '子数组')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-139c3b4b281a-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-41281880d9fe', '区间和', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '区间和')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-41281880d9fe');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-41281880d9fe-2', '区间和', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '区间和')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-41281880d9fe-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-41281880d9fe-3', '区间和', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '区间和')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-41281880d9fe-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-e73a80753fc7', '组合数', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '组合数')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-e73a80753fc7');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-e73a80753fc7-2', '组合数', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '组合数')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-e73a80753fc7-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-e73a80753fc7-3', '组合数', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '组合数')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-e73a80753fc7-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-8a5c3c1b1554', '斐波那契', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '斐波那契')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-8a5c3c1b1554');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-8a5c3c1b1554-2', '斐波那契', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '斐波那契')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-8a5c3c1b1554-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-8a5c3c1b1554-3', '斐波那契', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '斐波那契')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-8a5c3c1b1554-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-636e78a5ba63', '矩阵置零', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '矩阵置零')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-636e78a5ba63');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-636e78a5ba63-2', '矩阵置零', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '矩阵置零')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-636e78a5ba63-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-636e78a5ba63-3', '矩阵置零', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '矩阵置零')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-636e78a5ba63-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-484a00773af7', '原地标记', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '原地标记')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-484a00773af7');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-484a00773af7-2', '原地标记', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '原地标记')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-484a00773af7-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-484a00773af7-3', '原地标记', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '原地标记')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-484a00773af7-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-a2f2ef5bc900', '单调栈', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '单调栈')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-a2f2ef5bc900');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-a2f2ef5bc900-2', '单调栈', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '单调栈')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-a2f2ef5bc900-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-a2f2ef5bc900-3', '单调栈', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '单调栈')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-a2f2ef5bc900-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-d8b27dee3e23', '矩阵', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '矩阵')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-d8b27dee3e23');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-d8b27dee3e23-2', '矩阵', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '矩阵')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-d8b27dee3e23-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-d8b27dee3e23-3', '矩阵', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '矩阵')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-d8b27dee3e23-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-a0f48acf5ecf', '最小覆盖子串', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '最小覆盖子串')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-a0f48acf5ecf');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-a0f48acf5ecf-2', '最小覆盖子串', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '最小覆盖子串')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-a0f48acf5ecf-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-a0f48acf5ecf-3', '最小覆盖子串', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '最小覆盖子串')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-a0f48acf5ecf-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-2a893ecaaab7', '遍历', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '遍历')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-2a893ecaaab7');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-2a893ecaaab7-2', '遍历', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '遍历')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-2a893ecaaab7-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-2a893ecaaab7-3', '遍历', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '遍历')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-2a893ecaaab7-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-af84cfb6c1bb', '算法', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '算法')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-af84cfb6c1bb');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-af84cfb6c1bb-2', '算法', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '算法')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-af84cfb6c1bb-2');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-af84cfb6c1bb-3', '算法', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '算法')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-af84cfb6c1bb-3');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-1p0w09q', '多语言实现', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '多语言实现')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-1p0w09q');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-b8ec97d4f07e', '多语言实现', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '多语言实现')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-b8ec97d4f07e');
INSERT INTO sr_blog_tag (slug, name, status)
SELECT 'tag-b8ec97d4f07e-2', '多语言实现', 'ENABLED' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE name = '多语言实现')
  AND NOT EXISTS (SELECT 1 FROM sr_blog_tag WHERE slug = 'tag-b8ec97d4f07e-2');

-- 2) 建立题解文章与标签的关系
-- leetcode-1: 7 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'Java'
WHERE p.slug = 'leetcode-1';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-1';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '哈希表'
WHERE p.slug = 'leetcode-1';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-1';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数组'
WHERE p.slug = 'leetcode-1';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '时间复杂度'
WHERE p.slug = 'leetcode-1';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '暴力枚举'
WHERE p.slug = 'leetcode-1';
-- leetcode-101: 7 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-101';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '二叉树'
WHERE p.slug = 'leetcode-101';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-101';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-101';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '迭代'
WHERE p.slug = 'leetcode-101';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '递归'
WHERE p.slug = 'leetcode-101';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '队列'
WHERE p.slug = 'leetcode-101';
-- leetcode-102: 7 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-102';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '二叉树'
WHERE p.slug = 'leetcode-102';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-102';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '广度优先搜索'
WHERE p.slug = 'leetcode-102';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-102';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '深度优先搜索'
WHERE p.slug = 'leetcode-102';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '队列'
WHERE p.slug = 'leetcode-102';
-- leetcode-104: 7 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-104';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '二叉树'
WHERE p.slug = 'leetcode-104';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-104';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '广度优先搜索'
WHERE p.slug = 'leetcode-104';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-104';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '递归'
WHERE p.slug = 'leetcode-104';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '队列'
WHERE p.slug = 'leetcode-104';
-- leetcode-105: 7 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-105';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '二叉树'
WHERE p.slug = 'leetcode-105';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '分治'
WHERE p.slug = 'leetcode-105';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '哈希表'
WHERE p.slug = 'leetcode-105';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-105';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-105';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '递归'
WHERE p.slug = 'leetcode-105';
-- leetcode-108: 7 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-108';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '二叉搜索树'
WHERE p.slug = 'leetcode-108';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '二叉树'
WHERE p.slug = 'leetcode-108';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '分治'
WHERE p.slug = 'leetcode-108';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-108';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-108';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '递归'
WHERE p.slug = 'leetcode-108';
-- leetcode-11: 7 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-11';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '双指针'
WHERE p.slug = 'leetcode-11';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '对撞指针'
WHERE p.slug = 'leetcode-11';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-11';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数组'
WHERE p.slug = 'leetcode-11';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '正确性证明'
WHERE p.slug = 'leetcode-11';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '贪心'
WHERE p.slug = 'leetcode-11';
-- leetcode-114: 7 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-114';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '二叉树'
WHERE p.slug = 'leetcode-114';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '原地修改'
WHERE p.slug = 'leetcode-114';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-114';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-114';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '深度优先搜索'
WHERE p.slug = 'leetcode-114';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '链表'
WHERE p.slug = 'leetcode-114';
-- leetcode-1143: 5 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-1143';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '动态规划'
WHERE p.slug = 'leetcode-1143';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-1143';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '字符串'
WHERE p.slug = 'leetcode-1143';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-1143';
-- leetcode-118: 5 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-118';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '动态规划'
WHERE p.slug = 'leetcode-118';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-118';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-118';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数组'
WHERE p.slug = 'leetcode-118';
-- leetcode-121: 6 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-121';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '动态规划'
WHERE p.slug = 'leetcode-121';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-121';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-121';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数组'
WHERE p.slug = 'leetcode-121';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '贪心'
WHERE p.slug = 'leetcode-121';
-- leetcode-124: 6 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-124';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '二叉树'
WHERE p.slug = 'leetcode-124';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '动态规划'
WHERE p.slug = 'leetcode-124';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-124';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-124';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '深度优先搜索'
WHERE p.slug = 'leetcode-124';
-- leetcode-128: 7 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-128';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '哈希表'
WHERE p.slug = 'leetcode-128';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '哈希集合'
WHERE p.slug = 'leetcode-128';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '排序'
WHERE p.slug = 'leetcode-128';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-128';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数组'
WHERE p.slug = 'leetcode-128';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '时间复杂度'
WHERE p.slug = 'leetcode-128';
-- leetcode-131: 6 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-131';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '回文'
WHERE p.slug = 'leetcode-131';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '回溯'
WHERE p.slug = 'leetcode-131';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-131';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '字符串'
WHERE p.slug = 'leetcode-131';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-131';
-- leetcode-136: 5 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-136';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '位运算'
WHERE p.slug = 'leetcode-136';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-136';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-136';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数组'
WHERE p.slug = 'leetcode-136';
-- leetcode-138: 7 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-138';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '哈希表'
WHERE p.slug = 'leetcode-138';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-138';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '指针'
WHERE p.slug = 'leetcode-138';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-138';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '深拷贝'
WHERE p.slug = 'leetcode-138';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '链表'
WHERE p.slug = 'leetcode-138';
-- leetcode-139: 6 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-139';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '动态规划'
WHERE p.slug = 'leetcode-139';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '哈希表'
WHERE p.slug = 'leetcode-139';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-139';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '字符串'
WHERE p.slug = 'leetcode-139';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-139';
-- leetcode-141: 7 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-141';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '双指针'
WHERE p.slug = 'leetcode-141';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '哈希表'
WHERE p.slug = 'leetcode-141';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-141';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '快慢指针'
WHERE p.slug = 'leetcode-141';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-141';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '链表'
WHERE p.slug = 'leetcode-141';
-- leetcode-142: 7 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-142';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '双指针'
WHERE p.slug = 'leetcode-142';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '哈希表'
WHERE p.slug = 'leetcode-142';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-142';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '快慢指针'
WHERE p.slug = 'leetcode-142';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-142';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '链表'
WHERE p.slug = 'leetcode-142';
-- leetcode-146: 7 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LRU'
WHERE p.slug = 'leetcode-146';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-146';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '双向链表'
WHERE p.slug = 'leetcode-146';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '哈希表'
WHERE p.slug = 'leetcode-146';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-146';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-146';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '设计'
WHERE p.slug = 'leetcode-146';
-- leetcode-148: 7 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-148';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '分治'
WHERE p.slug = 'leetcode-148';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '双指针'
WHERE p.slug = 'leetcode-148';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-148';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '归并排序'
WHERE p.slug = 'leetcode-148';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-148';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '链表'
WHERE p.slug = 'leetcode-148';
-- leetcode-15: 8 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-15';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '三数之和'
WHERE p.slug = 'leetcode-15';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '剪枝'
WHERE p.slug = 'leetcode-15';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '去重'
WHERE p.slug = 'leetcode-15';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '双指针'
WHERE p.slug = 'leetcode-15';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '排序'
WHERE p.slug = 'leetcode-15';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-15';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数组'
WHERE p.slug = 'leetcode-15';
-- leetcode-152: 5 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-152';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '动态规划'
WHERE p.slug = 'leetcode-152';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-152';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-152';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数组'
WHERE p.slug = 'leetcode-152';
-- leetcode-153: 5 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-153';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '二分查找'
WHERE p.slug = 'leetcode-153';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-153';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-153';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数组'
WHERE p.slug = 'leetcode-153';
-- leetcode-155: 5 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-155';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-155';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-155';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '栈'
WHERE p.slug = 'leetcode-155';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '设计'
WHERE p.slug = 'leetcode-155';
-- leetcode-160: 8 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'Hot 100'
WHERE p.slug = 'leetcode-160';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'Java'
WHERE p.slug = 'leetcode-160';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-160';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '双指针'
WHERE p.slug = 'leetcode-160';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构'
WHERE p.slug = 'leetcode-160';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '算法题解'
WHERE p.slug = 'leetcode-160';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '节点引用'
WHERE p.slug = 'leetcode-160';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '链表'
WHERE p.slug = 'leetcode-160';
-- leetcode-169: 5 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-169';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-169';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '摩尔投票'
WHERE p.slug = 'leetcode-169';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-169';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数组'
WHERE p.slug = 'leetcode-169';
-- leetcode-17: 6 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-17';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '哈希表'
WHERE p.slug = 'leetcode-17';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '回溯'
WHERE p.slug = 'leetcode-17';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-17';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '字符串'
WHERE p.slug = 'leetcode-17';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-17';
-- leetcode-189: 8 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-189';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '三次反转'
WHERE p.slug = 'leetcode-189';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '原地算法'
WHERE p.slug = 'leetcode-189';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '双指针'
WHERE p.slug = 'leetcode-189';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '循环置换'
WHERE p.slug = 'leetcode-189';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-189';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数组'
WHERE p.slug = 'leetcode-189';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '轮转数组'
WHERE p.slug = 'leetcode-189';
-- leetcode-19: 9 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'Hot 100'
WHERE p.slug = 'leetcode-19';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'Java'
WHERE p.slug = 'leetcode-19';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-19';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '双指针'
WHERE p.slug = 'leetcode-19';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '快慢指针'
WHERE p.slug = 'leetcode-19';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构'
WHERE p.slug = 'leetcode-19';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '算法题解'
WHERE p.slug = 'leetcode-19';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '虚拟头节点'
WHERE p.slug = 'leetcode-19';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '链表'
WHERE p.slug = 'leetcode-19';
-- leetcode-198: 5 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-198';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '动态规划'
WHERE p.slug = 'leetcode-198';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-198';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-198';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数组'
WHERE p.slug = 'leetcode-198';
-- leetcode-199: 6 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-199';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '二叉树'
WHERE p.slug = 'leetcode-199';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-199';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '广度优先搜索'
WHERE p.slug = 'leetcode-199';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-199';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '深度优先搜索'
WHERE p.slug = 'leetcode-199';
-- leetcode-2: 10 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'Hot 100'
WHERE p.slug = 'leetcode-2';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'Java'
WHERE p.slug = 'leetcode-2';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-2';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构'
WHERE p.slug = 'leetcode-2';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '模拟'
WHERE p.slug = 'leetcode-2';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '算法题解'
WHERE p.slug = 'leetcode-2';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '虚拟头节点'
WHERE p.slug = 'leetcode-2';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '进位'
WHERE p.slug = 'leetcode-2';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '递归'
WHERE p.slug = 'leetcode-2';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '链表'
WHERE p.slug = 'leetcode-2';
-- leetcode-200: 7 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-200';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '图论'
WHERE p.slug = 'leetcode-200';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-200';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '广度优先搜索'
WHERE p.slug = 'leetcode-200';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-200';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '深度优先搜索'
WHERE p.slug = 'leetcode-200';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '连通分量'
WHERE p.slug = 'leetcode-200';
-- leetcode-206: 8 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'Hot 100'
WHERE p.slug = 'leetcode-206';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'Java'
WHERE p.slug = 'leetcode-206';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-206';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '三指针'
WHERE p.slug = 'leetcode-206';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构'
WHERE p.slug = 'leetcode-206';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '算法题解'
WHERE p.slug = 'leetcode-206';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '递归'
WHERE p.slug = 'leetcode-206';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '链表'
WHERE p.slug = 'leetcode-206';
-- leetcode-207: 7 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-207';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '图论'
WHERE p.slug = 'leetcode-207';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-207';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '拓扑排序'
WHERE p.slug = 'leetcode-207';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-207';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '有向图'
WHERE p.slug = 'leetcode-207';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '深度优先搜索'
WHERE p.slug = 'leetcode-207';
-- leetcode-208: 7 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-208';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '前缀树'
WHERE p.slug = 'leetcode-208';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-208';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '字典树'
WHERE p.slug = 'leetcode-208';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '字符串'
WHERE p.slug = 'leetcode-208';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-208';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '设计'
WHERE p.slug = 'leetcode-208';
-- leetcode-21: 7 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-21';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '双指针'
WHERE p.slug = 'leetcode-21';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-21';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-21';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '迭代'
WHERE p.slug = 'leetcode-21';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '递归'
WHERE p.slug = 'leetcode-21';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '链表'
WHERE p.slug = 'leetcode-21';
-- leetcode-215: 7 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-215';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '分治'
WHERE p.slug = 'leetcode-215';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '堆'
WHERE p.slug = 'leetcode-215';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-215';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '快速选择'
WHERE p.slug = 'leetcode-215';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-215';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数组'
WHERE p.slug = 'leetcode-215';
-- leetcode-22: 7 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-22';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '动态规划'
WHERE p.slug = 'leetcode-22';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '卡特兰数'
WHERE p.slug = 'leetcode-22';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '回溯'
WHERE p.slug = 'leetcode-22';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-22';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '字符串'
WHERE p.slug = 'leetcode-22';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-22';
-- leetcode-226: 7 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-226';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '二叉树'
WHERE p.slug = 'leetcode-226';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-226';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '广度优先搜索'
WHERE p.slug = 'leetcode-226';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-226';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '递归'
WHERE p.slug = 'leetcode-226';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '队列'
WHERE p.slug = 'leetcode-226';
-- leetcode-23: 6 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-23';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '分治'
WHERE p.slug = 'leetcode-23';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-23';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '归并'
WHERE p.slug = 'leetcode-23';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-23';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '链表'
WHERE p.slug = 'leetcode-23';
-- leetcode-230: 6 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-230';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '中序遍历'
WHERE p.slug = 'leetcode-230';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '二叉搜索树'
WHERE p.slug = 'leetcode-230';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '二叉树'
WHERE p.slug = 'leetcode-230';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-230';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-230';
-- leetcode-234: 9 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'Hot 100'
WHERE p.slug = 'leetcode-234';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'Java'
WHERE p.slug = 'leetcode-234';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-234';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '对撞双指针'
WHERE p.slug = 'leetcode-234';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '快慢指针'
WHERE p.slug = 'leetcode-234';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构'
WHERE p.slug = 'leetcode-234';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '算法题解'
WHERE p.slug = 'leetcode-234';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '链表'
WHERE p.slug = 'leetcode-234';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '链表反转'
WHERE p.slug = 'leetcode-234';
-- leetcode-236: 7 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-236';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '二叉树'
WHERE p.slug = 'leetcode-236';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '哈希表'
WHERE p.slug = 'leetcode-236';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-236';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-236';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '深度优先搜索'
WHERE p.slug = 'leetcode-236';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '递归'
WHERE p.slug = 'leetcode-236';
-- leetcode-238: 7 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-238';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '前后缀分解'
WHERE p.slug = 'leetcode-238';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '前缀积'
WHERE p.slug = 'leetcode-238';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '后缀积'
WHERE p.slug = 'leetcode-238';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-238';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数组'
WHERE p.slug = 'leetcode-238';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '空间优化'
WHERE p.slug = 'leetcode-238';
-- leetcode-239: 8 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'Deque'
WHERE p.slug = 'leetcode-239';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-239';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '区间最大值'
WHERE p.slug = 'leetcode-239';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '单调队列'
WHERE p.slug = 'leetcode-239';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '双端队列'
WHERE p.slug = 'leetcode-239';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-239';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数组'
WHERE p.slug = 'leetcode-239';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '滑动窗口'
WHERE p.slug = 'leetcode-239';
-- leetcode-24: 9 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'Hot 100'
WHERE p.slug = 'leetcode-24';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'Java'
WHERE p.slug = 'leetcode-24';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-24';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '指针重连'
WHERE p.slug = 'leetcode-24';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构'
WHERE p.slug = 'leetcode-24';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '算法题解'
WHERE p.slug = 'leetcode-24';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '虚拟头节点'
WHERE p.slug = 'leetcode-24';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '递归'
WHERE p.slug = 'leetcode-24';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '链表'
WHERE p.slug = 'leetcode-24';
-- leetcode-240: 7 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-240';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '二分查找'
WHERE p.slug = 'leetcode-240';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '二维矩阵'
WHERE p.slug = 'leetcode-240';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '单调性'
WHERE p.slug = 'leetcode-240';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-240';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '矩阵搜索'
WHERE p.slug = 'leetcode-240';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '阶梯搜索'
WHERE p.slug = 'leetcode-240';
-- leetcode-25: 7 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-25';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '分组翻转'
WHERE p.slug = 'leetcode-25';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-25';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-25';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '迭代'
WHERE p.slug = 'leetcode-25';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '递归'
WHERE p.slug = 'leetcode-25';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '链表'
WHERE p.slug = 'leetcode-25';
-- leetcode-279: 6 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-279';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '动态规划'
WHERE p.slug = 'leetcode-279';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-279';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '完全背包'
WHERE p.slug = 'leetcode-279';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数学'
WHERE p.slug = 'leetcode-279';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-279';
-- leetcode-283: 7 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-283';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '原地算法'
WHERE p.slug = 'leetcode-283';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '双指针'
WHERE p.slug = 'leetcode-283';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '快慢指针'
WHERE p.slug = 'leetcode-283';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-283';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数组'
WHERE p.slug = 'leetcode-283';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '稳定性'
WHERE p.slug = 'leetcode-283';
-- leetcode-287: 6 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-287';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '二分查找'
WHERE p.slug = 'leetcode-287';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-287';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '快慢指针'
WHERE p.slug = 'leetcode-287';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-287';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数组'
WHERE p.slug = 'leetcode-287';
-- leetcode-295: 7 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-295';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '中位数'
WHERE p.slug = 'leetcode-295';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '堆'
WHERE p.slug = 'leetcode-295';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-295';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据流'
WHERE p.slug = 'leetcode-295';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-295';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '设计'
WHERE p.slug = 'leetcode-295';
-- leetcode-3: 8 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'HashMap'
WHERE p.slug = 'leetcode-3';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'HashSet'
WHERE p.slug = 'leetcode-3';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-3';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '双指针'
WHERE p.slug = 'leetcode-3';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '子串'
WHERE p.slug = 'leetcode-3';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '字符串'
WHERE p.slug = 'leetcode-3';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-3';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '滑动窗口'
WHERE p.slug = 'leetcode-3';
-- leetcode-300: 6 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-300';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '二分查找'
WHERE p.slug = 'leetcode-300';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '动态规划'
WHERE p.slug = 'leetcode-300';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-300';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-300';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '贪心'
WHERE p.slug = 'leetcode-300';
-- leetcode-31: 6 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-31';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '双指针'
WHERE p.slug = 'leetcode-31';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-31';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '排列'
WHERE p.slug = 'leetcode-31';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-31';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数组'
WHERE p.slug = 'leetcode-31';
-- leetcode-32: 6 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-32';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '动态规划'
WHERE p.slug = 'leetcode-32';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-32';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '字符串'
WHERE p.slug = 'leetcode-32';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-32';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '栈'
WHERE p.slug = 'leetcode-32';
-- leetcode-322: 5 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-322';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '动态规划'
WHERE p.slug = 'leetcode-322';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-322';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '完全背包'
WHERE p.slug = 'leetcode-322';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-322';
-- leetcode-33: 5 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-33';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '二分查找'
WHERE p.slug = 'leetcode-33';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-33';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-33';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数组'
WHERE p.slug = 'leetcode-33';
-- leetcode-34: 5 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-34';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '二分查找'
WHERE p.slug = 'leetcode-34';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-34';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-34';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数组'
WHERE p.slug = 'leetcode-34';
-- leetcode-347: 7 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-347';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '哈希表'
WHERE p.slug = 'leetcode-347';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '堆'
WHERE p.slug = 'leetcode-347';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-347';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-347';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数组'
WHERE p.slug = 'leetcode-347';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '桶排序'
WHERE p.slug = 'leetcode-347';
-- leetcode-35: 5 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-35';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '二分查找'
WHERE p.slug = 'leetcode-35';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-35';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-35';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数组'
WHERE p.slug = 'leetcode-35';
-- leetcode-39: 7 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-39';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '剪枝'
WHERE p.slug = 'leetcode-39';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '回溯'
WHERE p.slug = 'leetcode-39';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-39';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-39';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数组'
WHERE p.slug = 'leetcode-39';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '组合'
WHERE p.slug = 'leetcode-39';
-- leetcode-394: 6 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-394';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-394';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '字符串'
WHERE p.slug = 'leetcode-394';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-394';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '栈'
WHERE p.slug = 'leetcode-394';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '递归'
WHERE p.slug = 'leetcode-394';
-- leetcode-4: 6 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-4';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '中位数'
WHERE p.slug = 'leetcode-4';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '二分查找'
WHERE p.slug = 'leetcode-4';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-4';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-4';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数组'
WHERE p.slug = 'leetcode-4';
-- leetcode-41: 7 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-41';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '原地哈希'
WHERE p.slug = 'leetcode-41';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '循环排序'
WHERE p.slug = 'leetcode-41';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-41';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数组'
WHERE p.slug = 'leetcode-41';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '空间优化'
WHERE p.slug = 'leetcode-41';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '索引映射'
WHERE p.slug = 'leetcode-41';
-- leetcode-416: 6 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '0-1背包'
WHERE p.slug = 'leetcode-416';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-416';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '动态规划'
WHERE p.slug = 'leetcode-416';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-416';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-416';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数组'
WHERE p.slug = 'leetcode-416';
-- leetcode-42: 8 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-42';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '动态规划'
WHERE p.slug = 'leetcode-42';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '双指针'
WHERE p.slug = 'leetcode-42';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '接雨水'
WHERE p.slug = 'leetcode-42';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-42';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数组'
WHERE p.slug = 'leetcode-42';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '正确性证明'
WHERE p.slug = 'leetcode-42';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '空间优化'
WHERE p.slug = 'leetcode-42';
-- leetcode-437: 7 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-437';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '二叉树'
WHERE p.slug = 'leetcode-437';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '前缀和'
WHERE p.slug = 'leetcode-437';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '哈希表'
WHERE p.slug = 'leetcode-437';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-437';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-437';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '深度优先搜索'
WHERE p.slug = 'leetcode-437';
-- leetcode-438: 8 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'Hash'
WHERE p.slug = 'leetcode-438';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-438';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '字符串'
WHERE p.slug = 'leetcode-438';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '字符频次'
WHERE p.slug = 'leetcode-438';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '定长窗口'
WHERE p.slug = 'leetcode-438';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '差分计数'
WHERE p.slug = 'leetcode-438';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-438';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '滑动窗口'
WHERE p.slug = 'leetcode-438';
-- leetcode-45: 5 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-45';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-45';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-45';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数组'
WHERE p.slug = 'leetcode-45';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '贪心'
WHERE p.slug = 'leetcode-45';
-- leetcode-46: 6 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-46';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '回溯'
WHERE p.slug = 'leetcode-46';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-46';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '排列'
WHERE p.slug = 'leetcode-46';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-46';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数组'
WHERE p.slug = 'leetcode-46';
-- leetcode-48: 7 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-48';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '二维矩阵'
WHERE p.slug = 'leetcode-48';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '原地操作'
WHERE p.slug = 'leetcode-48';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '坐标变换'
WHERE p.slug = 'leetcode-48';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-48';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数组'
WHERE p.slug = 'leetcode-48';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '矩阵转置'
WHERE p.slug = 'leetcode-48';
-- leetcode-49: 7 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-49';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '分组'
WHERE p.slug = 'leetcode-49';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '哈希表'
WHERE p.slug = 'leetcode-49';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '字符串'
WHERE p.slug = 'leetcode-49';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '字符计数'
WHERE p.slug = 'leetcode-49';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '排序'
WHERE p.slug = 'leetcode-49';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-49';
-- leetcode-5: 6 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-5';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '动态规划'
WHERE p.slug = 'leetcode-5';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '双指针'
WHERE p.slug = 'leetcode-5';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-5';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '字符串'
WHERE p.slug = 'leetcode-5';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-5';
-- leetcode-51: 6 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-51';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '回溯'
WHERE p.slug = 'leetcode-51';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-51';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-51';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数组'
WHERE p.slug = 'leetcode-51';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '约束满足'
WHERE p.slug = 'leetcode-51';
-- leetcode-53: 8 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'Kadane'
WHERE p.slug = 'leetcode-53';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-53';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '动态规划'
WHERE p.slug = 'leetcode-53';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-53';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数组'
WHERE p.slug = 'leetcode-53';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '最大子数组和'
WHERE p.slug = 'leetcode-53';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '贪心'
WHERE p.slug = 'leetcode-53';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '连续子数组'
WHERE p.slug = 'leetcode-53';
-- leetcode-54: 7 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-54';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '二维矩阵'
WHERE p.slug = 'leetcode-54';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-54';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数组'
WHERE p.slug = 'leetcode-54';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '方向数组'
WHERE p.slug = 'leetcode-54';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '螺旋矩阵'
WHERE p.slug = 'leetcode-54';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '边界模拟'
WHERE p.slug = 'leetcode-54';
-- leetcode-543: 6 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-543';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '二叉树'
WHERE p.slug = 'leetcode-543';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-543';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-543';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '深度优先搜索'
WHERE p.slug = 'leetcode-543';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '递归'
WHERE p.slug = 'leetcode-543';
-- leetcode-55: 5 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-55';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-55';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-55';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数组'
WHERE p.slug = 'leetcode-55';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '贪心'
WHERE p.slug = 'leetcode-55';
-- leetcode-56: 8 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-56';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '区间合并'
WHERE p.slug = 'leetcode-56';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '原地算法'
WHERE p.slug = 'leetcode-56';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '双指针'
WHERE p.slug = 'leetcode-56';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '排序'
WHERE p.slug = 'leetcode-56';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-56';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数组'
WHERE p.slug = 'leetcode-56';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '贪心'
WHERE p.slug = 'leetcode-56';
-- leetcode-560: 8 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'HashMap'
WHERE p.slug = 'leetcode-560';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-560';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '前缀和'
WHERE p.slug = 'leetcode-560';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '区间和'
WHERE p.slug = 'leetcode-560';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '哈希表'
WHERE p.slug = 'leetcode-560';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '子数组'
WHERE p.slug = 'leetcode-560';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-560';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数组'
WHERE p.slug = 'leetcode-560';
-- leetcode-62: 6 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-62';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '动态规划'
WHERE p.slug = 'leetcode-62';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-62';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数学'
WHERE p.slug = 'leetcode-62';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-62';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '组合数'
WHERE p.slug = 'leetcode-62';
-- leetcode-64: 5 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-64';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '动态规划'
WHERE p.slug = 'leetcode-64';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-64';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-64';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数组'
WHERE p.slug = 'leetcode-64';
-- leetcode-70: 6 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-70';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '动态规划'
WHERE p.slug = 'leetcode-70';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-70';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数学'
WHERE p.slug = 'leetcode-70';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-70';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '斐波那契'
WHERE p.slug = 'leetcode-70';
-- leetcode-72: 5 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-72';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '动态规划'
WHERE p.slug = 'leetcode-72';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-72';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '字符串'
WHERE p.slug = 'leetcode-72';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-72';
-- leetcode-73: 7 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-73';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '二维矩阵'
WHERE p.slug = 'leetcode-73';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '原地标记'
WHERE p.slug = 'leetcode-73';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-73';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数组'
WHERE p.slug = 'leetcode-73';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '矩阵置零'
WHERE p.slug = 'leetcode-73';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '空间优化'
WHERE p.slug = 'leetcode-73';
-- leetcode-739: 6 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-739';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '单调栈'
WHERE p.slug = 'leetcode-739';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-739';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-739';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数组'
WHERE p.slug = 'leetcode-739';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '栈'
WHERE p.slug = 'leetcode-739';
-- leetcode-74: 6 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-74';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '二分查找'
WHERE p.slug = 'leetcode-74';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-74';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-74';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数组'
WHERE p.slug = 'leetcode-74';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '矩阵'
WHERE p.slug = 'leetcode-74';
-- leetcode-75: 6 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-75';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '双指针'
WHERE p.slug = 'leetcode-75';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-75';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '排序'
WHERE p.slug = 'leetcode-75';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-75';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数组'
WHERE p.slug = 'leetcode-75';
-- leetcode-76: 8 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'HashMap'
WHERE p.slug = 'leetcode-76';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-76';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '双指针'
WHERE p.slug = 'leetcode-76';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '字符串'
WHERE p.slug = 'leetcode-76';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '字符频次'
WHERE p.slug = 'leetcode-76';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-76';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '最小覆盖子串'
WHERE p.slug = 'leetcode-76';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '滑动窗口'
WHERE p.slug = 'leetcode-76';
-- leetcode-763: 6 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-763';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '哈希表'
WHERE p.slug = 'leetcode-763';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-763';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '字符串'
WHERE p.slug = 'leetcode-763';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-763';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '贪心'
WHERE p.slug = 'leetcode-763';
-- leetcode-78: 6 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-78';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '位运算'
WHERE p.slug = 'leetcode-78';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '回溯'
WHERE p.slug = 'leetcode-78';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-78';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-78';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数组'
WHERE p.slug = 'leetcode-78';
-- leetcode-79: 6 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-79';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '回溯'
WHERE p.slug = 'leetcode-79';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-79';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-79';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '深度优先搜索'
WHERE p.slug = 'leetcode-79';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '矩阵'
WHERE p.slug = 'leetcode-79';
-- leetcode-84: 6 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-84';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '单调栈'
WHERE p.slug = 'leetcode-84';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-84';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-84';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数组'
WHERE p.slug = 'leetcode-84';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '栈'
WHERE p.slug = 'leetcode-84';
-- leetcode-94: 7 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-94';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '二叉树'
WHERE p.slug = 'leetcode-94';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-94';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-94';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '栈'
WHERE p.slug = 'leetcode-94';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '递归'
WHERE p.slug = 'leetcode-94';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '遍历'
WHERE p.slug = 'leetcode-94';
-- leetcode-98: 7 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-98';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '中序遍历'
WHERE p.slug = 'leetcode-98';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '二叉搜索树'
WHERE p.slug = 'leetcode-98';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '二叉树'
WHERE p.slug = 'leetcode-98';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-98';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-98';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '递归'
WHERE p.slug = 'leetcode-98';
-- leetcode-994: 6 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-994';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '图论'
WHERE p.slug = 'leetcode-994';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-994';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '广度优先搜索'
WHERE p.slug = 'leetcode-994';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-994';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '队列'
WHERE p.slug = 'leetcode-994';
-- leetcode-hot-100: 5 tags
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = 'LeetCode'
WHERE p.slug = 'leetcode-hot-100';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '复杂度分析'
WHERE p.slug = 'leetcode-hot-100';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '多语言实现'
WHERE p.slug = 'leetcode-hot-100';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '数据结构与算法'
WHERE p.slug = 'leetcode-hot-100';
INSERT IGNORE INTO sr_blog_post_tag (post_id, tag_id)
SELECT p.id, t.id FROM sr_blog_post p JOIN sr_blog_tag t ON t.name = '算法'
WHERE p.slug = 'leetcode-hot-100';
