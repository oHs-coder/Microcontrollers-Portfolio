# Regulador LM317 controlado por Arduino

![MCU](https://img.shields.io/badge/MCU-ATmega328P-red) ![Plataforma](https://img.shields.io/badge/Arduino-UNO-00979D) ![Semestre](https://img.shields.io/badge/Curso-2025--1-lightgrey)

Un Arduino UNO selecciona, con un botón, entre **9 configuraciones de un banco de resistencias conmutadas** de un regulador de voltaje LM317, y mide por el puerto serie el voltaje que entrega.

📁 Código: [`lm317-arduino-regulator.ino`](lm317-arduino-regulator.ino) · Repositorio de origen: [`DDuC---Hosman-Nieto-2025-1`](https://github.com/oHs-coder/DDuC---Hosman-Nieto-2025-1)

## Funcionamiento

- **Botón (pin 2, pull-up):** cada pulsación avanza a la siguiente combinación. Antirrebote por software de 50 ms.
- **Salidas (pines 3 a 7):** activan el banco de conmutación. Una tabla constante `COMBINACIONES` define qué salidas se encienden en cada estado:

| Estado | Salidas activas |
|---|---|
| 0 | Shunt |
| 1 | Potenciómetro |
| 2 | R1 |
| 3 | R2 |
| 4 | R3 |
| 5 | R1 + R2 + R3 |
| 6 | R1 + R2 |
| 7 | R1 + R3 |
| 8 | R2 + R3 |

- **Medición:** el voltaje de salida entra por `A0` a través de un divisor (`R1 = 100 kΩ`, `R2 = 6,8 kΩ`), con la referencia interna de 1,1 V y promedio de **150 muestras**. Se imprime cada 500 ms con tres decimales.

**Rango de medida:** 1,1 V × (R1 + R2) / R2 = 1,1 × 106,8 / 6,8 ≈ **17,3 V**.

## Notas

- La tabla de combinaciones es dato: añadir un estado es añadir una fila, sin tocar la lógica.
- El esquemático del banco de conmutación y del LM317 no está en este repositorio, así que los nombres de los estados describen lo que se activa, no el voltaje resultante.

[Volver al portafolio](../../README.md)
