from flask import Flask, request
import time

app = Flask(__name__)

@app.route('/api/post', methods=['GET', 'POST', 'PUT', 'DELETE', 'PATCH'])
def handle_request():
    print()
    print(f"Request: {request.method} {request.url}")
    print(f"Headers:\n{dict(request.headers)}")

    body = request.data.decode('utf-8') if request.data else "No body received"
    print(f"Raw Body:\n{body}")

    return "", 200  

@app.route('/api/ping', methods=['GET', 'POST', 'PUT', 'DELETE', 'PATCH'])
def ping():
    print()
    print(f"Request: {request.method} {request.url}")
    print(f"Headers:\n{dict(request.headers)}")

    body = request.data.decode('utf-8') if request.data else "No body received"
    print(f"Raw Body:\n{body}")

    return "", 200 

@app.route('/api/time', methods=['GET'])
def get_time():
    epoch_ms = int(time.time() * 1000)  
    print( f"{{\"time_epoch_ms\":{str(epoch_ms)}}}")
    return f"{{\"time_epoch_ms\":{str(epoch_ms)}}}", 200

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000, debug=True)
