import { createMemory } from '../../src/rules/memory.js';
import { blankStorage, veteranMemory } from './memory-keys.mjs';

function memoryOf(...runs) {
  const memory = createMemory(blankStorage());
  for (const run of runs) memory.recordRun(run);
  return memory;
}

// Scripted runs for the endings a random walk finds rarely or never. Each one is a real
// playthrough: the patterns pick choices in order of preference, and every roll succeeds.
export const ROUTES = [
  {
    // A second vigil (echoes 2), Pip kept close and trusting, few names, and the Nail pulled.
    ending: 'ending_11',
    character: { name: 'Isen', race: 'ashen', cls: 'shadow' },
    memory: () => memoryOf({ ending: 'ending_05', secrets: ['stone_hunger'] }),
    prefer: [/Stand your ground/, /Walk down to the market/, /Lift it back off her/, /Tell her to keep it hidden/, /Come on, then/,
      /Go down to the ward-stone/, /Look in on the old gatehouse/, /Ask him why he left/, /^Say nothing$/,
      /Tell her she's welcome/, /Go down to the gate/, /Drive it off/, /Close the ledger/, /The Drowned Way/,
      /Let Pip go first/, /Go on toward the sluice/, /Hold still/, /Go on to the gate/, /Open the sluice/, /Sit with Pip/,
      /off the cart/, /Stand still until they settle/, /Pull the Nail/, /Lay your hand on it/],
  },
  {
    // The shrine with Ilse trusted and her voice unspent, then Ilse at the stone.
    ending: 'ending_03',
    character: { name: 'Isen', race: 'keepborn', cls: 'mender' },
    memory: () => memoryOf(),
    prefer: [/Stand your ground/, /Look in on the old gatehouse/, /Tell him he can stay/, /Walk down to the market/, /Let her go/,
      /Tell her to keep it hidden/, /^Let her come$/, /Go down to the ward-stone/, /Put your hand on the Nail/,
      /^Say nothing$/, /Wait until she has finished/, /Go down to the gate/, /Drive it off/, /Close the ledger/,
      /The Ash Choir/, /Let Ilse lead/, /Go up toward the flame/, /Wait for her/, /Say both names aloud/,
      /Smother it/, /Sit with Ilse/, /off the cart/, /Stand still until they settle/, /Tell her the truth/,
      /Go after her/, /No, Pip/, /Renew the ward/, /Let Ilse go/],
  },
  {
    // Three vigils behind, the Warden's own name seen in the chapel, and the Wake.
    ending: 'ending_12',
    character: { name: 'Isen', race: 'barrowkin', cls: 'rite' },
    memory: veteranMemory,
    prefer: [/Stand your ground/, /Go to the chapel/, /Read the names/, /Visit Mother Agathe/, /Let her get on with the net/, /Walk down to the market/, /Not this time/, /^Don't ask$/,
      /Let her go/, /Tell her to keep it hidden/, /^Let her come$/, /^Say nothing$/, /Wait until she has finished/,
      /Go down to the gate/, /^"Nell\."$/, /Close the ledger/, /The Walled Garrison/, /Read the board by the stair/,
      /Walk down the vault toward the table/, /Let him answer/, /Send Pip up the stair/, /Speak for him/,
      /Tell her the truth/, /Leave it where it lies/, /Take the skull up to the stone/, /Sit with Pip/,
      /Stand aside and let the cart go down/, /Wake up/],
  },
  {
    // Corran trusted with the oath-ring, Pip home in the village, and Corran given to the stone.
    ending: 'ending_04',
    character: { name: 'Isen', race: 'keepborn', cls: 'blade' },
    memory: () => memoryOf(),
    prefer: [/Stand your ground/, /Go down to the ward-stone/, /Put your hand on the Nail/, /Find the Reeve afterwards, alone/, /^Let him go$/,
      /Tell her she's welcome, and keep walking/, /Look in on the old gatehouse/, /Give him your family's oath-ring/,
      /Go to the chapel of names/, /Hold out your hand to the moths/, /Go down to the gate/, /Drive it off with fire/,
      /Sit with Corran on the gate step/, /The Ash Choir/, /Let Ilse lead/, /Climb to the loft/, /Climb up yourself/,
      /Go up toward the flame/, /Wait for her/, /Say both names aloud/, /Feed the flame/, /Sit with Ilse/,
      /Stand aside and let the cart go down/, /Stand still until they settle/, /Look at Corran/, /Renew the ward/,
      /Let Corran go/],
  },
  {
    // Hollowtouched, through the garrison vault with nothing killed, and the Nail pulled.
    ending: 'ending_06',
    character: { name: 'Isen', race: 'hollowtouched', cls: 'shadow' },
    memory: () => memoryOf(),
    prefer: [/Stand your ground/, /Look in on the old gatehouse/, /Ask him why he left the garrison/, /^Say nothing$/, /Tell her to go home/,
      /Go to the chapel of names/, /Leave them in peace/, /Go down to the ward-stone/, /Put your hand on the Nail/,
      /Go down to the gate/, /Walk out among them/, /See that Pip gets some sleep/, /The Walled Garrison/,
      /Let Corran take the bricks down/, /Walk down the vault toward the table/, /Step in front of him and answer for yourself/,
      /He was wrong, and you were right to refuse/, /Leave it where it lies/, /Take the skull up to the stone/,
      /Sit on your own and get your breath/, /Stand aside and let the cart go down/, /Stand still until they settle/, /Pull the Nail/],
  },
];
