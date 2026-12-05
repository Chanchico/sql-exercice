-- N1-Q05 : Bases encore ouvertes et ouvertes avant le 1er janvier 2019 de la plus ancienne à la plus récente
SELECT
    name,
    city,
    opened_on
FROM
    fleet.bases
WHERE
    opened_on < '2019-01-01'
    AND closed_on IS NULL
ORDER BY
    opened_on ASC,
    name ASC;