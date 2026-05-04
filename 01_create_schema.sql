CREATE DATABASE capital_market;
USE capital_market;

CREATE TABLE investments (
    investment_id INT AUTO_INCREMENT PRIMARY KEY,
    investor_name VARCHAR(100),
    investor_type VARCHAR(50),
    age INT,
    city VARCHAR(50),
    investment_type VARCHAR(50),
    instrument_name VARCHAR(100),
    investment_amount DECIMAL(10,2),
    investment_date DATE,
    risk_level VARCHAR(20),
    returns_percentage DECIMAL(5,2)
);