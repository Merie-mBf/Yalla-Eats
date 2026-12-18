--insertion d'un plat dans une restaurant
INSERT INTO plats(nom, categorie, prix, temps_preparation, calories, nombre_commandes, date_ajout, restaurant_id)
VALUES('Tajine poulet olives', 'Tajine', 70.00, 50, 680, 25, '2026-06-16', 1);

--augmentation de nombre de commandes du plat de id 1
SELECT * FROM plats WHERE id = 1;
UPDATE plats SET nombre_commandes=nombre_commandes+45 WHERE id=1;
SELECT id, nom,categorie,prix, nombre_commandes FROM plats WHERE id = 1;

--suppression du plat de id=20
SELECT * FROM plats WHERE id = 20;
DELETE FROM plats WHERE  id = 20;
SELECT * FROM plats WHERE id = 20;