;******************************************************************************
;                                                                             *
;   This file is a basic code template for code generation on the             *
;   PIC18F45K20. This file contains the basic code building blocks to build   *
;   upon.                                                                     *
;                                                                             *
;   Refer to the MPASM User's Guide for additional information on features    *
;   of the assembler.                                                         *
;                                                                             *
;   Refer to the respective data sheet for additional information on the      *
;   instruction set.                                                          *
;                                                                             *
;******************************************************************************
;                                                                             *
;    Filename:         main.asm   
;    Proyecto: RGB controlado por PWM a traves de interrupciones       	*
;    Date:   27/09/2024                                                               *
;    File Version:  4.0                                                         *
;    Author:   Luis Esteban Muñoz Alvarez                                                             *
;	       Hosman Javier Nieto Cruz	  
;    Company:          U. Distrital                                                       *
;                                                                             *
;******************************************************************************
;                                                                             *
;    Files Required:	    config.inc
;			    interrupts.inc
;			    pwm.inc
;			    setup.inc
;			    vectors.inc
;******************************************************************************
;                                                                             *
;    Notes: Hardware:       
;Se usa Puerto B - RB0 (BOTON), {RB1,RA1,RA2,RA3} Salidas PWM, RA4 SOUNDER
;                                                                             *
;******************************************************************************
;                                                                             *
;     Revision History: 
;			V1: 3 pwm con ciclo util fijo con int TMR0 50us
;			                                                      *
;******************************************************************************

#include "config.inc"
#include "setup.inc"
#include "VECTORS.INC"

;------------------------------------------------------------------------------
;------------------------------------------------------------------------------
; RESET VECTOR
;------------------------------------------------------------------------------
;RES_VECT  ORG   0x0000 			;código absoluto
RES_VECT  code reset_vector        ; processor reset vector @vectors.inc
          GOTO    MAIN             ; go to beginning of program


;------------------------------------------------------------------------------
; MAIN PROGRAM
;------------------------------------------------------------------------------
main_ code 

MAIN:
		    global 	MAIN
		    
		CALL	SET_UP		;Llamar a rutina SETUP
		BSF	T0CON,TMR0ON	;Iniciar TMR0	 

		
		GOTO $                      ; loop program counter

          END