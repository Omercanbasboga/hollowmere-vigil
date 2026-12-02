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
    prefer: [/Walk down to the market/, /Lift it back off her/, /Tell her to keep it hidden/, /Come on, then/,
      /Go down to the ward-stone/, /Look in on the old gatehouse/, /Ask him why he left/, /^Say nothing$/,
      /Tell her she's welcome/, /Go down to the gate/, /Drive it off/, /Close the ledger/, /The Drowned Way/,
      /Let Pip go first/, /Go on toward the sluice/, /Hold still/, /Open the sluice/, /Sit with Pip/,
      /off the cart/, /Stand still until they settle/, /Pull the Nail/, /Lay your hand on it/],
  },
  {
    // The shrine with Ilse trusted and her voice unspent, then Ilse at the stone.
    ending: 'ending_03',
    character: { name: 'Isen', race: 'keepborn', cls: 'mender' },
    memory: () => memoryOf(),
    prefer: [/Look in on the old gatehouse/, /Tell him he can stay/, /Walk down to the market/, /Let her go/,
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
    prefer: [/Go to the chapel/, /Read the names/, /Visit Mother Agathe/, /Walk down to the market/, /Not this time/,
      /Let her go/, /Tell her to keep it hidden/, /^Let her come$/, /^Say nothing$/, /Wait until she has finished/,
      /Go down to the gate/, /^"Nell\."$/, /Close the ledger/, /The Walled Garrison/, /Read the board by the stair/,
      /Walk down the vault toward the table/, /Let him answer/, /Send Pip up the stair/, /Speak for him/,
      /Tell her the truth/, /Leave it where it lies/, /Take the skull up to the stone/, /Sit with Pip/,
      /Stand aside and let the cart go down/, /Wake up/],
  },
];
