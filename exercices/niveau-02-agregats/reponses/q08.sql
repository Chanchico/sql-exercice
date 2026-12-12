-- N2-Q08: Statistiques de mission
SELECT
    mission_type,
    COUNT(mission_type)ASnb_missions,
    SUM(budget_eur)ASbudget_total,
    ROUND(AVG(budget_eur), 0)ASbudget_moyen,
    ROUND(100.0 * COUNT(*) FILTER( WHERE status='cancelled') / COUNT(status)) AS pct_annulees
FROM
    ops.missions
GROUP BY mission_type 
ORDER BY mission_type ASC