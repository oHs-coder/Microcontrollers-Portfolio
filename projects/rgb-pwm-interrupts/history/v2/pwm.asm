#INCLUDE <P18F25K50.INC>	
;*******************************************************************************
pwm_mem		udata
DUTY1	res	1
PER1	res	1
DUTY2	res	1
PER2	res	1
DUTY3	res	1
PER3	res	1
;*******************************************************************************
;Declaracion Globales	
	        global DUTY1
		global PER1
		global DUTY2
		global PER2
		global DUTY3
		global PER3
		
		global PWM1

;*******************************************************************************
pwm_ code 


PWM1:	 ;Subrutina para generación de PWM1 	
		
	  MOVLW	0x00	  ;W en 0, para comparar con DUTY1
	  CPFSEQ DUTY1	  ;Se pregunta si DUTY1 es igual a W, skip si es cierto	
	  BRA	DUTY	  ;Si no cumple salta a subrutina DUTY 
	  DECFSZ PER1,F	  ;Si cumple se decrementa el regitro de periodo  
	  BRA PWM2	  ;Si registro periodo no es 0 aun, salta a PWM2  
	  BSF LATB,RB1	  ;Si periodo llego a 0 cambio estado de RB1 a 1  
	  BRA RESTART	  ;Y salto a subrutina RESTART  
	 
;******************************************************************************
RESTART:    ;Subrutina para resetear valores de DUTY y Periodo
    
	  MOVLW	0x5D	  ;Cargo W con el valor predefinido de DUTY
	  MOVWF	DUTY1	  ;Cargo DUTY1  
          MOVLW	0x9B	  ;Cargo W con el valor predefinido de Periodo  
	  MOVWF	PER1	  ;Cargo PER1
	  BRA	PWM2	  ;Y salto a PW2  
;*******************************************************************************
DUTY:	  ;Subrutina para verificación de fin del DUTY
    
	  DECFSZ DUTY1,F  ;Decrementamos DUTY1 en 1 y skip si es igual a 0
	  BRA	PWM2	  ;Si no ha llegado a 0 salta a PWM2
	  BCF	LATB,RB1  ;Si Duty1 llego a 0, ponemos pin en 0 para empezar el resto del periodo  
	  ;Luego de BCF continua con PWM2 por estructura del código
	  
;*******************************************************************************
;*******************************************************************************	  
;*******************************************************************************

PWM2:	;Subrutina para generación de PWM2	

	  MOVLW	0x00	  ;W en 0, para comparar con DUTY2
	  CPFSEQ DUTY2	  ;Se pregunta si DUTY2 es igual a W, skip si es cierto	
	  BRA	DUTY_2	  ;Si no cumple salta a subrutina DUTY_2 
	  DECFSZ PER2,F	  ;Si cumple se decrementa el regitro de periodo  
	  BRA PWM3	  ;Si registro periodo no es 0 aun, salta a PWM3  
	  BSF LATB,RB2	  ;Si periodo llego a 0 cambio estado de RB2 a 1  
	  BRA RESTART_2	  ;Y salto a subrutina RESTART_2  
	 
;******************************************************************************
RESTART_2:  ;Subrutina para resetear valores de DUTY y Periodo

	  MOVLW	0x5D	  ;Cargo W con el valor predefinido de DUTY
	  MOVWF	DUTY2     ;Cargo DUTY2  
          MOVLW	0x9B	  ;Cargo W con el valor predefinido de Periodo  
	  MOVWF	PER2	  ;Cargo PER2
	  BRA	PWM3	  ;Y salto a PW3  
;*******************************************************************************
DUTY_2:	    ;Subrutina para verificación de fin del DUTY

	  DECFSZ DUTY2,F  ;Decrementamos DUTY2 en 1 y skip si es igual a 0
	  BRA	PWM3	  ;Si no ha llegado a 0 salta a PWM3
	  BCF	LATB,RB2  ;Si Duty2 llego a 0, ponemos pin en 0 para empezar el resto del periodo  
	  ;Luego de BCF continua con PWM3 por estructura del código
	  
;*******************************************************************************
;*******************************************************************************	  
;*******************************************************************************
	  
PWM3:	;Subrutina para generación de PWM3 	
    
	  MOVLW	0x00	  ;W en 0, para comparar con DUTY3
	  CPFSEQ DUTY3	  ;Se pregunta si DUTY3 es igual a W, skip si es cierto	
	  BRA	DUTY_3	  ;Si no cumple salta a subrutina DUTY_3 
	  DECFSZ PER3,F	  ;Si cumple se decrementa el regitro de periodo  
	  BRA SALIDA	  ;Si registro periodo no es 0 aun, sale de rutinas PWM 
	  BSF LATB,RB3	  ;Si periodo llego a 0 cambio estado de RB3 a 1  
	  BRA RESTART_3	  ;Y salto a subrutina RESTART_3  
	 
;******************************************************************************
RESTART_3:	;Subrutina para resetear valores de DUTY y Periodo
    
	  MOVLW	0x5D	  ;Cargo W con el valor predefinido de DUTY
	  MOVWF	DUTY3     ;Cargo DUTY3  
          MOVLW	0x9B	  ;Cargo W con el valor predefinido de Periodo  
	  MOVWF	PER3	  ;Cargo PER3
	  BRA	EXIT	  ;Y salto a salir de Rutinas PWM  
	  
;*******************************************************************************
DUTY_3:	    ;Subrutina para verificación de fin del DUTY
    
	  DECFSZ DUTY3,F  ;Decrementamos DUTY3 en 1 y skip si es igual a 0
	  BRA	SALIDA	  ;Si no ha llegado a 0 salta a salida de rutinas PWM
	  BCF	LATB,RB3  ;Si Duty3 llego a 0, ponemos pin en 0 para empezar el resto del periodo  
	  ;Luego de BCF continua con SALIDA por estructura del código
	  
;*******************************************************************************  
SALIDA:	    ;Subrutina para iniciar de nuevo TMR0
	BSF	T2CON,TMR2ON	;Bit de inicio TMR0 en 1
	
;*******************************************************************************		   	
EXIT:	    ;Subrutina para salir del proceso para PWM
	return

          END