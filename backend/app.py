from flask import Flask, jsonify, request
from flask_cors import CORS

app = Flask(__name__)
CORS(app)

items = []  # in-memory store (resets on restart)


@app.get("/api/health")
def health():
    return jsonify(status="ok")


@app.get("/api/hello")
def hello():
    return jsonify(message="Hello from Flask on EC2!")


@app.get("/api/items")
def list_items():
    return jsonify(items)


@app.post("/api/items")
def add_item():
    data = request.get_json(silent=True) or {}
    name = (data.get("name") or "").strip()
    if not name:
        return jsonify(error="name is required"), 400
    items.append({"id": len(items) + 1, "name": name})
    return jsonify(items[-1]), 201


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
