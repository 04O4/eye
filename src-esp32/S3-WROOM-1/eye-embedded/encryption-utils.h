#include "datatypes.h"

#ifndef ENCRYPTION_UTILS_H
#define ENCRYPTION_UTILS_H
#endif

bool is_key_valid();
void reset_key_validation();
void validate_key();

String encrypt_key(String Value);
String encrypt_value(bool Value);
String encrypt_value(float Value);
String encrypt_value(int Value);
String encrypt_value(String Value);

String decrypt_value(String Value);
String decrypt_key(String Value);

bool is_hex(const String &str);

extern bool KEY_IS_VALID;
extern bool KEY_VALIDATION_CHECKED;