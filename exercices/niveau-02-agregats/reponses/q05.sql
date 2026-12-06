-- N2-Q05 : nombre de vols par mois de l'année 2025
SELECT
    date_trunc('month', takeoff_at, 'Europe/Paris')::date AS mois,
    COUNT(takeoff_at) as nb_vols
FROM
    ops.flights
WHERE
    EXTRACT(
        YEAR
        FROM
            takeoff_at AT TIME ZONE 'Europe/Paris'
    ) = 2025
GROUP BY
    mois
ORDER BY
    mois;
