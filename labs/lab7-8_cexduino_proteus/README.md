# Laboratorio 7-8: modelo de la tarjeta CEXduino en Proteus

Modelo virtual de la tarjeta de desarrollo **CEXduino**, basada en el **PIC18F25K50**, para probar el firmware sin hardware.

<p align="center"><img src="cexduino_proteus.gif" width="80%" alt="CEXduino en Proteus"></p>

El proyecto de Proteus ([`CEXduinoBasicTEMP.pdsprj`](CEXduinoBasicTEMP.pdsprj)) integra:

- Pantalla de **4 dígitos de 7 segmentos**, LCD de 16×2 y **Nokia 5110**
- Teclado matricial, pulsadores y un **LED RGB de ánodo común** (con interruptor DIP)
- **EEPROM 24LC256** (I²C) y reloj de tiempo real **DS1307**
- Conexión **USB**, bus **SPI**, analizador lógico, terminal virtual y depurador **I²C**
- Zumbador y LED de alimentación

El laboratorio revisó el funcionamiento de la tarjeta, en particular el LED RGB.

> El archivo `.pdsprj` se abre con Proteus. El microcontrolador del modelo referencia el firmware `Bootldr_CEX_duino_nanoV1_4conBlinker.hex` (bootloader de la tarjeta con un blinker), que **no se incluye** en este repositorio, así que hay que cargar un `.hex` propio para simular. Por privacidad se borró el identificador de licencia (`CUSTID`) del archivo de proyecto.

[Volver al portafolio](../../README.md)
