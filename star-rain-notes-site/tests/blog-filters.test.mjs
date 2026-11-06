import test from 'node:test';
import assert from 'node:assert/strict';
import fs from 'node:fs';
import { readBlogFilters, matchesBlogFilters, blogFilterURL } from '../src/utils/blog-filter-state.ts';
const read = name => JSON.parse(fs.readFileSync(new URL(`../src/content-data/${name}`, import.meta.url), 'utf8'));
const catalog = read('catalog.json');
const topics = read('topics.json');
const tags = read('tags.json');
const parse = path => readBlogFilters(new URL(path, 'https://static.test'), topics.map(t => t.slug), tags.map(t => t.slug));
const count = state => catalog.blogs.filter(post => matchesBlogFilters({ topics: post.topics.map(t => t.slug), tags: post.tags.map(t => t.slug), publishedAt: post.publishedAt }, state)).length;
const matching = predicate => catalog.blogs.filter(predicate).length;

test('all public columns retain their real membership, including empty columns', () => {
  assert.equal(topics.length, 7);
  for (const topic of topics) assert.equal(count(parse(`/blog/?topic=${topic.slug}`)), matching(p => p.topics.some(t => t.slug === topic.slug)));
  assert.equal(count(parse('/blog/?topic=java-web')), 2);
  assert.equal(count(parse('/blog/topics/novel/')), 0);
  assert.equal(count(parse('/blog/topics/worldview/')), 0);
  assert.equal(count(parse('/blog/')), catalog.blogs.length);
});
test('single tag, any-of multiple tags and combined topic/month filters use real content', () => {
  assert.equal(count(parse('/blog/?tag=java')), matching(p => p.tags.some(t => t.slug === 'java')));
  assert.ok(count(parse('/blog/?tag=java')) > 0);
  const multi = parse('/blog/?tags=java,spring-boot');
  assert.equal(count(multi), matching(p => p.tags.some(t => ['java', 'spring-boot'].includes(t.slug))));
  const combined = parse('/blog/?topic=java-web&tags=java,spring-boot&month=2026-09');
  assert.equal(count(combined), matching(p => p.topics.some(t => t.slug === 'java-web') && p.tags.some(t => ['java', 'spring-boot'].includes(t.slug)) && p.publishedAt.startsWith('2026-09')));
});
test('shared URLs, static tag/column paths and pagination round-trip without losing filters', () => {
  const state = parse('/blog/?topic=java-web&tags=java,spring-boot&month=2026-09&page=2&size=24');
  assert.deepEqual(parse(blogFilterURL(new URL('https://static.test/blog/'), state).href), state);
  assert.deepEqual(parse('/blog/tags/java/').tags, ['java']);
  assert.equal(parse('/blog/page/2/').page, 2);
  assert.equal(parse('/blog/?page=NaN&size=999&month=2026-99&topic=missing&tags=java,java,missing').page, 1);
  assert.deepEqual(parse('/blog/?tags=java,java,missing').tags, ['java']);
  assert.equal(parse('/blog/archive/#month-2026-08').month, '2026-08');
});
test('pinned posts lead the catalog and are flagged exactly once', () => {
  const pinned = catalog.blogs.filter(post => post.pinned);
  assert.deepEqual(pinned.map(post => post.slug), ['leetcode-hot-100']);
  assert.equal(catalog.blogs[0].slug, 'leetcode-hot-100');
  assert.equal(catalog.blogs[0].path, '/blog/posts/leetcode-hot-100/');
});
