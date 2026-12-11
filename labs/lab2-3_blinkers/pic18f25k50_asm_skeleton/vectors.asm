;Vectors.asm
#include "vectors.inc"

RST	code	Reset_vector

		goto	setup

H_int	code  H_interrupt_vector

		goto h_isr

L_int	code L_interrupt_vector

		goto l_isr

		;user H_ISR code
	







	END