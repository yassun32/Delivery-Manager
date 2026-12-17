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
