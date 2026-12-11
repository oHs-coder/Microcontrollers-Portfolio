const float R1 = 100800;
const float R2 = 9800;
const float shunt = 0.104;
double Vin, Vout,VinI, VoutI, Vin2 = 0, Iin, Iin2 = 0;
double EntradaV = A0, EntradaI = A1;
int Boton = 8, StateBttn, EstadoAnterior = HIGH;
int Ahora, Antes = 0;
bool mostrarVolt = true;

// Nuevas variables para separar las lecturas
double InputV, InputI;

void setup() {
  Serial.begin(9600);
  analogReference(INTERNAL); // Arduino UNO
  pinMode(EntradaV, INPUT);
  pinMode(EntradaI, INPUT);
  pinMode(Boton, INPUT_PULLUP);
}

void loop() {
  StateBttn = digitalRead(Boton);
  if (StateBttn == LOW && EstadoAnterior == HIGH) {
    delay(50); // Anti-rebote
    mostrarVolt = !mostrarVolt;
  }
  EstadoAnterior = StateBttn;

  Ahora = millis();
  if (Ahora - Antes > 333) { 
    if (mostrarVolt) {
      Volt();
    } else {
      Amp();
    }
    Antes = Ahora;
  }
}

void Volt() {
  for (int i = 1; i <= 150; i++) {
    InputV = analogRead(EntradaV);  // Usa una variable específica para voltaje
    Vout = (InputV * 1.1) / 1024;
    Vin = Vout / (R2 / (R1 + R2));
    Vin2 += Vin;
  }
  Vin = Vin2 / 150;
  Vin2 = 0;

  Serial.print(Vin);
  Serial.print("V");
  Serial.print("\n");
}

void Amp() {
  for (int i = 1; i <= 150; i++) {
    InputI = analogRead(EntradaI);  // Usa una variable específica para corriente
    VoutI = (InputI * 1.1) / 1024;
    Iin = VoutI / shunt*9.2;
    Iin2 += Iin;
  }
  Iin = Iin2 / 150;
  Iin2 = 0;

  Serial.print(Iin*10);
  Serial.print("mA");
  Serial.print("\n");
}
