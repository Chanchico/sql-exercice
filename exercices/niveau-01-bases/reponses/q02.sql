-- N1-Q02 : Nom des modèle de catégorie voilure fixe ou vtol du plus endurant au moins endurant
SELECT
    name,
    category,
    max_flight_time_min
FROM
    fleet.drone_models
WHERE
    category = 'fixed_wing'
    OR category = 'vtol'
ORDER BY
    max_flight_time_min DESC,
    name ASC;
