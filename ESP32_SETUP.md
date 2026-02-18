# Configuración del ESP32

Este documento explica cómo configurar el ESP32 para trabajar con la aplicación de cronometraje de vallas.

## Hardware Necesario

- ESP32 (cualquier modelo con Bluetooth)
- Sensor TOF (Time of Flight) - Ejemplo: VL53L0X o VL53L1X
- Buzzer o altavoz para simular el disparo
- Cables de conexión

## Conexiones

### Sensor TOF (VL53L0X)
- VCC -> 3.3V
- GND -> GND
- SDA -> GPIO 21 (I2C SDA)
- SCL -> GPIO 22 (I2C SCL)

### Buzzer
- Positivo -> GPIO 25 (o cualquier pin PWM)
- Negativo -> GND

## Código Arduino para ESP32

```cpp
#include <BLEDevice.h>
#include <BLEServer.h>
#include <BLEUtils.h>
#include <BLE2902.h>
#include <Wire.h>
#include <VL53L0X.h>

// UUIDs (deben coincidir con los del código web)
#define SERVICE_UUID "4fafc201-1fb5-459e-8fcc-c5c9c331914b"
#define BUZZER_CHARACTERISTIC_UUID "beb5483e-36e1-4688-b7f5-ea07361b26a8"
#define SENSOR_CHARACTERISTIC_UUID "cba1d466-344c-4be3-ab3f-189f80dd7518"

// Pines
#define BUZZER_PIN 25
#define DETECTION_THRESHOLD 300 // mm - ajustar según necesidad

BLEServer* pServer = NULL;
BLECharacteristic* pBuzzerCharacteristic = NULL;
BLECharacteristic* pSensorCharacteristic = NULL;
VL53L0X sensor;

bool deviceConnected = false;
bool raceActive = false;
unsigned long lastDetectionTime = 0;
const unsigned long DETECTION_COOLDOWN = 1000; // 1 segundo entre detecciones

class MyServerCallbacks: public BLEServerCallbacks {
  void onConnect(BLEServer* pServer) {
    deviceConnected = true;
    Serial.println("Cliente conectado");
  }

  void onDisconnect(BLEServer* pServer) {
    deviceConnected = false;
    Serial.println("Cliente desconectado");
  }
};

class BuzzerCallbacks: public BLECharacteristicCallbacks {
  void onWrite(BLECharacteristic *pCharacteristic) {
    std::string value = pCharacteristic->getValue();
    
    if (value.length() > 0 && value[0] == 1) {
      // Activar buzzer (simular disparo)
      Serial.println("Activando buzzer - Inicio de carrera");
      tone(BUZZER_PIN, 1000, 500); // Tono de 1000Hz por 500ms
      raceActive = true;
    }
  }
};

void setup() {
  Serial.begin(115200);
  pinMode(BUZZER_PIN, OUTPUT);
  
  // Inicializar I2C y sensor TOF
  Wire.begin();
  sensor.setTimeout(500);
  
  if (!sensor.init()) {
    Serial.println("Error al inicializar sensor VL53L0X");
    while (1);
  }
  
  sensor.startContinuous();
  Serial.println("Sensor TOF inicializado");

  // Inicializar BLE
  BLEDevice::init("ESP32_Hurdles");
  
  // Crear servidor BLE
  pServer = BLEDevice::createServer();
  pServer->setCallbacks(new MyServerCallbacks());
  
  // Crear servicio
  BLEService *pService = pServer->createService(SERVICE_UUID);
  
  // Crear característica para buzzer (escribir)
  pBuzzerCharacteristic = pService->createCharacteristic(
    BUZZER_CHARACTERISTIC_UUID,
    BLECharacteristic::PROPERTY_WRITE
  );
  pBuzzerCharacteristic->setCallbacks(new BuzzerCallbacks());
  
  // Crear característica para sensor (notificar)
  pSensorCharacteristic = pService->createCharacteristic(
    SENSOR_CHARACTERISTIC_UUID,
    BLECharacteristic::PROPERTY_NOTIFY
  );
  pSensorCharacteristic->addDescriptor(new BLE2902());
  
  // Iniciar servicio
  pService->start();
  
  // Iniciar advertising
  BLEAdvertising *pAdvertising = BLEDevice::getAdvertising();
  pAdvertising->addServiceUUID(SERVICE_UUID);
  pAdvertising->setScanResponse(true);
  pAdvertising->setMinPreferred(0x06);
  pAdvertising->setMinPreferred(0x12);
  BLEDevice::startAdvertising();
  
  Serial.println("ESP32 listo - Esperando conexión Bluetooth");
}

void loop() {
  if (!deviceConnected) {
    delay(500);
    return;
  }
  
  // Leer sensor TOF
  uint16_t distance = sensor.readRangeContinuousMillimeters();
  
  if (sensor.timeoutOccurred()) {
    Serial.println("Timeout del sensor");
    return;
  }
  
  // Detectar paso de valla
  if (raceActive && distance < DETECTION_THRESHOLD) {
    unsigned long currentTime = millis();
    
    // Cooldown para evitar múltiples detecciones
    if (currentTime - lastDetectionTime > DETECTION_COOLDOWN) {
      Serial.print("Valla detectada - Distancia: ");
      Serial.print(distance);
      Serial.println(" mm");
      
      // Enviar notificación
      uint8_t value = 1;
      pSensorCharacteristic->setValue(&value, 1);
      pSensorCharacteristic->notify();
      
      lastDetectionTime = currentTime;
      
      // Beep corto de confirmación
      tone(BUZZER_PIN, 2000, 100);
    }
  }
  
  delay(50); // Leer sensor cada 50ms
}
```

## Bibliotecas Necesarias

Instalar en el IDE de Arduino:

1. **Pololu VL53L0X** - Para el sensor TOF
   - Sketch -> Include Library -> Manage Libraries -> Buscar "VL53L0X"

2. Las bibliotecas BLE vienen incluidas con el paquete de ESP32

## Configuración del IDE de Arduino

1. Instalar el paquete de placas ESP32:
   - File -> Preferences -> Additional Board Manager URLs:
   - Agregar: `https://raw.githubusercontent.com/espressif/arduino-esp32/gh-pages/package_esp32_index.json`

2. Instalar placas ESP32:
   - Tools -> Board -> Boards Manager -> Buscar "ESP32" -> Install

3. Seleccionar tu placa ESP32:
   - Tools -> Board -> ESP32 Arduino -> (tu modelo)

4. Configurar puerto serial:
   - Tools -> Port -> (seleccionar el puerto COM de tu ESP32)

## Uso

1. Cargar el código en el ESP32
2. Abrir el Monitor Serial (115200 baud) para ver mensajes de debug
3. En la aplicación web, hacer clic en "Conectar" y seleccionar "ESP32_Hurdles"
4. ¡Listo para cronometrar!

## Ajustes

- **DETECTION_THRESHOLD**: Ajustar según la distancia a la que quieres detectar el paso de valla (en milímetros)
- **DETECTION_COOLDOWN**: Tiempo mínimo entre detecciones (en milisegundos)
- **Frecuencia del buzzer**: Modificar el valor en `tone(BUZZER_PIN, frecuencia, duración)`

## Solución de Problemas

- **Sensor no detecta**: Verificar conexiones I2C (SDA/SCL)
- **Buzzer no suena**: Verificar conexión y probar con un LED primero
- **No aparece en Bluetooth**: Reiniciar ESP32 y verificar que el código se cargó correctamente
- **Desconexiones frecuentes**: Mantener el ESP32 cerca del dispositivo durante el uso
