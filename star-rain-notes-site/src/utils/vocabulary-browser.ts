import type { VocabularyEntry } from './english-model';
import { vocabAllWords } from './vocabulary-books';
import type { TopicWord } from './vocabulary-books';

const POS = /^((?:n|v|adj|adv|prep|pron|conj|num|art|int|aux)\.)\s*/i;

export function vocabularyBrowserEntries(source: TopicWord[] = vocabAllWords): VocabularyEntry[] {
  return source.map((word, index) => {
    const match = word.z.match(POS);
    const partOfSpeech = match?.[1] || '';
    const translation = match ? word.z.slice(match[0].length) : word.z;
    const phonetic = (word.p || '').replace(/^\/+|\/+$/g, '').trim();
    return {
      entryId: `w-${word.w.toLowerCase().replace(/[^a-z0-9]+/g, '-')}-${index}`,
      word: word.w,
      partOfSpeech,
      phoneticUs: phonetic,
      phoneticUk: '',
      translation,
      sceneMeaning: '',
      examples: word.en ? [{ en: word.en, zh: word.zh }] : [],
      topicCodes: word.topicCodes,
      migrationStatus: 'confirmed',
      migrationReason: '',
      source: { legacyThemeId: '', legacyIndex: index },
    };
  });
}
