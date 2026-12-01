import { lift } from './frames.js';

// Every 48x48 portrait layer breathes the same way, so race, outfit and wound layers stay in step.
// The chest and shoulders rise one pixel; the head stays put.
const BREATH_ROW = 33;

// Frames: rest, breath in, rest, blink.
export const idle = (rest, blink = rest) => [rest, lift(rest, BREATH_ROW), rest, blink];

// Long holds on the breath, a quick blink.
export const IDLE_DURATIONS = [900, 1000, 800, 120];
export const WOUNDED_DURATIONS = [500, 650, 450, 140];
