# Episode 4: the 68000

Code and disk images for episode 4 of Learning Lorraine, the YouTube series where I learn to program the Commodore Amiga 500 from scratch.

The episode asks an old question: did Stunt Car Racer run better on the Atari ST, because its 68000 runs at 8 MHz and the Amiga's at 7.09? Part of the answer is a stopwatch duel: the same counting loop on both machines.

## What is in this folder

| File | What it is |
| --- | --- |
| `count.s` | The Amiga program. Dims the power light, counts down to zero, lights it again |
| `count_st.s` | The Atari ST version. Waits for a key, turns the screen red while it counts, shows "End" |
| `ep04.adf` | Amiga disk image with `count1m` (one million) and `count10m` (ten million) |
| `ep04st.st` | Atari ST disk image (720 KB) with `COUNT1M.TOS` and `COUNT10M.TOS` |

The loop is the same two instructions on both machines:

```
loop:   subq.l  #1,d0       ; one less
        bne.s   loop        ; not zero yet: again
```

## Run it on an Amiga

1. Boot Workbench and open a Shell or CLI.
2. Put `ep04.adf` in a drive (a Gotek, or a real disk written from the image).
3. Type `EP04:count1m` or `EP04:count10m`.
4. Time the power light: it dims when the count starts and lights up when it is done.

## Run it on an Atari ST

1. Put `ep04st.st` in the drive (a Gotek, or a real double-density disk written from the image).
2. Open the disk on the desktop and start `COUNT1M.TOS` or `COUNT10M.TOS`.
3. Press a key. The screen turns red while the program counts.
4. Time the red screen. Do not move the mouse while it counts.

## My results

| Machine | One million | Ten million |
| --- | --- | --- |
| Amiga 500 (PAL, Rev 6A, Kickstart 1.3, 512 KB chip plus 512 KB slow RAM) | 3.12 s | 29.08 s |
| Atari STe (PAL, 4 MB, TOS 2.06) | 2.74 s | 25.82 s |

Motorola's manual gives 18 clock ticks for one pass of the loop (8 for `subq.l`, 10 for a taken `bne.s`). That predicts 25.4 seconds on the Amiga and about 22.5 on the ST for ten million. Both machines need about 20 ticks, because both share their memory between the processor and the screen, and the processor sometimes has to wait for its turn. The episode explains this.

I would love to see your times, especially from a plain ST, an NTSC Amiga, or a machine with an accelerator or real fast RAM. Leave them in the comments of the video.

## Build it yourself

Amiga, with vasm and vlink (I use the Amiga Assembly extension for VS Code, which bundles both):

```
vasmm68k_mot -m68000 -Fhunk -o count.o count.s
vlink -bamigahunk -Bstatic -o count count.o
```

Atari ST:

```
vasmm68k_mot -m68000 -Ftos -o COUNT1M.TOS count_st.s
```

Change `COUNT` at the top of the source for a different count.

## How these programs were made

I am learning in public, so here is how it went. I work with an AI assistant (Claude) for research and code. The Amiga program came out of that research, but I coded it myself, and I stepped through every line in the debugger until I understood it 100%. The ST version was written by Claude from the Amiga one. The ST programs on the disk image were assembled by hand and checked with a disassembler; if you assemble `count_st.s` yourself, the result should behave the same. All times were measured on the real machines.

## Sources

The manuals are not in this repository, because they are not mine to publish. These are the ones I used, with a link where I read them online:

- Motorola, M68000 8-/16-/32-Bit Microprocessors User's Manual, ninth edition: the bus cycle (section 5.8, page 5-35) and instruction timings (section 8, tables 8-5 and 8-9). [PDF copy](https://web-docs.gsi.de/~kraemer/COLLECTION/MOTOROLA/m68000um.pdf)
- Amiga Hardware Reference Manual, third edition, Commodore-Amiga, 1991: the clock (page 2) and shared memory (page 196). [Online at amigadev.elowar.com](http://amigadev.elowar.com/)
- Atari Corporation, Engineering Hardware Specification of the Atari ST Computer System, 7 January 1986 (section 2.2, page 5). [PDF copy](https://www.cpcwiki.eu/imgs/b/b1/Atari_ST_-_Hardware_Specification.pdf)
- Jorge Cwik, "Cycle counting in the Atari ST", 2009

Found a mistake? Tell me in the comments of the video or open an issue here. Corrections go in the video description.
