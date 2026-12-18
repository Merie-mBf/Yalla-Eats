--Afficher les plats avec le nom et le type de cuisine de leur restaurant.
SELECT  pl.nom AS nom_plat, rt.nom AS restaurant, rt.typecuisine
FROM plats as pl
INNER JOIN restaurants as rt
ON pl.restaurant_id =rt.id;


--Calculer le prix moyen des plats par restaurant avec son nom.
SELECT rt.nom AS restaurant,
ROUND(AVG(pl.prix),2) AS prix_moyen 
FROM restaurants AS rt
LEFT JOIN plats AS pl
ON rt.id  = pl.restaurant_id
GROUP BY rt.id, rt.nom;


--Afficher les restaurants sans aucun plat.
SELECT rt.nom AS restaurant
FROM restaurants AS rt
LEFT JOIN plats AS pl
ON rt.id  = pl.restaurant_id
WHERE pl.id IS NULL;


--Compter les plats par type de cuisine.
SELECT rt.typecuisine AS type_cuisine,
COUNT(pl.id) AS nbr_plats
FROM restaurants AS rt
LEFT JOIN plats AS pl
ON rt.id  = pl.restaurant_id
GROUP BY rt.typecuisine;