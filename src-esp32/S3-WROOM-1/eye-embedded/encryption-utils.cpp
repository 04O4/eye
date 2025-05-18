#include "encryption-utils.h"

bool KEY_IS_VALID = false;
bool KEY_VALIDATION_CHECKED = false;

void reset_key_validation() {
  // gdy zmieni się klucz poprzez serial i w init
  KEY_VALIDATION_CHECKED = false;
  KEY_IS_VALID = false;
  validate_key();
}

bool is_hex(const String &str) {
    for (unsigned int i = 0; i < str.length(); i++) {
        char c = str.charAt(i);
        if (!((c >= '0' && c <= '9') || (c >= 'a' && c <= 'f') || (c >= 'A' && c <= 'F'))) {
            return false;
        }
    }
    return true;
}

void validate_key() {
  KEY_VALIDATION_CHECKED = true;
  KEY_IS_VALID = (ENCRYPT_KEY != "" && ENCRYPT_KEY.length() == 32 && is_hex(ENCRYPT_KEY));
}

bool is_key_valid() {
  return KEY_IS_VALID;
}

String encrypt_value(bool Value) {
  if (!is_key_valid()) return String();

  return String();
}
String encrypt_value(float Value) {
  return String();
}
String encrypt_value(int Value) {
  return String();
}
String encrypt_value(String Value) {
  return String();
}
String encrypt_key(String Value) {
  return String();
}

String decrypt_value(String Value) {
  return String();
}

String decrypt_key(String Value) {
  return String();
}