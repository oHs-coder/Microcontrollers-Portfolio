;Setup

    
    
#include "p18f25k50.inc"
#include "pwm.inc"
#include "boton.inc"

	
;--------------------------------	
	extern ISRconfig
;--------------------------------    
    


		
	
setup_ram	code
 
SET_UP:
	global SET_UP		    ;Declaramos SET_UP global

	CLRF CUENTA_SEG
	MOVLW	b'01110110'	    ;Oscialdor Interno a 16MHz
	MOVWF	OSCCON	;Cargamos OSCCON
	
PUERTOS:
	
	MOVLB 0xF ; Set BSR for banked SFRs
	CLRF	TRISA
	CLRF	LATA
	CLRF	LATB
	CLRF ANSELB ; Puerto B Digital
	MOVLW b'00000001' ; Todo salidas en Puerto B menos RB0
	MOVWF TRISB
	BCF INTCON2, RBPU ; Habilita los pull ups
	BSF WPUB, WPUB0 ;Pull up en RB0
	CLRF	no_pwm
	
ISR_:
	    CALL ISRconfig			;llamado extern

		RETURN
	    END


	
	
