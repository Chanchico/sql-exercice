-- N1-Q08 : Vols du 13 avril 2026 dans l'ordre chronologique, ainsi que les durée de vols
SELECT
    flight_id,
    drone_id,
    takeoff_at,
    landing_at,
    landing_at - takeoff_at AS duree
FROM ops.flights
WHERE
    takeoff_at >= '2026-04-13'
    AND takeoff_at < '2026-04-14'
ORDER BY takeoff_at ASC;