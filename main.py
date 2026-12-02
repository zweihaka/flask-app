from flask import Flask, jsonify, request

app = Flask(__name__)

@app.route('/', methods = ['GET'])
def index_page():
  data = 'Hello from index'
  return data

@app.route('/health', methods = ['GET'])
def healthcheck():
  msg = {
    "status": "healthy"
  }
  return jsonify(msg)
