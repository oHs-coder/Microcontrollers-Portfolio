;Setup

    
    
#include "p18f25k50.inc"
#include "pwm.inc"
#include "boton.inc"
	
;--------------------------------	
	extern ISRconfig
;--------------------------------    
    
Setup_		udata   

		
	
setup_ram	code
 
SET_UP:
	global SET_UP		    ;Declaramos SET_UP global

	CLRF CUENTA_SEG
	MOVLW	b'01110110'	    ;Oscialdor Interno a 16MHz
	MOVWF	OSCCON		    ;Cargamos OSCCON
	
PUERTOS:	
    
	MOVLW	0x00		    
	MOVWF	TRISA		    ;Puerto A salidas PARA 7 SEG
	MOVLW	0xFF
	MOVWF	LATB		    ;Inician en 1
	

	MOVLB 0xF ; Set BSR for banked SFRs
	CLRF ANSELB ; Puerto B Digital
	MOVLW b'00000001' ; Todo salidas en Puerto B menos RB0
	MOVWF TRISB
	BCF INTCON2, RBPU ; Habilita los pull ups
	BSF WPUB, WPUB0 ;Pull up en RB0
	MOVLB 0x0
	
PWM_CONFIG:
	
    
	MOVLW	0x5D		    ;Valor fijo de DUTY	
	MOVWF	DUTY1		    ;Cargar Registro de DUTY1
	MOVLW	0x9B		    ;Valor fijo resto de periodo
	MOVWF	PER1		    ;Cargar Registro de PER1
	
	MOVLW	0x5D
	MOVWF	DUTY2
	MOVLW	0x9B
	MOVWF	PER2
	
	MOVLW	0x5D
	MOVWF	DUTY3
	MOVLW	0x9B
	MOVWF	PER3
	
ISR_:
	    CALL ISRconfig			;llamado extern

		RETURN
	    END


	
	
