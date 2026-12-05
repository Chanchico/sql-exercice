-- N1-Q04 : Pays avec au moins une base dans l'ordre alphabétique
SELECT DISTINCT country_code
FROM fleet.bases
ORDER BY country_code ASC;