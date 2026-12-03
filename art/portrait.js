import { lift } from './frames.js';

// Every 48x48 portrait layer breathes the same way, so race, outfit and wound layers stay in step.
// The chest and shoulders rise two pixels over a breath; the head stays put.
const BREATH_ROW = 33;

// Frames: rest, breathing in, full breath, breathing out, eyes shut, lids lifting.
// The lids drop in one frame and come up over two, so the blink does not read as a flash.
// Rows from still down stay put (something the sitter leans on).
export function idle(rest, shut = rest, half = shut, still = rest.length) {
  const up = lift(rest, BREATH_ROW, still);
  return [rest, up, lift(up, BREATH_ROW, still), up, shut, half];
}

// Long holds at rest and at the top of the breath, quick moves between them, a short blink.
export const IDLE_DURATIONS = [1900, 180, 700, 220, 110, 80];
