-- Creation de database
CREATE DATABASE yallaeats;

--utilisation de database
\c yallaeats;

--liste les bases
\l;

--creation de colomun typecuisine par enum
CREATE TYPE type_cuisine AS ENUM ('marocaine','italienne','street_food','healthy', 'dessert');

--creation de tableau restaurants
create table restaurants(
id SERIAL PRIMARY KEY,
nom VARCHAR(50) NOT NULL,
pseudo_gerant VARCHAR(50) NOT NULL,
typecuisine type_cuisine,
ouvert BOOLEAN DEFAULT TRUE,
date_inscription DATE DEFAULT CURRENT_DATE);

--affichage de tableau restaurants
\d restaurants;

--creation de colomun categorie par enum
CREATE TYPE categorie AS ENUM ('Tajine','Couscous','Pastilla','Pizza', 'Burger', 'Salade', 'Dessert', 'Boisson', 'Soupe');

--creation de tableau plats
CREATE TABLE plats(
    id SERIAL PRIMARY KEY,
    nom VARCHAR(50) NOT NULL,
    categorie categorie NOT NULL,
    prix NUMERIC(10,2) NOT NULL CHECK(prix > 0),
    temps_preparation INTEGER NOT NULL CHECK(temps_preparation > 0),
    calories INTEGER,
    nombre_commandes INTEGER DEFAULT 0 CHECK(nombre_commandes >= 0),
    date_ajout DATE DEFAULT CURRENT_DATE,
    restaurant_id INTEGER NOT NULL,
    FOREIGN KEY (restaurant_id) REFERENCES restaurants(id)
    ON DELETE CASCADE
);

--affichage de tableau plats
\d plats;