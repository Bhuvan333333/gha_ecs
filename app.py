import logging

from flask import Flask, jsonify, request

from calculator import add
from calculator import divide
from calculator import multiply
from calculator import subtract

app = Flask(__name__)
logging.basicConfig(level =logging.DEBUG, format="%(asctime)s-%(levelname)s-%(message)s")

@app.route("/health")
def health():
    return jsonify({"status" : "healthy"}),200

@app.route("/")
def home():

    return jsonify(
        {
            "application": "Calculator API",
            "version": "1.0"
        }
    )

def get_values():

    a = float(request.args.get("a"))
    b = float(request.args.get("b"))

    return a, b

@app.route("/add")
def addition():

    a, b = get_values()

    return jsonify(
        {
            "result": add(a, b)
        }
    )

@app.route("/subtract")
def subtraction():
    a, b = get_values()

    return jsonify(
        {
            "result": subtract(a, b)
        }
    )

@app.route("/multiply")
def multiplication():
    a, b = get_values()
    return jsonify(
        {
            "result": multiply(a, b)
        }
    )

@app.route("/divide")
def division():
    try:
        a, b = get_values()
        return jsonify(
            {
                "result": divide(a, b)
            }
        )
    except ValueError as error:
        return jsonify(
            {
                "error": str(error)
            }
        ), 400

@app.errorhandler(Exception)
def handle_exception(error):

    logging.exception(error)

    return jsonify(
        {
            "error": "Internal server error"
        }
    ), 500

@app.before_request
def log_request():

    logging.info(
        "Request received: %s %s",
        request.method,
        request.path
    )

if __name__ == "__main__":

    app.run(
        host="0.0.0.0",
        port=5000
    )

    