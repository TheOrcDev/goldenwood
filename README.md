# Goldenwood

<a href="https://goldenwood-c7eb4b97b9.vercel.app"><img src="docs/goldenwood.webp" width="838" alt="Goldenwood: a dirt path leads to a small wooden bridge over a stream, and beside it an oak turns yellow and orange in warm evening light"></a>

You walk round a small wood in the last warm hour of the day: tall pines, a stream with a bridge and stepping stones, a meadow with an oak that lightning split, and a giant pine that fell long ago. The wind goes through all of it in gusts, and you hear it. The year goes with your way: the oaks are green where you begin, turn yellow and orange as you walk, let their leaves fall round you, and stand bare where the path closes. There is nothing to win and nothing to lose.

**[Play it in your browser](https://goldenwood-c7eb4b97b9.vercel.app)**

Goldenwood is a 3D game made with [ORC BLOOD](https://github.com/TheOrcDev/orc-blood), an open-source game engine for coding agents ([orcblood.dev](https://www.orcblood.dev)). This is its whole source: take it apart, change it, or make another game out of it.

## Keys
| Key | What it does |
|---|---|
| W A S D or the arrow keys | walk |
| Mouse, after a click on the picture | look around; Esc frees it again |
| Shift | a tap switches between walking and running; held, you run for as long as you hold it |
| B | steady the head, so that it no longer sways with the steps |
| R | start again, at any time |
| Any walking key, Space or Enter, or looking round | begin, on the title |
| M | sound on and off |

You need a computer with a keyboard and a current Chrome, Edge or Brave. There is no version for phones yet. In a 1920x1080 window at the medium setting it makes between 22 and 34 pictures a second on a Radeon 610M, the small graphics chip inside a desktop Ryzen; the fewest where most leaves fall and among the bare oaks. If you choose nothing, the game decides for itself how finely it draws.

## Run it from the source
You need Linux on x86-64, a Mac with Apple silicon, or Windows 10 or 11 on x86-64, with Node 22 or newer and Git. First the engine's command, `orc`:

```sh
git clone https://github.com/TheOrcDev/orc-blood
cd orc-blood
git checkout -q v0.9.0           # the released version 0.9.0
npm install -g ./cli             # makes the command `orc`; keep this folder
orc doctor --install             # fetches the tools, about 470 MB (Windows: 940 MB)
cd ..
```

Then the game:

```sh
git clone https://github.com/TheOrcDev/goldenwood
cd goldenwood
orc open                         # play it in your browser, Ctrl+C ends it
orc check                        # checks everything a program can judge, and plays the kept games in plays/
```

If npm may not write there (EACCES), leave its line out and write `node ../orc-blood/cli/orc.mjs` wherever it says `orc` (inside `orc-blood` itself: `node cli/orc.mjs`). The [ORC BLOOD README](https://github.com/TheOrcDev/orc-blood#from-nothing-to-a-game) says more about setting it up.

## Change it with your agent
Start your coding agent in the `goldenwood` folder, tell it to read `AGENTS.md` first, and say what should be different, for example:

> Let evening come: after one round the sun goes down, the birds fall silent and an owl begins.

The path, the stream and the hills are in `game/land.blood`, what stands where in `game/show.blood`, the grass and the ground in `game/grow.blood`, the walking in `game/runner.blood`, the light in `game/picture.blood` and the sounds in `game/heard.blood`. How far the year is at each place says `season_at` in `game/game.blood`. The models and sound files are in `assets/`, and the oaks are grown out of the numbers in `models/`: after a change there, `orc make golden_a`.

## How it was made
OrcDev asked for a first-person walk through a low-poly forest that looks and feels like a polished indie game, and a team of AI agents built it in a day. Claude wrote the code, laid out the wood and made the sounds; Astra made the trees, plants and rocks. The oaks and the autumn came three days later, the oaks by Claude with `orc make`, their leaves drawn by a script of Astra's. All of it comes from scripts and formulas: no model was bought and no sound was recorded, and only the oaks have pictures on them, for bunches of leaves. Other agents reviewed the code and judged the looks, five times, and sent it back until they were content.

Before it first went online no person had walked through it. The agents knew it from pictures, from a list of every sound of a whole walk, and from walks that a program takes; those are in `plays/`.

The scripts for the sounds, for the leaves' pictures and for all models but the oaks are not in this repository. `orc check` points at a few sounds as thin, sharp or like a beep: those are the birds and the insects, and they are meant to be so.

The copy of the engine in `engine/` is ORC BLOOD as it stood on 31 December 2026 (commit [987e00c7](https://github.com/TheOrcDev/orc-blood/commit/987e00c792bee047d865c23bc768b2ff3f87badb)), after 0.8.0 and shortly before 0.9.0, with nothing changed in it. The game online is what `orc publish` of that same state made of this source on Linux.

## Licence
Goldenwood is under [MIT](LICENSE-MIT) or [Apache 2.0](LICENSE-APACHE), as you like. A few parts of the engine are taken from others and keep their own licence: [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md). Who made what is in [CREDITS.md](CREDITS.md).
