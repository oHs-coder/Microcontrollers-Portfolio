;Nicolas Torres Muñoz.  
;versions 24/09/23


#include "interrupts.inc"
#include "vectors.inc"
#include "pwm.inc"



;------------------------------
;---RAM DEFS
;------------------------------
;interrupts_ram  udata

context_ram		udata 
;W_TEMP         EQU        0x000  ; w register for context saving (ACCESS)
;STATUS_TEMP    EQU        0x001  ; status used for context saving 
;BSR_TEMP       EQU        0x002  ; bank select used for ISR context saving
W_TEMP         res        1	  ; w register for context saving (ACCESS)
STATUS_TEMP    res	  1       ; status used for context saving 
BSR_TEMP       res	  1       ; bank select used for ISR context saving


;------------------------------------------------------------------------------
; HIGH PRIORITY INTERRUPT VECTOR
;-----------------------------------------------------------------------------

;ISRH      ORG     0x0008
ISRH      code    high_interrupt_vector  ;relocatable definition, vectors.inc

          ; Run the High Priority Interrupt Service Routine
          GOTO    HIGH_ISR             

;------------------------------------------------------------------------------
; LOW PRIORITY INTERRUPT VECTOR
;------------------------------------------------------------------------------

;ISRL      ORG     0x0018		;absolute code
ISRL      code     low_interrupt_vector ;relocatable
          
          
          ; Run the High Priority Interrupt Service Routine
          GOTO    LOW_ISR             

;----------------------------------------
interrupts_code		code
;------------------------------------------------------------------------------
; HIGH PRIORITY INTERRUPT SERVICE ROUTINE
;------------------------------------------------------------------------------

HIGH_ISR:  
	  BCF	INTCON,TMR0IF	    ;Limpiar bandera de int de TMR0
	  MOVLW	0x42		    ;Preload de TMR0 50us
	  MOVWF	TMR0L		    ;Cargar TMR0L
  	  CALL  PWM1		    ;Llamar Rutina Generación PWM
EXIT_ISR:
          RETFIE	FAST

;------------------------------------------------------------------------------
; LOW PRIORITY INTERRUPT SERVICE ROUTINE
;------------------------------------------------------------------------------

LOW_ISR:
          ; Context Saving for Low ISR
          MOVWF   W_TEMP              ; save W register
          MOVFF   STATUS, STATUS_TEMP ; save status register
          MOVFF   BSR, BSR_TEMP       ; save bankselect register

          ; Insert Low Priority ISR Here

          ; Context Saving for Low ISR
          MOVFF   BSR_TEMP, BSR       ; restore bankselect register
          MOVF    W_TEMP, W           ; restore W register
          MOVFF   STATUS_TEMP, STATUS ; restore status register

	  
          RETFIE
;------------------------------------------
ISRconfig:

TMR0_CONFIG:
    
	    MOVLW   b'01001111'	    ;8bits Timer, No Prescaller
	    MOVWF   T0CON	    ;Cargar T0CON
	    MOVLW   0x42	    ;Preload 50us
	    MOVWF   TMR0L	    ;Cargas TMR0L
	    BSF	    INTCON,TMR0IE   ;Habilitar Int de TMR0	
	
INT: ;Config de habilitacion de interrupciones
    
	BSF	INTCON,GIE ;Global Interrupts
	BSF	INTCON,PEIE ;Perifericos (Para Boton)
	
		return	    ;vuelve

		END