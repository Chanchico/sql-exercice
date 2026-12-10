-- N2-Q09 : Type d'incidents et de sévérité et leur montant total
SELECT
    category,
    severity,
    COUNT(*) as nb_incidents,
    SUM(damage_eur) as degats_total
FROM
    ops.incidents
GROUP BY
    category,
    severity
HAVING
    SUM(damage_eur) > 10000
ORDER BY
    degats_total DESC,
    category ASC,
    severity ASC;