#include "wifi-utils.h"
#include "datatypes.h"

void connect_to_wifi() {
  WiFi.disconnect();
  WiFi.begin(SSID.c_str(), WIFI_PASSWORD.c_str());
  int attempt = 0;
  Serial.println("( CONNECTING )");
  while(WiFi.status() != WL_CONNECTED && attempt < WIFI_CONNECT_ATTEMPTS) {
    delay(500);
    Serial.print(".");
    attempt++;
    WIFI_STATUS = WIFI_CONNECTING;
  }
  Serial.print("\n");
  if (WiFi.status() == WL_CONNECTED) {
    myIP = String(WiFi.localIP().toString());
    WIFI_STATUS = WIFI_CONNECTED;
  } else {
    WIFI_STATUS = WIFI_DISCONNECTED;
  }
}

void check_wifi_connection_status() {
  if (WiFi.status() == WL_CONNECTED) {
    WIFI_STATUS = WIFI_CONNECTED;
  } else {
    WIFI_STATUS = WIFI_DISCONNECTED;
  }
}

void reconnect_to_wifi() {
  WiFi.disconnect();
  WiFi.begin(SSID.c_str(), WIFI_PASSWORD.c_str());
  int attempt = 0;
  while(WiFi.status() != WL_CONNECTED && attempt < 2) {
    delay(500);
    attempt++;
    WIFI_STATUS = WIFI_CONNECTING;
  }
  if (WiFi.status() == WL_CONNECTED) {
    myIP = String(WiFi.localIP().toString());
    WIFI_STATUS = WIFI_CONNECTED;
  } else {
    WIFI_STATUS = WIFI_DISCONNECTED;
  }
}

void disconnect_wifi() {
  WIFI_STATUS = WIFI_DISCONNECTED;
  WiFi.disconnect();
}