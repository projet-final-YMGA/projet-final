#!/usr/bin/env bash
set -euo pipefail

cd -- "$(dirname -- "$0")"
rapport=$(bash ./stats.sh site)

printf '%s\n' "$rapport" |
  sed -E 's/^(IP la plus active *: *).*/\1Masquée/; s/^(Page la plus demandée *: *[^?]*)\?.*/\1/' |
  docker exec -i site sh -c '
    set -e
    fichier=$(mktemp /var/www/html/.stats.XXXXXX)
    trap '\''rm -f "$fichier"'\'' EXIT
    cat > "$fichier"
    chmod 644 "$fichier"
    mv -f "$fichier" /var/www/html/stats.txt
  '