//Declaracion de variables
const int LED_PWM = 3;
int ADC_NEW = 0;  // Usamos entrada ADC en pin A0
int ADC_OLD = 0;  //Se gurarda la ultima lectura de ADC en esta variable

//Setup
void setup() {
  //Inicializacion del puerto serial
  Serial.begin(9600);
  // Configuracion de la salida PWM en el pin D2
  pinMode(LED_PWM, OUTPUT);

}

void loop() {
  // Funcion que establece el prescaler para la frecuencia a utilizar
  setPWMPrescaler(3,1);
  // Lee el valor del ADC en el pin A0
  ADC_NEW = analogRead(0);
  /* Se ajusta el valor leido en A0 para adaptarlo al rango
  del PWM siendo la conversion de escala (0-1023) a escala (0-255)
  */
  ADC_NEW = map(ADC_NEW,0,1023,0,255);

  if(ADC_NEW != ADC_OLD){

    //Se actualiza la lectura del ADC
    ADC_OLD = ADC_NEW;
    // Envia al puerto serie el valor actual del ADC
    Serial.println(ADC_NEW);
   // Envia el valor adaptado al pwm
    analogWrite(LED_PWM,ADC_NEW);
  }
}


void setPWMPrescaler(uint8_t pin, uint16_t prescale) {
  
  byte mode;
  
  if(pin == 5 || pin == 6 || pin == 9 || pin == 10) {
    switch(prescale) {
      case    1: mode = 0b001; break;
      case    8: mode = 0b010; break;
      case   64: mode = 0b011; break; 
      case  256: mode = 0b100; break;
      case 1024: mode = 0b101; break;
      default: return;
    }
    
  } else if(pin == 3 || pin == 11) {
    switch(prescale) {
      case    1: mode = 0b001; break;
      case    8: mode = 0b010; break;
      case   32: mode = 0b011; break; 
      case   64: mode = 0b100; break; 
      case  128: mode = 0b101; break;
      case  256: mode = 0b110; break;
      case 1024: mode = 0b111; break;
      default: return;
    }
  }
  
  if(pin==5 || pin==6) {
    TCCR0B = TCCR0B & 0b11111000 | mode;
  } else if (pin==9 || pin==10) {
    TCCR1B = TCCR1B & 0b11111000 | mode;
  } else if (pin==3 || pin==11) {
    TCCR2B = TCCR2B & 0b11111000 | mode;
  }
}