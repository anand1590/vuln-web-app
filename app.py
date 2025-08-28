from flask import Flask, request
import sqlite3
import os

app = Flask(__name__)

# ❌ Hardcoded secret
SECRET_KEY = "supersecret123"

@app.route("/login", methods=["GET"])
def login():
    username = request.args.get("username")
    password = request.args.get("password")

    # ❌ SQL Injection vulnerability
    conn = sqlite3.connect("users.db")
    cursor = conn.cursor()
    query = f"SELECT * FROM users WHERE username='{username}' AND password='{password}'"
    cursor.execute(query)  # unsafe!
    result = cursor.fetchall()
    conn.close()

    if result:
        return f"Welcome {username}!"
    else:
        return "Invalid credentials"

if __name__ == "__main__":
    # ❌ Debug mode enabled (not for production)
    app.run(host="0.0.0.0", port=5000, debug=True)
