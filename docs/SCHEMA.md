# La base SkyOps

SkyOps centralise l'activité de plusieurs **opérateurs de drones** (logistique, secours, agriculture, cartographie)
en France, en Suisse et en Belgique, ainsi que les **objets connectés** installés sur leurs bases.
Période d'activité couverte : **du 1er janvier 2025 au 30 juin 2026**.

- Constructeurs et modèles : **marques réelles** (DJI, Parrot, Skydio, Autel, Quantum-Systems, Wingtra, Delair…),
  avec des caractéristiques **proches des fiches techniques mais approximatives**.
- Opérateurs, pilotes, clients, missions et vols : **fictifs**.
- Lieux (villes, coordonnées GPS, aéroports) et règles (licences européennes A1/A2/A3/STS, plafond de 120 m) : réels.

> ⚠️ Comme dans une vraie entreprise, **les données ne sont pas parfaites** : doublons, incohérences, trous
> dans les séries temporelles… Les débusquer fera partie des exercices avancés.

## Organisation

Trois schémas. Le `search_path` de la base est `fleet, ops, iot, public` : on peut écrire `drones`
au lieu de `fleet.drones`. Le fuseau horaire de la base est `Europe/Paris`.

```
fleet  (référentiel)                ops  (activité)                 iot  (objets connectés)
├── manufacturers                   ├── missions                    ├── gateways
├── drone_models                    ├── flights                     ├── devices
├── firmware_versions               ├── incidents                   ├── sensor_readings
├── organizations                   ├── maintenance_records         ├── telemetry  (partitionnée)
├── bases                           └── no_fly_zones                └── alerts
├── drones
├── firmware_installs
├── pilots
├── pilot_qualifications
├── sensor_types
└── drone_sensors
```

## Relations principales

```
manufacturers 1─n drone_models 1─n drones n─1 bases n─1 organizations ─┐ (parent_id : hiérarchie)
                       │              │                     │         └─┘
                       │              │                     └─ gateways 1─n devices 1─n sensor_readings
                       └─ firmware_versions ─ firmware_installs (historique des mises à jour)

organizations 1─n pilots ─┐ (supervisor_id : hiérarchie)        pilots n─n drone_models  (pilot_qualifications)
                          └─┘
organizations 1─n missions 1─n flights n─1 drones
                                  │  └─ n─1 pilots (NULL = vol autonome)
                                  ├─ 1─n incidents
                                  └─ 1─n telemetry (1 point par minute de vol)

drones 1─n maintenance_records      drones / devices 1─n alerts
```

## Schéma `fleet`

### `manufacturers` — constructeurs
| colonne | type | description |
|---|---|---|
| manufacturer_id | integer | clé primaire |
| name | text | nom (unique) |
| country_code | char(2) | pays (ISO 3166) |
| founded_year | smallint | année de création |
| website | text | site web (peut être NULL) |

### `drone_models` — modèles de drones
| colonne | type | description |
|---|---|---|
| model_id | integer | clé primaire |
| manufacturer_id | integer | → manufacturers |
| name | text | nom commercial |
| category | enum `drone_category` | `multirotor`, `fixed_wing`, `vtol`, `hybrid` |
| release_date | date | date de sortie |
| weight_kg | numeric | masse à vide |
| max_payload_kg | numeric | charge utile maximale |
| max_flight_time_min | smallint | autonomie maximale (minutes) |
| max_speed_kmh | smallint | vitesse maximale |
| price_eur | numeric | prix indicatif (peut être NULL) |
| specs | jsonb | caractéristiques libres (rotors, caméra, capteurs…) |

### `firmware_versions` — versions logicielles par modèle
`firmware_id`, `model_id` → drone_models, `version` (texte au format `majeur.mineur.correctif`, ex. `1.12.0`),
`released_at` (timestamptz), `is_critical` (boolean), `changelog`.

### `organizations` — opérateurs
`organization_id`, `parent_id` → organizations (NULL = maison mère), `name`, `org_type`
(enum : `company`, `public`, `research`, `ngo`), `country_code`, `created_on`.

### `bases` — bases d'opération
`base_id`, `organization_id`, `name`, `city`, `country_code`, `latitude`, `longitude`, `opened_on`,
`closed_on` (NULL = ouverte).

### `drones` — la flotte
| colonne | type | description |
|---|---|---|
| drone_id | integer | clé primaire |
| serial_number | text | numéro de série (unique) |
| model_id | integer | → drone_models |
| base_id | integer | → bases (base d'affectation) |
| nickname | text | surnom (souvent NULL) |
| acquired_on | date | date d'acquisition |
| status | enum `drone_status` | `active`, `maintenance`, `retired`, `lost` |
| retired_on | date | date de retrait (si retiré ou perdu) |
| current_firmware_id | integer | → firmware_versions (version actuellement installée) |

### `firmware_installs` — historique des installations
`drone_id`, `firmware_id`, `installed_at`.

### `pilots` — télépilotes
| colonne | type | description |
|---|---|---|
| pilot_id | integer | clé primaire |
| organization_id | integer | → organizations |
| supervisor_id | integer | → pilots (responsable ; NULL = chef pilote) |
| first_name, last_name | text | prénom, nom |
| email | text | unique |
| phone | text | formats hétérogènes, peut être NULL |
| birth_date, hired_on, left_on | date | naissance, embauche, départ (NULL = toujours en poste) |
| license_level | enum `license_level` | `A1`, `A2`, `A3`, `STS-01`, `STS-02`, `LUC` |
| certifications | text[] | ex. `{bvlos,night_flight}` |

### `pilot_qualifications` — qualification d'un pilote sur un modèle
`pilot_id`, `model_id`, `qualified_on`, `expires_on`.

### `sensor_types` / `drone_sensors` — capteurs embarqués
`sensor_types` : `sensor_type_id`, `code`, `label`, `unit`, `min_value`, `max_value`.
`drone_sensors` : `drone_id`, `sensor_type_id`, `installed_on`, `removed_on` (NULL = toujours monté).

## Schéma `ops`

### `missions`
| colonne | type | description |
|---|---|---|
| mission_id | integer | clé primaire |
| code | text | ex. `M-2503-0412` (unique) |
| organization_id | integer | → organizations |
| mission_type | enum | `delivery`, `inspection`, `surveillance`, `mapping`, `agriculture`, `search_rescue` |
| priority | smallint | 1 (la plus urgente) à 5 |
| client_name | text | client (peut être NULL) |
| planned_window | tstzrange | créneau prévu, ex. `["2025-03-04 08:00+01","2025-03-04 14:00+01")` |
| budget_eur | numeric | peut être NULL |
| status | enum | `planned`, `in_progress`, `completed`, `cancelled` |
| created_at | timestamptz | date de création de la mission |

### `flights` — vols
| colonne | type | description |
|---|---|---|
| flight_id | bigint | clé primaire |
| mission_id | integer | → missions (NULL = vol d'entraînement / de test) |
| drone_id | integer | → drones |
| pilot_id | integer | → pilots (NULL = vol autonome) |
| departure_base_id, arrival_base_id | integer | → bases (arrivée NULL si le drone n'est pas revenu) |
| takeoff_at, landing_at | timestamptz | décollage, atterrissage (NULL si crash) |
| distance_km | numeric | distance parcourue |
| max_altitude_m | numeric | altitude maximale atteinte |
| battery_start_pct, battery_end_pct | smallint | batterie au départ / à l'arrivée |
| payload_kg | numeric | charge transportée |
| weather | jsonb | ex. `{"wind_kmh": 12.4, "temp_c": 8.1, "condition": "rain", "visibility_km": 6.2}` (clés parfois absentes) |
| status | enum | `completed`, `aborted`, `crashed` |

### `incidents`
`incident_id`, `flight_id`, `occurred_at`, `severity` (enum `low`, `medium`, `high`, `critical`), `category`,
`description`, `damage_eur`, `reported_by` → pilots.

### `maintenance_records`
`maintenance_id`, `drone_id`, `maint_type` (enum `preventive`, `corrective`, `inspection`, `firmware`,
`battery_replacement`), `started_at`, `ended_at` (NULL = en cours), `technician`, `labor_cost_eur`,
`parts` (jsonb : `[{"part": "propeller", "qty": 4, "unit_price": 12.5}, …]`), `notes`.

### `no_fly_zones` — zones d'interdiction de vol
`zone_id`, `name`, `reason`, `center_lat`, `center_lon`, `radius_m`, `max_altitude_m` (NULL = interdiction totale),
`active_period` (tstzrange, borne supérieure infinie = permanente).

## Schéma `iot`

### `gateways` — passerelles réseau des bases
`gateway_id`, `base_id`, `serial`, `ip_address` (inet), `installed_at`, `last_seen_at`.

### `devices` — équipements au sol
`device_id`, `gateway_id`, `device_type` (enum `weather_station`, `charging_pad`, `hangar_sensor`, `radar`, `camera`),
`mac_address` (macaddr), `installed_at`, `removed_at`, `metadata` (jsonb).

### `sensor_readings` — mesures des équipements (toutes les 12 h)
`device_id`, `recorded_at`, `metric` (`temperature_c`, `humidity_pct`, `wind_kmh`, `power_kw`, `detections`,
`uptime_pct`), `value`. Une ligne = une mesure d'une métrique (format « long »).

### `telemetry` — télémétrie des vols (≈ 275 000 lignes)
`flight_id`, `recorded_at`, `latitude`, `longitude`, `altitude_m`, `speed_kmh`, `heading_deg`, `battery_pct`,
`signal_dbm`. Table **partitionnée par trimestre** (`telemetry_2025q1`, …, `telemetry_default`).

### `alerts`
`alert_id`, `source` (enum `drone` / `device`), `drone_id` **ou** `device_id` (exactement un des deux),
`code` (ex. `BATTERY_LOW`, `ALTITUDE_LIMIT`, `OFFLINE`…), `level` (même enum que la sévérité des incidents),
`raised_at`, `acknowledged_at`, `resolved_at`, `payload` (jsonb).

## Volumétrie approximative

| table | lignes |
|---|---|
| drones | 420 |
| pilots | 163 |
| missions | 1 600 |
| flights | ≈ 6 500 |
| telemetry | ≈ 275 000 |
| sensor_readings | ≈ 310 000 |
