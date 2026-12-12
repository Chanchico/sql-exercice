-- N2-Q01 : Nombre total de vols « nb_vols » et nombre de vols ayant atterri « nb_atterris »
SELECT
    COUNT(*)ASnb_vols,
    COUNT(*) FILTER (
        WHERE
            landing_at IS NOT NULL
    )ASnb_atterris
FROM
    ops.flights;
