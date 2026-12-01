import { Compiler, CompilerOptions } from 'inkjs/full';
import { createRequire } from 'node:module';
import { readFileSync, writeFileSync, mkdirSync } from 'node:fs';
import { dirname, resolve } from 'node:path';
import { fileURLToPath } from 'node:url';

// The POSIX handler is not exported from inkjs/full, so load it directly.
const require = createRequire(import.meta.url);
const { PosixFileHandler } = require('inkjs/compiler/FileHandler/PosixFileHandler');

const root = resolve(dirname(fileURLToPath(import.meta.url)), '..');
const storyDir = resolve(root, 'src/story') + '/';
const outFile = resolve(root, 'dist/story.json');

// Compiles src/story/main.ink. Warnings count as problems.
export function compileInk() {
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
  const { json, problems } = compileInk();
  if (problems.length || !json) {
    console.error(problems.join('\n'));
    process.exit(1);
  }
  mkdirSync(dirname(outFile), { recursive: true });
  writeFileSync(outFile, json);
  console.log('dist/story.json written');
}
