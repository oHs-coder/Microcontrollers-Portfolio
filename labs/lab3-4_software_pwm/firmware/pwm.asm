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
		
		
		global PWM1

;*******************************************************************************
pwm_ code 
	  
;*******************************************************************************
	  
PWM1:	;Subrutina para generación de PWM3 	
    
	  MOVLW	0x00	  ;W en 0, para comparar con DUTY3
	  CPFSEQ DUTY1	  ;Se pregunta si DUTY3 es igual a W, skip si es cierto	
	  BRA	DUTY_1	  ;Si no cumple salta a subrutina DUTY_3 
	  DECFSZ PER1,F	  ;Si cumple se decrementa el regitro de periodo  
	  BRA SALIDA	  ;Si registro periodo no es 0 aun, sale de rutinas PWM 
	  BSF LATB,RB3	  ;Si periodo llego a 0 cambio estado de RB3 a 1  
	  BRA RESTART_1	  ;Y salto a subrutina RESTART_3  
	 
;******************************************************************************
RESTART_1:	;Subrutina para resetear valores de DUTY y Periodo
    
	  MOVLW	0x5D	  ;Cargo W con el valor predefinido de DUTY
	  MOVWF	DUTY1     ;Cargo DUTY3  
          MOVLW	0x9B	  ;Cargo W con el valor predefinido de Periodo  
	  MOVWF	PER1	  ;Cargo PER3
	  BRA	EXIT	  ;Y salto a salir de Rutinas PWM  
	  
;*******************************************************************************
DUTY_1:	    ;Subrutina para verificación de fin del DUTY
    
	  DECFSZ DUTY1,F  ;Decrementamos DUTY3 en 1 y skip si es igual a 0
	  BRA	SALIDA	  ;Si no ha llegado a 0 salta a salida de rutinas PWM
	  BCF	LATB,RB3  ;Si Duty3 llego a 0, ponemos pin en 0 para empezar el resto del periodo  
	  ;Luego de BCF continua con SALIDA por estructura del código
	  
;*******************************************************************************  
SALIDA:	    ;Subrutina para iniciar de nuevo TMR0
	BSF	T0CON,TMR0ON	;Bit de inicio TMR0 en 1
	
;*******************************************************************************		   	
EXIT:	    ;Subrutina para salir del proceso para PWM
	return

          END