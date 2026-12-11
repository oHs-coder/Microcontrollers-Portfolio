# Multímetro de voltaje y corriente con Arduino

![MCU](https://img.shields.io/badge/MCU-ATmega328P-red) ![Plataforma](https://img.shields.io/badge/Arduino-UNO-00979D)

Voltímetro y amperímetro de DC con un Arduino UNO. Un botón alterna entre medir **voltaje** y **corriente**, y la lectura se envía por el puerto serie a 9600 baudios cada ~333 ms.

📁 Código: [`multimeter-arduino.ino`](multimeter-arduino.ino)

## Cómo mide

| Magnitud | Método |
|---|---|
| **Voltaje** | Divisor resistivo `R1 = 100,8 kΩ` y `R2 = 9,8 kΩ` hacia `A0`. Factor de división = R2 / (R1 + R2) ≈ 0,0886 |
| **Corriente** | Resistencia *shunt* de `0,104 Ω` leída en `A1` |
| **Referencia del ADC** | `analogReference(INTERNAL)`: 1,1 V, para tener resolución en señales pequeñas |
| **Filtrado** | Promedio de **150 muestras** por lectura |
| **Botón** | Pin 8 con pull-up interno y antirrebote por software (50 ms) |

**Cálculos:**

- Con la referencia de 1,1 V, el voltaje máximo de entrada es 1,1 V / 0,0886 ≈ **12,4 V**.
- Voltaje: `Vout = lectura · 1,1 / 1024`, y `Vin = Vout / (R2 / (R1 + R2))`.
- Corriente: `I = (Vout / 0,104 Ω) · 9,2`.

## Limitaciones

- La lectura de corriente usa un factor `9,2` y una escala `×10` que no están documentados en el código: parecen una calibración empírica. La etiqueta de unidades `mA` conviene verificarla contra un instrumento de referencia antes de usar la medida.
- El código no protege la entrada: por encima de ≈ 12,4 V (o con una corriente que haga caer más de 1,1 V en el shunt) el ADC satura.

## Cómo usarlo

Abre el `.ino` en el IDE de Arduino, carga el sketch en un UNO y abre el monitor serie a 9600 baudios.

[Volver al portafolio](../../README.md)
