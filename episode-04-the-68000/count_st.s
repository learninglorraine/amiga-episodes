; count_st.s  -  Learning Lorraine, episode 4: the 68000
;
; The Atari ST version of count.s. Same loop, same chip, other machine.
; Waits for a key, turns the screen background red, counts down from COUNT
; to zero, puts the old colour back and prints "End". A second key leaves.
; The time the screen is red is the time the loop takes.
;
; The ST has no power LED to switch, so this version asks the operating
; system (XBIOS function 7, Setcolor) to change colour 0, the background.
; The loop itself is exactly the same two instructions as on the Amiga.
;
; Assemble with vasm:  vasmm68k_mot -m68000 -Ftos -o COUNT1M.TOS count_st.s

COUNT     equ     1000000         ; change to 10000000 for the long run

start:
          pea     prompt(pc)      ; the address of the text
          move.w  #9,-(sp)        ; GEMDOS 9: Cconws, print a line of text
          trap    #1
          addq.l  #6,sp           ; tidy the stack

          move.w  #7,-(sp)        ; GEMDOS 7: Crawcin, wait for a key
          trap    #1
          addq.l  #2,sp

          move.w  #$700,-(sp)     ; the new colour: red
          clr.w   -(sp)           ; colour register 0, the background
          move.w  #7,-(sp)        ; XBIOS 7: Setcolor
          trap    #14
          addq.l  #6,sp
          move.w  d0,d7           ; Setcolor returns the old colour: keep it

          move.l  #COUNT,d0       ; d0 = loop counter
loop:
          subq.l  #1,d0           ; one less
          bne.s   loop            ; not zero yet: again

          move.w  d7,-(sp)        ; the old colour
          clr.w   -(sp)           ; colour register 0
          move.w  #7,-(sp)        ; XBIOS 7: Setcolor
          trap    #14
          addq.l  #6,sp

          pea     endmsg(pc)
          move.w  #9,-(sp)        ; Cconws: print "End"
          trap    #1
          addq.l  #6,sp

          move.w  #7,-(sp)        ; wait for a key
          trap    #1
          addq.l  #2,sp

          clr.w   -(sp)           ; GEMDOS 0: Pterm0, back to the desktop
          trap    #1

prompt:   dc.b    "Learning Lorraine, episode 4",13,10
          dc.b    "Press a key to start counting to one million.",13,10,0
          even
endmsg:   dc.b    "End. Press a key to leave.",13,10,0
          even
