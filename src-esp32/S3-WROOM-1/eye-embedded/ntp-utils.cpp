#include "ntp-utils.h"
#include "datatypes.h"
#include <NTPClient.h>
#include <WiFiUdp.h>

WiFiUDP UDP;
NTPClient NTP_CLIENT;

void ntp_init() {
  Serial.println("( CONNECTING TO NTP SERVER )");
  if (NTP_SERVER_IP.length() <= 0) {
    NTP_CLIENT(UDP, NTP_SERVER_IP, 3600, 60000);
    delay(500);
    if (NTP_CLIENT.isTimeSet()) {
      NTP_STATUS = NTP_CONNECTED;
      Serial.println("( NTP CONNECTED )");
    } else {
      NTP_STATUS = NTP_DISCONNECTED;
      Serial.println("( NTP UNABLE TO CONNECT )");
    }
  } else {
    Serial.println("( NTP IP IS EMPTY )");
  }
}
unsigned long ntp_epoch_ms() {
  return NTP_CLIENT.getEpochTime() * 1000;
}
void ntp_update() {
  NTP_CLIENT.update();
}