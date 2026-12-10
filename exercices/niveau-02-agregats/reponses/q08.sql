-- N2-Q08: Statistiques de mission
SELECT
    mission_type,
    COUNT(mission_type) as nb_missions,
    SUM(budget_eur) as budget_total,
    ROUND(AVG(budget_eur), 0) as budget_moyen,
    ROUND(100.0 * COUNT(*) FILTER( WHERE status='cancelled') / COUNT(status)) AS pct_annulees
FROM
    ops.missions
GROUP BY mission_type 
ORDER BY mission_type ASC