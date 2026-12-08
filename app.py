from flask import Flask

app = Flask(__name__)

@app.route("/")
def home():
    return """
    <h1>Student Feedback Management System</h1>
    <h2>Welcome to AWS CI/CD Project!</h2>
    <p>Application deployed successfully.</p>
    <p>Version: 1.0</p>
    """

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)