// Named palettes: one character per colour, '.' is always transparent.
// Ramps run dark to light and shift hue as they go (cool shadows, warm lights).
const palettes = {
  hollow: {
    // stone, cold grey-blue
    a: '#12141c', b: '#1e2230', c: '#2f3548', d: '#4a5268', e: '#6d7690', f: '#9aa3b8',
    // bog green
    g: '#1a2b25', h: '#2a4a3a', i: '#3f6b45', j: '#6a9a52',
    // ember
    m: '#4a1f24', n: '#a8481f', o: '#e07a2a', p: '#f4b650',
    // bone
    q: '#8a7e6c', r: '#c2b79e', s: '#ece3cc',
    // ward light
    t: '#1d5a63', u: '#2f98a0', v: '#7fe0d0',
    // blood
    w: '#4d1020', x: '#8c1f2e', y: '#c7384a',
    // skin
    1: '#5a3a33', 2: '#94624c', 3: '#c98f6c', 4: '#ecc09a',
    // fenfolk skin, cold grey-green
    7: '#26343a', 8: '#435b58', 9: '#6d8a78', 0: '#a3b592',
    // travelling cloth, muted teal
    k: '#1a2a30', l: '#2b4547', z: '#4f6f69',
    // hollow violet
    5: '#3b2a55', 6: '#6a4f8f', A: '#b49ae0',
    // stone in warm light, between the stone and skin ramps
    B: '#3a2c31',
    // ashen skin, pale and greyed
    C: '#3d3640', D: '#7a6e6c', E: '#b8aa9c', F: '#e4d9c8',
    // barrowkin skin, chalk and stone
    G: '#383d44', H: '#6c716f', I: '#a6a89c', J: '#d6d4c4',
    // hollowtouched skin, bloodless with a violet cast
    K: '#2a2a40', L: '#615a78', M: '#a49bae', N: '#e0d6d9',
    // leather and brown hair
    O: '#2e211d', P: '#5a3f2e', Q: '#8c6440',
    // npcs and creatures
    // drowned skin, blue and waterlogged
    R: '#28303f', S: '#46606a', T: '#7d9a96', U: '#c2d0b8',
    // madder wool, a faded soldier's red
    V: '#6e322e', W: '#985744',
    // backgrounds
    // dusk and dawn sky, from the high cold sky down to the weak-tea light on the horizon
    '{': '#2a2638', '}': '#4b4256', '<': '#7a6670', '>': '#b08e7e', '~': '#d9b48a',
    // pale dawn
    '|': '#c3c6c2',
    // dry reed and thatch
    '[': '#5e5030', ']': '#94804c',
    // endings
    // dawn and dusk sky, plum through rose to pale gold
    'α': '#4a3550', 'β': '#7d4f63', 'γ': '#b8706a', 'δ': '#e0a07a', 'ε': '#f4d6a4',
    // open water and morning haze
    'ζ': '#22384a', 'η': '#3d5d70', 'θ': '#6c8f9c', 'ι': '#b9c9c8',
    // batch 2
    // chapel stone, deep blue-violet, and the white of its window
    'κ': '#1d2140', 'λ': '#2d3361', 'μ': '#4a4f8a', 'ν': '#dfeaff',
    // gallery: the dark teal of the hall and the moonlit edge of its stone
    'ξ': '#0e1719', 'ο': '#86ad9f',
    // batch 4
    // rim light on skin where the light catches an edge: ruddy keep skin, grey-green fen skin
    'π': '#f7d8a8', 'ρ': '#cbd49c',
  },
};

export default palettes;
