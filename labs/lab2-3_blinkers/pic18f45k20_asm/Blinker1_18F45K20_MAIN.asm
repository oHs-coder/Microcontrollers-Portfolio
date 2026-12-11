;AUTORES: LUCHO JHONATAN HOSMAN

#include "Blinker1_18F45K20.INC"

SETUP:
;------------------------------------------------------------------------------
; RESET VECTOR
;------------------------------------------------------------------------------

RES_VECT  ORG     0x0000            ; processor reset vector
          GOTO    INIT             ; go to beginning of program

;------------------------------------------------------------------------------
; HIGH PRIORITY INTERRUPT VECTOR
;------------------------------------------------------------------------------

ISRH      ORG     0x0008

          ; Run the High Priority Interrupt Service Routine
          GOTO    HIGH_ISR             

;------------------------------------------------------------------------------
; LOW PRIORITY INTERRUPT VECTOR
;------------------------------------------------------------------------------

ISRL      ORG     0x0018
          
          ; Run the High Priority Interrupt Service Routine
          GOTO    LOW_ISR             

;------------------------------------------------------------------------------
; HIGH PRIORITY INTERRUPT SERVICE ROUTINE
;------------------------------------------------------------------------------

HIGH_ISR  

          ; Insert High Priority ISR Here

          RETFIE  FAST

;------------------------------------------------------------------------------
; LOW PRIORITY INTERRUPT SERVICE ROUTINE
;------------------------------------------------------------------------------

LOW_ISR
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

;------------------------------------------------------------------------------
; MAIN PROGRAM
;------------------------------------------------------------------------------
; Delay = 0.5 seconds
; Clock frequency = 16 MHz

; Actual delay = 0.5 seconds = 2000000 cycles
; Error = 0 %

;	cblock
;	d1
;	d2
;	d3
;	endc

Delay05
			;1999996 cycles
	movlw	0x11
	movwf	d1
	movlw	0x5D
	movwf	d2
	movlw	0x05
	movwf	d3
Delay_0
	decfsz	d1, f
	bra		$+2*2
	decfsz	d2, f
	bra		$+2*2
	decfsz	d3, f
	bra 	Delay_0

			;4 cycles (including call)
	return

INIT:
	NOP
	;Configurar tipo de oscilador: interno, Frecuencia = 16MHz 
SETUPPORTS
	MOVLW b'11111110'
	MOVWF TRISD
	CLRF LATD

SETUPOSC

	MOVLW b'01110011';
	MOVWF OSCCON,0;POR DEFECTO ACCES=0
	
	;Definir RD0-3 pines de salidas Digitales
	
LOOP:
	NOP
	BTG LATD,0
    ;LED en RD0 --> HIGHT (ON)
	;Delay de 500ms
	CALL Delay05
	;LED en RD0 --> LOW (OFF)
	;Delay de 500ms
 
	
	

          GOTO LOOP 

	END