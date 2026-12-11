;delays.asm
#include "delays.inc"

; Delay = 0.001 seconds
; Clock frequency = 16 MHz

; Actual delay = 0.001 seconds = 4000 cycles
; Error = 0 %

delaysd udata
	;cblock
d1 res 1
d2 res 1
	;endc
delays code
Delay1ms:
			;3993 cycles
	movlw	0x1E
	movwf	d1
	movlw	0x04
	movwf	d2
Delay1ms_0:
	decfsz	d1, f
	;goto	$+2	; 16F
	bra $+2*2	; 18F

	decfsz	d2, f
	;goto	Delay1ms_0	;16F
	bra	Delay1ms_0		;18F

			;3 cycles
	;goto	$+1	;16F
	bra	$+1*2 	;18F
	nop

			;4 cycles (including call)
	return



	END