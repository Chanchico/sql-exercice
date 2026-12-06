-- N2-Q02 : Compte le nombre de drone par status, trier dans l'ordre décroissant
SELECT
    status,
    COUNT(*) AS nb_drones
FROM
    fleet.drones
GROUP BY
    status
ORDER BY
    nb_drones DESC
