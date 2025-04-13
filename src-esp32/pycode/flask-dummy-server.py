from flask import Flask, request

app = Flask(__name__)

@app.route('/api/post', methods=['GET', 'POST', 'PUT', 'DELETE', 'PATCH'])
def handle_request():
    print()
    print(f"Request: {request.method} {request.url}")
    print(f"Headers:\n{dict(request.headers)}")

    body = request.data.decode('utf-8') if request.data else "No body received"
    print(f"Raw Body:\n{body}")

    return "", 200  # Pusta odpowiedź

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000, debug=True)
