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


--Niveau 3
--Trier les plats du plus récent au plus ancien
SELECT * FROM plats ORDER BY date_ajout DESC;

--Afficher le Top 5 des plats les plus commandés.
SELECT * FROM plats ORDER BY nombre_commandes DESC LIMIT 5;

--Afficher les 3 plats les moins chers.
SELECT * FROM plats ORDER BY prix ASC LIMIT 3;

--Trier par catégorie, puis par nom.
SELECT * FROM plats ORDER BY categorie;
SELECT * FROM plats ORDER BY nom;

--Afficher les 10 derniers plats ajoutés.
SELECT * FROM plats ORDER BY date_ajout DESC limit 10;


--Niveau 4
--Compter le nombre total de plats
SELECT COUNT(*) AS nombre_plats FROM plats;

--Calculer le prix moyen avec 2 décimales
SELECT ROUND(AVG(prix),2) AS prix_moyen FROM plats;

--Afficher le prix minimum et maximum
SELECT MIN(prix) AS prix_min FROM plats;
SELECT MAX(prix) AS prix_max FROM plats;

--Calculer le nombre total de commandes
SELECT SUM(nombre_commandes) AS total_commandes FROM plats;

--Calculer le temps total de préparation en heures
SELECT ROUND(SUM(temps_preparation) / 60.0, 2) AS total_préparation_heure FROM plats;

--Compter les plats du restaurant n°1
SELECT COUNT(nom) AS plat_restaurant_1 FROM plats WHERE restaurant_id = 1;


--Niveau 5
--Compter les plats par catégorie.
SELECT categorie, COUNT(*) AS group_plats FROM plats GROUP BY categorie;

--Calculer les commandes par catégorie, de la plus à la moins commandée.
SELECT categorie, SUM(nombre_commandes) AS commandes_by_categories FROM plats
GROUP BY categorie ORDER BY commandes_by_categories DESC;

--Afficher les catégories contenant au moins 3 plats.
SELECT categorie, COUNT(*) AS nombre_plats 
FROM plats GROUP BY categorie HAVING COUNT(*) >= 3;

--Compter les plats par restaurant.
SELECT restaurant_id, COUNT(*) AS plats_restaurant FROM plats GROUP BY restaurant_id;

--Afficher les restaurants proposant au moins 5 plats.
SELECT restaurant_id,COUNT(*) AS restaurant_plats FROM plats GROUP BY restaurant_id HAVING COUNT(*) >= 5;