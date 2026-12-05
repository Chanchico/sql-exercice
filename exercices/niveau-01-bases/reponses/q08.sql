-- N1-Q08 : Vols du 13 avril 2026 dans l'ordre chronologique, ainsi que les durée de vols
SELECT
    flight_id,
    drone_id,
    takeoff_at AT TIME ZONE 'Europe/Paris'  AS takeoff_at,
    landing_at AT TIME ZONE 'Europe/Paris' AS landing_at,
    landing_at - takeoff_at AS duree
FROM
    ops.flights
WHERE
    takeoff_at >= '2026-04-13 00:00:00 Europe/Paris'
    AND takeoff_at < '2026-04-14 00:00:00 Europe/Paris'
ORDER BY
    takeoff_at ASC,
    drone_id ASC;

