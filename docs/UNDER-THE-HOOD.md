# Under the hood

| | |
|---|---|
| Bytes explained | 16,384, 100% |
| Lines of BASIC | 360, all explained |
| Program bytes | 16,057 |
| Everything else | 327 bytes |
| Named routines | 77 |
| sha1 of the dump | `225894da7e3afabf33abf05e519e1f6bcac77a21` |

The whole game is an MSX BASIC program, with no machine code, and it fills the cartridge to the end. The program as text is in `src/starcommand.bas`, and converted back it gives the same bytes. The notes, in Spanish, sometimes go in groups: one for several lines in a row.

## The galaxy, in a number

Each quadrant is **a single three-digit number**: 307 is three Klimzons, no base and seven stars. If you haven't seen it yet, it carries 10,000 more. The places inside the quadrant aren't kept: they are drawn again every time you enter.

## The fight

`una_casilla` (0xB3E3, line 30000) looks at **one sector per turn**. If there is a Klimzon, it fires. After all 64 it starts again, and a tenth of time is taken off.

The stick is read separately, by the clock, five times a second.

## The course dial

It is worked out only once, at the start: thirty-two directions, 11.25 degrees apart.

## If something fails

Line 4 sends any error to 48000, which goes back to the bridge without a word.

## The drawings

![the sprites](imagenes/sprites.png)

*The Enterprise, the order marker, the two steps of the torpedo, the base and the Klimzon. In the fight, the Klimzons are drawn with DRAW.*

## What has been checked

- One game won and another lost, start to finish, with the keyboard on our emulator.
- We have not played with a joystick, or with more than thirty Klimzons.
- It has not been tried on a real MSX.
