-- J'ai décidé par défault de selectionner les nom de champs quand l'enoncé n'indiqué explicitement les champs à selectionner, j'ai aussi décidé de selectionner les champs testés.
-- N1-Q01 : Tout les constructeur, nom, code du pays et leur année de création
SELECT name, country_code, founded_year FROM manufacturers;

-- N1-Q02 : Nom des modèle de catégorie voilure fixe du plus endurant au moins endurant

SELECT name, category FROM drone_models WHERE category = 'fixed_wing' ORDER BY max_flight_time_min DESC; 

-- N1-Q03 : Les 5 modèles les plus chers
SELECT name, price_eur FROM drone_models WHERE price_eur IS NOT NULL ORDER BY price_eur DESC LIMIT 5;

-- N1-Q04 : Pays avec au moins une base dans l'ordre alphabétique 
SELECT DISTINCT(country_code) FROM bases WHERE country_code IS NOT NULL ORDER BY country_code ASC;

-- N1-Q05 : Bases encore ouvertes et ouverte avant le 1er janvier 2019 de la plus ancienne à la plus récente   
SELECT name, opened_on FROM bases WHERE opened_on < '2019-01-01' ORDER BY opened_on ASC;

-- N1-Q06 : Pilotes avec nom de famille commençant par B ou D, possédant un licence A2 ou A3. DAns l'ordre alphatique
SELECT last_name, first_name, license_level FROM pilots WHERE (last_name LIKE 'B%' OR last_name LIKE 'D%') AND (license_level = 'A3' OR license_level = 'A2')  ORDER BY last_name, first_name;

-- N1-Q07 : Modèles entre 1 et 10 kg (base incluse), ordonné par ratio descendant
SELECT name, weight_kg, max_payload_kg, round(max_payload_kg/weight_kg, 2) AS ratio_charge_poid  FROM drone_models WHERE weight_kg >= 1 AND weight_kg <= 10 ORDER BY ratio_charge_poid DESC;