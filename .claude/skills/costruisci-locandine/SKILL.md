---
name: costruisci-locandine
description: Ricostruisce in HTML stampabile una locandina teatrale a partire dalla foto, riconoscendo il font del titolo (cambia a ogni manifesto), i colori, le sfumature e l'impaginazione. Usala quando c'è una nuova foto di locandina da rifare o una ricostruzione da correggere.
---

# Costruisci locandine

Ogni locandina è un file `dati/<titolo>-<anno>.json`, composto da
`locandine-html/locandina.html` con `assets/locandina.css`. Schema dei campi:
`locandine-html/LEGGIMI.md`.

## 1. Leggere la foto

- Testo di partenza: `documenti/ocr/locandine/<foto>.txt` (se c'è).
- Poi **guardare la foto** a 2400 px (`sips -Z 2400 foto.jpg --out /tmp/x.jpg`):
  nomi, ordine delle colonne, maiuscole. L'OCR mescola le colonne.
- Si trascrive ciò che è stampato, anche le grafie strane. Quello che non si
  legge si omette e si dice. Un anno che non è sul manifesto va in
  `scheda.dubbio`, non sul foglio.

## 2. Il font del titolo: si riconosce ogni volta

**Non riusare il font della locandina precedente.** Il titolo cambia a ogni
manifesto, e spesso anche testata e intestazioni.

1. Ritagliare il titolo dalla foto e guardarne: grazie o no, peso, tondo o
   corsivo, larghezza, forma di R, G, S, a, e l'andamento della linea di base
   (dritta, in salita, ad arco).
2. Scegliere 3-6 candidati liberi (OFL o GUST) e comporre **le parole del
   titolo** in una pagina di prova, in una cartella temporanea. Fotografarla
   con Chrome headless e confrontarla a occhio con il ritaglio.
3. Il vincitore va in `assets/fonts/`, con una riga in `LICENZE.md`, un
   `@font-face` e una regola `.locandina[data-id="<id>"] …` in
   `locandina.css`.

Già in casa (punto di partenza, non risposta automatica):

| nell'originale | qui | visto in |
|---|---|---|
| Helvetica / Arial | Heros | date, testate, cast 1984-2009 |
| Times neretto / corsivo | Tinos | Due dozzine, Commendatore, Süch, Vita da ladri |
| Cooper Black | Caprasimo | Magnacan |
| Hobo | Overlock 900 | Non ti conosco più |
| Broadway déco | Limelight | testata 1998 |
| Bookman neretto | Bonum | intestazioni 1998 |
| Tahoma | Open Sans | cast Magnacan |

Fonti: `cdn.jsdelivr.net/fontsource/fonts/<nome>@latest/latin-400-normal.woff2`,
`mirrors.ctan.org/fonts/tex-gyre/opentype/`.

## 3. Impaginazione

- Manifesto «classico» 1984-1999: campi fissi (testata, data, nastro, titolo)
  più `blocchi`.
- Impaginazione diversa: `"libero": true`, e tutto va nei `blocchi`
  (`testo`, `nastro`, `riquadro`, `cast`, `personaggi`, `tecnici`, `filo`).
- Nomi a scala: `cast` con `"stile": "scala"`.
- Formato stretto o largo: `"formato": {"latoLungo": 297, "latoCorto": 180}`.
- Colori presi dalla foto pensando alla carta, non alla luce: se l'originale è
  sbiadito, chiedere al curatore com'era.
- **Sfumature**: guardare da che parte vanno. Nei manifesti 2008-2009 sono
  fasce dal bianco (in alto) al colore (in basso), una per riquadro
  (`riquadro` con classe `sfumato`, colore in `--sfuma`). Su carta bianca
  mettere `--fondo: none`, altrimenti l'ombra predefinita la ingrigisce.

## 4. Regole fisse

- Il testo non tocca **mai** le righe orizzontali: spazio sopra e sotto ogni
  filetto e bordo.
- «Nome COGNOME» come sul manifesto: in JSON il cognome maiuscolo va tra `**`.
- La foto originale resta collegata (`scheda.locandina` e home).

## 5. Verifica

```sh
.claude/skills/costruisci-locandine/controlla.sh /tmp/locandine
```

Regolare `corpoFitto` finché `fondo` sta fra 25 e 120 e `larghi` è vuoto.
Poi **aprire ogni screenshot nuovo** e confrontarlo con la foto: la misura non
vede sovrapposizioni, righe attaccate o colori sbagliati. Se si tocca il CSS
comune, ricontrollare tutte le locandine.

## 6. Home e consegna

- Aggiungere la `figure` in `index.html`, in ordine di data, con «apri»,
  «foto originale» e `<a class="video">Guarda su YouTube</a>` (canale
  `youtube.com/@compagniateatralegravellon7214`).
- Spettacolo senza manifesto: scheda `.vuoto` «Locandina non ritrovata».
- Mostrare il risultato. Commit e pubblicazione solo se richiesti.
