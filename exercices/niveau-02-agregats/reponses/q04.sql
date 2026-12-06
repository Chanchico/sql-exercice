-- N2-Q04 : moyenne de prix et nombre de modèles sans prix
SELECT
    ROUND(AVG(price_eur), 2) AS prix_moyen,
    COUNT(*) - COUNT(price_eur) AS nb_sans_prix
FROM
    fleet.drone_models;