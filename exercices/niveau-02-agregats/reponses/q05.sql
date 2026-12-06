-- N2-Q05 : nombre de vols par mois de l'année 2025
SELECT
    EXTRACT(
        MONTH
        FROM
            takeoff_at
    ) as mois,
    COUNT(takeoff_at) as nb_vols
FROM
    ops.flights
WHERE
    EXTRACT(
        YEAR
        FROM
            takeoff_at
    ) = 2025
GROUP BY
    EXTRACT(
        MONTH
        FROM
            takeoff_at
    )
ORDER BY
    mois;
    