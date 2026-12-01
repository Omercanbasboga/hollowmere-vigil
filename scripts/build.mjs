import { cpSync, mkdirSync, existsSync } from 'node:fs';
import { dirname, resolve } from 'node:path';
import { fileURLToPath } from 'node:url';

const root = resolve(dirname(fileURLToPath(import.meta.url)), '..');
const dist = resolve(root, 'dist');
const copy = (from, to) => cpSync(resolve(root, from), resolve(dist, to), { recursive: true });

mkdirSync(resolve(dist, 'vendor'), { recursive: true });
copy('index.html', 'index.html');
copy('src', 'src');
copy('node_modules/inkjs/dist/ink.mjs', 'vendor/ink.mjs');
// TODO: the art step (npm run art) goes here once it exists.
for (const dir of ['assets', 'audio']) if (existsSync(resolve(root, dir))) copy(dir, dir);
console.log('dist/ ready');
