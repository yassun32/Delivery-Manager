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