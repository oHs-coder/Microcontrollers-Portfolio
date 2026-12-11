# Control de un LED RGB con PWM por software e interrupciones

![MCU](https://img.shields.io/badge/MCU-PIC18F25K50-red) ![Lenguaje](https://img.shields.io/badge/MPASM-ensamblador-blue) ![Fosc](https://img.shields.io/badge/Fosc-16%20MHz-lightgrey)

Parcial 1 de **Diseño de Microcontroladores**. Tres canales PWM generados **sin el módulo CCP**, solo con un timer y una rutina de interrupción, y un único botón que sirve para ajustar el ciclo útil, elegir canal y reiniciar, según el tiempo que se mantenga presionado. Escrito en ensamblador MPASM para el PIC18F25K50 (tarjeta CEXduino).

📁 Firmware final: [`firmware/`](firmware/) · Historial: [`history/`](history/)

## Hardware

| Pin | Función |
|---|---|
| **RB0 / INT0** | Botón, con pull-up débil (WPUB) e interrupción por flanco de bajada |
| **RA1, RA2, RA3** | Salidas PWM por software (canales 1, 2 y 3) |
| **RA4** | Indicador sonoro: suena mientras el botón está presionado |
| **RB1** | LED de estado: cambia de estado cada segundo que se mantiene el botón |

Oscilador interno a **16 MHz** (`OSCCON = 0b01110110`), de modo que el ciclo de instrucción es **Tcy = 0,25 µs**.

## Cómo funciona

```
                 ┌────────────── main.asm ──────────────┐
  reset ─────────▶  SET_UP ─▶ enciende Timer2 ─▶ GOTO $   │   (el programa vive en las ISR)
                 └────────────────────────────────────────┘

  Timer2 (cada 50 µs) ──▶ HIGH_ISR ──▶ PWM1 ─▶ PWM2 ─▶ PWM3        (pwm.asm)
  INT0 (botón)        ──▶ HIGH_ISR ──▶ BOTON                         (boton.asm)
```

| Archivo | Responsabilidad |
|---|---|
| `main.asm` | Vector de reset, llama a `SET_UP`, arranca Timer2 y se queda en un lazo |
| `setup.asm` | Oscilador, puertos (RB0 entrada con pull-up, el resto salidas, ANSELB digital) |
| `interrupts.asm` | Vectores, `HIGH_ISR`, configuración de Timer0, Timer2 e INT0 |
| `pwm.asm` | Rutinas `PWM1`..`PWM3` y los contadores de ciclo útil y periodo |
| `boton.asm` | Medición del tiempo de pulsación y acciones |

### Temporización

| Elemento | Configuración | Resultado |
|---|---|---|
| Tick del PWM | Timer2, sin prescaler ni postscaler, `PR2 = 0xC8` (200) | (200 + 1) × 0,25 µs ≈ **50 µs** |
| Periodo del PWM | 250 ticks (`0xFA`) | ≈ **12,5 ms**, unos **80 Hz** |
| Niveles de ciclo útil | `D = 0, 31, 62, 93, 124, 155, 186, 217, 248` (pasos de `0x1F`) | **9 niveles** sobre 250 ticks |
| Medición de segundos | Timer0 de 16 bits, prescaler 1:256, precarga `0xC2F7` | (65 536 − 49 911) × 64 µs = **1,000 s** |

Cada canal lleva dos contadores: uno de tiempo en alto (`DUTY`) y otro del resto del periodo (`PER`). En cada tick, `PWMx` decrementa el que corresponda y cambia el pin al terminar uno de los dos. Al terminar el periodo se recargan desde `D1`..`D3`, que son los valores que modifica el botón.

### Máquina de estados del botón

El botón se atiende en `INT0`. Dentro de la rutina, Timer0 cuenta los segundos que el botón sigue presionado (`CUENTA_SEG`). Al soltarlo se decide la acción:

```mermaid
flowchart TD
    A[Flanco de bajada en RB0] --> B[Suena RA4 y Timer0 cuenta segundos]
    B --> C{Botón soltado}
    C --> D{CUENTA_SEG}
    D -->|"0 a 2 s"| E["D del canal activo += 31<br/>(248 vuelve a 0)"]
    D -->|"3 a 4 s"| F["Canal activo: 1, 2, 3, 1 ..."]
    D -->|"5 s o más"| G["D1 = D2 = D3 = 0"]
```

## Historial de versiones

Cada versión añade una función sobre la anterior, y se conservan en [`history/`](history/):

| Versión | Qué se añadió |
|---|---|
| [v1](history/v1/) | 3 PWM con ciclo útil fijo, interrupción de Timer2 cada 50 µs |
| [v2](history/v2/) | Botón (INT0) implementado, todavía sin función asociada |
| [v3](history/v3/) | Niveles de PWM controlados con el botón; sin indicador sonoro ni visualización |
| [**v4 (final)**](firmware/) | Indicador sonoro mientras se presiona el botón; sin visualización |

## Observaciones de la revisión del código

Notas de lectura al preparar el repositorio. **No se midieron en hardware.**

1. **El PWM se congela mientras el botón está presionado.** `BOTON` espera a que se suelte dentro de la propia ISR de INT0. Con las prioridades de interrupción desactivadas (valor de reset), la CPU no atiende Timer2 durante ese tiempo, así que los tres canales quedan en el estado que tenían. Una mejora sería sacar la medición del tiempo de la ISR: que INT0 solo active una bandera y que el lazo principal o un estado en la ISR de Timer0 haga el resto.
2. **Con `D = 0` la rutina deja el pin en alto de forma continua**, porque nunca llega a ejecutar el paso que lo baja. El efecto visual depende de la polaridad del LED (el modelo de CEXduino en Proteus usa un RGB de ánodo común).
3. **No hay visualización del canal activo** más allá del LED de estado, tal como indica el historial de revisiones del propio `main.asm`.

## Cómo abrirlo

Abre `firmware/` como proyecto en MPLAB X (`PIC18F25K50`, cadena de herramientas `MPASMWIN`). El proyecto usa secciones reubicables (`code`, `udata_acs`, `global` / `extern`), así que necesita el enlazador (MPLINK) además del ensamblador.

## Autores

Hosman Javier Nieto Cruz · Luis Esteban Muñoz Alvarez. Universidad Distrital Francisco José de Caldas.

[Volver al portafolio](../../README.md)
