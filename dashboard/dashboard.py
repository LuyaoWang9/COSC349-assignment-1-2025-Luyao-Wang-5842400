from flask import Flask, jsonify, render_template
import mysql.connector, os

app = Flask(__name__)

def get_db_connection():
    return mysql.connector.connect(
        host=os.getenv("DB_HOST", "db"),
        user=os.getenv("DB_USER", "expense_user"),
        password=os.getenv("DB_PASS", "password"),
        database=os.getenv("DB_NAME", "expenses")
    )

# JSON API
@app.route("/summary")
def summary():
    conn = get_db_connection()
    cursor = conn.cursor()
    cursor.execute("SELECT name, SUM(amount) FROM bills GROUP BY name;")
    result = cursor.fetchall()
    conn.close()
    return jsonify([{"name": r[0], "total": float(r[1])} for r in result])

# Fancy HTML dashboard
@app.route("/")
def dashboard():
    conn = get_db_connection()
    cursor = conn.cursor()
    cursor.execute("SELECT name, SUM(amount) FROM bills GROUP BY name;")
    result = cursor.fetchall()
    conn.close()
    return render_template("dashboard.html", summary=result)

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=6000)