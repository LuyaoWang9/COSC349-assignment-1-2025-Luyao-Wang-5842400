from flask import Flask, request, render_template, redirect, url_for
import mysql.connector

app = Flask(__name__)

def get_db_connection():
    return mysql.connector.connect(
        host="192.168.56.12",  # DB VM
        user="root",
        password="",  # root has no password by default in MySQL on Ubuntu
        database="expenses"
    )

@app.route("/")
def index():
    conn = get_db_connection()
    cursor = conn.cursor()
    cursor.execute("SELECT name, amount, description FROM bills;")
    bills = cursor.fetchall()
    conn.close()
    return render_template("index.html", bills=bills)

@app.route("/add", methods=["POST"])
def add_bill():
    name = request.form["name"]
    amount = request.form["amount"]
    description = request.form["description"]
    conn = get_db_connection()
    cursor = conn.cursor()
    cursor.execute("INSERT INTO bills (name, amount, description) VALUES (%s,%s,%s)", (name, amount, description))
    conn.commit()
    conn.close()
    return redirect(url_for("index"))

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
