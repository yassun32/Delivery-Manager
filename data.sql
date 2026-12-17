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
('Bilal Naciri', '0601234567', 'car', NULL);


INSERT INTO deliveries
(order_reference, description, amount, status, delivery_date, courier_id)
VALUES
('CMD-001', 'Livraison de pizza chaude au client', 150.00, 'delivered', '2026-08-01', 1),
('CMD-002', 'Livraison de vêtements', 250.00, 'pending', '2026-08-05', 2),
('CMD-003', 'Livraison de matériel informatique', 1200.00, 'delivered', '2026-08-12', 3),
('CMD-004', 'Livraison de livres', 90.00, 'pending', '2026-08-18', 4),
('CMD-005', 'Livraison de chaussures', 350.00, 'delivered', '2026-09-02', 5),
('CMD-006', 'Livraison de médicaments', 180.00, 'pending', '2026-09-06', 6),
('CMD-007', 'Livraison de meubles', 2500.00, 'delivered', '2026-09-10', 7),
('CMD-008', 'Livraison de fournitures scolaires', 50.00, 'pending', '2026-09-15', 8),
('CMD-009', 'Livraison de téléphones', 1800.00, 'delivered', '2026-09-20', 9),
('CMD-010', 'Livraison de produits électroniques', 950.00, 'pending', '2026-10-01', 1),

('CMD-011', 'Livraison de pièces automobiles', 420.00, 'delivered', '2026-10-04', 2),
('CMD-012', 'Livraison de produits ménagers', 130.00, 'pending', '2026-10-08', 3),
('CMD-013', 'Livraison de matériel sportif', 600.00, 'delivered', '2026-10-12', 4),
('CMD-014', 'Livraison de pâtisseries et pizza', 85.00, 'pending', '2026-10-16', 5),
('CMD-015', 'Livraison de sacs', 290.00, 'delivered', '2026-10-20', 6),
('CMD-016', 'Livraison de montres', 750.00, 'pending', '2026-10-24', 7),
('CMD-017', 'Livraison de produits de beauté', 220.00, 'delivered', '2026-11-02', 8),
('CMD-018', 'Livraison de matériel de bureau', 480.00, 'pending', '2026-11-05', 9),
('CMD-019', 'Livraison de jouets', 160.00, 'delivered', '2026-11-09', 1),
('CMD-020', 'Livraison de produits bio', 310.00, 'pending', '2026-11-13', 2),

('CMD-021', 'Livraison de vêtements pour enfants', 270.00, 'delivered', '2026-11-17', 3),
('CMD-022', 'Livraison de médicaments et produits pharmaceutiques', 540.00, 'pending', '2026-11-21', 4),
('CMD-023', 'Livraison de matériel de cuisine', 390.00, 'delivered', '2026-12-01', 5),
('CMD-024', 'Livraison de produits de jardinage', 115.00, 'pending', '2026-12-04', 6),
('CMD-025', 'Livraison de matériel photo', 1350.00, 'delivered', '2026-12-08', 7),
('CMD-026', 'Livraison de produits artisanaux', 200.00, 'pending', '2026-12-12', 8),
('CMD-027', 'Livraison de petits appareils', 680.00, 'delivered', '2026-12-16', 1),
('CMD-028', 'Livraison de produits d''épicerie et pizza', 145.00, 'pending', '2026-12-20', 2),
('CMD-029', 'Livraison de matériel de dessin', 95.00, 'delivered', '2026-12-24', 3),
('CMD-030', 'Livraison de décoration', 520.00, 'pending', '2026-12-28', 1);
