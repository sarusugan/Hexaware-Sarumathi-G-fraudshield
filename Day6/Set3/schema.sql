CREATE DATABASE TelecomDB;
USE TelecomDB;

CREATE TABLE plans (
    plan_id INT PRIMARY KEY,
    plan_name VARCHAR(50),
    data_limit_gb DECIMAL(8,2),
    monthly_fee DECIMAL(10,2)
);

CREATE TABLE subscribers (
    subscriber_id INT PRIMARY KEY,
    subscriber_name VARCHAR(80),
    phone_number VARCHAR(20),
    circle_name VARCHAR(40),
    plan_id INT,
    FOREIGN KEY (plan_id) REFERENCES plans(plan_id)
);

CREATE TABLE call_records (
    call_id INT PRIMARY KEY,
    subscriber_id INT,
    call_date DATETIME,
    duration_minutes DECIMAL(8,2),
    data_used_gb DECIMAL(8,3),
    FOREIGN KEY (subscriber_id) REFERENCES subscribers(subscriber_id)
);

CREATE TABLE invoices (
    invoice_id INT PRIMARY KEY,
    subscriber_id INT,
    invoice_date DATE,
    due_date DATE,
    invoice_amount DECIMAL(10,2),
    payment_status VARCHAR(20),
    FOREIGN KEY (subscriber_id) REFERENCES subscribers(subscriber_id)
);