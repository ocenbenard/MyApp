CREATE DATABASE agricofarm;
USE agricofarm;

-- Users (members + admins)
CREATE TABLE users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(80) UNIQUE NOT NULL,
  password_hash VARCHAR(255) NOT NULL,
  full_name VARCHAR(200) NOT NULL,
  email VARCHAR(200),
  phone VARCHAR(30),
  national_id VARCHAR(50),
  home_address TEXT,
  role ENUM('member','admin') DEFAULT 'member',
  passport_photo VARCHAR(512), -- path or URL to the uploaded photo
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Subscriptions (each payment by a member)
CREATE TABLE subscriptions (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  amount DECIMAL(12,2) NOT NULL,
  paid_on DATETIME DEFAULT CURRENT_TIMESTAMP,
  payment_method VARCHAR(100), -- e.g., mobile money, cash
  reference VARCHAR(200),
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Loans
CREATE TABLE loans (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  amount DECIMAL(12,2) NOT NULL,
  duration_months INT NOT NULL,
  interest_rate DECIMAL(5,2) NOT NULL DEFAULT 10.0, -- percent
  principal_to_pay DECIMAL(12,2) NOT NULL,
  purpose TEXT,
  collateral TEXT,
  national_id_number VARCHAR(100),
  home_address TEXT,
  status ENUM('applied','approved','rejected','paid','defaulted') DEFAULT 'applied',
  applied_on DATETIME DEFAULT CURRENT_TIMESTAMP,
  approved_on DATETIME NULL,
  paid_on DATETIME NULL,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Repayments
CREATE TABLE repayments (
  id INT AUTO_INCREMENT PRIMARY KEY,
  loan_id INT NOT NULL,
  user_id INT NOT NULL,
  amount DECIMAL(12,2) NOT NULL,
  paid_on DATETIME DEFAULT CURRENT_TIMESTAMP,
  payment_method VARCHAR(100),
  reference VARCHAR(200),
  FOREIGN KEY (loan_id) REFERENCES loans(id) ON DELETE CASCADE,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Activity logs
CREATE TABLE activity_logs (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT,
  action VARCHAR(255) NOT NULL,
  ip_address VARCHAR(50),
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL
);

-- Simple settings table (optional)
CREATE TABLE app_settings (
  `key` VARCHAR(100) PRIMARY KEY,
  `value` TEXT
);

-- Seed an admin user (replace password with a hashed password later)
INSERT INTO users (username, password_hash, full_name, email, role) VALUES
('admin', '$2b$12$EXAMPLEHASHEDPASSWORD000000000000000000', 'AGRICOFARM Admin', 'admin@agricofarm.local', 'admin');