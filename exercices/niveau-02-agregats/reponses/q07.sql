-- N1-Q07 : 10 drones avec le plus de distance parcourues cumulée en 2026
SELECT
    drone_id,
    SUM(distance_km) as distance_totale_km,
    Count(*) as nb_vols
FROM
    ops.flights
WHERE takeoff_at >= '2026-01-01 00:00:00 Europe/Paris'
    AND takeoff_at <  '2027-01-01 00:00:00 Europe/Paris'
GROUP BY
    drone_id
ORDER BY
    distance_totale_km DESC,
    drone_id
LIMIT
    10;
