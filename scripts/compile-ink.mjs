import { Compiler, CompilerOptions } from 'inkjs/full';
import { createRequire } from 'node:module';
import { readFileSync, writeFileSync, mkdirSync } from 'node:fs';
import { dirname, resolve } from 'node:path';
import { fileURLToPath } from 'node:url';

// The POSIX handler is not exported from inkjs/full, so load it directly.
const require = createRequire(import.meta.url);
const { PosixFileHandler } = require('inkjs/compiler/FileHandler/PosixFileHandler');

const root = resolve(dirname(fileURLToPath(import.meta.url)), '..');
const storyRoot = resolve(root, 'src/story');
export const LANGS = { en: { dir: storyRoot, out: 'dist/story.json' }, tr: { dir: resolve(storyRoot, 'tr'), out: 'dist/story-tr.json' } };

// Compiles main.ink of one language. Warnings count as problems.
export function compileInk(lang = 'en') {
  const storyDir = LANGS[lang].dir + '/';
  const source = readFileSync(storyDir + 'main.ink', 'utf8').replace(/^\uFEFF/, '');
  const problems = [];
  const options = new CompilerOptions(
    'main.ink',
    [],
    false,
    (message, type) => { if (type >= 1) problems.push(message); },
    new PosixFileHandler(storyDir),
  );
  let json = null;
  try {
    json = new Compiler(source, options).Compile().ToJson();
  } catch (e) {
    if (!problems.length) problems.push(String(e.message ?? e));
  }
  return { json, problems };
}

if (process.argv[1] && resolve(process.argv[1]) === fileURLToPath(import.meta.url)) {
  let failed = false;
  for (const [lang, { out }] of Object.entries(LANGS)) {
    const { json, problems } = compileInk(lang);
    if (problems.length || !json) {
      console.error(`${lang}:\n${problems.join('\n')}`);
      failed = true;
      continue;
    }
    mkdirSync(dirname(resolve(root, out)), { recursive: true });
    writeFileSync(resolve(root, out), json);
    console.log(`${out} written`);
  }
  if (failed) process.exit(1);
}
