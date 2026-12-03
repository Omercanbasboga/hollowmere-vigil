import keep from '../src/scenes/keep.js';
import mere from '../src/scenes/mere.js';
import below from '../src/scenes/below.js';

// Scene banners, one sheet per `# bg:` name used in the story. Painted by the scene modules in
// art/src/scenes from the shared kit in art/src/scene-kit.js.
const scenes = [...keep, ...mere, ...below];

export default scenes.map(({ name, paint, frames = 1, durations }) => ({
  name,
  size: [160, 90],
  palette: 'hollow',
  frames: Array.from({ length: frames }, (_, f) => paint(f).rows()),
  ...(frames > 1 && durations ? { durations } : {}),
}));
