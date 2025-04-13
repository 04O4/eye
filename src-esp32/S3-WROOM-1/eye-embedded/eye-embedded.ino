#include <Arduino.h>
#include <thread>
#include "datatypes.h"
#include "flash-utils.h"
#include "network-utils.h"
#include "serial-utils.h"
#include "time-utils.h"
#include "sensor-utils.h"
#include "encryption-utils.h"

/* 
  5) DIODY SYGNALIZACJA PWM
  3) SZYFROWANIE I DESZYFROWANIE
  1) PODZIAŁ CZASOWY W LOOP
  2) PRZETESTOWANIE WSZYSTKICH PRZYPADKOW WLACZNIE Z WYLACZENIEM ROUTERA ORAZ ZMIANIAMI POPRZEZ SERIAL
  0/4) PlatformIO + arduino ide libs 
*/

/* - VARIABLES - */

Preferences FLASH;

/* - - - */

String SSID = "";
String WIFI_PASSWORD = "";
String EYE_SERVER_IP = "";
String UUID = "";
String ENCRYPT_KEY = "";
int EYE_SERVER_PORT = 0;

/* - - - */

String API_URL = "api/post";
String API_ENCRYPTED_URL = "api/post_encrypted";
String API_PING_URL = "api/ping";
String API_TIME_URL = "api/time";

/* - - - */

String myIP = "";
String MAC_ADDRESS = "";
uint64_t  TIME_EPOCHMS = -1;
int WIFI_CONNECT_ATTEMPTS = 5;

/* - - - */

E_WIFI_STATUS WIFI_STATUS = WIFI_DISCONNECTED;
E_APP_STATUS APP_STATUS = APP_DISCONNECTED;
E_TIME_STATUS TIME_STATUS = TIME_NOT_SYNC;

/* - - - */

const int ENCRYPT_KEY_LEN = 32;
const int UUID_LEN = 32;
char SERIAL_BUFF[128];
int SERIAL_BUFF_IDX = 0;
bool LED_STATE = false;
bool USE_ENCRYPTION = false;

/* - - - */

const char* WIFI_STATUS_NAMES[3] = { "DISCONNECTED", "CONNECTING", "CONNECTED" };
const char* APP_STATUS_NAMES[4] = { "DISCONNECTED", "CONNECTED", "NOT_AVAILABLE", "UNABLE_TO_SEND_PACKET" };
const char* TIME_STATUS_NAMES[3] = { "NOT_SYNC", "SYNC", "UNABLE_TO_SYNC" };
const char* DEVICE_NAMES[4] = { "mlx90614", "dht11", "ens160", "sen22396"};

/* - - - */

void setup() {
  
  /* - SERIAL - */

  Serial.begin(BAUDRATE);

  /* - GPIO - */

  pinMode(D10, OUTPUT);
  pinMode(D11, OUTPUT);
  pinMode(D12, OUTPUT);
  pinMode(LED, OUTPUT);
  delay(500);

  /* - FLASH - */

  Serial.println("( WELCOME TO THE EYE_OS )");
  Serial.println("( BEGIN FLASH )");

  FLASH.begin("flash_memory", false);  // false = rw, true = r
  Serial.println("( LOAD FLASH )");
  load_flash();

  /* - WIFI - */

  read_mac();
  if (SSID != "") {
    Serial.println("( CONNECT TO WIFI )");
    connect_to_wifi();
  } else {
    Serial.println("( SSID IS EMPTY )");
  }

  /* - GPIO - */
  
  delay(2000);
  Serial.println("( EYE_OS STARTED )");
  read_ip();
  check_wifi_connection_status();
  print_wifi_status();
  Serial.println("( Type ? and press Enter for help )");

  /* - SENSORS - */

  init_sensors();
  update_sensors();
  reset_key_validation();
  xTaskCreatePinnedToCore(loop_core0, "Core0", 2048, NULL, 1, NULL, 0);
  xTaskCreatePinnedToCore(loop_core1, "Core1", 8192, NULL, 1, NULL, 1);

  /* - - - */

}

/* - WATCHDOG & HARDWARE */

void loop_core0(void *pvParameters) {
  int CNT = 0;
  while (true) {

    /* - SERIAL - */
    
    serial_read();

    /* - LED - */

    if (CNT % 4 == 0) digitalWrite(D10, HIGH);
    if (CNT % 5 == 0) digitalWrite(D10, LOW);
    
    if (CNT % 64 == 0) {
      if (WIFI_STATUS == WIFI_DISCONNECTED || WIFI_STATUS == WIFI_CONNECTING) {
      LED_STATE = !LED_STATE;
      digitalWrite(LED, LED_STATE);
      } else if (WIFI_STATUS == WIFI_CONNECTED) {
        digitalWrite(LED, HIGH);
      }
    }

    if (CNT % 32 == 0) {
    if (APP_STATUS == APP_DISCONNECTED) digitalWrite(D12, !digitalRead(D12));
      else if (APP_STATUS == APP_CONNECTED)  digitalWrite(D12, LOW);
      else  digitalWrite(D12, !digitalRead(D12));
    }

    /* - TIME - */

    if (TIME_STATUS == TIME_SYNC) {
      struct timeval tv;
      gettimeofday(&tv, NULL);
      TIME_EPOCHMS = (tv.tv_sec * 1000L) + (tv.tv_usec / 1000);
    }

    /* - SENSORS - */

    if (CNT % 128) update_sensors();

    /* - WIFI - */

    if (CNT % 16 == 0) check_wifi_connection_status();

    if (CNT % 32 == 0 && (myIP == "" || myIP == "0.0.0.0")) {
      read_ip();
    }
    if (CNT % 32 == 0 && WIFI_STATUS == WIFI_DISCONNECTED) { reconnect_to_wifi(); CNT = 0;}


    /* - - - */
    
    vTaskDelay(pdMS_TO_TICKS(100));
    CNT++;
  }
}

/* - NETWORK COMMUNICATION - */

void loop_core1(void *pvParameters) {
  int CNT = 0;
  while (true) {

    /* - TIME - */
    if (CNT % 32 == 0) {
      if (TIME_STATUS != TIME_SYNC && WIFI_STATUS == WIFI_CONNECTED) {
        uint64_t epoch_ms = get_server_time();
        Serial.println("( SYNCHRONIZED TIME "+String(epoch_ms)+" MS )");
        if (epoch_ms > 0) {
          struct timeval tv;
          tv.tv_sec = epoch_ms / 1000; 
          tv.tv_usec = (epoch_ms % 1000) * 1000;  
          settimeofday(&tv, NULL);
          TIME_STATUS = TIME_SYNC;
        }
      }
    }

    /* - LED - */

    if (CNT % 4 == 0) digitalWrite(D11, HIGH);
    if (CNT % 5 == 0) digitalWrite(D11, LOW);

    /* - SENSORS - */

    if (CNT == 128) {
      check_wifi_connection_status();
      if (WIFI_STATUS == WIFI_CONNECTED) {
        if (!USE_ENCRYPTION) send_json_post_request(API_URL, make_json_to_send("post",read_sensors_as_json()));
        else {}
      }
    }
    
    /* - - - */

    vTaskDelay(pdMS_TO_TICKS(100));
    CNT++;
    if (CNT > 130) CNT = 0;
  }
}

void loop() {
}
