import { catalog, grammar, profile, worldTaxonomy, worldArticles, essays } from '../utils/content';
import { englishSearchEntries } from '../utils/english-search';
import { vocabularySearchEntries } from '../utils/vocabulary-books';
export const prerender = true;
export function GET() {
  const entries = [
    ...catalog.blogs.map((blog) => ({ title: blog.title, description: blog.description.slice(0, 220), path: blog.path, type: '博客', keywords: blog.tags.map((tag) => tag.name).join(' ') })),
    ...catalog.courses.flatMap((course) => [
      { title: `${course.title}教程`, description: course.description.slice(0, 220), path: course.path, type: '教程', keywords: course.category },
      ...course.groups.flatMap((group) => group.chapters.map((chapter) => ({ title: chapter.title, description: chapter.description.slice(0, 220), path: chapter.path, type: '教程', keywords: `${course.title} ${course.category} ${group.title}` }))),
    ]),
    ...catalog.works.map((work) => ({ title: work.title, description: work.description.slice(0, 220), path: work.path, type: '作品', keywords: work.techStack.join(' ') })),
    ...vocabularySearchEntries(),
    ...englishSearchEntries(worldTaxonomy, worldArticles, essays),
    ...grammar.sections.flatMap((section) => section.lessons.map((lesson) => ({ title: lesson.title, description: lesson.description, path: lesson.path, type: '英语语法', keywords: `英语 语法 ${section.title}` }))),
    { title: `关于${profile.displayName}`, description: profile.headline, path: '/about/', type: '作品', keywords: '作者 介绍 联系方式' },
  ];
  return new Response(JSON.stringify(entries), { headers: { 'Content-Type': 'application/json; charset=utf-8' } });
}
