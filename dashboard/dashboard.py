from flask import Flask, jsonify
import mysql.connector, os

app = Flask(__name__)

def get_db_connection():
    return mysql.connector.connect(
        host=os.getenv("DB_HOST", "db"),
        user=os.getenv("DB_USER", "expense_user"),
        password=os.getenv("DB_PASS", "password"),
        database=os.getenv("DB_NAME", "expenses")
    )

@app.route("/summary")
def summary():
    conn = get_db_connection()
    cursor = conn.cursor()
    cursor.execute("SELECT name, SUM(amount) FROM bills GROUP BY name;")
    result = cursor.fetchall()
    conn.close()
    return jsonify([{"name": r[0], "total": float(r[1])} for r in result])

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=6000)