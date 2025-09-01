CREATE TABLE IF NOT EXISTS bills (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(50) NOT NULL,
  amount DECIMAL(10,2) NOT NULL,
  description VARCHAR(255) NOT NULL
);

INSERT INTO bills (name, amount, description) VALUES
('Amy', 50.00, 'Groceries'),
('Mike', 75.25, 'Internet'),
('Tom', 30.00, 'Power bill');