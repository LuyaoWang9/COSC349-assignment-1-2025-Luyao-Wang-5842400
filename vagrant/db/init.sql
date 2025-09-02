CREATE DATABASE IF NOT EXISTS expenses;
USE expenses;

CREATE TABLE IF NOT EXISTS bills (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(50),
  amount DECIMAL(10,2),
  description VARCHAR(255)
);

INSERT INTO bills (name, amount, description) VALUES
('Alice', 50.00, 'Groceries'),
('Bob', 75.25, 'Internet'),
('Charlie', 30.00, 'Power bill');
