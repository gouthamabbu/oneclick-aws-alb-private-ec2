from flask import Flask, Response
import sys
import os

app = Flask(__name__)

@app.route("/")
def root():
    print("Received request on /", file=sys.stdout, flush=True)
    return Response("Simple REST API is running\n", mimetype="text/plain")

@app.route("/health")
def health():
    print("Health check hit", file=sys.stdout, flush=True)
    return Response("ok\n", mimetype="text/plain")

if __name__ == "__main__":
    port = int(os.getenv("APP_PORT", "8080"))
    print(f"Starting app on port {port}", file=sys.stdout, flush=True)
    app.run(host="0.0.0.0", port=port)