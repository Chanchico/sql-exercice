-- N2-Q06 : Organisations avec 15 pilotes et plus.
SELECT
    organization_id,
    COUNT(organization_id) AS nb_pilotes
FROM
    fleet.pilots
GROUP BY
    organization_id
HAVING
    COUNT(organization_id) >= 15
ORDER BY
    nb_pilotes DESC,
    organization_id ASC;