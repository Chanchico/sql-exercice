-- N1-Q09 : Mission de priorité 1, sans budget et client, ordonné par code
SELECT
    code,
    mission_type,
    status,
    budget_eur,
    client_name,
    priority
FROM missions
WHERE
    budget_eur IS NULL
    AND client_name IS NULL
    AND priority = 1
ORDER BY code ASC;