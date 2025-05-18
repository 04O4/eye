import requests
import time
import math

URL = "http://127.0.0.1:5000/api/post"
DEV_UUID = "b4fb22d81393662700da287f65c0b15"
DEV_MAC = "00:11:22:33:44:55"

def generate_sensor_data(t):
    # sinusoidalne wartości dla różnych sensorów
    ens160 = {
        "name": "ens160",
        "readings": {
            "aqi": round(math.sin(0.1 * t) * 5 + 5, 2),
            "tvoc": round(math.sin(0.15 * t) * 100 + 150, 2),
            "eco2": round(math.sin(0.05 * t) * 200 + 600, 2)
        }
    }
    sen22396 = {
        "name": "sen22396",
        "readings": {
            "co2": round(math.sin(0.08 * t) * 20 + 420, 2),
            "temperature": round(math.sin(0.12 * t) * 2 + 21, 2),
            "humidity": round(math.sin(0.09 * t) * 3 + 45, 2)
        }
    }
    return [ens160, sen22396]

def main():
    t = 0
    try:
        while True:
            sensors = generate_sensor_data(t)
            payload = {
                "dev_uuid": DEV_UUID,
                "dev_mac": DEV_MAC,
                "dev_addr": "127.0.0.1",
                "time_epoch": int(time.time() * 1000),  # unix timestamp
                "command": "post",
                "data": {
                    "sensors": sensors
                }
            }

            try:
                res = requests.post(URL, json=payload)
                print(f"[{t}] Sent JSON | Status: {res.status_code}")
            except Exception as e:
                print(f"Error: {e}")

            time.sleep(1)
            t += 1
    except KeyboardInterrupt:
        print("Zakończono program.")

if __name__ == "__main__":
    main()