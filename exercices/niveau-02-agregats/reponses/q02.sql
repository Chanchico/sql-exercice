-- N2-Q02 : nombre de drones par statut, trier dans l'ordre décroissant, puis dans l'ordre alphabétique en cas d'égalité
SELECT
    status,
    COUNT(*) AS nb_drones
FROM
    fleet.drones
GROUP BY
    status
ORDER BY
    nb_drones DESC,
    status::text ASC;
