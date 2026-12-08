import fs from 'node:fs';
import path from 'node:path';
import { load } from 'cheerio';
import { root, read } from './english-inventory.mjs';
import { emptyEnglishPaths, englishRoutes, articlePath, publishedArticles } from '../src/utils/english-model.ts';

export function verifyEnglishBuild() {
  const world = read('english/world-taxonomy.json');
  const reading = read('english/world-articles.json').articles;
  const essays = read('english/essays.json').articles;
  const vocabulary = read('english/vocabulary-books.json');
  const dist = path.join(root, 'dist');
  const errors = [];
  const file = (p) => path.join(dist, p, 'index.html');
  const index = JSON.parse(fs.readFileSync(path.join(dist, 'search-index.json'), 'utf8'));
  const sitemap = fs
    .readdirSync(dist)
    .filter((f) => /^sitemap.*\.xml$/.test(f))
    .map((f) => fs.readFileSync(path.join(dist, f), 'utf8'))
    .join('\n');
  const sitemapPaths = new Set(load(sitemap, { xml: true })('loc').map((_, el) => new URL(load(el, { xml: true }).text()).pathname).get());

  const excluded = emptyEnglishPaths(world, reading, essays);
  for (const p of excluded) {
    if (!fs.existsSync(file(p))) {
      errors.push(`${p}: missing browsable empty page`);
      continue;
    }
    const $ = load(fs.readFileSync(file(p), 'utf8'));
    if ($('meta[name=robots]').attr('content') !== 'noindex,follow') errors.push(`${p}: empty page must be noindex,follow`);
    if (sitemapPaths.has(p)) errors.push(`${p}: empty page leaked into sitemap`);
  }

  const routes = englishRoutes(world, reading, essays);
  for (const r of routes) if (!fs.existsSync(file('/' + r.route + '/'))) errors.push(`${r.route}: missing generated page`);

  const taxonomy = read('english/vocabulary-taxonomy.json');
  const seen = new Map();
  for (const stage of vocabulary.stages)
    for (const book of stage.books)
      for (const unit of book.units)
        for (const group of unit.groups)
          for (const word of group.words) {
            const key = word.w.toLowerCase();
            if (!seen.has(key)) seen.set(key, new Set());
            for (const code of word.topics || []) seen.get(key).add(code);
          }
  const topicCount = (code) => [...seen.values()].filter((codes) => codes.has(code)).length;
  const categoryCount = (category) => [...seen.values()].filter((codes) => category.topics.some((topic) => codes.has(topic.code))).length;
  if ([...seen.values()].some((codes) => codes.size === 0)) errors.push('vocabulary: word without topic');

  const vocabularyPages = ['/english/vocabulary/'];
  for (const category of taxonomy.categories) {
    vocabularyPages.push(`/english/vocabulary/${category.slug}/`);
    for (const topic of category.topics) vocabularyPages.push(`/english/vocabulary/${category.slug}/${topic.slug}/`);
  }
  for (const p of vocabularyPages) {
    if (!fs.existsSync(file(p))) {
      errors.push(`${p}: vocabulary page missing`);
      continue;
    }
    if (!index.some((entry) => entry.path === p)) errors.push(`${p}: vocabulary page missing from search index`);
    if (!sitemapPaths.has(p)) errors.push(`${p}: vocabulary page missing from sitemap`);
  }
  for (const category of taxonomy.categories) {
    const p = `/english/vocabulary/${category.slug}/`;
    if (!fs.existsSync(file(p))) continue;
    const $ = load(fs.readFileSync(file(p), 'utf8'));
    if ($('.english-taxonomy-filters').length === 0) errors.push(`${p}: taxonomy filters missing`);
    const expected = categoryCount(category);
    if (expected === 0) errors.push(`${p}: category has no words`);
    const status = $('[data-filter-status]').first().text();
    if (!status.includes(String(expected))) errors.push(`${p}: category status expected ${expected}, got ${status}`);
  }
  for (const category of taxonomy.categories) {
    for (const topic of category.topics) {
      const p = `/english/vocabulary/${category.slug}/${topic.slug}/`;
      if (!fs.existsSync(file(p))) continue;
      const $ = load(fs.readFileSync(file(p), 'utf8'));
      const expected = topicCount(topic.code);
      if (expected === 0) errors.push(`${p}: topic has no words`);
      const status = $('[data-filter-status]').first().text();
      if (!status.includes(String(expected))) errors.push(`${p}: topic status expected ${expected}, got ${status}`);
    }
  }
  const wordsJsonPath = path.join(dist, 'english/vocabulary/words.json');
  if (!fs.existsSync(wordsJsonPath)) errors.push('vocabulary: words.json missing');
  else {
    const words = JSON.parse(fs.readFileSync(wordsJsonPath, 'utf8'));
    if (!Array.isArray(words) || words.length !== seen.size) errors.push(`vocabulary: words.json expected ${seen.size} entries, got ${Array.isArray(words) ? words.length : 'non-array'}`);
    else if (words.some((word) => !word.w || !Array.isArray(word.t) || word.t.length === 0)) errors.push('vocabulary: words.json entry without topics');
  }
  if (index.filter((entry) => entry.type === '英语词汇').length !== vocabularyPages.length)
    errors.push('vocabulary: search index coverage incomplete');

  const grammar = read('english/grammar.json');
  for (const lesson of grammar.sections.flatMap((s) => s.lessons)) if (!fs.existsSync(file(lesson.path))) errors.push(`${lesson.path}: grammar lesson missing`);

  for (const [module, articles] of [
    ['world', reading],
    ['essays', essays],
  ])
    for (const a of articles) {
      const p = articlePath(module, a.slug), exists = fs.existsSync(file(p));
      if (a.status !== 'published') {
        if (exists || index.some((e) => e.path === p) || sitemapPaths.has(p)) errors.push(`${p}: draft publicly exposed`);
        continue;
      }
      if (!exists || !index.some((e) => e.path === p) || !sitemapPaths.has(p)) {
        errors.push(`${p}: published article missing from route/search/sitemap`);
        continue;
      }
      const $ = load(fs.readFileSync(file(p), 'utf8'));
      if ($('meta[property="og:type"]').attr('content') !== 'article') errors.push(`${p}: incorrect OG type`);
      const schemas = $('script[type="application/ld+json"]')
        .toArray()
        .flatMap((el) => JSON.parse($(el).html()));
      const schema = schemas.find((s) => s['@type'] === (module === 'essays' ? 'BlogPosting' : 'Article'));
      if (!schema || schema.headline !== a.title || schema.datePublished !== a.publishedAt) errors.push(`${p}: incorrect article schema`);
      if (!a.author && schema?.author) errors.push(`${p}: fabricated author`);
    }

  const counts = Object.fromEntries(
    [...new Set(index.filter((e) => e.type.startsWith('英语')).map((e) => e.type))].map((type) => [type, index.filter((e) => e.type === type).length]),
  );
  if (index.filter((e) => e.type === '英语阅读').length !== 161 + publishedArticles(reading).length) errors.push('World search coverage incomplete');
  const report = {
    status: errors.length ? 'FAIL' : 'PASS',
    generatedTaxonomyPages: routes.filter((r) => !r.kind.endsWith('-article')).length,
    vocabularyPages: vocabularyPages.length,
    grammarLessons: grammar.sections.flatMap((s) => s.lessons).length,
    emptyNoindexPages: excluded.length,
    searchCounts: counts,
    errors,
  };
  fs.writeFileSync(path.join(root, 'docs/english-build-verification.json'), JSON.stringify(report, null, 2) + '\n');
  return report;
}
