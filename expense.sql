-- =====================================
-- CREATE DATABASE
-- =====================================

DROP DATABASE IF EXISTS expense_tracker;

CREATE DATABASE expense_tracker;

USE expense_tracker;


-- =====================================
-- USERS TABLE
-- =====================================

CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,

    username VARCHAR(100) NOT NULL,

    email VARCHAR(150) UNIQUE NOT NULL,

    password_hash VARCHAR(255) NOT NULL,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


-- =====================================
-- EXPENSES TABLE
-- =====================================

CREATE TABLE expenses (
    id INT PRIMARY KEY AUTO_INCREMENT,

    user_id INT,

    title VARCHAR(255) NOT NULL,

    amount DECIMAL(10,2) NOT NULL,

    category VARCHAR(100) NOT NULL,

    description TEXT,

    expense_date DATE,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (user_id)
    REFERENCES users(id)
    ON DELETE CASCADE
);


-- =====================================
-- BUDGET TABLE
-- =====================================

CREATE TABLE budgets (
    id INT PRIMARY KEY AUTO_INCREMENT,

    user_id INT NOT NULL,

    category VARCHAR(100) NOT NULL,

    monthly_limit DECIMAL(10,2) NOT NULL,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (user_id)
    REFERENCES users(id)
    ON DELETE CASCADE
);


-- =====================================
-- SAVINGS GOALS TABLE
-- =====================================

CREATE TABLE savings_goals (
    id INT PRIMARY KEY AUTO_INCREMENT,

    user_id INT NOT NULL,

    goal_name VARCHAR(255) NOT NULL,

    target_amount DECIMAL(10,2) NOT NULL,

    current_amount DECIMAL(10,2) DEFAULT 0,

    target_date DATE,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (user_id)
    REFERENCES users(id)
    ON DELETE CASCADE
);


-- =====================================
-- CATEGORIES TABLE
-- =====================================

CREATE TABLE categories (
    id INT PRIMARY KEY AUTO_INCREMENT,

    category_name VARCHAR(100) UNIQUE NOT NULL
);


-- =====================================
-- DEFAULT CATEGORIES
-- =====================================

INSERT INTO categories(category_name)
VALUES
('Food'),
('Travel'),
('Shopping'),
('Entertainment'),
('Health'),
('Education'),
('Bills'),
('Investment'),
('Other');


-- =====================================
-- INDEXES
-- =====================================

CREATE INDEX idx_expense_user
ON expenses(user_id);

CREATE INDEX idx_expense_category
ON expenses(category);

CREATE INDEX idx_expense_date
ON expenses(expense_date);


-- =====================================
-- SAMPLE USER
-- =====================================

INSERT INTO users(
    username,
    email,
    password_hash
)
VALUES(
    'admin',
    'admin@gmail.com',
    'admin123'
);


-- =====================================
-- SAMPLE EXPENSES
-- =====================================

INSERT INTO expenses(
    user_id,
    title,
    amount,
    category,
    description,
    expense_date
)
VALUES
(1,'Lunch',200,'Food','Office Lunch','2026-06-18'),
(1,'Uber',350,'Travel','Airport Ride','2026-06-18'),
(1,'Netflix',499,'Entertainment','Monthly Subscription','2026-06-17'),
(1,'Groceries',1500,'Shopping','Weekly Shopping','2026-06-16');


-- =====================================
-- VERIFY
-- =====================================

SHOW TABLES;

SELECT * FROM users;

SELECT * FROM expenses;

SELECT * FROM budgets;

SELECT * FROM categories;