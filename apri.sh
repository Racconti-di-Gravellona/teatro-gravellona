#!/bin/sh
# Apre le locandine ricostruite in un server locale.
# Serve perché i caratteri (file .woff2 in assets/fonts) non si caricano
# aprendo la pagina con doppio clic: Chrome blocca i font da file://.
set -e

cd "$(dirname "$0")"
PORTA=8765
PAGINA="http://localhost:$PORTA/locandine-html/"

python3 -m http.server "$PORTA" >/dev/null 2>&1 &
SERVER=$!
trap 'kill $SERVER 2>/dev/null' EXIT INT TERM

sleep 1
open "$PAGINA"
echo "Locandine su $PAGINA  (Ctrl+C per chiudere il server)"
wait $SERVER
