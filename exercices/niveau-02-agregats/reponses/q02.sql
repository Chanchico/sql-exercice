-- N2-Q02 : Compte le nombre de drone par status, trier dans l'ordre croissant et dans l'ordre alphabétique en cas d'égalité
SELECT DISTINCT
    status,
    COUNT(*) AS nb_drones
FROM
    fleet.drones
GROUP BY
    "status"
ORDER BY
    nb_drones DESC,
    status ASC;