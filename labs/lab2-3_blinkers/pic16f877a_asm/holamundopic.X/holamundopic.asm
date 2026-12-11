	    LIST P=16F877A
	    INCLUDE "P16F877A.INC"
	    CBLOCK 0X20
	    d1
	    d2
	    
	    ENDC
	    __CONFIG _FOSC_HS & _WDTE_OFF & _PWRTE_ON & _BOREN_OFF & _LVP_OFF & _CPD_OFF & _WRT_OFF & _CP_OFF

	    ORG 0X0000
	    BSF STATUS, RP0 ; DIRECCIONANDO AL BANCO 1
	    BCF STATUS, RP1
	    BCF TRISB, RB0	; BIT RB0 SEA SALIDA
	    BCF STATUS, RP0 ; DIRECCIONANDO AL BANCO 0
FIN	
	    BSF		PORTB,	RB0
	    CALL	Delay
	    BCF		PORTB,	RB0
	    CALL	Delay_0
	    GOTO	FIN




Delay
			;99993 cycles
	movlw	0x1E
	movwf	d1
	movlw	0x4F
	movwf	d2
Delay_0
	decfsz	d1, f
	goto	$+2
	decfsz	d2, f
	goto	Delay_0

			;3 cycles
	goto	$+1
	nop

			;4 cycles (including call)
	return
	    END