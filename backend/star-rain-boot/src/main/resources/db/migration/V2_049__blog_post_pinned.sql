-- V2_049: 博客文章置顶。
--
-- 给 sr_blog_post 增加 pinned 标记：置顶文章在公开列表与专题页里排在前面，
-- 用于把「力扣 Hot 100 索引」这类导读文章固定到专栏最上方。
-- 默认 0（不置顶），置顶文章之间仍按原有顺序（专题按 sort_order，列表按发布时间）排列。
--
-- 幂等：列与索引若已存在则跳过，便于手工预执行后仍能由 Flyway 安全重跑。

-- 1) 增加 pinned 列（已存在则跳过）
SET @has_pinned = (
    SELECT COUNT(*) FROM information_schema.COLUMNS
    WHERE TABLE_SCHEMA = DATABASE()
      AND TABLE_NAME = 'sr_blog_post'
      AND COLUMN_NAME = 'pinned'
);
SET @ddl_pinned = IF(
    @has_pinned = 0,
    'ALTER TABLE sr_blog_post ADD COLUMN pinned TINYINT(1) NOT NULL DEFAULT 0 COMMENT ''是否置顶：1 置顶，0 不置顶'' AFTER withdrawn_at',
    'SELECT 1'
);
PREPARE stmt FROM @ddl_pinned;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- 2) 公开列表与专题页按 pinned 排序，为状态列外的排序路径加索引（已存在则跳过）
SET @has_idx = (
    SELECT COUNT(*) FROM information_schema.STATISTICS
    WHERE TABLE_SCHEMA = DATABASE()
      AND TABLE_NAME = 'sr_blog_post'
      AND INDEX_NAME = 'idx_sr_blog_post_pinned_published'
);
SET @ddl_idx = IF(
    @has_idx = 0,
    'CREATE INDEX idx_sr_blog_post_pinned_published ON sr_blog_post (status, pinned, published_at)',
    'SELECT 1'
);
PREPARE stmt FROM @ddl_idx;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;
