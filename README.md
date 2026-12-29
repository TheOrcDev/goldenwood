# Goldenwood

<a href="https://goldenwood-c7eb4b97b9.vercel.app"><img src="docs/goldenwood.webp" width="838" alt="Goldenwood: a dirt path leads past a pale stone into a low-poly wood of pines, oaks and birches in warm evening light"></a>

You walk round a small wood in the last warm hour of the day: tall pines, a stream with a bridge and stepping stones, a meadow with an oak that lightning split, and a giant pine that fell long ago. The wind goes through all of it in gusts, and you hear it. There is nothing to win and nothing to lose.

**[Play it in your browser](https://goldenwood-c7eb4b97b9.vercel.app)**

Goldenwood is a small 3D game made with [ORC BLOOD](https://github.com/TheOrcDev/orc-blood), an open-source game engine for coding agents ([orcblood.dev](https://www.orcblood.dev)). This is its whole source: take it apart, change it, or make another game out of it.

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

You need a computer with a keyboard and a current Chrome, Edge or Brave. There is no version for phones yet. In a 1920x1080 window at the medium setting it makes a steady 60 pictures a second on a Mac with Apple M4, and about 28 on a Radeon 610M, the small graphics chip inside a desktop Ryzen. High makes about 40 and 15 there. If you choose nothing, the game decides for itself how finely it draws.

## Run it from the source
You need Linux on x86-64, a Mac with Apple silicon, or Windows 10 or 11 on x86-64, with Node 22 or newer and Git. First the engine's command, `orc`, in the version this game was made with:

```sh
git clone https://github.com/TheOrcDev/orc-blood
cd orc-blood
git checkout -q v0.1.1           # the released version 0.1.1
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

The path, the stream and the hills are in `game/land.blood`, what stands where in `game/show.blood`, the grass and the ground in `game/grow.blood`, the walking in `game/runner.blood`, the light in `game/picture.blood` and the sounds in `game/heard.blood`. The models and sound files are in `assets/`.

## How it was made
OrcDev asked for a first-person walk through a low-poly forest that looks and feels like a polished indie game, and a team of AI agents built it in a day. Claude wrote the code, laid out the wood and made the sounds; Astra made the trees, plants and rocks. All of it comes from scripts and formulas: no model was bought, no sound was recorded, and there are no pictures on the models. Other agents reviewed the code and judged the looks, five times, and sent it back until they were content.

Before it went online no person had walked through it. The agents knew it from pictures, from a list of every sound of a whole walk, and from walks that a program takes; those are in `plays/`.

The scripts for the models and sounds are not in this repository. `orc check` points at a few sounds as thin, sharp or like a beep: those are the birds and the insects, and they are meant to be so.

The copy of the engine in `engine/` is ORC BLOOD 0.1.1 with 19 files changed or added, nearly all for wind in the plants. `engine/sums.json` lists each of them under `patches`, `orc check` knows them, and everything you need is in this repository. Only `orc upgrade` doesn't work here: it would replace them. If you compare your build with the game online: `game.wasm` there is the same program, but the remarks in its shaders are blanked out, so its checksum is another one. It was built on a Mac; built on Linux, one of its 1185 functions comes out a little different.

## Licence
Goldenwood is under [MIT](LICENSE-MIT) or [Apache 2.0](LICENSE-APACHE), as you like. A few parts of the engine are taken from others and keep their own licence: [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md). Who made what is in [CREDITS.md](CREDITS.md).
