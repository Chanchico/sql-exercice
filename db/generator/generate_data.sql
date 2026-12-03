-- =====================================================================
--  SkyOps : GÉNÉRATEUR du jeu de données
--
--  Ce script n'est PAS exécuté au démarrage de Docker : il a servi à produire
--  db/init/02_data.sql.gz (données figées, identiques sur tous les PC).
--  Pour régénérer : ./scripts/regenerer_donnees.sh
--
--  Période couverte par l'activité : 2025-01-01 -> 2026-06-30.
--
--  ANOMALIES VOLONTAIRES (pour les exercices de qualité de données) :
--   - pilotes en double (même personne, email différent par la casse, nom en
--     majuscules, prénom avec espace final) ;
--   - pilotes ayant volé après leur date de départ (left_on) ;
--   - vols après la date de retrait du drone ; vols depuis une base fermée ;
--   - vols hors du créneau prévu de la mission ; missions annulées avec vols ;
--   - durées de vol supérieures à l'autonomie du modèle ;
--   - altitudes > 120 m ; charges supérieures à la charge utile maximale ;
--   - firmware « courant » incohérent (ancienne version, ou version d'un autre modèle) ;
--   - météo JSON incomplète ou absente ; téléphones dans des formats hétérogènes ;
--   - télémétrie : trous (points manquants, blocs manquants), batterie qui remonte ;
--   - capteurs IoT : panne prolongée, pertes de mesures ;
--   - alertes acquittées après leur résolution.
-- =====================================================================
SET search_path = fleet, ops, iot, public;
SET timezone = 'Europe/Paris';
SELECT setseed(0.42);

-- Petites fonctions utilitaires temporaires (disparaissent à la fin de la session)
CREATE FUNCTION pg_temp.pick(anyarray) RETURNS anyelement
    LANGUAGE sql VOLATILE AS $$ SELECT $1[1 + floor(random() * array_length($1, 1))::int] $$;
CREATE FUNCTION pg_temp.rnd(lo numeric, hi numeric) RETURNS numeric
    LANGUAGE sql VOLATILE AS $$ SELECT lo + (hi - lo) * random()::numeric $$;
CREATE FUNCTION pg_temp.rnd_ts(lo timestamptz, hi timestamptz) RETURNS timestamptz
    LANGUAGE sql VOLATILE AS $$ SELECT lo + (hi - lo) * random() $$;

-- ---------------------------------------------------------------------
--  Constructeurs (marques réelles). « Elistair » n'a aucun modèle dans la flotte.
-- ---------------------------------------------------------------------
INSERT INTO fleet.manufacturers (name, country_code, founded_year, website) VALUES
 ('DJI',               'CN', 2006, 'https://www.dji.com'),
 ('Parrot',            'FR', 1994, 'https://www.parrot.com'),
 ('Skydio',            'US', 2014, 'https://www.skydio.com'),
 ('Autel Robotics',    'CN', 2014, 'https://www.autelrobotics.com'),
 ('Quantum-Systems',   'DE', 2015, 'https://quantum-systems.com'),
 ('Wingtra',           'CH', 2016, 'https://wingtra.com'),
 ('Delair',            'FR', 2011, 'https://delair.aero'),
 ('Wingcopter',        'DE', 2017, 'https://wingcopter.com'),
 ('Yuneec',            'CN', 1999, NULL),
 ('Flyability',        'CH', 2014, 'https://www.flyability.com'),
 ('Skyfront',          'US', 2014, 'https://skyfront.com'),
 ('Elistair',          'FR', 2014, 'https://elistair.com');

-- ---------------------------------------------------------------------
--  Modèles réels. Les caractéristiques sont proches des fiches techniques
--  publiques mais APPROXIMATIVES (valeurs arrondies, prix indicatifs en EUR) :
--  elles servent à l'entraînement SQL, pas de référence technique.
-- ---------------------------------------------------------------------
INSERT INTO fleet.drone_models (manufacturer_id, name, category, release_date, weight_kg, max_payload_kg, max_flight_time_min, max_speed_kmh, price_eur, specs) VALUES
 ( 1, 'Mini 4 Pro',           'multirotor', '2023-09-25',  0.25,  0.00,  34,  57,    799.00, '{"rotors":4,"camera":{"resolution":"4K","sensor":"1/1.3\""},"sensors":["gps","imu","vision"]}'),
 ( 1, 'Mavic 3 Enterprise',   'multirotor', '2022-09-27',  0.92,  0.20,  45,  75,   3800.00, '{"rotors":4,"camera":{"resolution":"20MP","zoom":56},"rtk_module":true,"sensors":["gps","imu","vision","rtk"]}'),
 ( 1, 'Mavic 3 Thermal',      'multirotor', '2022-09-27',  0.92,  0.20,  45,  75,   5900.00, '{"rotors":4,"camera":{"resolution":"48MP","zoom":56,"thermal":true},"sensors":["gps","imu","vision","thermal"]}'),
 ( 1, 'Matrice 300 RTK',      'multirotor', '2020-05-07',  6.30,  2.70,  55,  82,  11000.00, '{"rotors":4,"ip_rating":"IP45","camera":{"thermal":true},"sensors":["gps","imu","rtk","thermal","lidar"]}'),
 ( 1, 'Matrice 350 RTK',      'multirotor', '2023-05-16',  6.47,  2.70,  55,  83,  12500.00, '{"rotors":4,"ip_rating":"IP55","camera":{"thermal":true},"sensors":["gps","imu","rtk","thermal"]}'),
 ( 1, 'Agras T40',            'multirotor', '2022-11-22', 38.00, 50.00,  18,  36,  21000.00, '{"rotors":8,"tank_l":40,"spray_width_m":11,"sensors":["gps","imu","rtk","radar"]}'),
 ( 1, 'FlyCart 30',           'multirotor', '2023-08-09', 65.00, 30.00,  18,  72,  17000.00, '{"rotors":8,"winch":true,"ip_rating":"IP55","sensors":["gps","imu","radar"]}'),
 ( 2, 'ANAFI USA',            'multirotor', '2020-06-30',  0.50,  0.00,  32,  53,   7000.00, '{"rotors":4,"camera":{"resolution":"21MP","zoom":32,"thermal":true},"ip_rating":"IP53","sensors":["gps","imu","thermal"]}'),
 ( 2, 'ANAFI Ai',             'multirotor', '2021-06-30',  0.90,  0.00,  32,  61,   4000.00, '{"rotors":4,"camera":{"resolution":"48MP","zoom":6},"connectivity":"4G","sensors":["gps","imu","vision"]}'),
 ( 2, 'ANAFI UKR',            'multirotor', '2024-01-09',  0.90,  0.00,  38,  55,  15000.00, '{"rotors":4,"camera":{"thermal":true},"gnss_denied_nav":true,"sensors":["gps","imu","vision","thermal"]}'),
 ( 3, 'X2D',                  'multirotor', '2021-07-14',  1.30,  0.00,  35,  58,  15000.00, '{"rotors":4,"camera":{"thermal":true},"autonomy":"obstacle_avoidance_360","sensors":["gps","imu","vision","thermal"]}'),
 ( 3, 'X10',                  'multirotor', '2023-09-19',  2.10,  0.00,  40,  72,  20000.00, '{"rotors":4,"camera":{"resolution":"64MP","thermal":true},"ip_rating":"IP55","sensors":["gps","imu","vision","thermal"]}'),
 ( 4, 'EVO II Pro 6K',        'multirotor', '2021-01-01',  1.19,  0.00,  40,  72,   1800.00, '{"rotors":4,"camera":{"resolution":"6K"},"sensors":["gps","imu","vision"]}'),
 ( 4, 'EVO Max 4T',           'multirotor', '2023-01-03',  1.60,  0.00,  42,  82,   9000.00, '{"rotors":4,"camera":{"zoom":10,"thermal":true,"laser_rangefinder":true},"ip_rating":"IP43","sensors":["gps","imu","vision","thermal"]}'),
 ( 5, 'Trinity Pro',          'vtol',       '2023-03-01',  5.75,  0.90,  90,  80,  25000.00, '{"wingspan_m":2.39,"camera":{"resolution":"42MP"},"sensors":["gps","imu","rtk","lidar"]}'),
 ( 5, 'Vector',               'vtol',       '2020-03-01',  7.40,  1.20, 180,  90, 120000.00,'{"wingspan_m":2.8,"encrypted_link":true,"camera":{"thermal":true},"sensors":["gps","imu","thermal"]}'),
 ( 6, 'WingtraOne Gen II',    'vtol',       '2021-03-02',  4.50,  0.80,  59,  58,  25000.00, '{"wingspan_m":1.25,"tailsitter":true,"camera":{"resolution":"42MP"},"sensors":["gps","imu","rtk","multispectral"]}'),
 ( 7, 'UX11',                 'fixed_wing', '2017-06-01',  1.50,  0.00,  59,  54,  15000.00, '{"wingspan_m":1.1,"camera":{"resolution":"21MP"},"sensors":["gps","imu","rtk"]}'),
 ( 7, 'DT26 Open Payload',    'fixed_wing', '2018-01-15', 15.00,  3.00, 120, 108,  80000.00, '{"wingspan_m":3.3,"sensors":["gps","imu","lidar"]}'),
 ( 8, 'Wingcopter 198',       'vtol',       '2021-04-28', 20.00,  5.00,  75, 144,       NULL, '{"rotors":8,"delivery_boxes":3,"sensors":["gps","imu","radar"]}'),
 ( 9, 'H520E',                'multirotor', '2021-03-01',  1.99,  0.50,  42,  61,   5500.00, '{"rotors":6,"camera":{"thermal":true},"sensors":["gps","imu","thermal"]}'),
 (10, 'Elios 3',              'multirotor', '2022-03-08',  2.35,  0.00,  12,  22,  95000.00, '{"rotors":4,"collision_cage":true,"indoor":true,"sensors":["imu","lidar","vision"]}'),
 (11, 'Perimeter 8',          'hybrid',     '2020-01-15', 14.50,  5.00, 300,  72,       NULL, '{"rotors":8,"engine":"hybrid_gas_electric","sensors":["gps","imu","thermal"]}');

-- ---------------------------------------------------------------------
--  Organisations (hiérarchie sur 3 niveaux ; « Benelux Mapping » n'a
--  ni base ni pilote)
-- ---------------------------------------------------------------------
INSERT INTO fleet.organizations (parent_id, name, org_type, country_code, created_on) VALUES
 (NULL, 'AeroLogistique Groupe',      'company',  'FR', '2014-02-01'),  -- 1
 (1,    'AeroLogistique Livraison',   'company',  'FR', '2018-05-15'),  -- 2
 (2,    'AeroLogistique Nord',        'company',  'FR', '2020-01-10'),  -- 3
 (2,    'AeroLogistique Sud',         'company',  'FR', '2020-03-01'),  -- 4
 (1,    'AeroLogistique Inspection',  'company',  'FR', '2019-09-01'),  -- 5
 (NULL, 'Réseau Secours Drones',      'public',   'FR', '2016-01-01'),  -- 6
 (6,    'Secours Alpes Drones',       'public',   'FR', '2017-06-01'),  -- 7
 (6,    'Secours Bretagne Drones',    'public',   'FR', '2018-04-01'),  -- 8
 (NULL, 'Institut AgroSky',           'research', 'FR', '2015-10-01'),  -- 9
 (9,    'AgroSky Occitanie',          'research', 'FR', '2019-02-01'),  -- 10
 (NULL, 'Helvetic Survey AG',         'company',  'CH', '2013-04-01'),  -- 11
 (11,   'Helvetic Survey Romandie',   'company',  'CH', '2018-08-01'),  -- 12
 (NULL, 'Drones Sans Frontières',     'ngo',      'BE', '2017-11-11'),  -- 13
 (NULL, 'Benelux Mapping',            'company',  'BE', '2024-09-01');  -- 14

-- ---------------------------------------------------------------------
--  Bases (la base 25 « DSF Liège » n'a aucun drone ; la base 20 est fermée)
-- ---------------------------------------------------------------------
INSERT INTO fleet.bases (organization_id, name, city, country_code, latitude, longitude, opened_on, closed_on) VALUES
 ( 1, 'HQ Paris-Orly',                 'Paris',       'FR', 48.723300,  2.379400, '2014-03-01', NULL),
 ( 2, 'Hub Rungis',                    'Rungis',      'FR', 48.759500,  2.350000, '2018-06-01', NULL),
 ( 3, 'Hub Lille-Lesquin',             'Lille',       'FR', 50.629250,  3.057256, '2020-02-01', NULL),
 ( 3, 'Hub Amiens',                    'Amiens',      'FR', 49.894067,  2.295753, '2021-04-12', NULL),
 ( 3, 'Hub Rouen',                     'Rouen',       'FR', 49.443232,  1.099971, '2022-01-03', NULL),
 ( 4, 'Hub Marseille-Vitrolles',       'Vitrolles',   'FR', 43.433300,  5.248300, '2020-03-15', NULL),
 ( 4, 'Hub Montpellier',               'Montpellier', 'FR', 43.610769,  3.876716, '2021-09-01', NULL),
 ( 4, 'Hub Nice',                      'Nice',        'FR', 43.710173,  7.261953, '2023-05-02', NULL),
 ( 5, 'Centre Inspection Lyon',        'Lyon',        'FR', 45.764043,  4.835659, '2019-10-01', NULL),
 ( 5, 'Centre Inspection Strasbourg',  'Strasbourg',  'FR', 48.573405,  7.752111, '2021-01-18', NULL),
 ( 6, 'PC National Secours Drones',   'Paris',       'FR', 48.840000,  2.390000, '2016-01-15', NULL),
 ( 7, 'Base Secours Grenoble',            'Grenoble',    'FR', 45.188529,  5.724524, '2017-07-01', NULL),
 ( 7, 'Base Secours Chamonix',            'Chamonix',    'FR', 45.923697,  6.869433, '2018-12-01', NULL),
 ( 7, 'Base Secours Annecy',              'Annecy',      'FR', 45.899247,  6.129384, '2020-05-20', NULL),
 ( 8, 'Base Secours Brest',               'Brest',       'FR', 48.390394, -4.486076, '2018-05-01', NULL),
 ( 8, 'Base Secours Rennes',              'Rennes',      'FR', 48.117266, -1.677793, '2019-03-01', NULL),
 ( 9, 'Station AgroSky Nantes',        'Nantes',      'FR', 47.218371, -1.553621, '2015-11-01', NULL),
 (10, 'Station AgroSky Toulouse',      'Toulouse',    'FR', 43.604652,  1.444209, '2019-03-01', NULL),
 (10, 'Station AgroSky Nîmes',         'Nîmes',       'FR', 43.836699,  4.360054, '2020-06-01', NULL),
 (10, 'Station AgroSky Perpignan',     'Perpignan',   'FR', 42.688659,  2.894833, '2021-02-01', '2025-09-30'),
 (11, 'Helvetic Zürich',               'Zürich',      'CH', 47.376887,  8.541694, '2013-05-01', NULL),
 (12, 'Helvetic Genève',               'Genève',      'CH', 46.204391,  6.143158, '2018-09-01', NULL),
 (12, 'Helvetic Lausanne',             'Lausanne',    'CH', 46.519653,  6.632273, '2020-10-01', NULL),
 (13, 'DSF Bruxelles',                 'Bruxelles',   'BE', 50.850346,  4.351721, '2017-12-01', NULL),
 (13, 'DSF Liège',                     'Liège',       'BE', 50.632557,  5.579666, '2025-11-01', NULL),
 ( 2, 'Hub Bordeaux',                  'Bordeaux',    'FR', 44.837789, -0.579180, '2024-01-08', NULL);

-- ---------------------------------------------------------------------
--  Types de capteurs embarqués
-- ---------------------------------------------------------------------
INSERT INTO fleet.sensor_types (code, label, unit, min_value, max_value) VALUES
 ('GPS',    'Récepteur GNSS',               'deg',   NULL, NULL),
 ('RTK',    'GNSS RTK centimétrique',       'deg',   NULL, NULL),
 ('IMU',    'Centrale inertielle',          'g',     -16,  16),
 ('BARO',   'Baromètre',                    'hPa',   300,  1100),
 ('LIDAR',  'Lidar',                        'm',     0.1,  450),
 ('THERM',  'Caméra thermique',             '°C',    -40,  550),
 ('MSPEC',  'Caméra multispectrale',        'nm',    450,  860),
 ('RADAR',  'Radar d''évitement',           'm',     0.5,  50),
 ('GAS',    'Détecteur de gaz',             'ppm',   0,    10000),
 ('ANEMO',  'Anémomètre embarqué',          'km/h',  0,    150),
 ('HYGRO',  'Hygromètre',                   '%',     0,    100),
 ('SONAR',  'Altimètre sonar',              'm',     0.2,  10);

-- ---------------------------------------------------------------------
--  Drones
-- ---------------------------------------------------------------------
INSERT INTO fleet.drones (serial_number, model_id, base_id, nickname, acquired_on, status, retired_on)
SELECT upper(left(regexp_replace(mf.name, '[^A-Za-z]', '', 'g'), 3)) || '-' || to_char(x.acquired_on, 'YY') || '-' || lpad(g::text, 5, '0'),
       m.model_id,
       b.base_id,
       CASE WHEN random() < 0.35 THEN NULL
            ELSE pg_temp.pick(ARRAY['Faucon','Milan','Busard','Hirondelle','Martinet','Albatros','Goéland','Aigle','Épervier','Colibri','Héron','Pélican','Vautour','Chouette','Mouette']) || ' ' || (1 + floor(random() * 9))::int
       END,
       x.acquired_on,
       x.status::fleet.drone_status,
       CASE WHEN x.status IN ('retired', 'lost')
            THEN x.acquired_on + floor(random() * (DATE '2026-06-30' - x.acquired_on))::int END
FROM generate_series(1, 420) AS g
CROSS JOIN LATERAL (SELECT model_id, manufacturer_id, release_date FROM fleet.drone_models WHERE g > 0 ORDER BY random() LIMIT 1) AS m
JOIN fleet.manufacturers mf USING (manufacturer_id)
CROSS JOIN LATERAL (SELECT base_id FROM fleet.bases WHERE base_id <> 25 AND g > 0 ORDER BY random() LIMIT 1) AS b
CROSS JOIN LATERAL (
    SELECT greatest(m.release_date, DATE '2021-01-01')
           + floor(random() * (DATE '2026-03-01' - greatest(m.release_date, DATE '2021-01-01')))::int AS acquired_on,
           CASE WHEN r < 0.84 THEN 'active' WHEN r < 0.91 THEN 'maintenance' WHEN r < 0.975 THEN 'retired' ELSE 'lost' END AS status
    FROM (SELECT random() AS r WHERE g > 0) AS rr
) AS x
ORDER BY g;

-- ---------------------------------------------------------------------
--  Firmwares : 3 à 9 versions par modèle, numérotation « semver »
--  (attention : '1.12.0' > '1.9.0' mais pas en ordre alphabétique !)
-- ---------------------------------------------------------------------
INSERT INTO fleet.firmware_versions (model_id, version, released_at, is_critical, changelog)
SELECT m.model_id,
       (1 + (n - 1) / 5) || '.' || (((n - 1) % 5) * 3) || '.' || (n % 3),
       v.released_at,
       random() < 0.15,
       pg_temp.pick(ARRAY['Corrections de stabilité', 'Amélioration autonomie batterie', 'Nouveau mode RTH', 'Correctif de sécurité liaison radio',
                          'Optimisation évitement d''obstacles', 'Support nouvelle caméra', NULL])
FROM fleet.drone_models m
CROSS JOIN LATERAL generate_series(1, 3 + (m.model_id * 5) % 7) AS n
CROSS JOIN LATERAL (SELECT (m.release_date + (n - 1) * 95 + floor(random() * 40)::int)::timestamptz + interval '10 hours' AS released_at) v
WHERE v.released_at < TIMESTAMPTZ '2026-06-30'
ORDER BY m.model_id, n;

-- Installation : la dernière version disponible à l'achat, puis ~80 % des mises à jour suivantes
INSERT INTO fleet.firmware_installs (drone_id, firmware_id, installed_at)
SELECT d.drone_id, f.firmware_id, d.acquired_on::timestamptz + interval '9 hours'
FROM fleet.drones d
CROSS JOIN LATERAL (
    SELECT firmware_id FROM fleet.firmware_versions fv
    WHERE fv.model_id = d.model_id AND fv.released_at <= d.acquired_on
    ORDER BY fv.released_at DESC LIMIT 1) f;

INSERT INTO fleet.firmware_installs (drone_id, firmware_id, installed_at)
SELECT d.drone_id, fv.firmware_id, fv.released_at + (random() * 30) * interval '1 day'
FROM fleet.drones d
JOIN fleet.firmware_versions fv ON fv.model_id = d.model_id
WHERE fv.released_at > d.acquired_on
  AND fv.released_at < coalesce(d.retired_on, DATE '2026-06-30')
  AND random() < 0.80;

UPDATE fleet.drones d
SET current_firmware_id = (SELECT fi.firmware_id FROM fleet.firmware_installs fi
                           WHERE fi.drone_id = d.drone_id ORDER BY fi.installed_at DESC LIMIT 1);

-- Anomalies volontaires : firmware « courant » incohérent avec l'historique
UPDATE fleet.drones d SET current_firmware_id = (
    SELECT fi.firmware_id FROM fleet.firmware_installs fi WHERE fi.drone_id = d.drone_id ORDER BY fi.installed_at LIMIT 1)
WHERE d.drone_id IN (17, 88, 203, 311);
UPDATE fleet.drones d SET current_firmware_id = (
    SELECT fv.firmware_id FROM fleet.firmware_versions fv WHERE fv.model_id <> d.model_id ORDER BY fv.firmware_id LIMIT 1)
WHERE d.drone_id IN (59, 142, 377);

-- Capteurs embarqués
INSERT INTO fleet.drone_sensors (drone_id, sensor_type_id, installed_on, removed_on)
SELECT d.drone_id, st.sensor_type_id, d.acquired_on,
       CASE WHEN random() < 0.10 THEN d.acquired_on + 30 + floor(random() * 300)::int END
FROM fleet.drones d
CROSS JOIN fleet.sensor_types st
WHERE st.code IN ('GPS', 'IMU') OR random() < 0.18;

-- Réinstallation de certains capteurs retirés
INSERT INTO fleet.drone_sensors (drone_id, sensor_type_id, installed_on, removed_on)
SELECT drone_id, sensor_type_id, removed_on + 7 + floor(random() * 60)::int, NULL
FROM fleet.drone_sensors
WHERE removed_on IS NOT NULL AND random() < 0.5;

-- ---------------------------------------------------------------------
--  Pilotes
-- ---------------------------------------------------------------------
CREATE TEMP TABLE tmp_pilots AS
SELECT g,
       pg_temp.pick(ARRAY[1,2,2,3,3,3,4,4,4,5,5,6,7,7,7,8,8,9,10,10,10,11,12,12,13,13]) AS organization_id,
       pg_temp.pick(ARRAY['Marie','Thomas','Camille','Lucas','Léa','Hugo','Chloé','Nathan','Manon','Louis','Emma','Jules','Inès','Gabriel','Sarah',
                          'Arthur','Julie','Raphaël','Clara','Maxime','Anaïs','Théo','Laura','Antoine','Zoé','Paul','Jade','Mathis','Lina','Noah',
                          'Élodie','Karim','Fatou','Yanis','Sofia','Lukas','Anna','Pieter','Lotte','Matteo']) AS first_name,
       pg_temp.pick(ARRAY['Martin','Bernard','Dubois','Thomas','Robert','Richard','Petit','Durand','Leroy','Moreau','Simon','Laurent','Lefèvre','Michel',
                          'Garcia','David','Bertrand','Roux','Vincent','Fournier','Morel','Girard','André','Mercier','Dupont','Lambert','Bonnet',
                          'François','Martinez','Benali','Diallo','Nguyen','Müller','Schmid','Peeters','Janssens','Rossi','Keller','Le Goff','D''Almeida']) AS last_name,
       DATE '1965-01-01' + floor(random() * 13900)::int AS birth_date,
       DATE '2015-01-01' + floor(random() * 3800)::int  AS hired_on,
       random() AS r_left, random() AS r_lic, random() AS r_phone
FROM generate_series(1, 160) g;

INSERT INTO fleet.pilots (organization_id, first_name, last_name, email, phone, birth_date, hired_on, left_on, license_level, certifications)
SELECT t.organization_id, t.first_name, t.last_name,
       translate(lower(t.first_name || '.' || t.last_name), 'éèêëàâäîïôöùûüç ''', 'eeeeaaaiioouuuc')
         || CASE WHEN row_number() OVER w > 1 THEN (row_number() OVER w)::text ELSE '' END
         || '@' || lower(regexp_replace(translate(o.name, 'éèÉ', 'eee'), '[^A-Za-z]', '', 'g')) || '.example',
       CASE WHEN t.r_phone < 0.10 THEN NULL
            WHEN t.r_phone < 0.45 THEN '+33 6 ' || lpad((t.g * 37 % 100)::text, 2, '0') || ' ' || lpad((t.g * 53 % 100)::text, 2, '0') || ' ' || lpad((t.g * 71 % 100)::text, 2, '0') || ' ' || lpad((t.g * 13 % 100)::text, 2, '0')
            WHEN t.r_phone < 0.75 THEN '06.' || lpad((t.g * 37 % 100)::text, 2, '0') || '.' || lpad((t.g * 53 % 100)::text, 2, '0') || '.' || lpad((t.g * 71 % 100)::text, 2, '0') || '.' || lpad((t.g * 13 % 100)::text, 2, '0')
            ELSE '07' || lpad((t.g * 37 % 100)::text, 2, '0') || lpad((t.g * 53 % 100)::text, 2, '0') || lpad((t.g * 71 % 100)::text, 2, '0') || lpad((t.g * 13 % 100)::text, 2, '0')
       END,
       t.birth_date, t.hired_on,
       CASE WHEN t.r_left < 0.09 THEN t.hired_on + 200 + floor(t.r_left * 10000)::int END,
       (CASE WHEN t.r_lic < 0.10 THEN 'A1' WHEN t.r_lic < 0.25 THEN 'A2' WHEN t.r_lic < 0.45 THEN 'A3'
             WHEN t.r_lic < 0.75 THEN 'STS-01' WHEN t.r_lic < 0.93 THEN 'STS-02' ELSE 'LUC' END)::fleet.license_level,
       coalesce((SELECT array_agg(c ORDER BY c)
                 FROM unnest(ARRAY['night_flight','bvlos','thermal','payload_drop','mountain','maritime','first_aid']) c
                 WHERE random() < 0.28 AND t.g > 0), '{}')
FROM tmp_pilots t
JOIN fleet.organizations o USING (organization_id)
WINDOW w AS (PARTITION BY t.first_name, t.last_name, t.organization_id ORDER BY t.g)
ORDER BY t.g;

-- Correction de left_on impossible (après la fin de la période ou avant l'embauche)
UPDATE fleet.pilots SET left_on = NULL WHERE left_on > DATE '2026-06-30';

-- Hiérarchie : chaque pilote a pour responsable un pilote plus ancien de la même organisation
UPDATE fleet.pilots p
SET supervisor_id = (SELECT q.pilot_id FROM fleet.pilots q
                     WHERE q.organization_id = p.organization_id AND q.pilot_id < p.pilot_id
                     ORDER BY q.pilot_id LIMIT 1 OFFSET (p.pilot_id % 3));
UPDATE fleet.pilots p
SET supervisor_id = (SELECT min(q.pilot_id) FROM fleet.pilots q WHERE q.organization_id = p.organization_id AND q.pilot_id < p.pilot_id)
WHERE supervisor_id IS NULL;

-- Anomalies volontaires : doublons de pilotes (email différent uniquement par la casse / espaces)
INSERT INTO fleet.pilots (organization_id, supervisor_id, first_name, last_name, email, phone, birth_date, hired_on, license_level, certifications)
SELECT organization_id, supervisor_id, first_name, upper(last_name),
       CASE WHEN pilot_id % 2 = 0 THEN initcap(split_part(email, '@', 1)) || '@' || split_part(email, '@', 2)
            ELSE upper(email) END,
       phone, birth_date, hired_on + 400, license_level, certifications
FROM fleet.pilots WHERE pilot_id IN (12, 47, 101)
ORDER BY pilot_id;
UPDATE fleet.pilots SET first_name = first_name || ' ' WHERE pilot_id = 162;

-- Qualifications pilote / modèle : forte probabilité sur les modèles présents dans l'organisation
INSERT INTO fleet.pilot_qualifications (pilot_id, model_id, qualified_on, expires_on)
SELECT q.pilot_id, q.model_id, q.qualified_on, q.qualified_on + (CASE WHEN random() < 0.7 THEN 730 ELSE 365 END)
FROM (
    SELECT p.pilot_id, m.model_id,
           greatest(p.hired_on, m.release_date) + floor(random() * 400)::int AS qualified_on,
           EXISTS (SELECT 1 FROM fleet.drones d JOIN fleet.bases b USING (base_id)
                   WHERE d.model_id = m.model_id AND b.organization_id = p.organization_id) AS org_has_model
    FROM fleet.pilots p CROSS JOIN fleet.drone_models m
) q
WHERE (q.org_has_model AND random() < 0.55) OR (NOT q.org_has_model AND random() < 0.04);

-- ---------------------------------------------------------------------
--  Missions
-- ---------------------------------------------------------------------
INSERT INTO ops.missions (code, organization_id, mission_type, priority, client_name, planned_window, budget_eur, status, created_at)
SELECT 'M-' || to_char(x.start_at, 'YYMM') || '-' || lpad(g::text, 4, '0'),
       x.organization_id,
       x.mission_type::ops.mission_type,
       1 + floor(random() * 5)::int,
       CASE WHEN x.org_type IN ('company') THEN pg_temp.pick(ARRAY['LogiFrais Distribution','Réseau Électrique Régional','Rail Infra Services','Autoroutes du Sud-Est','PétroChimie Atlantique','Colis Express',
                                                                    'TéléCom Ouest','Lignes Haute Tension SA','Bâti Grands Travaux','Pharma Express','Hyper Discount','Médipôle', NULL])
            WHEN x.org_type = 'ngo' THEN pg_temp.pick(ARRAY['Secours International', 'Enfance Solidaire', 'Santé Sans Frontières', NULL])
       END,
       tstzrange(x.start_at, x.start_at + (2 + floor(random() * random() * 30)) * interval '1 hour'),
       CASE WHEN random() < 0.12 THEN NULL ELSE round(pg_temp.rnd(500, 50000), -1) END,
       (CASE WHEN x.start_at > TIMESTAMPTZ '2026-06-27' THEN 'planned'
             WHEN x.start_at > TIMESTAMPTZ '2026-06-24' THEN 'in_progress'
             WHEN random() < 0.08 THEN 'cancelled'
             ELSE 'completed' END)::ops.mission_status,
       x.start_at - (1 + floor(random() * 30)) * interval '1 day' - floor(random() * 600) * interval '1 minute'
FROM generate_series(1, 1600) g
CROSS JOIN LATERAL (
    SELECT o.organization_id, o.org_type, t.start_at,
           CASE o.org_type
             WHEN 'company'  THEN pg_temp.pick(ARRAY['delivery','delivery','delivery','inspection','inspection','mapping'])
             WHEN 'public'   THEN pg_temp.pick(ARRAY['search_rescue','search_rescue','surveillance','surveillance','mapping'])
             WHEN 'research' THEN pg_temp.pick(ARRAY['agriculture','agriculture','agriculture','mapping','inspection'])
             ELSE pg_temp.pick(ARRAY['delivery','mapping','search_rescue'])
           END AS mission_type
    FROM (SELECT * FROM fleet.organizations WHERE organization_id <> 14 AND g > 0 ORDER BY random() LIMIT 1) o
    CROSS JOIN LATERAL (SELECT date_trunc('day', pg_temp.rnd_ts('2025-01-01', '2026-07-05'))
                       + CASE WHEN o.org_type = 'public' AND random() < 0.25 THEN floor(random() * 24)   -- secours : aussi la nuit
                              ELSE 6 + floor(random() * 12) END * interval '1 hour'
                       + floor(random() * 4) * interval '15 minutes' AS start_at) t
) x
ORDER BY x.start_at;

-- ---------------------------------------------------------------------
--  Vols : on prépare d'abord un « plan » (mission, drone, pilote, décollage)
-- ---------------------------------------------------------------------
CREATE TEMP TABLE tmp_flight_plan (mission_id int, drone_id int, pilot_id int, takeoff_at timestamptz);

-- Vols de mission (les missions annulées n'ont normalement pas de vol... normalement)
INSERT INTO tmp_flight_plan
SELECT m.mission_id, d.drone_id,
       CASE WHEN random() < 0.07 THEN NULL ELSE p.pilot_id END,
       date_trunc('minute', CASE WHEN random() < 0.03
                                 THEN upper(m.planned_window) + (1 + random() * 48) * interval '1 hour'   -- hors fenêtre !
                                 ELSE lower(m.planned_window) + (upper(m.planned_window) - lower(m.planned_window)) * random() * 0.85 END)
FROM ops.missions m
CROSS JOIN LATERAL generate_series(1, 1 + floor(random() * 6)::int + 0 * m.mission_id) AS n
CROSS JOIN LATERAL (
    SELECT d.drone_id FROM fleet.drones d JOIN fleet.bases b USING (base_id)
    WHERE b.organization_id = m.organization_id AND d.acquired_on <= lower(m.planned_window) AND n > 0
      AND (d.retired_on IS NULL OR d.retired_on > upper(m.planned_window)::date OR random() < 0.02)
    ORDER BY random() LIMIT 1) d
LEFT JOIN LATERAL (
    SELECT p.pilot_id FROM fleet.pilots p
    WHERE p.organization_id = m.organization_id AND p.hired_on <= lower(m.planned_window) AND d.drone_id > 0
      AND (p.left_on IS NULL OR p.left_on > upper(m.planned_window)::date OR random() < 0.01)
    ORDER BY random() LIMIT 1) p ON true
WHERE m.status IN ('completed', 'in_progress')
   OR (m.status = 'cancelled' AND random() < 0.06);

-- Vols d'entraînement / de test (sans mission)
INSERT INTO tmp_flight_plan
SELECT NULL, d.drone_id, p.pilot_id,
       date_trunc('day', pg_temp.rnd_ts(greatest(d.acquired_on, DATE '2025-01-01') + interval '1 day', least(TIMESTAMPTZ '2026-06-29', d.retired_on::timestamptz)))
         + (7 * 60 + floor(random() * 12 * 60)) * interval '1 minute'
FROM generate_series(1, 1400) g
CROSS JOIN LATERAL (SELECT drone_id, acquired_on, base_id, retired_on FROM fleet.drones
                    WHERE acquired_on < DATE '2026-06-01' AND coalesce(retired_on, DATE '2026-06-30') > greatest(acquired_on, DATE '2025-01-01') + 2 AND g > 0
                    ORDER BY random() LIMIT 1) d
JOIN fleet.bases b USING (base_id)
LEFT JOIN LATERAL (
    SELECT pilot_id FROM fleet.pilots p WHERE p.organization_id = b.organization_id AND d.drone_id > 0 AND g > 0
      AND (p.left_on IS NULL OR p.left_on > DATE '2026-06-30') ORDER BY random() LIMIT 1) p ON true;

CREATE TEMP TABLE tmp_flights AS
SELECT fp.*, d.base_id, m.max_flight_time_min, m.max_speed_kmh, m.max_payload_kg,
       mi.mission_type,
       random() AS r_status, random() AS r_dur, random() AS r_arr, random() AS r_alt, random() AS r_w
FROM tmp_flight_plan fp
JOIN fleet.drones d USING (drone_id)
JOIN fleet.drone_models m USING (model_id)
LEFT JOIN ops.missions mi USING (mission_id)
ORDER BY fp.takeoff_at, fp.drone_id;

INSERT INTO ops.flights (mission_id, drone_id, pilot_id, departure_base_id, arrival_base_id, takeoff_at, landing_at,
                         distance_km, max_altitude_m, battery_start_pct, battery_end_pct, payload_kg, weather, status)
SELECT t.mission_id, t.drone_id, t.pilot_id, t.base_id,
       CASE WHEN s.status = 'crashed' THEN NULL
            WHEN t.r_arr < 0.95 THEN t.base_id
            ELSE coalesce((SELECT b2.base_id FROM fleet.bases b1 JOIN fleet.bases b2 USING (organization_id)
                           WHERE b1.base_id = t.base_id AND b2.base_id <> t.base_id ORDER BY b2.base_id LIMIT 1), t.base_id) END,
       t.takeoff_at,
       CASE WHEN s.status = 'crashed' THEN NULL ELSE t.takeoff_at + s.duration_min * interval '1 minute' END,
       round((s.duration_min / 60.0 * t.max_speed_kmh * pg_temp.rnd(0.30, 0.60))::numeric, 2),
       round(CASE WHEN t.r_alt < 0.03 THEN pg_temp.rnd(121, 180) ELSE pg_temp.rnd(30, 120) END, 1),
       s.battery_start,
       greatest(0, least(100, s.battery_start - round(s.duration_min::numeric / t.max_flight_time_min * 82 + pg_temp.rnd(-5, 5))))::int,
       CASE WHEN t.mission_type = 'delivery' AND t.max_payload_kg > 0 THEN round(t.max_payload_kg * pg_temp.rnd(0.1, 1.08), 2)
            WHEN t.mission_type = 'agriculture' THEN round(t.max_payload_kg * pg_temp.rnd(0.5, 1.0), 2)
            ELSE 0 END,
       CASE WHEN t.r_w < 0.03 THEN NULL
            WHEN t.r_w < 0.08 THEN jsonb_build_object('temp_c', round(pg_temp.rnd(-5, 35), 1), 'condition', pg_temp.pick(ARRAY['clear','cloudy','rain','fog','snow']))
            ELSE jsonb_build_object('wind_kmh', round(pg_temp.rnd(0, 55), 1), 'temp_c', round(pg_temp.rnd(-5, 35), 1),
                                    'condition', pg_temp.pick(ARRAY['clear','clear','clear','cloudy','cloudy','rain','fog','snow']),
                                    'visibility_km', round(pg_temp.rnd(0.5, 20), 1)) END,
       s.status::ops.flight_status
FROM tmp_flights t
CROSS JOIN LATERAL (
    SELECT CASE WHEN t.r_status < 0.935 THEN 'completed' WHEN t.r_status < 0.99 THEN 'aborted' ELSE 'crashed' END AS status,
           greatest(3, round(t.max_flight_time_min * CASE WHEN t.r_status >= 0.935 AND t.r_status < 0.99 THEN 0.10 + 0.25 * t.r_dur
                                                       WHEN t.r_dur < 0.04 THEN 1.05 + t.r_dur * 5      -- dépassement d'autonomie !
                                                       ELSE 0.35 + 0.60 * t.r_dur END))::int AS duration_min,
           (80 + floor(random() * 21))::int AS battery_start
    WHERE t.drone_id > 0
) s
ORDER BY t.takeoff_at, t.drone_id;

-- ---------------------------------------------------------------------
--  Incidents
-- ---------------------------------------------------------------------
INSERT INTO ops.incidents (flight_id, occurred_at, severity, category, description, damage_eur, reported_by)
SELECT f.flight_id,
       f.takeoff_at + (coalesce(f.landing_at, f.takeoff_at + interval '20 minutes') - f.takeoff_at) * pg_temp.rnd(0.2, 0.95),
       (CASE f.status WHEN 'crashed' THEN pg_temp.pick(ARRAY['high','critical','critical'])
                      WHEN 'aborted' THEN pg_temp.pick(ARRAY['low','medium','medium','high'])
                      ELSE pg_temp.pick(ARRAY['low','low','medium']) END)::ops.severity_level,
       CASE f.status WHEN 'crashed' THEN pg_temp.pick(ARRAY['crash','collision','motor_failure'])
                     ELSE pg_temp.pick(ARRAY['battery','gps_loss','wind','obstacle_avoidance','motor_failure','radio_link','bird_strike','airspace_intrusion']) END,
       pg_temp.pick(ARRAY['Perte de signal brève', 'Rafale de vent imprévue', 'Alerte batterie', 'Détection d''un obstacle non cartographié',
                          'Vibration anormale moteur 3', 'Retour automatique déclenché', 'Intrusion d''un aéronef habité dans la zone', NULL]),
       CASE WHEN f.status = 'crashed' THEN round(pg_temp.rnd(800, 60000), 2)
            WHEN random() < 0.4 THEN round(pg_temp.rnd(20, 3000), 2) END,
       CASE WHEN random() < 0.85 THEN f.pilot_id END
FROM ops.flights f
WHERE f.status = 'crashed'
   OR (f.status = 'aborted' AND random() < 0.80)
   OR (f.status = 'completed' AND random() < 0.015)
ORDER BY 2;

-- Quelques vols avec plusieurs incidents
INSERT INTO ops.incidents (flight_id, occurred_at, severity, category, description, damage_eur, reported_by)
SELECT i.flight_id, i.occurred_at + interval '3 minutes', 'medium', 'radio_link', 'Incident secondaire', NULL, i.reported_by
FROM ops.incidents i WHERE i.incident_id % 17 = 0;

-- ---------------------------------------------------------------------
--  Maintenance
-- ---------------------------------------------------------------------
INSERT INTO ops.maintenance_records (drone_id, maint_type, started_at, ended_at, technician, labor_cost_eur, parts, notes)
SELECT d.drone_id, x.maint_type::ops.maintenance_type, x.started_at,
       x.started_at + (1 + floor(random() * 96)) * interval '1 hour',
       pg_temp.pick(ARRAY['J. Morel', 'A. Benali', 'S. Keller', 'L. Nguyen', 'M. Rossi', 'P. Janssens', 'C. Lefèvre']),
       round(pg_temp.rnd(40, 900), 2),
       CASE x.maint_type
         WHEN 'battery_replacement' THEN jsonb_build_array(jsonb_build_object('part', 'battery', 'qty', 1 + floor(random() * 2)::int, 'unit_price', round(pg_temp.rnd(80, 900), 2)))
         WHEN 'corrective' THEN (SELECT coalesce(jsonb_agg(jsonb_build_object('part', p, 'qty', 1 + floor(random() * 4)::int, 'unit_price', round(pg_temp.rnd(5, 400), 2))), '[]'::jsonb)
                                 FROM unnest(ARRAY['propeller','motor','esc','gimbal','gps_module','landing_gear','camera']) p WHERE random() < 0.3 AND d.drone_id > 0)
         WHEN 'preventive' THEN jsonb_build_array(jsonb_build_object('part', 'propeller', 'qty', 4, 'unit_price', round(pg_temp.rnd(5, 40), 2)))
         ELSE '[]'::jsonb END,
       CASE WHEN random() < 0.3 THEN pg_temp.pick(ARRAY['RAS', 'Usure prématurée', 'À surveiller', 'Pièce en rupture, montage provisoire', 'Contrôle post-incident']) END
FROM fleet.drones d
CROSS JOIN LATERAL generate_series(1, floor(random() * 8)::int + 0 * d.drone_id) n
CROSS JOIN LATERAL (
    SELECT pg_temp.pick(ARRAY['preventive','preventive','inspection','inspection','corrective','firmware','battery_replacement']) AS maint_type,
           date_trunc('minute', pg_temp.rnd_ts(greatest(d.acquired_on, DATE '2025-01-01') + interval '8 hours',
                                               coalesce(d.retired_on, DATE '2026-06-25') + interval '8 hours')) AS started_at
    WHERE n > 0
) x
WHERE x.started_at > d.acquired_on
ORDER BY x.started_at;

-- Les drones actuellement « en maintenance » ont une intervention ouverte
INSERT INTO ops.maintenance_records (drone_id, maint_type, started_at, ended_at, technician, labor_cost_eur, parts, notes)
SELECT drone_id, 'corrective', TIMESTAMPTZ '2026-06-30 09:00' - floor(random() * 20) * interval '1 day', NULL,
       'Atelier central', 0, '[]', 'Intervention en cours'
FROM fleet.drones WHERE status = 'maintenance';

-- ---------------------------------------------------------------------
--  Zones d'interdiction de vol
-- ---------------------------------------------------------------------
INSERT INTO ops.no_fly_zones (name, reason, center_lat, center_lon, radius_m, max_altitude_m, active_period) VALUES
 ('Aéroport Paris-Orly',            'aerodrome', 48.726200,  2.365200, 6000, NULL, '[2000-01-01,)'),
 ('Aéroport Lille-Lesquin',         'aerodrome', 50.561900,  3.089400, 5000, NULL, '[2000-01-01,)'),
 ('Aéroport Lyon-Saint-Exupéry',    'aerodrome', 45.725600,  5.081100, 6000, NULL, '[2000-01-01,)'),
 ('Aéroport Marseille-Provence',    'aerodrome', 43.439300,  5.221400, 6000, NULL, '[2000-01-01,)'),
 ('Aéroport Genève',                'aerodrome', 46.238100,  6.109000, 5500, NULL, '[2000-01-01,)'),
 ('Centrale nucléaire du Bugey',    'nuclear',   45.798300,  5.270800, 5000, NULL, '[2000-01-01,)'),
 ('Centre pénitentiaire de Rennes', 'prison',    48.098000, -1.690000, 1000,   50, '[2000-01-01,)'),
 ('Base navale de Brest',           'military',  48.383000, -4.495000, 3000, NULL, '[2000-01-01,)'),
 ('Parlement européen Strasbourg',  'government',48.597700,  7.768900, 1500, NULL, '[2025-01-01,2026-01-01)'),
 ('Course cycliste - étape Grenoble','event',     45.188529,  5.724524, 8000,  150, '[2025-07-15 08:00+02,2025-07-15 20:00+02)'),
 ('Festival de musique Paris-Est',  'event',     48.850000,  2.390000, 2000, NULL, '[2025-07-18 12:00+02,2025-07-20 23:59+02)'),
 ('Sommet international Nice',      'government',43.700000,  7.270000, 10000,NULL, '[2026-03-09 00:00+01,2026-03-12 00:00+01)'),
 ('Incendie Massif des Maures',     'emergency', 43.270000,  6.350000, 15000,NULL, '[2025-08-03 14:00+02,2025-08-07 20:00+02)'),
 ('Réserve naturelle du Mont-Blanc','environment',45.900000, 6.900000, 7000,  300, '[2024-01-01,)'),
 ('Stade de France',                'event',     48.924500,  2.360100, 2500, NULL, '[2026-06-01,2026-07-15)');

-- ---------------------------------------------------------------------
--  IoT : passerelles et équipements au sol
-- ---------------------------------------------------------------------
INSERT INTO iot.gateways (base_id, serial, ip_address, installed_at, last_seen_at)
SELECT b.base_id,
       'GW-' || lpad(b.base_id::text, 2, '0') || '-' || n,
       ('10.' || b.base_id || '.' || n || '.1')::inet,
       greatest(b.opened_on, DATE '2022-01-01') + (n * 20) * interval '1 day' + interval '10 hours',
       CASE WHEN random() < 0.08 THEN NULL
            ELSE TIMESTAMPTZ '2026-06-30 23:00' - floor(random() * random() * 2000) * interval '1 minute' END
FROM fleet.bases b
CROSS JOIN LATERAL generate_series(1, CASE WHEN b.base_id % 3 = 0 THEN 2 ELSE 1 END) n
ORDER BY b.base_id, n;

INSERT INTO iot.devices (gateway_id, device_type, mac_address, installed_at, removed_at, metadata)
SELECT gw.gateway_id, x.device_type::iot.device_type,
       substr(md5(gw.gateway_id || '-' || n), 1, 12)::macaddr,
       gw.installed_at + (floor(random() * 120)) * interval '1 day',
       CASE WHEN random() < 0.06 THEN TIMESTAMPTZ '2025-06-01' + floor(random() * 300) * interval '1 day' END,
       jsonb_strip_nulls(jsonb_build_object(
           'vendor', pg_temp.pick(ARRAY['Sensirion','Bosch','Vaisala','Siemens','Axis','Hikvision','Generic']),
           'firmware', (1 + floor(random() * 4)) || '.' || floor(random() * 10),
           'battery_powered', random() < 0.4,
           'location', pg_temp.pick(ARRAY['toit', 'hangar A', 'hangar B', 'piste', 'mât météo', NULL]),
           'calibrated_on', CASE WHEN random() < 0.6 THEN to_char(DATE '2024-06-01' + floor(random() * 500)::int, 'YYYY-MM-DD') END))
FROM iot.gateways gw
CROSS JOIN LATERAL generate_series(1, 3 + floor(random() * 5)::int + 0 * gw.gateway_id) n
CROSS JOIN LATERAL (
    SELECT CASE WHEN n = 1 THEN 'weather_station'
                ELSE pg_temp.pick(ARRAY['charging_pad','charging_pad','hangar_sensor','hangar_sensor','radar','camera','weather_station']) END AS device_type
    WHERE n > 0
) x
ORDER BY gw.gateway_id, n;

-- Mesures toutes les 12 h, avec des trous (pannes, pertes de paquets)
INSERT INTO iot.sensor_readings (device_id, recorded_at, metric, value)
SELECT d.device_id, ts, mt.metric,
       round(CASE mt.metric
         WHEN 'temperature_c' THEN 12 - (b.latitude - 45) * 1.2
                                   + 10 * sin(2 * pi() * (extract(doy FROM ts) - 110) / 365.0)
                                   + CASE WHEN extract(hour FROM ts) >= 12 THEN 4 ELSE -2 END
                                   + CASE WHEN d.device_type = 'hangar_sensor' THEN 6 ELSE 0 END
                                   + (random() - 0.5) * 6
         WHEN 'humidity_pct'  THEN least(100, greatest(15, 70 - 15 * sin(2 * pi() * (extract(doy FROM ts) - 110) / 365.0) + (random() - 0.5) * 30))
         WHEN 'wind_kmh'      THEN abs(12 + (random() - 0.5) * 30) * CASE WHEN random() < 0.03 THEN 3 ELSE 1 END
         WHEN 'power_kw'      THEN CASE WHEN random() < 0.35 THEN 0 ELSE 0.4 + random() * 2.6 END
         WHEN 'detections'    THEN floor(random() * random() * 25)
         WHEN 'uptime_pct'    THEN CASE WHEN random() < 0.05 THEN random() * 80 ELSE 97 + random() * 3 END
       END::numeric, 2)
FROM iot.devices d
JOIN iot.gateways g USING (gateway_id)
JOIN fleet.bases b USING (base_id)
CROSS JOIN LATERAL unnest(CASE d.device_type
        WHEN 'weather_station' THEN ARRAY['temperature_c','humidity_pct','wind_kmh']
        WHEN 'hangar_sensor'   THEN ARRAY['temperature_c','humidity_pct']
        WHEN 'charging_pad'    THEN ARRAY['power_kw']
        WHEN 'radar'           THEN ARRAY['detections']
        ELSE ARRAY['uptime_pct'] END) AS mt(metric)
CROSS JOIN LATERAL generate_series(
        date_trunc('day', greatest(d.installed_at, TIMESTAMPTZ '2025-01-01')) + interval '1 day',
        least(coalesce(d.removed_at, TIMESTAMPTZ '2026-06-30'), TIMESTAMPTZ '2026-06-30'),
        interval '12 hours') AS ts
WHERE random() > 0.03
  AND NOT (d.device_id % 11 = 0 AND ts BETWEEN TIMESTAMPTZ '2025-11-03' AND TIMESTAMPTZ '2025-11-19')   -- panne prolongée
ORDER BY d.device_id, mt.metric, ts;

-- ---------------------------------------------------------------------
--  Télémétrie des vols (1 point / minute)
-- ---------------------------------------------------------------------
INSERT INTO iot.telemetry (flight_id, recorded_at, latitude, longitude, altitude_m, speed_kmh, heading_deg, battery_pct, signal_dbm)
SELECT f.flight_id,
       f.takeoff_at + i * interval '1 minute',
       round(b.latitude  + k.dlat * k.frac + (random()::numeric - 0.5) * 0.0004, 6),
       round(b.longitude + k.dlon * k.frac + (random()::numeric - 0.5) * 0.0004, 6),
       round(greatest(0, f.max_altitude_m * least(1, k.p * 8, (1 - k.p) * 8) * (0.9 + random()::numeric * 0.1)), 1),
       round(greatest(0, m.max_speed_kmh * 0.6 * least(1, k.p * 8, (1 - k.p) * 8) + (random()::numeric - 0.5) * 8), 1),
       ((k.bearing + CASE WHEN k.p > 0.5 THEN 180 ELSE 0 END + floor((random()::numeric - 0.5) * 20)::int + 360) % 360)::smallint,
       round(least(100, greatest(0, f.battery_start_pct - (f.battery_start_pct - coalesce(f.battery_end_pct, 5)) * k.p
                                     + (random()::numeric - 0.5) + CASE WHEN random()::numeric < 0.003 THEN 15 ELSE 0 END)), 2),
       CASE WHEN random()::numeric < 0.01 THEN NULL ELSE (-45 - k.frac * 45 + (random()::numeric - 0.5) * 10)::smallint END
FROM ops.flights f
JOIN fleet.drones d USING (drone_id)
JOIN fleet.drone_models m USING (model_id)
JOIN fleet.bases b ON b.base_id = f.departure_base_id
CROSS JOIN LATERAL (
    SELECT greatest(1, extract(epoch FROM coalesce(f.landing_at, f.takeoff_at + (m.max_flight_time_min * 0.4) * interval '1 minute') - f.takeoff_at)::int / 60) AS n_min
) dur
CROSS JOIN LATERAL generate_series(0, dur.n_min) AS i
CROSS JOIN LATERAL (
    SELECT i::numeric / dur.n_min AS p,
           1 - abs(2 * (i::numeric / dur.n_min) - 1) AS frac,
           ((f.flight_id * 7919) % 200 - 100) / 2500.0 AS dlat,
           ((f.flight_id * 104729) % 200 - 100) / 2500.0 AS dlon,
           ((f.flight_id * 31) % 360)::int AS bearing
) k
WHERE random()::numeric > 0.012
  AND NOT (f.flight_id % 50 = 0 AND k.p BETWEEN 0.40 AND 0.55)          -- trous de télémétrie
  AND f.takeoff_at < TIMESTAMPTZ '2026-07-10';

-- ---------------------------------------------------------------------
--  Alertes
-- ---------------------------------------------------------------------
CREATE TEMP TABLE tmp_alerts AS
SELECT 'drone'::iot.alert_source AS source, f.drone_id, NULL::int AS device_id, 'BATTERY_LOW' AS code,
       (CASE WHEN f.battery_end_pct < 5 THEN 'high' ELSE 'medium' END)::ops.severity_level AS level,
       f.landing_at - (2 + floor(random() * 8)) * interval '1 minute' AS raised_at,
       jsonb_build_object('flight_id', f.flight_id, 'battery_pct', f.battery_end_pct) AS payload
FROM ops.flights f WHERE f.battery_end_pct < 12 AND f.landing_at IS NOT NULL
UNION ALL
SELECT 'drone', f.drone_id, NULL, 'ALTITUDE_LIMIT', 'high',
       f.takeoff_at + (coalesce(f.landing_at, f.takeoff_at + interval '10 minutes') - f.takeoff_at) / 2,
       jsonb_build_object('flight_id', f.flight_id, 'altitude_m', f.max_altitude_m, 'limit_m', 120)
FROM ops.flights f WHERE f.max_altitude_m > 120
UNION ALL
SELECT 'drone', f.drone_id, NULL, 'SIGNAL_LOST', 'critical', i.occurred_at - interval '30 seconds',
       jsonb_build_object('flight_id', f.flight_id, 'last_known', jsonb_build_object('lat', b.latitude, 'lon', b.longitude))
FROM ops.flights f JOIN ops.incidents i USING (flight_id) JOIN fleet.bases b ON b.base_id = f.departure_base_id
WHERE f.status = 'crashed' AND i.category IN ('crash', 'collision', 'motor_failure')
UNION ALL
SELECT 'device', NULL, d.device_id,
       x.code,
       (CASE x.code WHEN 'INTRUSION' THEN 'high' WHEN 'OFFLINE' THEN 'medium' WHEN 'POWER_FAULT' THEN 'high' ELSE 'low' END)::ops.severity_level,
       date_trunc('second', pg_temp.rnd_ts(greatest(d.installed_at, TIMESTAMPTZ '2025-01-01'), coalesce(d.removed_at, TIMESTAMPTZ '2026-06-30'))),
       jsonb_build_object('device_type', d.device_type, 'firmware', d.metadata ->> 'firmware')
FROM iot.devices d
CROSS JOIN LATERAL generate_series(1, floor(random() * 9)::int + 0 * d.device_id) n
CROSS JOIN LATERAL (
    SELECT CASE d.device_type
             WHEN 'radar'        THEN pg_temp.pick(ARRAY['INTRUSION','INTRUSION','OFFLINE'])
             WHEN 'charging_pad' THEN pg_temp.pick(ARRAY['POWER_FAULT','OVERHEAT','OFFLINE'])
             WHEN 'camera'       THEN pg_temp.pick(ARRAY['OFFLINE','INTRUSION','TAMPERING'])
             ELSE pg_temp.pick(ARRAY['OFFLINE','TEMP_HIGH','HUMIDITY_HIGH']) END AS code
    WHERE n > 0
) x;

INSERT INTO iot.alerts (source, drone_id, device_id, code, level, raised_at, acknowledged_at, resolved_at, payload)
SELECT t.source, t.drone_id, t.device_id, t.code, t.level, t.raised_at,
       CASE WHEN r.ack < 0.85 THEN t.raised_at + (1 + floor(random() * random() * 2880)) * interval '1 minute' END,
       CASE WHEN r.res < 0.78 THEN t.raised_at + (5 + floor(random() * 4000)) * interval '1 minute' END,
       t.payload
FROM tmp_alerts t
CROSS JOIN LATERAL (SELECT random() AS ack, random() AS res WHERE t.raised_at IS NOT NULL) r
ORDER BY t.raised_at;

-- Une alerte résolue ne peut pas avoir été acquittée après sa résolution : on corrige
UPDATE iot.alerts SET acknowledged_at = resolved_at WHERE acknowledged_at > resolved_at AND alert_id % 4 <> 0;

ANALYZE;
