// Per-scene light and air for the banner. Keys are the bg names used in the ink tags;
// a scene with no entry gets no effects. Coordinates are in banner pixels (160x90).
//   grade     tint and vignette colour
//   vignette  edge darkening strength, 0.25 to 0.4
//   lights    glow discs; flicker 0 (steady) to 1 (guttering)
//   rays      slanted light shafts; dx/dy is the slant per row
//   pulses    rings of light swelling out from a point; squash flattens them onto water
//   particles one group or a list of groups: dust, embers, drips, mist or twinkle
//             (twinkle stays put and only blinks; `points` pins particles to given spots)
export const FX_SCENES = {
  gate: {
    grade: '#0d1018',
    vignette: 0.32,
    lights: [
      { x: 50, y: 36, r: 13, color: '#ffa851', flicker: 0.5 },
      { x: 110, y: 36, r: 13, color: '#ffa851', flicker: 0.5 },
    ],
    particles: [
      { kind: 'embers', n: 3, area: [48, 30, 53, 34], life: 34 },
      { kind: 'embers', n: 3, area: [108, 30, 113, 34], life: 34 },
    ],
  },
  shrine: {
    grade: '#120d14',
    vignette: 0.35,
    lights: [
      { x: 81, y: 46, r: 24, color: '#ff9f45', flicker: 0.45 },
      { x: 57, y: 55, r: 7, color: '#ff8a3a', flicker: 0.3 },
      { x: 104, y: 55, r: 7, color: '#ff8a3a', flicker: 0.3 },
      { x: 39, y: 61, r: 6, color: '#ff8a3a', flicker: 0.2 },
      { x: 121, y: 61, r: 6, color: '#ff8a3a', flicker: 0.2 },
    ],
    particles: { kind: 'embers', n: 10, area: [76, 40, 88, 48], life: 40 },
  },
  tower: {
    grade: '#140f12',
    vignette: 0.3,
    lights: [
      { x: 92, y: 45, r: 20, color: '#ffc46b', flicker: 0.25 },
      { x: 124, y: 22, r: 9, color: '#9bb6ff', flicker: 0 },
    ],
    particles: { kind: 'dust', n: 14, area: [50, 14, 130, 60], wind: [0.15, -0.05], color: '#f0d9a8' },
  },
  well: {
    grade: '#14111c',
    vignette: 0.3,
    lights: [
      { x: 50, y: 32, r: 26, color: '#b8805a', flicker: 0 },
      { x: 57, y: 38, r: 8, color: '#ffa851', flicker: 0.35 },
      { x: 22, y: 40, r: 6, color: '#ffa851', flicker: 0.2 },
      { x: 120, y: 40, r: 6, color: '#ffa851', flicker: 0.2 },
    ],
    particles: [
      { kind: 'mist', n: 6, area: [0, 50, 160, 62], wind: [0.4, 0] },
      { kind: 'mist', n: 6, area: [0, 8, 160, 30], wind: [0.2, 0], color: '#b08e7e' },
    ],
  },
  hut: {
    grade: '#150e0c',
    vignette: 0.32,
    lights: [
      { x: 75, y: 59, r: 22, color: '#ff9d4a', flicker: 0.5 },
      { x: 130, y: 30, r: 14, color: '#8d9bd6', flicker: 0 },
    ],
    particles: [
      { kind: 'embers', n: 6, area: [68, 50, 82, 56], life: 30 },
      { kind: 'dust', n: 8, area: [40, 20, 120, 70], wind: [0.1, -0.05], color: '#f0c890' },
    ],
    rays: [
      { x: 114, y: 62, dx: -3, dy: 1, w: 7, len: 26, color: '#b08e7e', alpha: 0.1 },
    ],
  },
  courtyard: {
    grade: '#0f0f1a',
    vignette: 0.33,
    lights: [
      { x: 37, y: 56, r: 10, color: '#ffa851', flicker: 0.25 },
      { x: 104, y: 57, r: 9, color: '#ffa851', flicker: 0.45 },
      { x: 133, y: 42, r: 6, color: '#ffa851', flicker: 0.15 },
    ],
    particles: { kind: 'mist', n: 5, area: [0, 70, 160, 84], wind: [0.3, 0] },
  },
  causeway: {
    grade: '#0c1219',
    vignette: 0.33,
    lights: [
      { x: 127, y: 21, r: 8, color: '#ff9a4a', flicker: 0.3 },
      { x: 110, y: 27, r: 6, color: '#ff9a4a', flicker: 0.3 },
      { x: 11, y: 62, r: 6, color: '#ffa851', flicker: 0.2 },
      { x: 41, y: 64, r: 6, color: '#ffa851', flicker: 0.2 },
    ],
    particles: { kind: 'mist', n: 8, area: [0, 46, 160, 66], wind: [0.25, 0] },
  },
  'causeway-dawn': {
    grade: '#16101a',
    vignette: 0.25,
    lights: [
      { x: 66, y: 45, r: 18, color: '#ffd9a0', flicker: 0 },
    ],
    particles: [
      { kind: 'mist', n: 8, area: [0, 52, 160, 68], wind: [0.2, 0], color: '#d8c2b0' },
      { kind: 'twinkle', n: 6, points: [[65, 55], [68, 59], [64, 63], [67, 67], [63, 71], [69, 75]], color: '#fff4d0' },
    ],
  },
  fen: {
    grade: '#10121c',
    vignette: 0.25,
    lights: [
      { x: 52, y: 40, r: 15, color: '#dfe6ff', flicker: 0 },
    ],
    particles: [
      { kind: 'mist', n: 8, area: [0, 44, 160, 60], wind: [0.2, 0] },
      { kind: 'twinkle', n: 7, points: [[50, 49], [54, 52], [48, 55], [53, 58], [57, 61], [46, 64], [52, 67]], color: '#fff4d0' },
    ],
  },
  chapel: {
    grade: '#151530',
    vignette: 0.35,
    lights: [
      { x: 80, y: 36, r: 30, color: '#b3c2ff', flicker: 0 },
      { x: 54, y: 56, r: 9, color: '#ffb35a', flicker: 0.4 },
      { x: 106, y: 56, r: 9, color: '#ffb35a', flicker: 0.4 },
    ],
    rays: [
      { x: 69, y: 38, dx: 1, dy: 3, w: 3, len: 50, color: '#d6e0ff', alpha: 0.12 },
      { x: 78, y: 34, dx: 1, dy: 3, w: 3, len: 54, color: '#d6e0ff', alpha: 0.14 },
      { x: 87, y: 38, dx: 1, dy: 3, w: 3, len: 50, color: '#d6e0ff', alpha: 0.12 },
    ],
    particles: { kind: 'dust', n: 18, area: [64, 30, 104, 86], wind: [0.12, 0.06], color: '#e4ebff' },
  },
  gallery: {
    grade: '#0b1416',
    vignette: 0.32,
    lights: [
      { x: 80, y: 89, r: 26, color: '#9a6a36', flicker: 0.25 },
      { x: 80, y: 51, r: 7, color: '#7f9a94', flicker: 0 },
    ],
    particles: [
      { kind: 'dust', n: 10, area: [40, 50, 120, 88], wind: [0.05, -0.04], color: '#f0d0a0' },
      { kind: 'mist', n: 3, area: [20, 80, 140, 88], wind: [0.15, 0], color: '#8fb0a8' },
    ],
  },
  cellar: {
    grade: '#140e0c',
    vignette: 0.34,
    lights: [
      { x: 87, y: 46, r: 18, color: '#ffb35a', flicker: 0.4 },
      { x: 52, y: 36, r: 8, color: '#ffa851', flicker: 0.5 },
      { x: 108, y: 36, r: 8, color: '#ffa851', flicker: 0.5 },
    ],
    particles: { kind: 'dust', n: 10, area: [66, 26, 96, 88], wind: [0.08, -0.04], color: '#f0c890' },
  },
  wardstone: {
    grade: '#0b1418',
    vignette: 0.33,
    lights: [
      { x: 80, y: 52, r: 16, color: '#7fe0d0', flicker: 0.15 },
      { x: 80, y: 72, r: 30, color: '#2f98a0', flicker: 0 },
    ],
    pulses: [
      { x: 80, y: 70, r: 40, squash: 0.27, color: '#7fe0d0', alpha: 0.35, period: 36 },
      { x: 80, y: 70, r: 40, squash: 0.27, color: '#7fe0d0', alpha: 0.35, period: 36, offset: 18 },
    ],
    particles: [
      { kind: 'mist', n: 6, area: [42, 62, 118, 80], wind: [0.15, 0], color: '#7fe0d0' },
      { kind: 'dust', n: 8, area: [66, 18, 96, 62], wind: [0.04, -0.06], color: '#a8f0e0' },
    ],
  },
  vault: {
    grade: '#110e18',
    vignette: 0.33,
    lights: [
      { x: 80, y: 46, r: 16, color: '#b49ae0', flicker: 0.2 },
      { x: 80, y: 67, r: 7, color: '#6a4f8f', flicker: 0 },
      { x: 80, y: 89, r: 30, color: '#b07a48', flicker: 0.3 },
    ],
    particles: [
      { kind: 'drips', n: 3, area: [70, 36, 92, 66], xs: [73, 86, 91], color: '#9aa3b8' },
      { kind: 'dust', n: 8, area: [54, 28, 106, 64], wind: [0.03, 0.04], color: '#c4b4e4' },
    ],
  },
  undercroft: {
    grade: '#10121a',
    vignette: 0.32,
    lights: [
      { x: 80, y: 6, r: 12, color: '#9aa3b8', flicker: 0 },
      { x: 80, y: 50, r: 20, color: '#7d88a8', flicker: 0 },
    ],
    rays: [
      { x: 71, y: 7, dx: -1, dy: 8, w: 7, len: 60, color: '#c8d0e0', alpha: 0.1 },
      { x: 82, y: 7, dx: 1, dy: 5, w: 7, len: 60, color: '#c8d0e0', alpha: 0.12 },
    ],
    particles: { kind: 'dust', n: 16, area: [64, 8, 98, 68], wind: [0.04, 0.08], color: '#d6dcea' },
  },
  gatehouse: {
    grade: '#100f16',
    vignette: 0.35,
    lights: [
      { x: 103, y: 57, r: 20, color: '#ffb35a', flicker: 0.35 },
      { x: 70, y: 31, r: 6, color: '#9bb6ff', flicker: 0 },
      { x: 98, y: 31, r: 6, color: '#9bb6ff', flicker: 0 },
    ],
    rays: [
      { x: 69, y: 47, dx: -3, dy: 4, w: 3, len: 39, color: '#c8d4ff', alpha: 0.12 },
      { x: 97, y: 47, dx: -3, dy: 4, w: 3, len: 39, color: '#c8d4ff', alpha: 0.12 },
    ],
    particles: { kind: 'dust', n: 12, area: [34, 48, 100, 86], wind: [-0.06, 0.04], color: '#d0d8f0' },
  },
  village: {
    grade: '#0f0e18',
    vignette: 0.33,
    lights: [
      { x: 70, y: 54, r: 14, color: '#ffb35a', flicker: 0.4 },
      { x: 19, y: 44, r: 6, color: '#ffa851', flicker: 0.2 },
      { x: 108, y: 48, r: 6, color: '#ffa851', flicker: 0.2 },
      { x: 135, y: 13, r: 4, color: '#ff9a4a', flicker: 0.3 },
      { x: 70, y: 80, r: 5, color: '#ff9a4a', flicker: 0.4 },
    ],
    particles: { kind: 'mist', n: 6, area: [0, 64, 160, 86], wind: [0.2, 0] },
  },
  tunnel: {
    grade: '#0b1214',
    vignette: 0.3,
    lights: [
      { x: 54, y: 89, r: 26, color: '#a87444', flicker: 0.35 },
      { x: 72, y: 54, r: 5, color: '#ff9a4a', flicker: 0.3 },
    ],
    particles: [
      { kind: 'drips', n: 4, area: [60, 33, 100, 50], xs: [67, 74, 88, 94], color: '#9aa3b8' },
      { kind: 'mist', n: 6, area: [0, 50, 160, 66], wind: [0.15, 0], color: '#6a8a88' },
    ],
  },
  sluice: {
    grade: '#0b1216',
    vignette: 0.33,
    lights: [
      { x: 30, y: 89, r: 28, color: '#a87444', flicker: 0.3 },
      { x: 80, y: 72, r: 18, color: '#5f8a8a', flicker: 0 },
    ],
    pulses: [
      { x: 80, y: 38, r: 30, color: '#7fe0d0', alpha: 0.14, period: 60 },
    ],
    particles: { kind: 'mist', n: 10, area: [44, 62, 116, 76], wind: [0.3, 0], color: '#c8d8d8' },
  },
  hill: {
    grade: '#0d0f18',
    vignette: 0.3,
    lights: [
      { x: 102, y: 44, r: 12, color: '#ff8a3a', flicker: 0.35 },
      { x: 26, y: 35, r: 4, color: '#ffa851', flicker: 0.2 },
    ],
    particles: [
      { kind: 'twinkle', n: 9, points: [[116, 2], [94, 5], [153, 6], [127, 7], [113, 12], [50, 18], [20, 8], [70, 4], [140, 15]], color: '#dfe6ff' },
      { kind: 'embers', n: 3, area: [96, 30, 108, 48], life: 30 },
    ],
  },
};
