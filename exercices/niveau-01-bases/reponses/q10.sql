-- N1-Q10 : Drones acquis en 2025, acquis dans l'ordre antichronologique.
SELECT
    serial_number,
    acquired_on,
    CASE "status"
        WHEN 'active' THEN 'En service'
        WHEN 'maintenance' THEN 'En maintenance'
        WHEN 'retired' THEN 'Retiré'
        WHEN 'lost' THEN 'PERDU'
    END AS status
FROM drones
WHERE
    EXTRACT(
        YEAR
        FROM acquired_on
    ) = 2025
ORDER BY acquired_on DESC;