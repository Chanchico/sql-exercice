#!/usr/bin/env bash
# ---------------------------------------------------------------------------
# Rejoue, dans l'ordre, toutes les réponses commitées dans
#   exercices/niveau-XX-*/reponses/qYY.sql
# pour reconstruire l'état de la base atteint à la fin d'une question.
#
# Usage :
#   ./scripts/rejouer.sh                 -> rejoue toutes les réponses
#   ./scripts/rejouer.sh N1-Q03          -> rejoue jusqu'à N1-Q03 incluse
#   ./scripts/rejouer.sh --reset N2-Q05  -> réinitialise la base AVANT de rejouer
#
# Le script s'arrête à la première erreur SQL et indique le fichier fautif.
# ---------------------------------------------------------------------------
set -euo pipefail
cd "$(dirname "$0")/.."

RESET=0
if [[ "${1:-}" == "--reset" ]]; then RESET=1; shift; fi
CIBLE="${1:-}"

if [[ -n "$CIBLE" && ! "$CIBLE" =~ ^N([0-9]+)-Q([0-9]+)$ ]]; then
  echo "Format de cible invalide : '$CIBLE' (attendu : N1-Q03)"; exit 2
fi

(( RESET )) && ./scripts/reinitialiser.sh

CONTAINER=skyops-postgres
USER_DB=$(docker exec "$CONTAINER" printenv POSTGRES_USER)
DB=$(docker exec "$CONTAINER" printenv POSTGRES_DB)

cle() {  # exercices/niveau-01-bases/reponses/q03.sql -> 01-03 (clé de tri / comparaison)
  local f=$1 n q
  n=$(sed -E 's#.*/niveau-([0-9]+)-.*#\1#' <<<"$f")
  q=$(sed -E 's#.*/q([0-9]+)\.sql#\1#' <<<"$f")
  printf "%02d-%02d" "$((10#$n))" "$((10#$q))"
}

LIMITE="99-99"
if [[ -n "$CIBLE" ]]; then
  LIMITE=$(printf "%02d-%02d" "${BASH_REMATCH[1]}" "${BASH_REMATCH[2]}")
fi

mapfile -t FICHIERS < <(ls exercices/niveau-*/reponses/q*.sql 2>/dev/null | sort -V)
if (( ${#FICHIERS[@]} == 0 )); then echo "Aucune réponse à rejouer."; exit 0; fi

n=0
for f in "${FICHIERS[@]}"; do
  [[ "$(cle "$f")" > "$LIMITE" ]] && break
  echo "-> $f"
  if ! docker exec -i "$CONTAINER" psql -q -X -v ON_ERROR_STOP=1 -U "$USER_DB" -d "$DB" -o /dev/null < "$f"; then
    echo "ÉCHEC dans $f : corrigez ce fichier (et commitez) avant de continuer."; exit 1
  fi
  n=$((n + 1))
done
SUFFIXE=""
[[ -n "$CIBLE" ]] && SUFFIXE=" jusqu'à $CIBLE"
echo "OK : $n fichier(s) rejoué(s)$SUFFIXE."
