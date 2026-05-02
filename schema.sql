CREATE DATABASE pizzastore;
USE pizzastore;

-- Table for types of pizza
CREATE TABLE pizza_types (
    pizza_type VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100),
    category VARCHAR(50),
    ingredients TEXT
);

-- Table for the pizzas
CREATE TABLE pizzas (
    pizza_id VARCHAR(50) PRIMARY KEY,
    pizza_type VARCHAR(50),
    size CHAR(1),
    price DECIMAL(5,2),
    FOREIGN KEY (pizza_type) REFERENCES pizza_types(pizza_type)
);

-- Table for orders
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    date DATE,
    time TIME
);

-- Table for order details
CREATE TABLE order_details (
    order_details_id INT PRIMARY KEY,
    order_id INT,
    pizza_id VARCHAR(50),
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (pizza_id) REFERENCES pizzas(pizza_id)
);

