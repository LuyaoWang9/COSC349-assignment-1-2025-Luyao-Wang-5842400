CREATE TABLE IF NOT EXISTS bills (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(50) NOT NULL,
  amount DECIMAL(10,2) NOT NULL,
  description VARCHAR(255) NOT NULL
);

INSERT INTO bills (name, amount, description) VALUES
('Mike', 20.00, 'Shoppings'),
('Tom', 75.25, 'Games'),
('Amy', 90.00, 'Internet');