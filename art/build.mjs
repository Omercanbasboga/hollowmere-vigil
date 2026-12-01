import { mkdirSync, readdirSync, writeFileSync } from 'node:fs';
import { dirname, resolve } from 'node:path';
import { fileURLToPath, pathToFileURL } from 'node:url';
import { buildSheet } from './sprite.js';

const root = resolve(dirname(fileURLToPath(import.meta.url)), '..');
const spritesDir = resolve(root, 'art/sprites');
const outDir = resolve(root, 'dist/art');

// Each module in art/sprites/ default-exports one sprite or an array of them.
const files = readdirSync(spritesDir).filter((f) => f.endsWith('.js')).sort();
mkdirSync(outDir, { recursive: true });

const seen = new Set();
let count = 0;
for (const file of files) {
  const mod = await import(pathToFileURL(resolve(spritesDir, file)).href);
  for (const sprite of [mod.default].flat()) {
    if (!sprite?.name) throw new Error(`${file}: default export must be a sprite with a name`);
    if (seen.has(sprite.name)) throw new Error(`${file}: duplicate sprite name "${sprite.name}"`);
    seen.add(sprite.name);
    const { png, meta } = buildSheet(sprite);
    writeFileSync(resolve(outDir, `${sprite.name}.png`), png);
    writeFileSync(resolve(outDir, `${sprite.name}.json`), JSON.stringify(meta) + '\n');
    count++;
  }
}
console.log(`art: ${count} sprite sheet${count === 1 ? '' : 's'} in dist/art`);
