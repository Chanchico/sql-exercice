-- N1-Q11 Drones avec un surnom différent de Faucon 3 ou null. Trier par leur drone_id
SELECT
    serial_number,
    drone_id,
    nickname
FROM drones
WHERE
    trim(nickname) != 'Faucon 3'
    OR nickname IS NULL
ORDER BY drone_id ASC;


-- SELECT
--     COUNT(*) AS nb_total,
--     COUNT(*) FILTER (WHERE  trim(nickname) != 'Faucon 3') AS NotNULL,
--     COUNT(*) FILTER (WHERE nickname IS NULL) AS Nondonne,
--     COUNT(*) FILTER (WHERE trim(nickname) = 'Faucon 3') AS falcon3count
-- FROM
--     drones
