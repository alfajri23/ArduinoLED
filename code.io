// Data dari website Blynk
#define BLYNK_TEMPLATE_ID "TMPL6pVxyXqUO"
#define BLYNK_TEMPLATE_NAME "Template LED"
#define BLYNK_AUTH_TOKEN "6rG09z1VgpWnsIXrNfJRHNGGBhRHT8nZ"


// Library yang dipakai
#define BLYNK_PRINT Serial
#include <ESP8266WiFi.h>
#include <BlynkSimpleEsp8266.h>

// Wifi
char auth[] = BLYNK_AUTH_TOKEN;
char ssid[] = "Omah Cokro";//Enter your WIFI name
char pass[] = "cokro1508";//Enter your WIFI password

// 3. Definisikan Pin Fisik (GPIO)
#define LED_PIN_1 2   // D4 (GPIO 2) Hijau
#define LED_PIN_2 5   // D1 (GPIO 5) Putih
#define LED_PIN_3 4   // D2 (GPIO 4) Biru

// 4. Definisikan Pin Virtual (Blynk)
#define V_PIN_1 V2  // Hijau
#define V_PIN_2 V6  // Putih
#define V_PIN_3 V7  // Biru

// =================================================================
// FUNGSI UNTUK MENDENGARKAN PERINTAH DARI BLYNK
// =================================================================

// Fungsi untuk Lampu Hijau (D4 / V5)
BLYNK_WRITE(V_PIN_1) {
  int pinState = param.asInt();
  digitalWrite(LED_PIN_1, pinState);
  Serial.print("Lampu 1 (D4) status: ");
  Serial.println(pinState);
}

// Fungsi untuk Lampu Putih (D1 / V6)
BLYNK_WRITE(V_PIN_2) {
  int pinState = param.asInt();
  digitalWrite(LED_PIN_2, pinState);
  Serial.print("Lampu 2 (D1) status: ");
  Serial.println(pinState);
}

// Fungsi untuk Lampu Biru (D2 / V7)
BLYNK_WRITE(V_PIN_3) {
  int pinState = param.asInt();
  digitalWrite(LED_PIN_3, pinState);
  Serial.print("Lampu 3 (D2) status: ");
  Serial.println(pinState);
}

// =================================================================
// SETUP
// =================================================================

void setup() {
  Serial.begin(115200);

  // Inisialisasi ketiga pin sebagai OUTPUT
  pinMode(LED_PIN_1, OUTPUT); 
  pinMode(LED_PIN_2, OUTPUT);
  pinMode(LED_PIN_3, OUTPUT);
  
  // Pastikan semua lampu mati saat boot
  digitalWrite(LED_PIN_1, LOW);
  digitalWrite(LED_PIN_2, LOW);
  digitalWrite(LED_PIN_3, LOW);
  
  Blynk.begin(auth, ssid, pass);
  Serial.println("ESP8266 terhubung ke Blynk...");
}

// =================================================================
// LOOP
// =================================================================

void loop() {
  Blynk.run();
}
