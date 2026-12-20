CREATE DATABASE LogisticsDB;
USE LogisticsDB;

CREATE TABLE hubs (
    hub_id INT PRIMARY KEY,
    hub_name VARCHAR(100),
    city VARCHAR(50)
);

CREATE TABLE carriers (
    carrier_id INT PRIMARY KEY,
    carrier_name VARCHAR(100)
);

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50)
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100),
    supervisor_id INT NULL,
    hub_id INT,
    FOREIGN KEY (supervisor_id) REFERENCES employees(employee_id),
    FOREIGN KEY (hub_id) REFERENCES hubs(hub_id)
);

CREATE TABLE shipments (
    shipment_id INT PRIMARY KEY,
    customer_id INT,
    carrier_id INT,
    origin_hub_id INT,
    destination_hub_id INT,
    employee_id INT,
    shipping_cost DECIMAL(10,2),
    shipment_date DATE,
    expected_delivery DATE,
    actual_delivery DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (carrier_id) REFERENCES carriers(carrier_id),
    FOREIGN KEY (origin_hub_id) REFERENCES hubs(hub_id),
    FOREIGN KEY (destination_hub_id) REFERENCES hubs(hub_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

CREATE TABLE delivery_events (
    event_id INT PRIMARY KEY,
    shipment_id INT,
    event_status VARCHAR(50),
    event_date DATETIME,
    remarks VARCHAR(200),
    FOREIGN KEY (shipment_id) REFERENCES shipments(shipment_id)
);