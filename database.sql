CREATE DATABASE delivery_service;

USE delivery_service;

CREATE TABLE couriers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(150) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL,
    vehicle_type VARCHAR(20) NOT NULL,
    description TEXT,

    CONSTRAINT chk_vehicle_type
    CHECK (vehicle_type IN ('motorcycle', 'car'))
);


CREATE TABLE deliveries (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_reference VARCHAR(100) NOT NULL,
    description TEXT NOT NULL,
    amount DECIMAL(10,2) NOT NULL CHECK (amount > 0),
    status ENUM('pending', 'delivered') NOT NULL,
    delivery_date DATE NOT NULL,
    courier_id INT NOT NULL,

    FOREIGN KEY (courier_id) REFERENCES couriers(id)
);
