// Definir el pin donde está conectado el LED
#define LED_PIN 13

void setup() {
  // Configurar el pin como salida
  pinMode(LED_PIN, OUTPUT);
}

void loop() {
  // Encender el LED
  digitalWrite(LED_PIN, HIGH);
  
  // Esperar 500 ms (medio segundo)
  delay(500);

  // Apagar el LED
  digitalWrite(LED_PIN, LOW);
  
  // Esperar 500 ms (medio segundo)
  delay(500);
}