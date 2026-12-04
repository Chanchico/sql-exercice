-- N1-Q03 : Les 5 modèles les plus chers
SELECT name, price_eur
FROM fleet.drone_models
WHERE
    price_eur IS NOT NULL
ORDER BY price_eur DESC
LIMIT 5;
