#include <Preferences.h>
#include "esp_system.h"
#include <NTPClient.h>
#include <WiFiUdp.h>
#include <ESPping.h>

#ifndef DATATYPES_H
#define DATATYPES_H

#define LED LED_BUILTIN
#define BAUDRATE 115200

extern Preferences FLASH;
extern String SSID;
extern String WIFI_PASSWORD;

extern String EYE_SERVER_IP;
extern int EYE_SERVER_PORT;

extern String NTP_SERVER_IP;
extern int NTP_SERVER_PORT;

extern String UUID;
extern String ENCRYPT_KEY;

extern String API_URL;

extern int WIFI_CONNECT_ATTEMPTS;

extern String myIP;
extern String MAC_ADDRESS;
extern int NTP_TIME;
extern int TIME_EPOCHMS;

extern char SERIAL_BUFF[128];
extern int SERIAL_BUFF_IDX;

enum E_WIFI_STATUS { 
  WIFI_DISCONNECTED = 0,
  WIFI_CONNECTING = 1,
  WIFI_CONNECTED = 2,
  // WIFI_IDLE = 3,
  // WIFI_NO_SSID_AVAILABLE = 4,
};

enum E_APP_STATUS {
  APP_DISCONNECTED = 0,
  APP_CONNECTED = 1,
  APP_UNABLE_TO_CONNECT = 2,
};

enum E_NTP_STATUS {
  NTP_DISCONNECTED = 0,
  NTP_CONNECTED = 1
};

enum E_DEVICE_TYPE {
  DEV_MLX90614 = 0,
  DEV_DHT11 = 1,
  DEV_ENS160 = 2,
  DEV_SEN22396 = 3
};

enum E_COM_INTERFACE {
  COMM_SPI = 0,
  COMM_UART = 1,
  COMM_I2C = 2,
  COMM_ANALOG = 3
};

extern E_NTP_STATUS NTP_STATUS;
extern E_WIFI_STATUS WIFI_STATUS;
extern E_APP_STATUS APP_STATUS;

extern const char* WIFI_STATUS_NAMES[3];
extern const char* APP_STATUS_NAMES[3];
extern const char* NTP_STATUS_NAMES[2];
extern const char* DEVICE_NAMES[4];

extern const int ENCRYPT_KEY_LEN;
extern const int UUID_LEN;
#endif


