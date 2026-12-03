import { grid } from '../frames.js';
import { LONG_HAIR, raceBase } from '../src/player.js';

// Fenfolk: grey-green marsh folk with gill slits, amber eyes and fins where ears would be.
// Wet hair is swept back off the brow so the fins stay clear.
const hair = grid(`
  ..............gghhgg............
  ...........gghhiihhhgg..........
  .........ghhiiihhhhhhgg.........
  ........ghhiihhhhghhhhhgg.......
  .......ghhihhhhhghhhhhhhhg......
  ......ghhhhhhhhghhhhhhhhhhg.....
  ......ghhhhhgg.....gghhhhhhg....
  .....ghhhhhg.........ghhhhhhg...
  .....ghhhhg...........ghhhhhg...
  .....ghhhg.............ghhhhg...
  .....ghhg...............ghhhg...
  .....ghg.................ghhg...
  .....gg...................ghg...
`);

// Fins, ribbed and lit from the left; the right one sits in shadow.
const finLeft = grid(`
  0....
  70...
  9700.
  09790
  .9789
  .0978
  ..097
  ...08
`);
const finRight = grid(`
  ....8
  ...87
  .8878
  87887
  7878.
  878..
  77a..
  7a...
`);

// Gill slits down the sides of the neck.
const gills = grid(`
  8......7
  .8....7.
  8......7
  .8....7.
`);

export default raceBase({
  name: 'fenfolk-base',
  map: { 1: '7', 2: '8', 3: '9', 4: '0', '=': 'h', ',': 'g', ';': 'h', ':': 'i', '@': 'a', '^': 'p', '*': 'p', '%': 'o' },
  behind: [[LONG_HAIR.x, LONG_HAIR.y, LONG_HAIR.rows]],
  over: [[8, 3, hair], [8, 14, finLeft], [35, 14, finRight], [20, 30, gills]],
  rim: { 7: 'ρ', 8: 'ρ', 9: 'ρ', 0: 'ρ', g: 'j', h: 'j', i: 'j' },
});
