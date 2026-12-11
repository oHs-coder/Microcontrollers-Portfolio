#INCLUDE <P18F25K50.INC>
#include "pwm.inc"
;*******************************************************************************
boton_mem		udata
		
CUENTA_SEG  res   1
no_pwm	    res	    1
;*******************************************************************************
;Declaracion Globales	
		global no_pwm
		global BOTON
		global CUENTA_SEG

;*******************************************************************************
boton_ code 

BOTON:
	MOVLB 0xF
	; Limpiar el registro de tiempo del botón
	MOVLW 0xC2      ; Parte alta
	MOVWF TMR0H
	MOVLW 0xF7      ; Parte baja
	MOVWF TMR0L
	BSF T0CON, TMR0ON
	CLRF CUENTA_SEG


    ; Esperar a que el botón se suelte
ESPERA_BOTON_SUELTO:
    
	; Verificar si Timer0 se desbordó
	BTFSS INTCON, TMR0IF 
	BRA BOTON_SUELTO
	;CARGA TIMER

	BTG LATB, RB4 ; Invertir LED en RB4 si no se ha desbordado
	INCF CUENTA_SEG, F   ; Incrementar CUENTA_SEG si se desbordó
	BCF INTCON, TMR0IF   ; Limpiar la bandera de desbordamiento
	MOVLW 0xC2      ; Parte alta
	MOVWF TMR0H
	MOVLW 0xF7      ; Parte baja
	MOVWF TMR0L
	BRA ESPERA_BOTON_SUELTO ; Volver a esperar

BOTON_SUELTO:
    
	BTFSS PORTB, RB0
	BRA ESPERA_BOTON_SUELTO ; Si no se ha soltado, seguir esperando
	BCF T0CON, TMR0ON ; Apagar Timer0 al soltar el botón

    ; Verificar si el botón ya fue soltado


    ; Comenzar las comparaciones
COMPARACION:
	MOVLB 0x00
	;compara menor que 5
	MOVLW 0x04 
	CPFSGT CUENTA_SEG,W; 
	BRA PASA_3SEG

ACCION5:
	BTG LATB, RB5
	BRA ExitINT
	
PASA_3SEG:
	MOVLW 0x02
	CPFSGT CUENTA_SEG,W ;
	BRA ACCION1_MIN3
	BRA ACCION3

ACCION3:
	BTG LATB, RB6
	MOVLW	0x02
	CPFSEQ no_pwm
	BRA	INC
	MOVLW	0x00
	MOVWF	no_pwm
	BRA	ExitINT
	
	BRA ExitINT
INC:	
	INCF	no_pwm,F
	BRA ExitINT
	
ACCION1_MIN3:
	BTG LATB, RB7
	
	MOVLW	0x00
	CPFSEQ	no_pwm
	BRA	CHECK
	MOVLW	0x1F
	ADDWF	D1,F
	BRA	ExitINT
CHECK:
	MOVLW	0x01
	CPFSEQ	no_pwm
	BRA	CHECK_2
	MOVLW	0x1F
	ADDWF	D2,F
	BRA	ExitINT

CHECK_2:
	MOVLW	0x1F
	ADDWF	D3,F

ExitINT:
	BCF INTCON, INT0IF
	BCF INTCON, TMR0IF  ; Limpiar la bandera de desbordamiento
	    return

          END