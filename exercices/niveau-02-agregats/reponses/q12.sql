-- N2-Q12 : Drones et pilotes aillant réaliser un vol pendant le premier semestre 2026.
SELECT
    DATE_TRUNC('month', takeoff_at, 'Europe/Paris')::date AS mois,
    COUNT(*)                  AS nb_vols,
    COUNT(DISTINCT drone_id)  AS nb_drones,
    COUNT(DISTINCT pilot_id)  AS nb_pilotes
FROM
    ops.flights
WHERE
    takeoff_at >= '2026-01-01 00:00:00 Europe/Paris'
    AND takeoff_at <  '2026-07-01 00:00:00 Europe/Paris'
GROUP BY
    mois
ORDER BY
    mois;
