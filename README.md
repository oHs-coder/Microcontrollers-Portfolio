# Microcontroladores: PIC18F, AVR (Arduino) y ESP32

![PIC](https://img.shields.io/badge/PIC-18F25K50%20%7C%2016F877A%20%7C%2018F45K50-red) ![AVR](https://img.shields.io/badge/AVR-ATmega328P-00979D) ![ESP32](https://img.shields.io/badge/ESP32-Arduino-lightgrey) ![Lenguaje](https://img.shields.io/badge/Ensamblador%20MPASM%20%7C%20C%2FC%2B%2B-blue) ![License](https://img.shields.io/badge/License-MIT-green)

> *Work from the Microcontroller Design course (Universidad Distrital): a 3-channel software PWM driven by Timer2/INT0/Timer0 interrupts in PIC18F assembly, Arduino projects (a V/I meter and an LM317 regulator controller), and the labs that lead up to them across PIC, AVR and ESP32.*

Trabajos del curso **Diseño de Microcontroladores** (Ingeniería Electrónica, Universidad Distrital Francisco José de Caldas, 2024, grupo 3, y un proyecto de 2025-1). El hilo conductor es escribir los registros a mano en el **PIC18F25K50** de la tarjeta **CEXduino**, y después ver qué cambia al usar la capa de Arduino en un ATmega328P o un ESP32.

## Proyectos

| Proyecto | Plataforma | Qué hace | Periféricos |
|---|---|---|---|
| ⭐ [**LED RGB con PWM por software e interrupciones**](projects/rgb-pwm-interrupts/) | PIC18F25K50, ensamblador MPASM | 3 canales PWM generados en la ISR de Timer2 (tick de 50 µs) y un botón en INT0 cuya acción depende del tiempo de pulsación, medido con Timer0 | Timer0, Timer2, INT0, GPIO |
| [**Multímetro de voltaje y corriente**](projects/multimeter-arduino/) | Arduino UNO (ATmega328P) | Voltímetro (hasta ≈ 12,4 V) y amperímetro con *shunt*, con un botón que alterna la medida | ADC, referencia interna, GPIO, UART |
| [**Regulador LM317 controlado por Arduino**](projects/lm317-arduino-regulator/) | Arduino UNO (ATmega328P) | 9 configuraciones de un banco de resistencias conmutadas y medición del voltaje de salida | ADC, GPIO, UART |

## Laboratorios

| Laboratorio | Plataforma | Contenido |
|---|---|---|
| [**2-3: Hola mundo**](labs/lab2-3_blinkers/) | PIC16F877A, PIC18F45K20, PIC18F45K50, PIC18F25K50, ATmega328P, ESP32 | El mismo parpadeo en 5 chips de 3 fabricantes: ensamblador, C con MCC y Arduino |
| [**3-4: PWM por software**](labs/lab3-4_software_pwm/) | PIC18F25K50 | Un canal PWM con Timer0, con simulación en Proteus. Antecesor del Parcial 1 |
| [**7-8: CEXduino en Proteus**](labs/lab7-8_cexduino_proteus/) | PIC18F25K50 | Modelo virtual de la tarjeta: pantallas, EEPROM, RTC, teclado y LED RGB |
| [**9: PWM y ADC en AVR**](labs/lab9_avr_pwm_adc/) | ATmega328P | Un potenciómetro fija el ciclo útil, y se cambia el prescaler del Timer2 (490 Hz → 31,4 kHz) |

Además: [`tools/`](tools/) tiene la hoja de cálculo para dimensionar timers.

## Lo que se practica

- **Registros a mano:** oscilador interno (OSCCON a 16 MHz), puertos (TRIS, LAT, ANSEL, pull-ups débiles con WPUB) y banderas de interrupción.
- **Interrupciones:** alta prioridad, enmascarado, flanco de INT0 y retorno rápido con `RETFIE FAST`.
- **Timers:** Timer0 de 16 bits con prescaler 1:256 para medir segundos, Timer2 con `PR2` para un tick de 50 µs, y prescaler del Timer2 del AVR para elegir la frecuencia del PWM.
- **PWM por software** multicanal con contadores de ciclo útil y de resto del periodo.
- **ADC y acondicionamiento:** divisores resistivos, *shunt*, referencia interna de 1,1 V y promediado de 150 muestras.
- **Programación modular** en MPASM (`udata`, `global` / `extern`, archivos `.inc`) frente a la abstracción de Arduino y de MCC en C.
- **Simulación** en Proteus y cálculo de temporización en una hoja de cálculo.

## Herramientas

MPLAB X con **MPASM** (configurado como `MPASMWIN 5.87` en los proyectos PIC), MPLAB Code Configurator (MCC), **Arduino IDE** y **Proteus**.

> **Sobre la compilación:** el código de PIC no se compiló al preparar este repositorio (no hay MPASM instalado en mi equipo actual), así que no se publican `.hex`. Tampoco se incluyen los archivos que genera MCC, que son de Microchip: se regeneran con `MyConfig.mc3` (ver el laboratorio 2-3). Los sketches de Arduino y ESP32 tampoco se compilaron aquí.

## Estructura

```
├── projects/   # 3 proyectos (PIC, Arduino, Arduino)
├── labs/       # laboratorios 2-3, 3-4, 7-8 y 9
└── tools/      # calculadora de timers
```

Los sketches de Arduino están cada uno en una carpeta con su mismo nombre, como exige el IDE.

## Autores

- **Hosman Javier Nieto Cruz**: autor y responsable del repositorio.
- **Luis Esteban Muñoz Alvarez**: coautor del Parcial 1 y de los laboratorios 2-3 y 3-4.

Universidad Distrital Francisco José de Caldas, Bogotá.

## Licencia y atribución

[MIT](LICENSE). **Si usas, adaptas o te basas en este trabajo, menciona a sus autores** ([`CITATION.cff`](CITATION.cff)).
