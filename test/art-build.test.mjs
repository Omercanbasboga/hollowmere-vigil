import { test } from 'node:test';
import assert from 'node:assert/strict';
import { mkdtempSync, mkdirSync, readdirSync, readFileSync, rmSync, writeFileSync } from 'node:fs';
import { tmpdir } from 'node:os';
import { join } from 'node:path';
import { fileURLToPath } from 'node:url';
import { buildArt } from '../art/build.mjs';

const dot = (name) => `export default { name: ${JSON.stringify(name)}, size: [2, 2], palette: 'hollow', frames: [['a.', '.a']] };\n`;

function workspace(sprites) {
  const dir = mkdtempSync(join(tmpdir(), 'vigil-art-'));
  const spritesDir = join(dir, 'sprites');
  mkdirSync(spritesDir);
  for (const [file, src] of Object.entries(sprites)) writeFileSync(join(spritesDir, file), src);
  return { dir, spritesDir, outDir: join(dir, 'out') };
}

test('buildArt writes a png and a json per sprite', async () => {
  const ws = workspace({ 'one.js': dot('one'), 'two.js': `export default [${['two-a', 'two-b'].map((n) => dot(n).replace('export default ', '').trim().replace(/;$/, '')).join(', ')}];\n` });
  try {
    const count = await buildArt(ws);
    assert.equal(count, 3);
    assert.deepEqual(readdirSync(ws.outDir).sort(), ['one.json', 'one.png', 'two-a.json', 'two-a.png', 'two-b.json', 'two-b.png']);
    assert.deepEqual(JSON.parse(readFileSync(join(ws.outDir, 'one.json'), 'utf8')), { frameW: 2, frameH: 2, frames: 1, fps: 6 });
  } finally {
    rmSync(ws.dir, { recursive: true, force: true });
  }
});

test('buildArt clears sheets left over from an earlier build', async () => {
  const ws = workspace({ 'one.js': dot('one') });
  try {
    mkdirSync(ws.outDir);
    writeFileSync(join(ws.outDir, 'gone.png'), 'old');
    await buildArt(ws);
    assert.deepEqual(readdirSync(ws.outDir).sort(), ['one.json', 'one.png']);
  } finally {
    rmSync(ws.dir, { recursive: true, force: true });
  }
});

test('buildArt leaves files that are not sheets alone', async () => {
  const ws = workspace({ 'one.js': dot('one') });
  try {
    mkdirSync(join(ws.outDir, 'keep'), { recursive: true });
    writeFileSync(join(ws.outDir, 'notes.txt'), 'mine');
    await buildArt(ws);
    assert.deepEqual(readdirSync(ws.outDir).sort(), ['keep', 'notes.txt', 'one.json', 'one.png']);
  } finally {
    rmSync(ws.dir, { recursive: true, force: true });
  }
});

test('buildArt will not write into the repo root or over the sprites', async () => {
  const ws = workspace({ 'one.js': dot('one') });
  try {
    await assert.rejects(buildArt({ spritesDir: ws.spritesDir, outDir: ws.spritesDir }), /refusing/);
    await assert.rejects(buildArt({ spritesDir: ws.spritesDir, outDir: ws.dir }), /refusing/);
    await assert.rejects(buildArt({ spritesDir: ws.spritesDir, outDir: fileURLToPath(new URL('..', import.meta.url)) }), /refusing/);
    assert.deepEqual(readdirSync(ws.spritesDir), ['one.js']);
  } finally {
    rmSync(ws.dir, { recursive: true, force: true });
  }
});

test('buildArt rejects names that are not plain file names', async () => {
  for (const name of ['../escape', 'a/b', 'Bad Name', '']) {
    const ws = workspace({ 'bad.js': dot(name) });
    try {
      await assert.rejects(buildArt(ws), /bad\.js.*name/s);
    } finally {
      rmSync(ws.dir, { recursive: true, force: true });
    }
  }
});

test('buildArt rejects duplicate names', async () => {
  const ws = workspace({ 'a.js': dot('same'), 'b.js': dot('same') });
  try {
    await assert.rejects(buildArt(ws), /b\.js.*duplicate.*same/s);
  } finally {
    rmSync(ws.dir, { recursive: true, force: true });
  }
});
