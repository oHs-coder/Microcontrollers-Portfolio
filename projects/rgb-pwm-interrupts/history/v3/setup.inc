;------------------------------------------------------------------------------
; PROCESSOR DECLARATION
;------------------------------------------------------------------------------

;     LIST      P=PIC18F45K20          ; list directive to define processor
;     #INCLUDE <P18F45K20.INC>         ; processor specific variable definitions

;------------------------------------------------------------------------------
;
;------------------------------------------------------------------------------
;
; VARIABLE DEFINITIONS
;


;**********************************************************
; RAM DEFINITIONS
;**********************************************************

sampleram	udata 0x60  ;ejemplo sugerido por plantilla MPASM
MYVAR1 res 1
MYVAR2 res 1
MYVAR3 res 1
 

 
;*******************************************************************************

    extern SET_UP    ;Extern para usar SET_UP en el MAIN

  
;------------------------------------------------------------------------------
; EEPROM INITIALIZATION
;
; The 18F45K20 has non-volatile EEPROM starting at 0xF00000
; 
;------------------------------------------------------------------------------

DATAEE    ORG  0xF00000 ; Starting address for EEPROM for 18F45K20

    DE    "MCHP"        ; Place 'M' 'C' 'H' 'P' at address 0,1,2,3




