; count.s  -  Learning Lorraine, episode 4: the 68000
;
; Dims the power LED, counts down from COUNT to zero, lights the LED again.
; Run it from the Shell with a stopwatch in your other hand.
;
; One pass of the loop by Motorola's tables: subq.l 8 ticks + bne (taken)
; 10 ticks = 18 ticks. 18 x 1,000,000 / 7,093,790 ticks per second = 2.54 s.
; Source: MC68000UM section 8, instruction execution times.
;
; Measured on a stock PAL A500 (Kickstart 1.3): 3.12 s for one million and
; 29.08 s for ten million. That is 20 ticks per pass, not 18: on the A500 the
; 68000 only gets every other memory turn, so it sometimes waits two ticks.
; See the episode, and the Hardware Reference Manual, 3rd edition, page 196.

CIAAPRA   equ     $bfe001         ; CIA-A port A; bit 1 = power LED / filter
COUNT     equ     1000000         ; change to 10000000 for the long run

start:
          bset    #1,CIAAPRA      ; bit 1 set: LED dim, filter off
          move.l  #COUNT,d0       ; the number to count down from
loop:
          subq.l  #1,d0           ; d0 = d0 - 1            (8 ticks)
          bne.s   loop            ; not zero yet? go again (10 ticks)
          bclr    #1,CIAAPRA      ; bit 1 clear: LED bright again
          moveq   #0,d0           ; return code 0 for the Shell
          rts
