CREATE DATABASE elivery_service;

USE elivery_service;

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


INSERT INTO couriers (name, phone, vehicle_type, description)
VALUES
('Ahmed Benali', '0612345678', 'motorcycle', 'Livreur rapide en ville'),
('Youssef Amrani', '0623456789', 'car', 'Livreur pour les longues distances'),
('Hamza Idrissi', '0634567890', 'motorcycle', 'Livreur de repas'),
('Omar Alaoui', '0645678901', 'car', 'Livreur de colis'),
('Mehdi Berrada', '0656789012', 'motorcycle', 'Livreur disponible le matin'),
('Anas Tazi', '0667890123', 'car', 'Livreur de marchandises'),
('Khalid Mansouri', '0678901234', 'motorcycle', 'Livreur expérimenté'),
('Amine Chraibi', '0689012345', 'car', 'Livreur pour grandes commandes'),
('Said Fassi', '0690123456', 'motorcycle', 'Livreur à temps plein'),
('Bilal Naciri', '0601234567', 'car', 'Livreur disponible le weekend');

INSERT INTO deliveries
(order_reference, description, amount, status, delivery_date, courier_id)
VALUES
('CMD-001', 'Livraison de produits alimentaires', 150.00, 'delivered', '2026-12-01', 1),
('CMD-002', 'Livraison de vêtements', 250.00, 'pending', '2026-12-02', 2),
('CMD-003', 'Livraison de matériel informatique', 1200.00, 'delivered', '2026-12-03', 3),
('CMD-004', 'Livraison de livres', 90.00, 'pending', '2026-12-04', 4),
('CMD-005', 'Livraison de chaussures', 350.00, 'delivered', '2026-12-05', 5),
('CMD-006', 'Livraison de produits cosmétiques', 180.00, 'pending', '2026-12-06', 6),
('CMD-007', 'Livraison de meubles', 2500.00, 'delivered', '2026-12-07', 7),
('CMD-008', 'Livraison de fournitures scolaires', 75.00, 'pending', '2026-12-08', 8),
('CMD-009', 'Livraison de téléphones', 1800.00, 'delivered', '2026-12-09', 9),
('CMD-010', 'Livraison de produits électroniques', 950.00, 'pending', '2026-12-10', 10),
('CMD-011', 'Livraison de pièces automobiles', 420.00, 'delivered', '2026-12-11', 1),
('CMD-012', 'Livraison de produits ménagers', 130.00, 'pending', '2026-12-12', 2),
('CMD-013', 'Livraison de matériel sportif', 600.00, 'delivered', '2026-12-13', 3),
('CMD-014', 'Livraison de pâtisseries', 85.00, 'pending', '2026-12-14', 4),
('CMD-015', 'Livraison de sacs', 290.00, 'delivered', '2026-12-15', 5),
('CMD-016', 'Livraison de montres', 750.00, 'pending', '2026-12-16', 6),
('CMD-017', 'Livraison de produits de beauté', 220.00, 'delivered', '2026-12-17', 7),
('CMD-018', 'Livraison de matériel de bureau', 480.00, 'pending', '2026-12-18', 8),
('CMD-019', 'Livraison de jouets', 160.00, 'delivered', '2026-12-19', 9),
('CMD-020', 'Livraison de produits bio', 310.00, 'pending', '2026-12-20', 10),
('CMD-021', 'Livraison de vêtements pour enfants', 270.00, 'delivered', '2026-12-21', 1),
('CMD-022', 'Livraison de produits pharmaceutiques', 540.00, 'pending', '2026-12-22', 2),
('CMD-023', 'Livraison de matériel de cuisine', 390.00, 'delivered', '2026-12-23', 3),
('CMD-024', 'Livraison de produits de jardinage', 115.00, 'pending', '2026-12-24', 4),
('CMD-025', 'Livraison de matériel photo', 1350.00, 'delivered', '2026-12-25', 5),
('CMD-026', 'Livraison de produits artisanaux', 200.00, 'pending', '2026-12-26', 6),
('CMD-027', 'Livraison de petits appareils', 680.00, 'delivered', '2026-12-27', 7),
("CMD-028', 'Livraison de produits d'épicerie", 145.00, 'pending', '2026-12-28', 8),
('CMD-029', 'Livraison de matériel de dessin', 95.00, 'delivered', '2026-12-29', 9),
('CMD-030', 'Livraison de décoration', 520.00, 'pending', '2026-12-30', 10);