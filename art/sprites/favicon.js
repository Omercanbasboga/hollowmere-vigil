import moth from './grave-moth.js';

// The tab icon: the grave moth at rest on the air, on a dark rounded tile so it shows on light
// and dark tab bars alike.
const corner = (x, y) => Math.min(x, 31 - x) + Math.min(y, 31 - y) < 3;

export default {
  name: 'favicon',
  size: [32, 32],
  palette: 'hollow',
  frames: [moth.frames[0].map((row, y) => [...row].map((ch, x) => (ch !== '.' ? ch : corner(x, y) ? '.' : 'a')).join(''))],
};
