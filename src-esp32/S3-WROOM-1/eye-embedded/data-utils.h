#include "datatypes.h"

#ifndef DATA_UTILS_H
#define DATA_UTILS_H
#endif

class Sensor
{
  public:
    E_DEVICE_TYPE DEVICE_TYPE;
    String DEVICE_NAME;
    E_COM_INTERFACE COM_INTERFACE;
    int DEVICE_NUM;
    int DEVICE_ID;
    void init();
    bool scan();
    String read();
    void update();
  private:
    String CURRENT_STATE;

}