import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
const root=path.resolve(path.dirname(fileURLToPath(import.meta.url)),'../src/content-data');
function collect(folder,name){const dir=path.join(root,folder);return fs.readdirSync(dir,{withFileTypes:true}).filter(d=>d.isDirectory()).map(d=>JSON.parse(fs.readFileSync(path.join(dir,d.name,name),'utf8')))}
const existing=fs.existsSync(path.join(root,'catalog.json'))?JSON.parse(fs.readFileSync(path.join(root,'catalog.json'),'utf8')):{};
function stableOrder(kind,items){const order=new Map((existing[kind]||[]).map((item,index)=>[item.slug,index]));return items.sort((a,b)=>(a.sortOrder??order.get(a.slug)??10000)-(b.sortOrder??order.get(b.slug)??10000)||a.title.localeCompare(b.title,'zh-CN'))}
// 置顶文章排最前，其余按发布时间倒序；同日文章用标题保证构建顺序稳定。
function blogOrder(items){return items.sort((a,b)=>(b.pinned?1:0)-(a.pinned?1:0)||b.publishedAt.localeCompare(a.publishedAt)||a.title.localeCompare(b.title,'zh-CN')||a.slug.localeCompare(b.slug))}
function writeJSON(file,data){const next=JSON.stringify(data,null,2)+'\n';if(!fs.existsSync(file)||fs.readFileSync(file,'utf8')!==next)fs.writeFileSync(file,next)}
const blogs=blogOrder(collect('blogs','meta.json'));
const catalog={blogs,courses:stableOrder('courses',collect('tutorials','course.json')),works:stableOrder('works',collect('portfolio','meta.json'))};
writeJSON(path.join(root,'catalog.json'),catalog);
// 标签与写作统计由文章元数据派生，避免新增文章后侧栏计数过期。
const tagIndex=new Map();
for(const post of blogs)for(const tag of post.tags||[]){const row=tagIndex.get(tag.slug);if(row)row.postCount+=1;else tagIndex.set(tag.slug,{name:tag.name,slug:tag.slug,postCount:1})}
const tags=[...tagIndex.values()].sort((a,b)=>a.name.localeCompare(b.name,'zh-CN')||a.slug.localeCompare(b.slug));
writeJSON(path.join(root,'tags.json'),tags);
const firstPublishedAt=blogs.reduce((first,post)=>(!first||post.publishedAt<first?post.publishedAt:first),'');
writeJSON(path.join(root,'blog-stats.json'),{postCount:blogs.length,wordCount:blogs.reduce((sum,post)=>sum+Number(post.wordCount||0),0),firstPublishedAt:firstPublishedAt?`${firstPublishedAt}T00:00:00.000`:null});
