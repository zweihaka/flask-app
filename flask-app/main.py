import os
from flask import Flask, jsonify, request

app = Flask(__name__)

APP_VERSION = os.environ.get("APP_VERSION", "unknown")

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

@app.route('/version', methods = ['GET'])
def version():
  return jsonify({"version": APP_VERSION})

@app.route('/testing', methods = ['GET'])
def testing():
  return jsonify({"test": "Test"})
