--insertion de 5 restaurants : un fermé, un sans plat et 3 types de cuisine
 INSERT INTO restaurants (nom,pseudo_gerant,typecuisine,ouvert)
VALUES('Dar Tajine', 'amine', 'marocaine', FALSE),
('Pizza House', 'yassine', 'italienne', TRUE),
('Street Food', 'hamza', 'street_food', TRUE),
('Healthy Life', 'sara', 'healthy', TRUE),
('Sweet House', 'imane', 'dessert', TRUE);

--affichage de donnees enrrgistrer dans restaurants/calcul de total
SELECT * FROM restaurants;
SELECT COUNT(*) FROM restaurants;

--insertion de 20 plats : 5 catégories, prix variés et dates réparties sur plusieurs mois.
 \copy plats(nom, categorie, prix, temps_preparation, calories, nombre_commandes, date_ajout, restaurant_id) FROM '/tmp/plats.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');

 --affichage de donnees enrrgistrer dans restaurants/calcul de total
SELECT * FROM plats;
SELECT COUNT(*) FROM plats;
