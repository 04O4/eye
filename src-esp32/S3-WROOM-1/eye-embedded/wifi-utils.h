#include <WiFi.h>

#ifndef WIFI_UTILS_H
#define WIFI_UTILS_H
#endif

void connect_to_wifi();
void disconnect_wifi();
void check_wifi_connection_status();
void reconnect_to_wifi();
void disconnect_wifi();
bool http_put();
bool http_post();
bool http_get();