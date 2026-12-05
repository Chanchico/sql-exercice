-- N1-Q01 : Tout les constructeur, nom, code du pays et leur année de création, classé dans l'ordre chronologique
SELECT name, country_code, founded_year
FROM fleet.manufacturers
ORDER BY founded_year ASC, name ASC ;