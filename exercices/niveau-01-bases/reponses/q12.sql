-- N1-Q12 Version des firmware d'un modèle, en partant de la version la plus ancienne
-- JE me suis permi de faire un JOIN puisque ça ma forcé de réapprendre à en faire 
SELECT firmware_id, firmware_versions.model_id, version, drone_models.name
FROM
    fleet.firmware_versions
    JOIN fleet.drone_models ON drone_models.model_id = firmware_versions.model_id
WHERE
    drone_models.name = 'Matrice 300 RTK'
ORDER BY version ASC