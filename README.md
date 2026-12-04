# Hollowmere: The Vigil

A branching story game set in the world of [hollowmere](https://github.com/Omercanbasboga/hollowmere).

Play it here: https://omercanbasboga.github.io/hollowmere-vigil/

The bell under the mere has not rung in forty years, and tonight it does. You are the new Warden of the keep, with your predecessor's ledger, his letter and the iron Nail that pins the ward-stone. One run covers that night: the keep and the village in the first act, one of three ways down (the Drowned Way, the Ash Choir or the Walled Garrison) in the second, and the ward-stone in the third.

You pick an ancestry (Keepborn, Fenfolk, Ashen, Barrowkin or Hollowtouched) and a calling (Blade, Rite, Shadow, Speaker or Mender). Both set your stats and decide which choices you are offered, and the opening scene is different for each ancestry. Checks are a d20 plus a stat against a target number. Pip, Corran and Ilse each keep a trust score for how you treat them, and some of them can leave or die before morning.

There are 12 endings. Apart from the fallback ending, each one needs at least three things to be true at once, such as what you did at the stone, how many names you learned and how far a companion trusts you, so no single choice decides how the night ends. The game also remembers past runs. Endings and secrets you have seen carry over, and on a later run some scenes add a line of déjà vu or open a path that was closed the first time. You can switch between English and Turkish at any point in a run without losing your place.

## How it's built

The story is written in [Ink](https://www.inklestudios.com/ink/) and played with inkjs 2.4.0. Everything else is plain JavaScript modules without a framework. Ink has the text and branching. The dice, the stats, the ending rules and the memory between runs are in JavaScript, and Ink calls them through external functions.

Each language is its own compiled story. Ink bakes choice text into its saved state, so switching language keeps a checkpoint from the last choice and replays that step in the other story with the same variables and the same dice rolls.

All the pictures are drawn in code. Each sprite is a grid of characters where each character is a colour from one shared palette (`art/palette.js`). `npm run build` turns them into PNG sprite sheets with a small encoder I wrote on top of Node's zlib, so there is no image library and no art files to keep in sync. The page scales them by whole numbers with `image-rendering: pixelated`.

The tests I care most about are the story ones. A random walk plays every ancestry and calling combination to the end, once with an empty memory and once with a veteran memory, and fails on dead ends, déjà vu lines with an empty memory, endings that do not resolve or text shown twice in one run. A few scripted routes cover the endings random play rarely finds, and the suite fails if any ending is never reached. Another test compares the compiled English and Turkish stories (knots, choices, variables, tags and conditions) so a translation cannot drift from the original. localStorage is always wrapped in try/catch, and there are tests for storage that throws, because the game has to run with site data blocked.

## Running it locally

Needs Node 20 or later.

```bash
npm install
npm test          # compiles the Ink, then a quick run of every test
npm run test:all  # same, with the full number of random runs (what CI runs)
npm run build     # writes the playable game to dist/
python3 -m http.server 8000 --directory dist
```

Then open `localhost:8000`. The game loads its story with `fetch`, so it needs a server; opening `index.html` from disk will not work. Pushes to `main` are tested, built and deployed to GitHub Pages by `.github/workflows/pages.yml`.

## Credits and license

The sounds are CC0 and CC-BY 3.0 pieces from OpenGameArt.org, listed with links in [assets/CREDITS.md](assets/CREDITS.md). The code is MIT licensed, see [LICENSE](LICENSE).
