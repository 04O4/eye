#include "network-utils.h"
#include "datatypes.h"


bool ping_server() {
  IPAddress server;
  if (!server.fromString(EYE_SERVER_IP)) {
    APP_STATUS = APP_UNABLE_TO_CONNECT;
    return false;
  }
  if (Ping.ping(server)) {
    APP_STATUS = APP_CONNECTED;
    return true;
  } else {
    APP_STATUS = APP_DISCONNECTED;
  }
}

void send_json_post_request(String URL, String Body) {
  if (EYE_SERVER_IP == "" || EYE_SERVER_PORT < 1) return;
  if (!ping_server()) return;
  HTTPClient http;
  http.setTimeout(2000);
  String server_url = "http://" + EYE_SERVER_IP + ":" + String(EYE_SERVER_PORT)+"/"+ URL;
  http.begin(server_url);
  http.addHeader("Content-Type", "application/json");

  int responseCode = http.POST(Body);

  if (responseCode > 0) {
    String response = http.getString();
    Serial.println("( HTTP "+String(responseCode)+" )");
    // Serial.print(response);
    // Serial.println(" >");
  } else {
    Serial.println("( HTTP "+String(responseCode)+" )");
    // Serial.print(responseCode);
    // Serial.println(" )");
  }

  http.end();
}

void wifi_init() { 
  uint8_t mac[6];
  WiFi.macAddress(mac);

  for (int i = 0; i < 6; i++) {
    if (mac[i] < 16) {
      MAC_ADDRESS += "0"; 
    }
    MAC_ADDRESS += String(mac[i], HEX);  
    if (i < 5) {
      MAC_ADDRESS += "-";  
    }
  }
}

void connect_to_wifi() {
  disconnect_wifi();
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
    wifi_init();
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
  disconnect_wifi();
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
    wifi_init();
  } else {
    WIFI_STATUS = WIFI_DISCONNECTED;
  }
}

void disconnect_wifi() {
  WIFI_STATUS = WIFI_DISCONNECTED;
  WiFi.disconnect();
}