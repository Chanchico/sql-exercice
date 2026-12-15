-- N2-Q11 : Nombre de missions par jours de semaine dont la duréé moyenne des vols complétés
SELECT
    CASE EXTRACT(
            isodow
            FROM
                takeoff_at AT TIME ZONE 'Europe/Paris'
        )::int
        WHEN 1 THEN 'lundi'
        WHEN 2 THEN 'mardi'
        WHEN 3 THEN 'mercredi'
        WHEN 4 THEN 'jeudi'
        WHEN 5 THEN 'vendredi'
        WHEN 6 THEN 'samedi'
        WHEN 7 THEN 'dimanche'
    END AS jour,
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
    EXTRACT(
        isodow
        FROM
            takeoff_at AT TIME ZONE 'Europe/Paris'
    )
ORDER BY
    EXTRACT(
        isodow
        FROM
            takeoff_at AT TIME ZONE 'Europe/Paris'
    );
