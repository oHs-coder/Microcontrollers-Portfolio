# Laboratorio 9: PWM en el ATmega328P controlado por ADC

Un potenciómetro en `A0` fija el ciclo útil de un PWM en el **pin 3**, y el programa cambia el **prescaler del Timer2** para mover la frecuencia del PWM.

📁 Código: [`lab9_avr_pwm_adc.ino`](lab9_avr_pwm_adc.ino)

## Cómo funciona

1. `analogRead(0)` lee el ADC de 10 bits (0 a 1023).
2. `map(...)` lo lleva a 8 bits (0 a 255), el rango de `analogWrite`.
3. Solo se actualiza el PWM y se imprime por el puerto serie cuando la lectura **cambia**.
4. `setPWMPrescaler(pin, prescale)` escribe los 3 bits de reloj (`CS02:0`, `CS12:0` o `CS22:0`) de `TCCRnB`, que dependen del timer asociado al pin:

| Pines | Timer | Prescalers disponibles |
|---|---|---|
| 5, 6 | Timer0 | 1, 8, 64, 256, 1024 |
| 9, 10 | Timer1 | 1, 8, 64, 256, 1024 |
| **3, 11** | **Timer2** | 1, 8, 32, 64, 128, 256, 1024 |

## Frecuencia del PWM

El núcleo de Arduino configura el Timer2 en modo *phase-correct PWM* de 8 bits, donde el contador sube y baja (0 → 255 → 0), así que `f = f_clk / (prescaler · 510)`. Con un reloj de 16 MHz (Arduino UNO):

| Prescaler | Frecuencia |
|---|---:|
| 64 (valor por defecto de Arduino) | ≈ 490 Hz |
| **1 (el que usa este laboratorio)** | **≈ 31,4 kHz** |

Una frecuencia alta aleja el rizado del rango audible y de la respuesta de muchos LED y cargas.

## Notas

- El comentario del código dice "pin D2", pero el pin usado es el **3** (`LED_PWM = 3`).
- `setPWMPrescaler(3, 1)` se llama en cada vuelta de `loop()`; bastaría con llamarla una vez en `setup()`.
- Cambiar el prescaler de Timer0 (pines 5 y 6) altera también `delay()` y `millis()`. Con Timer2 (pin 3) no ocurre.

[Volver al portafolio](../../README.md)
