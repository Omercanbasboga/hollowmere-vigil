import { cpSync, mkdirSync, existsSync } from 'node:fs';
import { dirname, resolve } from 'node:path';
import { fileURLToPath } from 'node:url';

const root = resolve(dirname(fileURLToPath(import.meta.url)), '..');
const dist = resolve(root, 'dist');
const copy = (from, to, filter) => cpSync(resolve(root, from), resolve(dist, to), { recursive: true, filter });
const storySources = resolve(root, 'src/story');

mkdirSync(resolve(dist, 'vendor'), { recursive: true });
copy('index.html', 'index.html');
// The .ink files are compiled into story.json, the page never loads them.
copy('src', 'src', (path) => path !== storySources);
copy('node_modules/inkjs/dist/ink.mjs', 'vendor/ink.mjs');
for (const dir of ['assets', 'audio']) if (existsSync(resolve(root, dir))) copy(dir, dir);
console.log('dist/ ready');
