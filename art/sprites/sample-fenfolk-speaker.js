import base from './sample-fenfolk-base.js';
import outfit from './sample-speaker-outfit.js';
import wound from './sample-wound.js';
import { IDLE_DURATIONS, WOUNDED_DURATIONS } from '../portrait.js';

export default [
  { name: 'sample-fenfolk-speaker', durations: IDLE_DURATIONS, layers: [base, outfit] },
  { name: 'sample-fenfolk-speaker-wounded', durations: WOUNDED_DURATIONS, layers: [base, outfit, wound] },
];
