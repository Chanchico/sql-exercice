-- N2-Q05 : nombre de vols par mois de l'année 2025
SELECT
    date_trunc('month', takeoff_at AT TIME ZONE 'Europe/Paris')::date AS mois,
    COUNT(*) AS nb_vols
FROM
    ops.flights
WHERE
    takeoff_at >= '2025-01-01 00:00:00 Europe/Paris'
    AND takeoff_at <  '2026-01-01 00:00:00 Europe/Paris'
GROUP BY
    mois
ORDER BY
    mois;