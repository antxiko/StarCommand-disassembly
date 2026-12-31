# Secrets and slips

## A wrong letter

Now and then reinforcements arrive from another quadrant, picked at random. But line 2560 says this:

```
2560 TM=FNR(8):TM=FNR(8):IFTM=XXANDRM=YYTHEN2560 ...
```

It draws **the row twice** and the column never: the second `TM` should have been `RM`. The column is whatever was left from before.

## The Klimzons hit each other too

Their torpedoes go in a straight line to where you were. If another Klimzon is in the way, it loses 700, just as you would. And if there is a star or a base, it is destroyed.

## Six routines in eight lines

To take a sprite off the screen there isn't one routine with a number, but six ways into the same one, one below the other:

```
22993 SN=SN-1
22994 SN=SN-1
22995 SN=SN-1
22996 SN=SN-1
22997 SN=SN-1
22998 SN=SN+8
22999 PUTSPRITESN,(0,199):SN=0:RETURN
```

Depending on where you come in, it subtracts more or fewer times, and a different sprite comes out.

## The breakdown list never breaks down

When something fails, one of the eight devices is drawn, but if the fifth comes up, the list itself, it passes the fault on to **the computer**, which therefore fails three times as often as the others.

## What is left behind

At the end there are six sprites and, after them, repeated pieces of the same drawings. Line 2040 does the same as 1980 and is never reached.

## The same author

H. Godai also signs [Pairs](https://antxiko.github.io/Pairs-disassembly/) and the music of [Scope On](https://antxiko.github.io/ScopeOn-disassembly/), from the same year.
