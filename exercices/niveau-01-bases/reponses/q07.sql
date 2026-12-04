-- N1-Q07 : Modèles entre 1 et 10 kg (base incluse), ordonné par ratio descendant
SELECT
    name,
    weight_kg,
    max_payload_kg,
    round(max_payload_kg / weight_kg, 2) AS ratio_charge_poid
FROM fleet.drone_models
WHERE
    weight_kg >= 1
    AND weight_kg <= 10
ORDER BY ratio_charge_poid DESC;