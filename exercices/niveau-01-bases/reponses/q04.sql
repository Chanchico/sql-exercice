-- N1-Q04 : Pays avec au moins une base dans l'ordre alphabétique
SELECT DISTINCT (country_code)
FROM fleet.bases
WHERE
    country_code IS NOT NULL
ORDER BY country_code ASC;