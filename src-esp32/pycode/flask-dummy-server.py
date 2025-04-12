from flask import Flask, request

app = Flask(__name__)

@app.route('/', methods=['GET', 'POST', 'PUT', 'DELETE', 'PATCH'])
def handle_request():
    print(f"🛎 Request: {request.method} {request.url}")
    print(f"🔽 Headers:\n{dict(request.headers)}")
    print(f"📝 Content:\n{request.data.decode('utf-8')}")
    return "OK", 200

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000, debug=True)