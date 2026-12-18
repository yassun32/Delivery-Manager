/*
1. Afficher la livraison concernée :
*/

SELECT * FROM deliveries
WHERE order_reference = 'CMD-002';

/*2. Modifier la livraison :
*/

UPDATE deliveries
SET status = 'delivered'
WHERE order_reference = 'CMD-002';

/*
3. Vérifier la modification :
*/

SELECT * FROM deliveries
WHERE order_reference = 'CMD-002';

--le supprition d'une attribute :
--1er en va checke cette case par
select * from deliveries 
where id = '30' 
--donc ici je peut supprime cette case 
delete from deliveries 
where id = '30'


-- ==========================================
-- User Story 1 : Afficher toutes les livraisons
-- ==========================================

SELECT *
FROM deliveries;


-- ==========================================
-- User Story 2 : Afficher les livraisons en attente
-- ==========================================

SELECT *
FROM deliveries
WHERE status = 'pending';


-- ==========================================
-- User Story 3 : Afficher les livraisons effectuées
-- ==========================================

SELECT *
FROM deliveries
WHERE status = 'delivered';


-- ==========================================
-- User Story 4 : Afficher les livraisons dont le montant dépasse 500 DH
-- ==========================================

SELECT *
FROM deliveries
WHERE amount > 500;


-- ==========================================
-- User Story 5 : Afficher les livraisons effectuées entre deux dates
-- ==========================================

SELECT *
FROM deliveries
WHERE status = 'delivered'
AND delivery_date BETWEEN '2026-08-01' AND '2026-12-31';


-- ==========================================
-- User Story 6 : Afficher les livraisons d'un livreur précis
-- ==========================================

SELECT *
FROM deliveries
WHERE courier_id = 1;


-- ==========================================
-- User Story 7 : Afficher les livraisons dont la description contient un mot précis
-- ==========================================

SELECT *
FROM deliveries
WHERE description LIKE '%pizza%';


-- ==========================================
-- User Story 8 : Trier les livraisons par date et par montant
-- ==========================================

-- Tri par date croissante
SELECT *
FROM deliveries
ORDER BY delivery_date ASC;

-- Tri par date décroissante
SELECT *
FROM deliveries
ORDER BY delivery_date DESC;

-- Tri par montant croissant
SELECT *
FROM deliveries
ORDER BY amount ASC;

-- Tri par montant décroissant
SELECT *
FROM deliveries
ORDER BY amount DESC;


-- ==========================================
-- User Story 9 : Afficher les 5 livraisons aux montants les plus élevés
-- ==========================================

SELECT *
FROM deliveries
ORDER BY amount DESC
LIMIT 5;


-- ==========================================
-- User Story 10 : Afficher les 10 dernières livraisons enregistrées
-- ==========================================

SELECT *
FROM deliveries
ORDER BY id DESC
LIMIT 10;



-- User Story 1 : Montant total des livraisons
SELECT SUM(amount) AS montant_total
FROM deliveries;


-- User Story 2 : Montant total des livraisons effectuees
SELECT SUM(amount) AS montant_total_effectue
FROM deliveries
WHERE status = 'delivered';


-- User Story 3 : Montant total des livraisons en attente
SELECT SUM(amount) AS montant_total_en_attente
FROM deliveries
WHERE status = 'pending';


-- User Story 4 : Nombre total de livraisons
SELECT COUNT(*) AS nombre_total_livraisons
FROM deliveries;


-- User Story 5 : Montant moyen des livraisons
SELECT ROUND(AVG(amount), 2) AS montant_moyen
FROM deliveries;


-- User Story 6 : Livraison au montant le plus eleve
SELECT *
FROM deliveries
ORDER BY amount DESC
LIMIT 1;


-- User Story 7 : Livraison au montant le moins eleve
SELECT *
FROM deliveries
ORDER BY amount ASC
LIMIT 1;


-- User Story 8 : Montant total des livraisons effectuees en decembre 2026
SELECT SUM(amount) AS montant_total_mensuel
FROM deliveries
WHERE status = 'delivered'
AND MONTH(delivery_date) = 12
AND YEAR(delivery_date) = 2026;


-- User Story 9 : Nombre de livraisons effectuees en decembre 2026
SELECT COUNT(*) AS nombre_livraisons_mensuel
FROM deliveries
WHERE status = 'delivered'
AND MONTH(delivery_date) = 12
AND YEAR(delivery_date) = 2026;
