# Laboratorio 3-4: Timer0 y PWM por software en el PIC18F25K50

Primer PWM por software de la serie, antecesor directo del [Parcial 1](../../projects/rgb-pwm-interrupts/). Un solo canal, con el ciclo útil fijo, generado desde la interrupción de Timer0.

📁 Firmware: [`firmware/`](firmware/) · Simulación: [`media/`](media/)

## Idea

Timer0 desborda cada ≈ 50 µs y en cada interrupción `PWM1` decide si toca cambiar el estado del pin. Dos contadores definen la señal:

- `DUTY1` cuenta los ticks en alto: `0x5D` = **93**.
- `PER1` cuenta los ticks del resto del periodo: `0x9B` = **155**.

| Parámetro | Valor |
|---|---|
| Oscilador | Interno, 16 MHz (`OSCCON = 0x76`), Tcy = 0,25 µs |
| Timer0 | 8 bits, sin prescaler (`T0CON = 0b01001111`), precarga `TMR0L = 0x42` |
| Tick | (256 − 66) × 0,25 µs = **47,5 µs** nominal (el código lo comenta como 50 µs) |
| Periodo | 93 + 155 = **248 ticks** ≈ 11,8 ms (según el tick nominal) |
| Ciclo útil | 93 / 248 = **37,5 %** |
| Salida | RB3 |

## Simulación en Proteus

Forma de onda del PIC18F25K50 simulado, con el pulso en alto más corto que el resto del periodo:

<p align="center"><img src="media/proteus_pwm_waveform.png" width="75%" alt="Forma de onda PWM en Proteus"></p>

Animación de la simulación: [`media/proteus_pwm_simulation.gif`](media/proteus_pwm_simulation.gif).

## Estructura

```
firmware/
├── main.asm        # reset, SET_UP, arranca Timer0 y queda en lazo
├── setup.asm       # oscilador, puerto B como salida y valores iniciales de DUTY1 y PER1
├── interrupts.asm  # vectores, HIGH_ISR (recarga TMR0L y llama a PWM1), configuración de Timer0
└── pwm.asm         # PWM1: contadores de ciclo útil y periodo
```

## Autores

Hosman Javier Nieto Cruz · Luis Esteban Muñoz Alvarez.

[Volver al portafolio](../../README.md)
