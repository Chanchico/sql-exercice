-- J'ai décidé par défault de selectionner les nom de champs quand l'enoncé n'indiqué explicitement les champs à selectionner, j'ai aussi décidé de selectionner les champs testés.
-- N1-Q01 : Tout les constructeur, nom, code du pays et leur année de création
SELECT name, country_code, founded_year FROM fleet.manufacturers;