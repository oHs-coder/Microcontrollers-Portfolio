# Calculadora de timers

[`PIC18F_timer_calculator.xlsx`](PIC18F_timer_calculator.xlsx): hoja de cálculo para dimensionar Timer0 y Timer2 del PIC18F.

**Hoja `TMR0`**
- A partir de la frecuencia del indicador sonoro (por ejemplo 2,25 kHz → periodo 444 µs y semiperiodo ≈ 222 µs) se obtiene el tick del sistema, que debe ser igual o más rápido que el semiperiodo (aquí 50 µs).
- `Tcy = 4·Tosc`, equivalente a los MIPS: `Fcy = 1 / Tcy`.
- Precarga de Timer0: `T = (255 − Pld0) · Tcy · psc`.

**Hoja `Hoja 2`**
- Valor de `PR2` para un periodo de PWM de hardware: `PR2 = (Tpwm · Fosc) / (4 · prescaler) − 1`.
  Ejemplo de la hoja: Tpwm = 521 µs, Fosc = 16 MHz, prescaler 16 ⇒ PR2 ≈ 129.

[Volver al portafolio](../README.md)
