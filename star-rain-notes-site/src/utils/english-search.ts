import { taxonomyPath, articlePath, publishedArticles, type EnglishTaxonomy, type EnglishArticle } from './english-model.ts';

export function englishSearchEntries(world: EnglishTaxonomy, reading: EnglishArticle[], essays: EnglishArticle[]) {
  return [
    ...world.categories.flatMap((category) => [
      {
        title: category.title,
        description: `${category.titleEn} · ${category.topics.length} 个二级主题`,
        path: taxonomyPath('world', category.code),
        type: '英语阅读',
        keywords: `英语 ${category.code} ${category.titleEn} ${category.title}`,
      },
      ...category.topics.map((topic) => ({
        title: topic.title,
        description: `${category.title} · ${topic.title}`,
        path: taxonomyPath('world', category.code, topic.code),
        type: '英语阅读',
        keywords: `英语 ${topic.code} ${category.title} ${topic.title}`,
      })),
    ]),
    ...(['world', 'essays'] as const).flatMap((module) =>
      publishedArticles(module === 'world' ? reading : essays).map((article) => ({
        title: article.title,
        description: article.description,
        path: articlePath(module, article.slug),
        type: module === 'world' ? '英语阅读' : '英语随笔',
        keywords: [article.genre, article.topicCode, ...(article.tags || [])].filter(Boolean).join(' '),
      })),
    ),
    { title: '世界 · 英语阅读', description: '按知识主题浏览英语阅读文章', path: '/english/world/', type: '英语阅读', keywords: '世界 英语 阅读' },
    { title: '随笔 · 英语写作', description: '站长自己的英语与双语随笔', path: '/english/essays/', type: '英语随笔', keywords: '随笔 英语 个人 写作' },
  ];
}
