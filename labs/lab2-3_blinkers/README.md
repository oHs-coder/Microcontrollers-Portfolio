# Laboratorio 2-3: el mismo parpadeo en PIC, AVR y ESP32

El mismo "Hola mundo" (un LED que parpadea) en cinco microcontroladores de tres fabricantes y con distintas herramientas, para comparar cómo cambia el flujo de trabajo y el nivel de abstracción.

| Carpeta | MCU | Lenguaje / herramienta | Retardo |
|---|---|---|---|
| [`pic16f877a_asm`](pic16f877a_asm/) | PIC16F877A (gama media, 4 bancos) | Ensamblador, MPLAB X | Lazo anidado de **99 993 ciclos**, generado con PIC Delay Calculator; LED en RB0 |
| [`pic18f45k20_asm`](pic18f45k20_asm/) | PIC18F45K20 | Ensamblador, MPLAB IDE 8.92 | **0,5 s** = 1 999 996 ciclos (Tcy = 0,25 µs, 16 MHz); LED en RD0 con `BTG` |
| [`pic18f45k50_c_mcc`](pic18f45k50_c_mcc/) | PIC18F45K50 | **C** con MPLAB Code Configurator | `__delay_ms`: 400 ms apagado y 100 ms encendido |
| [`pic18f25k50_asm_skeleton`](pic18f25k50_asm_skeleton/) | PIC18F25K50 | Ensamblador, estructura modular | Plantilla con `delays.asm` (1 ms a 16 MHz = 4000 ciclos) |
| [`atmega328p_arduino`](atmega328p_arduino/) | ATmega328P (Arduino) | C/C++, Arduino IDE | `delay(500)`: 500 ms encendido y 500 ms apagado (1 Hz); LED en el pin 13 |
| [`esp32_arduino`](esp32_arduino/) | ESP32 | C/C++, Arduino IDE (núcleo ESP32) | `delay(500)`; LED en el GPIO 2 |

## Qué muestra cada uno

- **PIC16F877A:** hay que cambiar de banco de registros a mano (`RP0` / `RP1` de `STATUS`) para llegar a `TRISB`, y la palabra de configuración se escribe con `__CONFIG`.
- **PIC18F45K20:** el acceso a registros es más directo (no hay `RP0/RP1`) y `OSCCON` define la frecuencia sin cristal externo.
- **PIC18F45K50 con MCC:** la configuración se hace en una interfaz gráfica (`MyConfig.mc3`) y el código de usuario queda en un `while (1)` de cuatro líneas.
- **ATmega328P y ESP32 con Arduino:** el mismo programa de 10 líneas, porque la capa de Arduino (`pinMode`, `digitalWrite`, `delay`) oculta registros, bancos y configuración. El ESP32 necesita instalar su núcleo desde el gestor de placas.
- **PIC18F25K50 (esqueleto):** la base modular (`main`, `delays`, `interrupts`, `vectors`) con la que después se construyeron los laboratorios siguientes.

Los `.pdsprj` son las simulaciones de Proteus de cada circuito.

## Sobre los archivos de MCC

El PIC18F45K50 usa código generado por MCC (`mcc_generated_files/`), que **no se incluye** porque es código de Microchip. Para regenerarlo: abre el proyecto en MPLAB X, ábrelo con MCC y carga `MyConfig.mc3`.

## Autores

Hosman Javier Nieto Cruz · Luis Esteban Muñoz Alvarez.

[Volver al portafolio](../../README.md)
