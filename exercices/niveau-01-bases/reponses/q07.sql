-- N1-Q07 : Modèles entre 1 et 10 kg inclu, ordonnés par ratio décroissant
SELECT
    name,
    weight_kg,
    max_payload_kg,
    round(max_payload_kg / weight_kg, 2) AS ratio_charge_poids
FROM
    fleet.drone_models
WHERE
    weight_kg >= 1
    AND weight_kg <= 10
    AND max_payload_kg / weight_kg > 0
ORDER BY
    ratio_charge_poids DESC, name ASC;