-- N1-Q10 : Drones acquis en 2025, triés dans l'ordre antichronologique d'acquisition.
SELECT
    serial_number,
    acquired_on,
    status,
    CASE "status"
        WHEN 'active' THEN 'En service'
        WHEN 'maintenance' THEN 'En maintenance'
        WHEN 'retired' THEN 'Retiré'
        WHEN 'lost' THEN 'Perdu'
    END AS etat
FROM drones
WHERE
    EXTRACT(
        YEAR
        FROM acquired_on
    ) = 2025
ORDER BY acquired_on DESC, serial_number ASC;