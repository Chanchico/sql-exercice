#!/usr/bin/env bash
# ---------------------------------------------------------------------------
# Remet la base dans son état d'origine : supprime les volumes Docker puis
# relance la stack. Le schéma et les données de db/init/ sont rechargés.
# ATTENTION : tout ce qui n'est pas commité dans Git est perdu (c'est voulu).
# ---------------------------------------------------------------------------
set -euo pipefail
cd "$(dirname "$0")/.."

docker compose down -v
docker compose up -d

./scripts/attendre_init.sh
echo "Base prête. pgAdmin : http://localhost:5050"
