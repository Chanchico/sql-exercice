#!/usr/bin/env bash
set -euo pipefail

usage() {
	cat <<EOF
Usage: $(basename "$0") [OPTIONS]

Options:
    -h, --help         Afficher cette aide
    AAAA-MM-JJ         format de date 

EOF
}

# Retourne 2 si n'y a pas un seul argument
if (($# != 1)); then
	echo "1 seul argument est nécessaire" >&2
	exit 2
fi

if [[ "$1" == -h || "$1" == --help ]]; then
	usage
	exit 0
fi

if [[ ! "$1" =~ ^([0-9]{4})-([0-9]{2})-([0-9]{2})$ ]]; then
	echo "Mauvais format de date" >&2
	exit 2
fi

if ! date -d "$1" >/dev/null 2>&1; then
	echo "Cette date n'existe pas" >&2
	exit 2
fi

month="${BASH_REMATCH[2]}"
day="${BASH_REMATCH[3]}"

# Retirer le zéro initial pour la comparaison numérique
month=$((10#$month))
day=$((10#$day))

if ! ((month >= 1 && month <= 12 && day >= 1 && day <= 31)); then

	echo "Cette date n'existe pas" >&2
	exit 2
fi

if ! docker exec skyops-postgres true 2>/dev/null; then
	echo "Erreur : le conteneur postgres ne tourne pas." >&2
	exit 1
fi

docker exec -i skyops-postgres sh -c '
    exec psql --csv \
        -U "$POSTGRES_USER" \
        -d "$POSTGRES_DB" \
        -v ON_ERROR_STOP=1 \
        -v d="$1"
' _ "$1" <<'SQL'
SELECT
    departure_base_id AS base_id,
    COUNT(*) AS nb_vols
FROM ops.flights
WHERE
    (takeoff_at AT TIME ZONE 'Europe/Paris')::date = :'d'
GROUP BY
    departure_base_id
ORDER BY
    nb_vols DESC, base_id;
SQL

exit 0
