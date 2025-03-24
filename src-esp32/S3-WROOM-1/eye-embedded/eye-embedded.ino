#include <Arduino.h>
#include <thread>
#include "datatypes.h"
#include "flash-utils.h"
#include "wifi-utils.h"
#include "serial-utils.h"
#include "ntp-utils.h"

String SSID = "";
String WIFI_PASSWORD = "";
String EYE_SERVER_IP = "";
int EYE_SERVER_PORT = 0;
String NTP_SERVER_IP = "";
int NTP_SERVER_PORT = 0;
String UUID = "";
String ENCRYPT_KEY = "";
String API_URL = "/api/embedded";
int WIFI_CONNECT_ATTEMPTS = 5;
String myIP = "";
E_WIFI_STATUS WIFI_STATUS = WIFI_DISCONNECTED;
E_APP_STATUS APP_STATUS = APP_DISCONNECTED;
E_NTP_STATUS NTP_STATUS = NTP_DISCONNECTED;
Preferences FLASH;
int NTP_TIME = 0;
char SERIAL_BUFF[128];
int SERIAL_BUFF_IDX = 0;
bool LED_STATE = false;
const int ENCRYPT_KEY_LEN = 32;
const int UUID_LEN = 32;


const char* WIFI_STATUS_NAMES[3] = { "DISCONNECTED", "CONNECTING", "CONNECTED" };
const char* APP_STATUS_NAMES[2] = { "DISCONNECTED", "CONNECTED" };
const char* NTP_STATUS_NAMES[2] = { "DISCONNECTED", "CONNECTED" };

void setup() {
  Serial.begin(BAUDRATE);
  pinMode(LED, OUTPUT);
  delay(1000);

  Serial.println("( WELCOME TO THE EYE_OS )");
  Serial.println("( BEGIN FLASH )");
  FLASH.begin("flash_memory", false);  // false = rw, true = r
  Serial.println("( LOAD FLASH )");
  load_flash();
  
  if (SSID != "") {
    Serial.println("( CONNECT TO WIFI )");
    connect_to_wifi();
  } else {
    Serial.println("( SSID IS EMPTY )");
  }
  if (WIFI_STATUS == WIFI_CONNECTED) ntp_init();
  delay(1000);
  Serial.println("( EYE_OS STARTED )");
  print_wifi_status();
  Serial.println("( Type ? and press Enter for help )");
  // std::thread t0(thread_0);
  // std::thread t1(thread_1);

  // t0.detach();
  // t1.detach();
}

void thread_0() {
  /*
  1) Port seryjny
  2) WiFi
  3) Odczyt Czujników
  */
  int CNT = 0;
  while (true) {
    serial_read();
    if (CNT % 65536 && NTP_STATUS == NTP_DISCONNECTED && WIFI_STATUS == WIFI_CONNECTED) ntp_init();

    if (CNT % 128 == 0) check_wifi_connection_status();
    if (CNT % 256 == 0 && WIFI_STATUS == WIFI_DISCONNECTED) { reconnect_to_wifi(); }
    if (CNT % 512 == 0) {
      if (WIFI_STATUS == WIFI_DISCONNECTED || WIFI_STATUS == WIFI_CONNECTING) {
      LED_STATE = !LED_STATE;
      digitalWrite(LED, LED_STATE);
      } else if (WIFI_STATUS == WIFI_CONNECTED) {
        digitalWrite(LED, HIGH);
      }
    }
    if (NTP_STATUS == NTP_CONNECTED && CNT % 65537 == 0) {
      ntp_update();
    }
    CNT++;
    
  }
}
void thread_1() {
  /*
  1) HTTP Ping
  2) HTTP Requests
  3) Stan
  */
  while (true) {
    delay(500);
    
  }
}

void loop() {
  thread_0();
}
void loop1() {
  thread_1();
}
