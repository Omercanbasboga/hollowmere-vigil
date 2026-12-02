import { startGame } from '../../src/engine.js';
import { STEP_CAP } from './walk.mjs';

// Every d20 comes up 20, so a scripted run never depends on luck.
export const alwaysSucceed = () => 0.99;

// Plays one run by preference. At each choice the first pattern in `prefer` that matches
// any choice on offer is taken. A choice point no pattern covers stops the run.
export function playScript({ storyJson, character, memory, prefer, rng = alwaysSucceed }) {
  const game = startGame({ storyJson, character, memory, rng });
  const transcript = [];
  for (let steps = 0; steps < STEP_CAP; steps++) {
    const step = game.step();
    for (const line of step.lines) transcript.push(line.text);
    if (step.ending !== undefined) return { ending: step.ending, transcript, game };
    const texts = step.choices.map((c) => c.text);
    const pattern = prefer.find((p) => texts.some((t) => p.test(t)));
    if (!pattern) {
      throw new Error(`no scripted choice among: ${texts.join(' | ')}\n  after: ${transcript.slice(-2).join(' / ')}`);
    }
    const choice = step.choices.find((c) => pattern.test(c.text));
    transcript.push(`> ${choice.text}`);
    game.choose(choice.index);
  }
  throw new Error(`no ending within ${STEP_CAP} steps`);
}
