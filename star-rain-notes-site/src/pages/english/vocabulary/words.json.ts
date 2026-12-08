import { vocabWordIndex } from '../../../utils/vocabulary-books';

export const prerender = true;

export function GET() {
  return new Response(JSON.stringify(vocabWordIndex()), {
    headers: { 'Content-Type': 'application/json; charset=utf-8' },
  });
}
