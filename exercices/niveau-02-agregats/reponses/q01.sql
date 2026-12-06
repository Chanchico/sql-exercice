-- N2-Q01 : Nombre total de vols « nb_vols » et nombre de vols ayant atterri « nb_atterris »
SELECT
    COUNT(*) as nb_vols,
    COUNT(*) FILTER (
        WHERE
            landing_at IS NOT NULL
    ) as nb_atterris
FROM
    ops.flights;
