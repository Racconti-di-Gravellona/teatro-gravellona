#!/bin/sh
# Genera miniature/ a partire dalle foto originali in locandine/.
# Rifà solo le miniature mancanti o più vecchie dell'originale;
# con -f le rifà tutte. Usa sips, incluso in macOS.
set -eu

cd "$(dirname "$0")"
LATO=800      # lato lungo, in pixel
QUALITA=70    # qualità JPEG, 0-100

mkdir -p miniature
fatte=0
for foto in locandine/*.jpg; do
    mini="miniature/${foto##*/}"
    if [ "${1:-}" != "-f" ] && [ -f "$mini" ] && [ ! "$foto" -nt "$mini" ]; then
        continue
    fi
    sips -Z "$LATO" -s formatOptions "$QUALITA" "$foto" --out "$mini" >/dev/null
    fatte=$((fatte + 1))
done
echo "Miniature generate: $fatte"
