# Microcontroladores PIC18F: PWM por software, interrupciones y timers en ensamblador

![MCU](https://img.shields.io/badge/MCU-PIC18F25K50-red) ![Lenguaje](https://img.shields.io/badge/Lenguaje-Ensamblador%20MPASM%20%7C%20C-blue) ![IDE](https://img.shields.io/badge/IDE-MPLAB%20X-orange) ![Sim](https://img.shields.io/badge/Simulaci%C3%B3n-Proteus-lightgrey) ![License](https://img.shields.io/badge/License-MIT-green)

> *PIC18F work from the Microcontroller Design course (Universidad Distrital): a 3-channel software PWM driven by Timer2/INT0/Timer0 interrupts in MPASM assembly, plus the labs that lead up to it: blinkers on PIC16F877A / PIC18F45K20 / PIC18F45K50, Timer0 software PWM and a Proteus model of the CEXduino board.*

Trabajos del curso **Diseño de Microcontroladores** (Ingeniería Electrónica, Universidad Distrital Francisco José de Caldas, 2024, grupo 3). Todo gira en torno al **PIC18F25K50** de la tarjeta de desarrollo **CEXduino**: configurar el oscilador, los puertos y los timers, y atender interrupciones sin librerías, escribiendo directamente los registros.

## Lo más destacado

### ⭐ [Control de un LED RGB con PWM por software e interrupciones](projects/rgb-pwm-interrupts/)

Parcial 1. Tres canales PWM generados **por software** en la ISR de Timer2 (tick de 50 µs), un botón en INT0 cuya acción depende de **cuánto tiempo se mantiene presionado** (medido con Timer0), un indicador sonoro y un LED de estado. Proyecto modular en ensamblador (`main`, `setup`, `interrupts`, `pwm`, `boton`) con historial de 4 versiones.

| Pulsación | Acción |
|---|---|
| Corta (< 3 s) | Sube el ciclo útil del canal seleccionado (9 niveles) |
| 3 a 4 s | Selecciona el siguiente canal (canal 1 → 2 → 3) |
| ≥ 5 s | Pone en cero los tres canales |

## Contenido

| Carpeta | Qué contiene | Periféricos |
|---|---|---|
| [`projects/rgb-pwm-interrupts`](projects/rgb-pwm-interrupts/) | Parcial 1 (firmware v4) y versiones 1 a 3 | Timer2, Timer0, INT0, GPIO, pull-ups |
| [`labs/lab3-4_software_pwm`](labs/lab3-4_software_pwm/) | PWM por software con Timer0 y simulación en Proteus | Timer0, interrupciones |
| [`labs/lab2-3_blinkers`](labs/lab2-3_blinkers/) | El mismo "Hola mundo" en PIC16F877A, PIC18F45K20 y PIC18F45K50 | GPIO, oscilador, retardos |
| [`labs/lab7-8_cexduino_proteus`](labs/lab7-8_cexduino_proteus/) | Modelo de la tarjeta CEXduino en Proteus | Pantallas, EEPROM, RTC, teclado |
| [`tools`](tools/) | Hoja de cálculo para dimensionar timers | Timer0, Timer2 |

## Lo que se practica

- Configuración del **oscilador interno** (OSCCON a 16 MHz) y de puertos (TRIS, LAT, ANSEL, pull-ups débiles con WPUB).
- **Interrupciones** de alta prioridad: banderas, enmascarado, flanco de INT0 y retorno rápido con `RETFIE FAST`.
- **Timers**: Timer0 de 16 bits con prescaler 1:256 para medir segundos, y Timer2 con PR2 para un tick periódico de 50 µs.
- **PWM por software** multicanal con contadores de ciclo útil y de resto del periodo.
- Programación **modular** en MPASM: `udata`, `global` / `extern`, archivos `.inc` y un linker.
- Los mismos conceptos en **C con MCC** (PIC18F45K50) frente al ensamblador, y en tres familias distintas (PIC16F, PIC18F K20 y K50).
- Cálculo de temporización en una hoja de cálculo ([`tools/`](tools/)).

## Herramientas

MPLAB X, ensamblador **MPASM** (configurado como `MPASMWIN 5.87` en los proyectos), MPLAB Code Configurator (MCC) para el PIC18F45K50, y **Proteus** para simular.

> **Sobre la compilación:** los proyectos `.X` abren en MPLAB X con la cadena de herramientas MPASM. No los pude compilar al preparar este repositorio porque no tengo MPASM instalado en mi equipo actual (MPLAB X v6 no lo incluye), así que no se publican binarios `.hex`. Tampoco se incluyen los archivos que genera MCC: se regeneran con `MyConfig.mc3` (ver el laboratorio 2-3).

## Autores

- **Hosman Javier Nieto Cruz**
- **Luis Esteban Muñoz Alvarez**

Universidad Distrital Francisco José de Caldas, Bogotá. Los laboratorios y el Parcial 1 se hicieron en pareja.

## Licencia y atribución

[MIT](LICENSE). **Si usas, adaptas o te basas en este trabajo, menciona a sus autores** ([`CITATION.cff`](CITATION.cff)).
