#include "datatypes.h"
#include "serial-utils.h"
#include "flash-utils.h"
#include "network-utils.h"
#include "sensor-utils.h"
#define print_ln(x) Serial.println(x)

String TOP_LINE = "__ EYE_OS ___________________________________________________________________\n";
String BOT_LINE = "_____________________________________________________________________________\n";

void reboot_system() {
  print_ln("( SYSTEM IS REBOOTING )");
  delay(1000);
  esp_restart();
}

bool isHexString(const String &str) {
    // Sprawdzenie, czy ciąg składa się wyłącznie z heksadecymalnych znaków
    for (unsigned int i = 0; i < str.length(); i++) {
        char c = str.charAt(i);
        if (!((c >= '0' && c <= '9') || (c >= 'a' && c <= 'f') || (c >= 'A' && c <= 'F'))) {
            return false;
        }
    }
    return true;
}

void write_uuid(String uuid) {
  if (uuid.length() != UUID_LEN) {
    print_ln("( UUID LENGTH SHOULD BE 32 SYMBOLS )");
    return;
  }
  if (!isHexString(uuid)) {
    print_ln("( PROVIDED UUID IS NOT HEXADECIMAL )");
    return;
  }
  UUID = uuid;
  save_string_flash("UUID", uuid);
}
void write_encrypt_key(String key) {
  if (key.length() != UUID_LEN) {
    print_ln("( ENCRYPT KEY LENGTH SHOULD BE 32 SYMBOLS )");
    return;
  }
  if (!isHexString(key)) {
    print_ln("( PROVIDED ENCRYPT KEY IS NOT HEXADECIMAL )");
    return;
  }
  ENCRYPT_KEY = key;
  save_string_flash("ENCRYPT_KEY", key);
}
void write_wifi_ssid(String ssid) {
  if (ssid.length() <= 0) {
    print_ln("( SSID CAN'T BE EMPTY )");
    return;
  }
  disconnect_wifi();
  SSID = ssid;
  save_string_flash("SSID", ssid);
}
void write_wifi_password(String password) {
  disconnect_wifi();
  WIFI_PASSWORD = password;
  save_string_flash("WIFI_PASSWORD", password);
}

bool validate_ip_address(String ip) {
  if (char_counter(ip, '.') != 3) {
    print_ln("( PROVIDED IP ADDRES IS NOT VALID )");
    return false;
  }
  int tmp = 0;
  for (int i = 0; i < ip.length(); i++) {
    if (ip.charAt(i) == '.') {
      String octet = ip.substring(tmp, i);
      print_ln(octet);
      tmp = i + 1;
      if(octet.length() == 0 || octet.toInt() > 255 || octet.toInt() < 0) {
        print_ln("( PROVIDED IP ADDRES IS NOT VALID )");
        return false;
      }
    }
  }
  return true;
}
bool validate_port(int port) {
  if (port > 65535 || port <= 0) {
    print_ln("( PROVIDED PORT IS NOT VALID )");
    return false;
  }
  return true;
}
void write_app_ip(String ip) {
  if (!validate_ip_address(ip)) return;
  EYE_SERVER_IP = ip;
  save_string_flash("EYE_SERVER_IP", ip);
}
void write_app_port(int port) {

  EYE_SERVER_PORT = port;
  save_int_flash("EYE_SERVER_PORT", port);
}
void write_ntp_ip(String ip) {
  if (!validate_ip_address(ip)) return;
  NTP_SERVER_IP = ip;
  save_string_flash("NTP_SERVER_IP", ip);
}
void write_ntp_port(int port) {
  NTP_SERVER_PORT = port;
  save_int_flash("NTP_SERVER_PORT", port);
}

void print_help() {
  print_ln(
    TOP_LINE + "\n" +
    "? -> Get Some Help (This window)\n"
    "![0]{}# -> Print WiFi status\n"
    "![1]{}# -> Print NTP Server status\n"
    "![2]{}# -> Print EYE APP status\n"
    "![3]{}# -> Print Device status\n"
    "![4]{}# -> Print Sensor status\n"
    "\n"
    "![a]{SSID}#     -> Write WiFi SSID\n"
    "![b]{PASSWORD}# -> Write WiFi PASSWORD\n"
    "![c]{10.0.0.2}# -> Write EYE_APP IP\n"
    "![d]{8080}#     -> Write EYE_APP PORT\n"
    "![e]{8.8.4.4}#  -> Write NTP_SRV IP\n"
    "![f]{123}#      -> Write NTP_SRV PORT\n" 
    "![$$]{UUID}#    -> Write UUID to DEV\n" 
    "![$$$]{KEY}#    -> Write KEY to DEV\n" 
    "![r]{}#         -> Reboot system\n" +
    BOT_LINE + "\n"
  );
}

void print_wifi_status() {
  print_ln(
    TOP_LINE + 
    "WIFI_STATUS   -> " + String(WIFI_STATUS_NAMES[WIFI_STATUS]) + "\n" +
    "WIFI_SSID     -> " + SSID + "\n" +
    "WIFI_PASSWORD -> " + WIFI_PASSWORD + "\n" +
    "MAC_ADDRESS   -> " + MAC_ADDRESS + "\n" +
    "IP_ADDRESS    -> " + myIP + "\n" +
    BOT_LINE
  );
}
void print_ntp_status() {
  print_ln(
    TOP_LINE +
    "NTP_STATUS    -> " + String(NTP_STATUS_NAMES[NTP_STATUS]) + "\n" +
    "NTP_IP        -> " + NTP_SERVER_IP + "\n" +
    "NTP_PORT      -> " + String(NTP_SERVER_PORT) + "\n" +
    "NTP_TIME      -> " + String(NTP_TIME) + "\n" +
    BOT_LINE
  );
}
void print_app_status() {
  print_ln(
    TOP_LINE + 
    "EYE_STATUS      -> " + String(APP_STATUS_NAMES[APP_STATUS]) + "\n" +
    "EYE_SERVER_IP   -> " + EYE_SERVER_IP + "\n" +
    "EYE_SERVER_PORT -> " + String(EYE_SERVER_PORT) + "\n" +
    BOT_LINE
  );
}
void print_dev_status() {
  print_ln(
    TOP_LINE + 
    "UUID        -> " + UUID + "\n" +
    "ENCRYPT_KEY -> " + ENCRYPT_KEY + "\n" +
    // "            -> " + ENCRYPT_KEY.substring(16,16) + "\n" +
    // "            -> " + ENCRYPT_KEY.substring(32,16) + "\n" +
    // "            -> " + ENCRYPT_KEY.substring(48,16) + "\n" +
    BOT_LINE
  );
}
void print_sens_status() {
  print_ln(
    TOP_LINE + 
    "GY906    -> " + get_mlx90614() + "\n" +
    "ENS160   -> " + get_ens160() + "\n" +
    "SEN22396 -> " + get_senscdx4x() + "\n" +
    BOT_LINE
  );
}

void serial_read() {
  while (Serial.available()) {
    char c = Serial.read();
    
    if (SERIAL_BUFF_IDX >= 128) {
      SERIAL_BUFF_IDX = 0;
      memset(SERIAL_BUFF, 0, sizeof(SERIAL_BUFF));
      print_ln("( SERIAL_BUFF OVERFLOW, type command again )");
    } else {
      if (c == '\n') {
        parse_command();
      } else {
        SERIAL_BUFF[SERIAL_BUFF_IDX] = c;
        SERIAL_BUFF_IDX++;
      }
    }
  }
}

int char_counter(String str, char c) {
  int cnt = 0;
  int pos = str.indexOf(c);
  while (pos != -1) {
    cnt++;
    pos = str.indexOf(c, pos+1);
  }
  return cnt;
}

const char special_chars[] = "!?#[]{}";

void parse_command() {
  // USE SERIAL_BUFF
  print_ln("[/> " + String(SERIAL_BUFF)+" ]");
  if (strchr(SERIAL_BUFF, '?')) {
    print_help();
    memset(SERIAL_BUFF, 0, sizeof(SERIAL_BUFF));
    SERIAL_BUFF_IDX=0;
    return;
  }
  // Check special characters
  for (int i = 0; special_chars[i] != '\0'; i++) {
    if (char_counter(String(SERIAL_BUFF), special_chars[i]) > 1 ) {
      print_ln("( YOU CAN'T USE SPECIAL CHARACTERS !#?[]{} MORE THAN ONCE )");
      memset(SERIAL_BUFF, 0, sizeof(SERIAL_BUFF));
      SERIAL_BUFF_IDX=0;
      return;
    }
  }
  String COMMAND = "";
  String ARGUMENT = "";

  if (strchr(SERIAL_BUFF, '!') == NULL || strchr(SERIAL_BUFF, '#') == NULL) {
    print_ln("( Wrong command syntax, type ? for help )");
    memset(SERIAL_BUFF, 0, sizeof(SERIAL_BUFF));
    SERIAL_BUFF_IDX=0;
    return;
  }

  char *startBrackets = strchr(SERIAL_BUFF, '[');
  char *endBrackets = strchr(SERIAL_BUFF, ']');
  char *startCurly = strchr(SERIAL_BUFF, '{');
  char *endCurly = strchr(SERIAL_BUFF, '}');

  char bracketsContent[128] = {0};
  char curlyContent[128] = {0};

  if (startBrackets && endBrackets && startBrackets < endBrackets) {
    strncpy(bracketsContent, startBrackets + 1, endBrackets - startBrackets - 1);
    bracketsContent[endBrackets - startBrackets - 1] = '\0';
  }

  if (startCurly && endCurly && startCurly < endCurly) {
    strncpy(curlyContent, startCurly + 1, endCurly - startCurly - 1);
    curlyContent[endCurly - startCurly - 1] = '\0';
  }

  COMMAND = String(bracketsContent);
  ARGUMENT = String(curlyContent);

  if (COMMAND == "0") {
    print_wifi_status();
  } else if (COMMAND == "1") {
    print_ntp_status();
  } else if (COMMAND == "2") {
    print_app_status();
  } else if (COMMAND == "3") {
    print_dev_status();
  } else if (COMMAND == "4") {
    print_sens_status();
  } else if (COMMAND == "a") {
    write_wifi_ssid(ARGUMENT);
  } else if (COMMAND == "b") {
    write_wifi_password(ARGUMENT);
  } else if (COMMAND == "c") {
    write_app_ip(ARGUMENT);
  } else if (COMMAND == "d") {
    int num = ARGUMENT.toInt();
    if (num == 0) print_ln("( Provided Port is Wrong )");
    write_app_port(num); 
  } else if (COMMAND == "e") {
     write_ntp_ip(ARGUMENT); 
  } else if (COMMAND == "f") {
    int num = ARGUMENT.toInt();
    if (num == 0) print_ln("( Provided Port is Wrong )");
    write_ntp_port(num); 
  } else if (COMMAND == "$$") {
    write_uuid(ARGUMENT);
  } else if (COMMAND == "$$$") {
    write_encrypt_key(ARGUMENT);
  } else if (COMMAND == "r") {
    reboot_system();
  } else {
    print_ln("( Unknown command, type ? and Enter for help )");
  }
  memset(SERIAL_BUFF, 0, sizeof(SERIAL_BUFF));
  SERIAL_BUFF_IDX=0;
}



