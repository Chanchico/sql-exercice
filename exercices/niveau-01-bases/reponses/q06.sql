-- N1-Q06 : Pilotes avec nom de famille commençant par B ou D, possédant un licence A2 ou A3. Dans l'ordre alphabétique
SELECT
    first_name,
    last_name,
    license_level
FROM
    fleet.pilots
WHERE
    (
        last_name LIKE 'B%'
        OR last_name LIKE 'D%'
    )
    AND (
        license_level = 'A3'
        OR license_level = 'A2'
    )
ORDER BY
    last_name,
    first_name;
    