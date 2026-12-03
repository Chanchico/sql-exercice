#!/usr/bin/env bash
# ---------------------------------------------------------------------------
# Régénère db/init/02_data.sql.gz à partir de db/generator/generate_data.sql.
# À n'utiliser QUE si l'on modifie volontairement le jeu de données.
# Les données figées (02_data.sql.gz) sont la référence : elles garantissent
# que la base est strictement identique sur tous les PC.
# Prérequis : la stack tourne (docker compose up -d).
# ---------------------------------------------------------------------------
set -euo pipefail
cd "$(dirname "$0")/.."

CONTAINER=skyops-postgres
USER_DB=$(docker exec "$CONTAINER" printenv POSTGRES_USER)
TMP_DB=skyops_generation

echo "-> Base temporaire $TMP_DB"
docker exec "$CONTAINER" psql -q -U "$USER_DB" -d postgres -c "DROP DATABASE IF EXISTS $TMP_DB" -c "CREATE DATABASE $TMP_DB"

echo "-> Schéma + génération (environ 10 s)"
docker exec -i "$CONTAINER" psql -q -v ON_ERROR_STOP=1 -U "$USER_DB" -d "$TMP_DB" < db/init/01_schema.sql > /dev/null
docker exec -i "$CONTAINER" psql -q -v ON_ERROR_STOP=1 -U "$USER_DB" -d "$TMP_DB" < db/generator/generate_data.sql > /dev/null

echo "-> Export des données"
docker exec "$CONTAINER" pg_dump -U "$USER_DB" -d "$TMP_DB" --data-only --no-owner --no-privileges 2>/dev/null \
  | gzip -9 > db/init/02_data.sql.gz

docker exec "$CONTAINER" psql -q -U "$USER_DB" -d postgres -c "DROP DATABASE $TMP_DB"
echo "OK : db/init/02_data.sql.gz régénéré ($(du -h db/init/02_data.sql.gz | cut -f1))."
echo "Pensez à lancer ./scripts/reinitialiser.sh pour recharger la base."
