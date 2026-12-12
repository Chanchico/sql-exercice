-- N2-Q10 : statistique sur les niveaux alertes.  
SELECT
    level,
    COUNT(*) AS nb_alertes,
    COUNT(*) FILTER (
        WHERE
            acknowledged_at IS NULL
    ) AS nb_non_acquittees,
    ROUND(
        AVG(
            EXTRACT(
                EPOCH
                FROM
                    (acknowledged_at - raised_at)
            ) / 60
        )
    ) AS delai_moyen_min
FROM
    iot.alerts
GROUP BY
    level
ORDER BY
    CASE level
        WHEN 'low' THEN 1
        WHEN 'medium' THEN 2
        WHEN 'high' THEN 3
        WHEN 'critical' THEN 4
    END;