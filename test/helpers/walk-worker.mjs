import { isMainThread, parentPort, workerData } from 'node:worker_threads';
import * as memories from './memory-keys.mjs';
import { walkAll } from './walk.mjs';

// Only runs as a worker; node --test also loads every file in test/ directly.
if (!isMainThread) {
  const { storyJson, memoryKind, runs, expectDejavu, races, repeatable, luck, difficulty } = workerData;
  const { problems, endings, counts } = walkAll({ storyJson, makeMemory: memories[memoryKind], runs, expectDejavu, races, repeatable, luck, difficulty });
  parentPort.postMessage({ problems, endings: [...endings], counts });
}
