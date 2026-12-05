-- N1-Q11: Drones avec un surnom différent de Faucon 3 ou null. Trier par leur drone_id
SELECT
    drone_id,
    serial_number,
    nickname
FROM
    fleet.drones
WHERE
    nickname != 'Faucon 3'
    OR nickname IS NULL
ORDER BY
    drone_id ASC;
