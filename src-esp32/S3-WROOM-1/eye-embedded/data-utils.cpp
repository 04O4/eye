#include "data-utils.h"
#include <map>

void scan_for_devices() {

}

String get_mlx90614() {
  return String(
    "         {"
    "             \"name\": \"MLX90614\", \"id\": 0,"
    "             \"readings\": {\"tempK\": 230}"
    "         },"
  );
}

String make_json() {
    return String(
        "{"
        " \"dev_uuid\": \"000000000\"," 
        " \"dev_addr\": \"000000000\"," 
        " \"dev_mac\": \"00000000\"," 
        " \"time_epoch\": " + get_ntp_time() + "," 
        " \"command\": \"post\"," 
        " \"data\": {"
        "     \"sensors\": [" +
              get_mlx90614() +
        "     ]"
        " }"
        "}" 
    );
}