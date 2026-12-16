--Niveau 1
--Affichage de tous les plats.
SELECT * FROM plats;

--Affichage de nom et le prix des plats
SELECT nom,prix FROM plats;

--Affichage des restaurants et leur type de cuisine
SELECT nom,typecuisine  FROM restaurants;

--Affichage des catégories sans doublons
SELECT DISTINCT categorie FROM plats;

--NIVEAU 2
--Affichage des desserts
SELECT * FROM plats WHERE categorie = 'Dessert';

--Affichage des plats du restaurant n°2.
SELECT * FROM plats WHERE restaurant_id = 2;

--Affichage des plats nécessitant plus de 45 minutes
SELECT * FROM plats WHERE temps_preparation > 45;

--Affichage des plats entre 30 et 80 DH
SELECT * FROM plats WHERE prix BETWEEN 30 AND 80;

--Recherche des plats contenant « poulet » dans leur nom
SELECT * FROM plats WHERE nom ILIKE '%poulet%';

--Affichage des Tajines, Couscous et Pastillas en une requête
SELECT * FROM plats WHERE categorie IN ('Tajine','Couscous','Pastilla');

--Affichage des restaurants fermés de type healthy
SELECT * FROM restaurants WHERE ouvert=false AND typecuisine = 'healthy';