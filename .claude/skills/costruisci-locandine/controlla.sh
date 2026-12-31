#!/bin/sh
# Controlla e fotografa le locandine ricostruite.
# Uso: controlla.sh [cartella_screenshot]   (predefinita: una temporanea)
# Per ogni dati/*.json stampa:  RIS <id> fondo=<px liberi in basso> larghi=<testi che toccano i lati>
# fondo < 25 = sfora o tocca il bordo; fondo > 120 = corpoFitto da alzare.
set -eu
RADICE=$(cd "$(dirname "$0")/../../.." && pwd)
OUT=${1:-$(mktemp -d)}; mkdir -p "$OUT"; OUT=$(cd "$OUT" && pwd)
CHROME="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
PORTA=8766
cd "$RADICE"
IDS=$(ls dati/*.json | sed 's/.*\//"/; s/\.json/"/' | paste -sd, -)
cat > _misura.html <<H
<!doctype html><body><pre id="out"></pre><script>
for(const id of [$IDS]){
const f=document.createElement('iframe');f.style.cssText='width:1000px;height:1400px';f.src='locandine-html/locandina.html?p='+id;document.body.append(f);
setTimeout(()=>{const d=f.contentDocument,l=d.getElementById('foglio'),r=l.getBoundingClientRect();
const b=Math.max(...[...l.children].map(c=>c.getBoundingClientRect().bottom));
const larghi=[...l.querySelectorAll('p,h1,li,span')].filter(e=>{const g=d.createRange();g.selectNodeContents(e);const q=g.getBoundingClientRect();return q.width&&(q.left<r.left+10||q.right>r.right-10)}).map(e=>e.textContent.slice(0,25));
out.textContent+='RIS '+id+' fondo='+Math.round(r.bottom-b)+' larghi='+larghi.join('|')+'\n'},8000)}
</script>
H
python3 -I -m http.server "$PORTA" --bind 127.0.0.1 -d "$RADICE" >/dev/null 2>&1 &
SERVER=$!
trap 'kill $SERVER 2>/dev/null; rm -f "$RADICE/_misura.html"' EXIT INT TERM
sleep 1
"$CHROME" --headless=new --virtual-time-budget=25000 --dump-dom "http://127.0.0.1:$PORTA/_misura.html" 2>/dev/null | grep -o 'RIS [a-z].*'
for f in dati/*.json; do
  i=$(basename "$f" .json)
  "$CHROME" --headless=new --hide-scrollbars --window-size=1000,1170 --virtual-time-budget=9000 \
    --screenshot="$OUT/$i.png" "http://127.0.0.1:$PORTA/locandine-html/locandina.html?p=$i" 2>/dev/null
done
echo "Screenshot in $OUT"
