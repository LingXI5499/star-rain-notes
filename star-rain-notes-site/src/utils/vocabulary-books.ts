import data from '../content-data/english/vocabulary-books.json';
import taxonomyData from '../content-data/english/vocabulary-taxonomy.json';

export interface VocabWord {
  w: string;
  p: string;
  z: string;
  en: string;
  zh: string;
  s: string;
  topics?: string[];
}
export interface VocabGroup {
  key: string;
  label: string;
  words: VocabWord[];
}
export interface VocabUnit {
  slug: string;
  name: string;
  title: string;
  topics?: string[];
  groups: VocabGroup[];
  names: string[];
  wordCount: number;
}
export interface VocabBook {
  id: string;
  stage?: string;
  name: string;
  short: string;
  unitCount: number;
  wordCount: number;
  units: VocabUnit[];
}
export interface VocabStage {
  id: string;
  name: string;
  sub: string;
  total: number;
  bookCount: number;
  unitCount: number;
  wordCount: number;
  books: VocabBook[];
}
export interface VocabTopic {
  code: string;
  slug: string;
  title: string;
  order: number;
}
export interface VocabCategory {
  code: string;
  slug: string;
  title: string;
  titleEn: string;
  order: number;
  topics: VocabTopic[];
}

export interface TopicWord extends VocabWord {
  topicCodes: string[];
}

export const vocabularyBooks = data;
export const vocabStages = data.stages as VocabStage[];
export const vocabCategories = taxonomyData.categories as VocabCategory[];

/** 全库去重词条：同一单词在多个单元出现时合并主题。 */
function buildWords() {
  const map = new Map<
    string,
    {
      w: string;
      p: string;
      z: string;
      en: string;
      zh: string;
      s: string;
      topicSet: Set<string>;
    }
  >();
  for (const stage of vocabStages) {
    for (const book of stage.books) {
      for (const unit of book.units) {
        for (const group of unit.groups) {
          for (const word of group.words) {
            const key = word.w.toLowerCase();
            let entry = map.get(key);
            if (!entry) {
              entry = {
                w: word.w,
                p: word.p,
                z: word.z,
                en: word.en,
                zh: word.zh,
                s: word.s,
                topicSet: new Set(),
              };
              map.set(key, entry);
            }
            for (const code of word.topics || []) entry.topicSet.add(code);
          }
        }
      }
    }
  }
  return [...map.values()].map((entry) => {
    return {
      w: entry.w,
      p: entry.p,
      z: entry.z,
      en: entry.en,
      zh: entry.zh,
      s: entry.s,
      topicCodes: [...entry.topicSet],
    };
  });
}

export const vocabAllWords = buildWords();

const topicWordMap = new Map<string, TopicWord[]>();
for (const word of vocabAllWords) {
  for (const code of word.topicCodes) {
    if (!topicWordMap.has(code)) topicWordMap.set(code, []);
    topicWordMap.get(code)!.push(word);
  }
}
for (const words of topicWordMap.values()) words.sort((a, b) => a.w.localeCompare(b.w));

export const vocabStats = {
  entries: data.wordCount,
  words: vocabAllWords.length,
  names: data.nameCount,
  categories: vocabCategories.length,
  topics: vocabCategories.reduce((sum, category) => sum + category.topics.length, 0),
};

export const vocabCategoryHref = (category: VocabCategory | string) =>
  `/english/vocabulary/${typeof category === 'string' ? category.toLowerCase() : category.slug}/`;

export const vocabAnchor = (word: string, prefix = '') =>
  `w-${word.toLowerCase().replace(/[^a-z0-9]+/g, '-').replace(/^-+|-+$/g, '')}${prefix ? `-${prefix}` : ''}`;

export const vocabTopicHref = (topic: VocabTopic | string) => {
  const code = typeof topic === 'string' ? topic.toLowerCase() : topic.code.toLowerCase();
  const slug = typeof topic === 'string' ? code : topic.slug;
  return `/english/vocabulary/${code.split('-')[0]}/${slug}/`;
};

export function findVocabCategory(slug?: string) {
  if (!slug) return undefined;
  return vocabCategories.find((category) => category.slug === slug.toLowerCase() || category.code.toLowerCase() === slug.toLowerCase());
}

export function findVocabTopic(categorySlug?: string, topicSlug?: string) {
  const category = findVocabCategory(categorySlug);
  if (!category || !topicSlug) return undefined;
  const topic = category.topics.find((item) => item.slug === topicSlug.toLowerCase() || item.code.toLowerCase() === topicSlug.toLowerCase());
  return topic ? { category, topic } : undefined;
}

export function vocabTopicWords(code: string) {
  return topicWordMap.get(code) || [];
}

const categoryWordCache = new Map<string, TopicWord[]>();
export function vocabCategoryWords(code: string) {
  if (categoryWordCache.has(code)) return categoryWordCache.get(code)!;
  const category = vocabCategories.find((item) => item.code === code);
  if (!category) return [];
  const seen = new Map<string, TopicWord>();
  for (const topic of category.topics) {
    for (const word of vocabTopicWords(topic.code)) seen.set(word.w.toLowerCase(), word);
  }
  const words = [...seen.values()].sort((a, b) => a.w.localeCompare(b.w));
  categoryWordCache.set(code, words);
  return words;
}

export const vocabTopicCount = (code: string) => vocabTopicWords(code).length;
export const vocabCategoryCount = (code: string) => vocabCategoryWords(code).length;

export function vocabTopicNeighbours(code: string) {
  const flat = vocabCategories.flatMap((category) => category.topics.map((topic) => ({ category, topic })));
  const index = flat.findIndex((item) => item.topic.code === code);
  return {
    prev: index > 0 ? flat[index - 1] : undefined,
    next: index >= 0 && index < flat.length - 1 ? flat[index + 1] : undefined,
  };
}

export function vocabCategoryNeighbours(code: string) {
  const index = vocabCategories.findIndex((category) => category.code === code);
  return {
    prev: index > 0 ? vocabCategories[index - 1] : undefined,
    next: index >= 0 && index < vocabCategories.length - 1 ? vocabCategories[index + 1] : undefined,
  };
}

export function vocabularySearchEntries() {
  const entries: Array<{ title: string; description: string; path: string; type: string; keywords: string }> = [
    {
      title: '词汇',
      description: `${vocabStats.words.toLocaleString()} 个词，按 ${vocabStats.categories} 类 ${vocabStats.topics} 个主题重新归类，包含音标、释义和例句。`,
      path: '/english/vocabulary/',
      type: '英语词汇',
      keywords: `英语 单词 词汇 主题 分类 ${vocabCategories.map((category) => category.title).join(' ')}`,
    },
  ];
  for (const category of vocabCategories) {
    entries.push({
      title: `${category.code} ${category.title}`,
      description: `教材词汇主题分类：${category.title}，${category.topics.length} 个主题、${vocabCategoryCount(category.code).toLocaleString()} 个词条。`,
      path: vocabCategoryHref(category),
      type: '英语词汇',
      keywords: `英语 教材 单词 词汇 ${category.title} ${category.topics.map((topic) => topic.title).join(' ')}`,
    });
    for (const topic of category.topics) {
      const words = vocabTopicWords(topic.code);
      entries.push({
        title: `${topic.title} · 教材词汇`,
        description: `${category.title} / ${topic.title}，${words.length.toLocaleString()} 个教材词条，含音标、释义与教材出处。`,
        path: vocabTopicHref(topic),
        type: '英语词汇',
        keywords: `英语 教材 单词 词汇 ${category.title} ${topic.title} ${words.slice(0, 40).map((word) => word.w).join(' ')}`,
      });
    }
  }
  return entries;
}

export function vocabWordIndex() {
  return vocabAllWords.map((word) => ({
    w: word.w,
    p: word.p,
    z: word.z,
    t: word.topicCodes,
  }));
}
