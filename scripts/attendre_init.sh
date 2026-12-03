#!/usr/bin/env bash
# Attend que le conteneur PostgreSQL ait fini de charger le schéma et les données.
set -euo pipefail
CONTAINER=skyops-postgres
echo -n "Chargement de la base"
for _ in $(seq 1 300); do
  logs=$(docker logs "$CONTAINER" 2>&1 || true)
  if grep -q "ERROR" <<<"$logs"; then
    echo; echo "Erreur pendant l'initialisation :"; grep -A3 "ERROR" <<<"$logs"; exit 1
  fi
  # Volume déjà initialisé ou initialisation terminée
  if grep -qE "init process complete|Skipping initialization" <<<"$logs" \
     && docker exec "$CONTAINER" pg_isready -q -h localhost 2>/dev/null; then
    echo " OK"; exit 0
  fi
  echo -n "."; sleep 2
done
echo; echo "Délai dépassé."; exit 1
