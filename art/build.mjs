import { mkdirSync, readdirSync, rmSync, writeFileSync } from 'node:fs';
import { dirname, resolve, sep } from 'node:path';
import { fileURLToPath, pathToFileURL } from 'node:url';
import { buildSheet } from './sprite.js';

const root = resolve(dirname(fileURLToPath(import.meta.url)), '..');

// Names become file names, so keep them to lower-case letters, digits, - and _.
const NAME = /^[a-z0-9][a-z0-9_-]*$/;

// Each module in spritesDir default-exports one sprite or an array of them.
// Old sheets in the output folder are removed first so renamed or deleted sprites do not
// linger. Only .png and .json files go, and never from the repo or the sprites folder.
export async function buildArt({ spritesDir = resolve(root, 'art/sprites'), outDir = resolve(root, 'dist/art') } = {}) {
  const inside = (dir, parent) => dir === parent || dir.startsWith(parent + sep);
  if (inside(root, resolve(outDir)) || inside(resolve(spritesDir), resolve(outDir))) {
    throw new Error(`buildArt: refusing to write sheets into ${outDir}`);
  }
  const files = readdirSync(spritesDir).filter((f) => f.endsWith('.js')).sort();
  const sheets = [];
  const seen = new Set();
  for (const file of files) {
    const mod = await import(pathToFileURL(resolve(spritesDir, file)).href);
    for (const sprite of [mod.default].flat()) {
      if (typeof sprite?.name !== 'string' || !NAME.test(sprite.name)) {
        throw new Error(`${file}: sprite name ${JSON.stringify(sprite?.name)} must be lower-case letters, digits, - or _`);
      }
      if (seen.has(sprite.name)) throw new Error(`${file}: duplicate sprite name "${sprite.name}"`);
      seen.add(sprite.name);
      sheets.push({ name: sprite.name, ...buildSheet(sprite) });
    }
  }

  mkdirSync(outDir, { recursive: true });
  for (const entry of readdirSync(outDir, { withFileTypes: true })) {
    if (entry.isFile() && /\.(png|json)$/.test(entry.name)) rmSync(resolve(outDir, entry.name));
  }
  for (const { name, png, meta } of sheets) {
    writeFileSync(resolve(outDir, `${name}.png`), png);
    writeFileSync(resolve(outDir, `${name}.json`), JSON.stringify(meta) + '\n');
  }
  return sheets.length;
}

if (process.argv[1] && resolve(process.argv[1]) === fileURLToPath(import.meta.url)) {
  const count = await buildArt();
  console.log(`art: ${count} sprite sheet${count === 1 ? '' : 's'} in dist/art`);
}
