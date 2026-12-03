-- =====================================================================
--  SkyOps : base de données d'exploitation de flottes de drones & IoT
--  Fichier 01 : schéma (types, tables, contraintes, index)
--  PostgreSQL 16
-- =====================================================================

-- Trois schémas logiques :
--   fleet : le référentiel (constructeurs, modèles, drones, pilotes, bases...)
--   ops   : l'activité (missions, vols, incidents, maintenance, zones interdites)
--   iot   : les objets connectés et les séries temporelles (télémétrie, capteurs, alertes)
CREATE SCHEMA IF NOT EXISTS fleet;
CREATE SCHEMA IF NOT EXISTS ops;
CREATE SCHEMA IF NOT EXISTS iot;

-- Les trois schémas sont accessibles sans préfixe dans la base.
DO $$
BEGIN
    EXECUTE format('ALTER DATABASE %I SET search_path = fleet, ops, iot, public', current_database());
    EXECUTE format('ALTER DATABASE %I SET timezone = %L', current_database(), 'Europe/Paris');
END $$;
SET search_path = fleet, ops, iot, public;
SET timezone = 'Europe/Paris';

-- ---------------------------------------------------------------------
--  Types énumérés
-- ---------------------------------------------------------------------
CREATE TYPE fleet.drone_category   AS ENUM ('multirotor', 'fixed_wing', 'vtol', 'hybrid');
CREATE TYPE fleet.drone_status     AS ENUM ('active', 'maintenance', 'retired', 'lost');
CREATE TYPE fleet.org_type         AS ENUM ('company', 'public', 'research', 'ngo');
CREATE TYPE fleet.license_level    AS ENUM ('A1', 'A2', 'A3', 'STS-01', 'STS-02', 'LUC');
CREATE TYPE ops.mission_type       AS ENUM ('delivery', 'inspection', 'surveillance', 'mapping', 'agriculture', 'search_rescue');
CREATE TYPE ops.mission_status     AS ENUM ('planned', 'in_progress', 'completed', 'cancelled');
CREATE TYPE ops.flight_status      AS ENUM ('completed', 'aborted', 'crashed');
CREATE TYPE ops.severity_level     AS ENUM ('low', 'medium', 'high', 'critical');
CREATE TYPE ops.maintenance_type   AS ENUM ('preventive', 'corrective', 'inspection', 'firmware', 'battery_replacement');
CREATE TYPE iot.device_type        AS ENUM ('weather_station', 'charging_pad', 'hangar_sensor', 'radar', 'camera');
CREATE TYPE iot.alert_source       AS ENUM ('drone', 'device');

-- ---------------------------------------------------------------------
--  fleet : référentiel
-- ---------------------------------------------------------------------
CREATE TABLE fleet.manufacturers (
    manufacturer_id  integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name             text        NOT NULL UNIQUE,
    country_code     char(2)     NOT NULL,
    founded_year     smallint    CHECK (founded_year BETWEEN 1900 AND 2030),
    website          text
);

CREATE TABLE fleet.drone_models (
    model_id            integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    manufacturer_id     integer        NOT NULL REFERENCES fleet.manufacturers,
    name                text           NOT NULL,
    category            fleet.drone_category NOT NULL,
    release_date        date           NOT NULL,
    weight_kg           numeric(6,2)   NOT NULL CHECK (weight_kg > 0),
    max_payload_kg      numeric(6,2)   NOT NULL DEFAULT 0 CHECK (max_payload_kg >= 0),
    max_flight_time_min smallint       NOT NULL CHECK (max_flight_time_min > 0),
    max_speed_kmh       smallint       NOT NULL CHECK (max_speed_kmh > 0),
    price_eur           numeric(10,2),
    specs               jsonb          NOT NULL DEFAULT '{}'::jsonb,
    UNIQUE (manufacturer_id, name)
);

CREATE TABLE fleet.organizations (
    organization_id  integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    parent_id        integer REFERENCES fleet.organizations,
    name             text           NOT NULL UNIQUE,
    org_type         fleet.org_type NOT NULL,
    country_code     char(2)        NOT NULL,
    created_on       date           NOT NULL
);

CREATE TABLE fleet.bases (
    base_id          integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    organization_id  integer       NOT NULL REFERENCES fleet.organizations,
    name             text          NOT NULL UNIQUE,
    city             text          NOT NULL,
    country_code     char(2)       NOT NULL,
    latitude         numeric(9,6)  NOT NULL CHECK (latitude  BETWEEN -90  AND 90),
    longitude        numeric(9,6)  NOT NULL CHECK (longitude BETWEEN -180 AND 180),
    opened_on        date          NOT NULL,
    closed_on        date,
    CHECK (closed_on IS NULL OR closed_on > opened_on)
);

CREATE TABLE fleet.firmware_versions (
    firmware_id   integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    model_id      integer     NOT NULL REFERENCES fleet.drone_models,
    version       text        NOT NULL,            -- format « semver » : '1.12.0'
    released_at   timestamptz NOT NULL,
    is_critical   boolean     NOT NULL DEFAULT false,
    changelog     text,
    UNIQUE (model_id, version)
);

CREATE TABLE fleet.drones (
    drone_id             integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    serial_number        text               NOT NULL UNIQUE,
    model_id             integer            NOT NULL REFERENCES fleet.drone_models,
    base_id              integer            NOT NULL REFERENCES fleet.bases,
    nickname             text,
    acquired_on          date               NOT NULL,
    status               fleet.drone_status NOT NULL DEFAULT 'active',
    retired_on           date,
    current_firmware_id  integer            REFERENCES fleet.firmware_versions,
    CHECK (retired_on IS NULL OR retired_on >= acquired_on)
);

CREATE TABLE fleet.firmware_installs (
    drone_id      integer     NOT NULL REFERENCES fleet.drones,
    firmware_id   integer     NOT NULL REFERENCES fleet.firmware_versions,
    installed_at  timestamptz NOT NULL,
    PRIMARY KEY (drone_id, firmware_id)
);

CREATE TABLE fleet.pilots (
    pilot_id         integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    organization_id  integer             NOT NULL REFERENCES fleet.organizations,
    supervisor_id    integer             REFERENCES fleet.pilots,
    first_name       text                NOT NULL,
    last_name        text                NOT NULL,
    email            text                NOT NULL UNIQUE,
    phone            text,
    birth_date       date                NOT NULL,
    hired_on         date                NOT NULL,
    left_on          date,
    license_level    fleet.license_level NOT NULL,
    certifications   text[]              NOT NULL DEFAULT '{}',
    CHECK (supervisor_id IS DISTINCT FROM pilot_id),
    CHECK (left_on IS NULL OR left_on >= hired_on)
);

CREATE TABLE fleet.pilot_qualifications (
    pilot_id      integer NOT NULL REFERENCES fleet.pilots,
    model_id      integer NOT NULL REFERENCES fleet.drone_models,
    qualified_on  date    NOT NULL,
    expires_on    date    NOT NULL,
    PRIMARY KEY (pilot_id, model_id),
    CHECK (expires_on > qualified_on)
);

CREATE TABLE fleet.sensor_types (
    sensor_type_id  integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    code            text    NOT NULL UNIQUE,
    label           text    NOT NULL,
    unit            text,
    min_value       numeric,
    max_value       numeric
);

CREATE TABLE fleet.drone_sensors (
    drone_id        integer NOT NULL REFERENCES fleet.drones,
    sensor_type_id  integer NOT NULL REFERENCES fleet.sensor_types,
    installed_on    date    NOT NULL,
    removed_on      date,
    PRIMARY KEY (drone_id, sensor_type_id, installed_on),
    CHECK (removed_on IS NULL OR removed_on >= installed_on)
);

-- ---------------------------------------------------------------------
--  ops : activité
-- ---------------------------------------------------------------------
CREATE TABLE ops.missions (
    mission_id       integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    code             text               NOT NULL UNIQUE,
    organization_id  integer            NOT NULL REFERENCES fleet.organizations,
    mission_type     ops.mission_type   NOT NULL,
    priority         smallint           NOT NULL CHECK (priority BETWEEN 1 AND 5),  -- 1 = la plus urgente
    client_name      text,
    planned_window   tstzrange          NOT NULL,
    budget_eur       numeric(12,2),
    status           ops.mission_status NOT NULL,
    created_at       timestamptz        NOT NULL
);

CREATE TABLE ops.flights (
    flight_id          bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    mission_id         integer       REFERENCES ops.missions,       -- NULL = vol d'entraînement / test
    drone_id           integer       NOT NULL REFERENCES fleet.drones,
    pilot_id           integer       REFERENCES fleet.pilots,       -- NULL = vol autonome
    departure_base_id  integer       NOT NULL REFERENCES fleet.bases,
    arrival_base_id    integer       REFERENCES fleet.bases,        -- NULL si le drone n'est pas revenu
    takeoff_at         timestamptz   NOT NULL,
    landing_at         timestamptz,                                 -- NULL si crash
    distance_km        numeric(8,2),
    max_altitude_m     numeric(7,1),
    battery_start_pct  smallint      CHECK (battery_start_pct BETWEEN 0 AND 100),
    battery_end_pct    smallint      CHECK (battery_end_pct   BETWEEN 0 AND 100),
    payload_kg         numeric(6,2)  NOT NULL DEFAULT 0,
    weather            jsonb,
    status             ops.flight_status NOT NULL,
    CHECK (landing_at IS NULL OR landing_at > takeoff_at)
);

CREATE TABLE ops.incidents (
    incident_id   integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    flight_id     bigint             NOT NULL REFERENCES ops.flights,
    occurred_at   timestamptz        NOT NULL,
    severity      ops.severity_level NOT NULL,
    category      text               NOT NULL,
    description   text,
    damage_eur    numeric(10,2),
    reported_by   integer            REFERENCES fleet.pilots
);

CREATE TABLE ops.maintenance_records (
    maintenance_id  integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    drone_id        integer              NOT NULL REFERENCES fleet.drones,
    maint_type      ops.maintenance_type NOT NULL,
    started_at      timestamptz          NOT NULL,
    ended_at        timestamptz,
    technician      text                 NOT NULL,
    labor_cost_eur  numeric(10,2)        NOT NULL DEFAULT 0,
    parts           jsonb                NOT NULL DEFAULT '[]'::jsonb,   -- [{"part":..,"qty":..,"unit_price":..}]
    notes           text,
    CHECK (ended_at IS NULL OR ended_at >= started_at)
);

CREATE TABLE ops.no_fly_zones (
    zone_id         integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name            text          NOT NULL,
    reason          text          NOT NULL,
    center_lat      numeric(9,6)  NOT NULL,
    center_lon      numeric(9,6)  NOT NULL,
    radius_m        integer       NOT NULL CHECK (radius_m > 0),
    max_altitude_m  integer,                       -- NULL = interdiction totale
    active_period   tstzrange     NOT NULL
);

-- ---------------------------------------------------------------------
--  iot : objets connectés & séries temporelles
-- ---------------------------------------------------------------------
CREATE TABLE iot.gateways (
    gateway_id    integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    base_id       integer     NOT NULL REFERENCES fleet.bases,
    serial        text        NOT NULL UNIQUE,
    ip_address    inet        NOT NULL,
    installed_at  timestamptz NOT NULL,
    last_seen_at  timestamptz
);

CREATE TABLE iot.devices (
    device_id     integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    gateway_id    integer         NOT NULL REFERENCES iot.gateways,
    device_type   iot.device_type NOT NULL,
    mac_address   macaddr         NOT NULL UNIQUE,
    installed_at  timestamptz     NOT NULL,
    removed_at    timestamptz,
    metadata      jsonb           NOT NULL DEFAULT '{}'::jsonb
);

-- Télémétrie des vols : une ligne par minute de vol, partitionnée par trimestre.
CREATE TABLE iot.telemetry (
    flight_id    bigint       NOT NULL,
    recorded_at  timestamptz  NOT NULL,
    latitude     numeric(9,6) NOT NULL,
    longitude    numeric(9,6) NOT NULL,
    altitude_m   numeric(7,1) NOT NULL,
    speed_kmh    numeric(6,1) NOT NULL,
    heading_deg  smallint     NOT NULL CHECK (heading_deg BETWEEN 0 AND 359),
    battery_pct  numeric(5,2) NOT NULL,
    signal_dbm   smallint,
    PRIMARY KEY (flight_id, recorded_at)
) PARTITION BY RANGE (recorded_at);

CREATE TABLE iot.telemetry_2025q1 PARTITION OF iot.telemetry FOR VALUES FROM ('2025-01-01') TO ('2025-04-01');
CREATE TABLE iot.telemetry_2025q2 PARTITION OF iot.telemetry FOR VALUES FROM ('2025-04-01') TO ('2025-07-01');
CREATE TABLE iot.telemetry_2025q3 PARTITION OF iot.telemetry FOR VALUES FROM ('2025-07-01') TO ('2025-10-01');
CREATE TABLE iot.telemetry_2025q4 PARTITION OF iot.telemetry FOR VALUES FROM ('2025-10-01') TO ('2026-01-01');
CREATE TABLE iot.telemetry_2026q1 PARTITION OF iot.telemetry FOR VALUES FROM ('2026-01-01') TO ('2026-04-01');
CREATE TABLE iot.telemetry_2026q2 PARTITION OF iot.telemetry FOR VALUES FROM ('2026-04-01') TO ('2026-07-01');
CREATE TABLE iot.telemetry_default PARTITION OF iot.telemetry DEFAULT;

-- Mesures des capteurs au sol (modèle « clé / valeur » : une ligne = une métrique).
CREATE TABLE iot.sensor_readings (
    device_id    integer     NOT NULL REFERENCES iot.devices,
    recorded_at  timestamptz NOT NULL,
    metric       text        NOT NULL,
    value        numeric     NOT NULL,
    PRIMARY KEY (device_id, metric, recorded_at)
);

CREATE TABLE iot.alerts (
    alert_id         bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    source           iot.alert_source   NOT NULL,
    drone_id         integer            REFERENCES fleet.drones,
    device_id        integer            REFERENCES iot.devices,
    code             text               NOT NULL,
    level            ops.severity_level NOT NULL,
    raised_at        timestamptz        NOT NULL,
    acknowledged_at  timestamptz,
    resolved_at      timestamptz,
    payload          jsonb,
    CHECK ( (source = 'drone'  AND drone_id  IS NOT NULL AND device_id IS NULL)
         OR (source = 'device' AND device_id IS NOT NULL AND drone_id  IS NULL) ),
    CHECK (acknowledged_at IS NULL OR acknowledged_at >= raised_at),
    CHECK (resolved_at     IS NULL OR resolved_at     >= raised_at)
);

-- ---------------------------------------------------------------------
--  Index (volontairement incomplets : certains manquent exprès pour les
--  exercices d'optimisation des niveaux avancés)
-- ---------------------------------------------------------------------
CREATE INDEX ON fleet.drones (model_id);
CREATE INDEX ON fleet.drones (base_id);
CREATE INDEX ON fleet.pilots (organization_id);
CREATE INDEX ON ops.flights (drone_id);
CREATE INDEX ON ops.flights (mission_id);
CREATE INDEX ON ops.incidents (flight_id);
CREATE INDEX ON iot.alerts (raised_at);
