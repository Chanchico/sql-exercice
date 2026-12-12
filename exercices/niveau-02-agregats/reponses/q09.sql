-- N2-Q09 : montant total de chaques catégories et couplé avec la sévérité des incidents
SELECT
    category,
    severity,
    COUNT(*) AS nb_incidents,
    SUM(damage_eur) AS degats_total
FROM
    ops.incidents
GROUP BY
    category,
    severity
HAVING
    SUM(damage_eur) > 10000
ORDER BY
    degats_total DESC,
    category,
    severity;