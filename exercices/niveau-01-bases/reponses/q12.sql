-- N1-Q12 Version des firmware d'un modèle, en partant de la version la plus ancienne
-- Je me suis permi de faire un JOIN puisque ça m'a forcé de réapprendre à en faire 
SELECT
    version,
    released_at
FROM
    fleet.firmware_versions
    JOIN fleet.drone_models ON drone_models.model_id = firmware_versions.model_id
WHERE
    drone_models.name = 'Matrice 300 RTK'
ORDER BY
    (string_to_array(version, '.')) [1]::int DESC,
    (string_to_array(version, '.')) [2]::int DESC,
    (string_to_array(version, '.')) [3]::int DESC;
    