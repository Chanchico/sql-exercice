#!/usr/bin/env bash   
set -euo pipefail
set -a 
source .env
set +a 

DATE="${1:-}"

usage() {
  cat <<EOF
Usage: $(basename "$0") [OPTIONS]

Options:
    -h, --help         Afficher cette aide
    AAAA-MM-JJ         format de date 

EOF
}
if (( $# > 1 )); then
    echo "Trop d'arguments" >&2
    usage
    exit 2
fi

while [[ $# -gt 0 ]]; do
     case "$1" in
        -h|--help)
            usage
            exit 0
            ;;
        *)
            if [[ "$1" =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}$ ]]; then
                echo "date au bon format"
                docker compose exec -T postgres psql -U "$POSTGRES_USER" -d "$POSTGRES_DB" "SELECT departure_base_id AS base_id, COUNT(*) FROM ops.flights WHERE takeoff_at >= $1 takeoff_at <= $1 GROUP BY base_id LIMIT 10; 
                exit 0
            else
                echo "argument invalide : $1" >&2
                usage
                exit 2
            fi
            ;;
    esac
done