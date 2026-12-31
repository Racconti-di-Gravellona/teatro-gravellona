# Locandine ricostruite in HTML

Le locandine della Compagnia Teatrale Gravellonese esistono in archivio solo
come **foto di bacheca** (`locandine/`): immagini inclinate, con riflessi del
plexiglas, illeggibili a stampa. Qui sono **rifatte in tipografia**: una sola
pagina HTML che compone il manifesto leggendo un file JSON, in formato
stampabile.

- `locandina.html` — la pagina che compone il manifesto
- `../index.html` — la home, con la galleria delle locandine
- `../dati/*.json` — i dati: titolo, cast, tecnici, colori
- `../assets/locandina.css` — il foglio di stile comune
- `../assets/fonts/` — i caratteri (licenze in `../assets/fonts/LICENZE.md`)

## Come si guarda

I font sono file locali: aprendo le pagine con doppio clic, Chrome li blocca e
il manifesto appare con i caratteri di ripiego (e il JSON non viene letto).

```sh
cd .. && ./apri.sh
```

Sul sito pubblicato (GitHub Pages) il problema non esiste.

## Come si aggiunge una locandina

1. **Partire dall'OCR della foto**, non dall'occhio nudo. Tutte le foto di
   `locandine/` sono già passate una volta per macOS Vision: il testo sta in
   `documenti/ocr/locandine/<foto>.txt`. Si legge quello e si ricopia nei
   campi del JSON.
2. **Verificare sull'immagine solo i nomi propri**, che l'OCR sbaglia dove la
   carta è lucida o la prospettiva forte («ABRARDI» per Abbradi, «MAGNACHI»
   per Magnaghi). Non si aggiunge nulla che non sia stampato sul manifesto.
3. Scrivere `dati/<anno>-<mese>_<titolo>.json` (vedi lo schema sotto).
4. Aggiungere una voce in `../index.html` (una `figure` come le altre, nella
   sezione «Locandine ricostruite»).

Nient'altro: la pagina non va toccata.

## L'OCR delle locandine

Una passata sola, il 16/11/2026, su tutte le foto con Vision (`ocr.sh` del
progetto madre):

```sh
../ocr/.build/vision_ocr documenti/ocr/locandine locandine/*.jpg
```

Gli `.txt` sono in `documenti/ocr/locandine/`, uno per foto, con `_qc.tsv`
per le pagine da rivedere. Sono un indice di lettura, non una fonte: servono
a non ricominciare ogni volta da capo, ma il nome proprio si conferma
sull'immagine. Le foto restano fuori da git, i testi OCR no.

## Lo schema JSON

```json
{
  "id": "due-dozzine-1995",
  "layout": "semplice",
  "colori": { "sfondo": "#8c2b23", "testo": "#f6efe1" },
  "teatro": "SAN FAUSTINO",
  "luogo": "Gravellona Lomellina",
  "data": "21 - 22 ottobre 1995",
  "ora": "ore 21.15",
  "compagnia": ["Compagnia", "Teatrale", "Gravellonese"],
  "presenta": "presenta",
  "titolo": { "righe": ["Due dozzine", "Rose scarlatte"], "coda": "di" },
  "autore": "di Aldo De Benedetti",
  "descrizione": "Commedia brillante in tre atti",
  "blocchi": [ … ],
  "scheda": { … }
}
```

| campo | obbligatorio | cosa è |
|---|---|---|
| `id` | sì | nome del file, usato in `locandina.html?p=` |
| `layout` | no | `semplice` (manifesti corti) o `fitto` (1996-97, più blocchi e corpo minore) |
| `colori.sfondo` / `colori.testo` | sì | i due colori del manifesto, in esadecimale |
| `teatro`, `luogo` | sì | testata: nome del teatro e paese |
| `data`, `ora` | no | riga della data (in maiuscolo la mette il CSS) e orario |
| `compagnia` | sì | le righe dentro il nastro (di solito tre) |
| `presenta` | no | la parola sotto il nastro |
| `titolo.righe` | sì | una riga per ogni riga del titolo |
| `titolo.coda` | no | parola in corsivo in coda alla prima riga (il «di» di *Due dozzine di*) |
| `titolo.largo` | no | `true` per il titolo in tondo spaziato (Al Paradis) |
| `titolo.stile` | no | `cond` per il titolo in neretto condensato (Inferno 2000) |
| `titolo.spaziato` | no | `true` per il titolo serif molto spaziato (Tredici a tavola) |
| `autore` | no | riga in grassetto corsivo sotto il titolo |
| `descrizione` | no | il genere («Commedia brillante in tre atti») |
| `blocchi` | no | elenco dei blocchi, nell'ordine in cui compaiono |
| `scheda` | no | i dati della scheda che sta sotto il manifesto, fuori stampa |
| `prefisso` | no | come si apre la testata: `Teatro` (predefinito) o `Cinema teatro` |
| `sottotitolo` | no | riga sotto il paese («Polisportiva Gravellonese», 1984) |
| `augurio` | no | righe sopra la testata: `{righe, font, allinea, corpo}` (Tredici a tavola) |
| `anno` | no | anno ripetuto ai due lati della data (1984) |
| `nastro` | no | `false` per i manifesti senza il logo (Inferno 2000) |
| `corpoFitto` | no | corpo base delle locandine `fitto`, da abbassare se il testo sborda (3,9) |
| `formato` | no | `{"latoLungo": 297, "latoCorto": 232}` per un foglio diverso |

Nel testo dei blocchi valgono due convenzioni: `**parola**` diventa grassetto
(il cognome, di solito) e `<br>` va a capo.

### I blocchi

| `tipo` | campi | resa |
|---|---|---|
| `filo` | — | riga divisoria |
| `cast` | `etichetta`, `bordo`, `stile`, `voci` o `gruppi` | elenco attori: `diagonale` (uno per riga a scalare, come nel 1995) o `colonne` (con `sfalsate: true` per la colonna di mezzo più in alto) |
| `riga` | `testo` | riga di nomi in linea («I giovani: …») |
| `regia` | `prima`, `nome`, `poi`, `attaccata` | «Regia di **Nome**», con `attaccata` se il filetto va a contatto |
| `tecnici` | `etichetta`, `colonne` (2 o 3), `voci` | nomi semplici, oppure coppie `{chi, cosa}` |
| `fornitore` | `righe` | righe di servizio in coda (costumi, collaborazioni) |
| `prevendita` | `sinistra`, `prezzo`, `aCapo` | riga finale con biglietteria e prezzo; `aCapo` li impila |
| `testo` | `testo` o `righe`, `allinea`, `font`, `corpo`, `forte`, `maiuscolo`, `spaziato` | riga libera (auguri, intestazioni, accompagnamento musicale) |
| `personaggi` | `etichetta`, `bordo`, `colonne` (1 o 2), `voci: [{chi, cosa}]` | personaggio a sinistra in corsivo, interprete a destra in neretto |
| `testata` | — | la testata messa in mezzo ai blocchi, se deve stare dopo l'augurio |

## Il formato del foglio

I manifesti originali **non sono A4**: sono più larghi in proporzione. Il
foglio è parametrico:

| variabile | cosa è | valore |
|---|---|---|
| `--foglio-l` | lato lungo (quello di un A4) | 297 mm |
| `--foglio-c` | lato corto, misurato sulla foto | 232 mm |
| `--margine-lato` | margine destro e sinistro | 23 mm |

Il lato corto viene dalla foto della Due dozzine (il manifesto sta in un
rettangolo di circa 880 × 690 pixel, rapporto 0,78). Il `@page` è dichiarato
in `locandina.html`; per una locandina di formato diverso si mette `formato`
nel JSON.

## Come si stampa

**Stampa → margini «Nessuno», «Grafica di sfondo» attiva.** Il foglio non è
A4: o si stampa su un formato che lo contenga (A3, poi si taglia), oppure si
sceglie «Adatta alla pagina» per farlo entrare in un A4 — viene ridotto a
circa il 90%, restando in proporzione. Al 100% su A4 si perde ai lati.

Da terminale:

```sh
"/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" --headless \
  --print-to-pdf=due-dozzine.pdf --no-pdf-header-footer \
  "http://localhost:8000/locandine-html/locandina.html?p=due-dozzine-1995"
```

## Caratteri

Sostituti liberi dei caratteri con cui sono state composte le locandine
originali (suite Microsoft): Tinos per Times New Roman, Anton per Impact,
Istok Web per Arial/Trebuchet. Dettagli e licenze in
`../assets/fonts/LICENZE.md`.

## Il nastro della compagnia

È il logo vettoriale della compagnia (`../assets/nastro-compagnia.svg`), di
cui `locandina.html` incorpora il solo tracciato del nastro; le parole
«Compagnia Teatrale Gravellonese» sono testo HTML sovrapposto, così prendono
il colore del manifesto e restano nitide in stampa. Le righe si cambiano dal
campo `compagnia` del JSON.

## Regole

- Una locandina ricostruita **non sostituisce la foto**: la foto resta
  l'originale d'archivio. Nella scheda si indica sempre da quale file viene.
- I diritti delle locandine restano degli autori e degli organizzatori (vedi
  `../README.md`): la ricostruzione è memoria locale, non contenuto da
  distribuire.
- Se un dato manca, si lascia vuoto e si segnala: meglio un manifesto
  incompleto che un dato inventato.
