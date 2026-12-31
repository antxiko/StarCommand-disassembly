# Star Command - commented disassembly

*(También [en español](README.es.md).)*

The commented disassembly of **Star Command** (ASCII, 1983) for the MSX, a 16 KB cartridge.

- **100 %** of the binary explained: 16,057 bytes of program and 327 of named data; not one byte unassigned.
- All **360 lines of BASIC** explained, 77 named routines.
- The listing reassembles into the dump **byte for byte** (`make verify`).
- The whole game is BASIC. As text, in `src/starcommand.bas`.
- The sums behind each order and how to win: [HOW TO PLAY IT](docs/HOW-TO-PLAY-IT.md).
- Every picture and sound comes from reading the ROM or running it on an MSX emulated by us.

The site: <https://antxiko.github.io/StarCommand-disassembly/>
(in Spanish: <https://antxiko.github.io/StarCommand-disassembly/es/>).

## Rebuilding it

The image of the original is not distributed. Put yours in the root as `starcommand.rom` (sha1 `225894da...`) and run `make`. The details are in [UNDER THE HOOD](docs/UNDER-THE-HOOD.md).

## Legal

The game belongs to its rights holders. The licence in `LICENSE` covers only the tools, comments, analysis and documentation here. See [LEGAL-NOTICE.md](LEGAL-NOTICE.md).
