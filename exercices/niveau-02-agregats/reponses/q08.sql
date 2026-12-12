-- N2-Q08 : Statistiques de missions
SELECT
    mission_type,
    COUNT(mission_type) AS nb_missions,
    SUM(budget_eur) AS budget_total,
    ROUND(AVG(budget_eur), 0 ) AS budget_moyen,
    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE
                status = 'cancelled'
         ) / COUNT(status)
    , 1) AS pct_annulees
FROM
    ops.missions
GROUP BY
    mission_type
ORDER BY
    mission_type::text ASC;
