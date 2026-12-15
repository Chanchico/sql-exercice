-- N2-Q11 : Nombre de missions par jours de semaine dont la duréé moyenne des vols complétés
SELECT
    EXTRACT(
        isodow
        FROM
            takeoff_at
    ) AS jour,
    COUNT(takeoff_at) AS nb_vols,
    ROUND(
        (
            AVG(
                EXTRACT(
                    epoch
                    FROM
                        (landing_at - takeoff_at)
                ) / 60
            ) FILTER (
                WHERE
                    status = 'completed'
            )
        )::numeric,
        1
    ) AS duree_moyen_min
FROM
    ops.flights
GROUP BY
    jour
ORDER BY
    jour
    