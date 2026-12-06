-- N2-Q03 : Nombre de modèles, autonomie moyenne, autonomie maximale et autonomie minimale, classés par catégorie.
SELECT
    category,
    COUNT(*) AS nb_modeles,
    round(SUM(max_flight_time_min) / COUNT(max_flight_time_min), 1) AS autonomie_moy,
    MIN(max_flight_time_min) AS autonomie_min,
    MAX(max_flight_time_min) AS autonomie_max
FROM
    fleet.drone_models
GROUP BY
    category
ORDER BY
    category::text ASC;
