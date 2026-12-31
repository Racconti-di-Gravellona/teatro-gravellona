# Caratteri tipografici

I caratteri usati da `locandina.css` sono file `.woff2` autonomi (sottoinsieme
«latin»), scaricati da Google Fonts il 16/11/2026. Sono tutti distribuiti con
**SIL Open Font License 1.1**: uso, modifica e redistribuzione liberi anche in
un sito pubblico, a condizione di non venderli da soli e di non usare i nomi
riservati per le versioni modificate.

| file | famiglia | disegno | licenza |
|---|---|---|---|
| `tinos-700.woff2`, `tinos-700i.woff2`, `tinos-400i.woff2` | Tinos (grassetto, grassetto corsivo, corsivo) | Steve Matteson | OFL 1.1 |
| `anton-400.woff2` | Anton | Vernon Adams | OFL 1.1 |
| `istok-web-400.woff2`, `istok-web-700.woff2` | Istok Web | The Istok Web Project Authors | OFL 1.1 |

Testo della licenza: <https://openfontlicense.org/open-font-license-official-text/>

## Perché questi e non altri

Le locandine originali sono state composte con una suite Microsoft, quindi con
caratteri che non si possono redistribuire (Times New Roman, Impact, Arial).
Quelli scelti li imitano nel disegno e nelle misure, così la ricostruzione
regge il confronto con la fotografia del manifesto:

| nell'originale | qui | perché |
|---|---|---|
| Times New Roman Bold | **Tinos Bold** | è il sostituto metrico di Times: stesse larghezze, disegno quasi identico |
| Times New Roman Italic | **Tinos Italic** | per «di», «La», «presenta», «Regia di», «ore 21.15» |
| Impact | **Anton** | condensato nerissimo, stesso ruolo per la riga della data |
| Arial / Trebuchet MS | **Istok Web** | sans larga e aperta, con la «a» a due occhielli come nell'originale |

## Dove sono usati

- **Tinos** — titolo dello spettacolo, autore, e tutti i corsivi.
- **Anton** — la riga della data.
- **Istok Web** — testata del teatro, etichette, cast, tecnici, nome della
  compagnia sul nastro.

Se i font non si caricano (per esempio aprendo il file con `file://` in Chrome,
che blocca i font locali per policy CORS), il manifesto resta leggibile con i
ripieghi dichiarati nelle pile `--sans`, `--cond`, `--serif`, `--corsivo`.
Per vederlo come deve apparire serve servirlo via HTTP: vedi `LEGGIMI.md`.

## Aggiunti il 31/12/2026, dopo il confronto con le foto

| file | famiglia | licenza | sta per |
|---|---|---|---|
| `texgyreheros-*.otf` | TeX Gyre Heros (GUST e-foundry), da CTAN | GUST Font License | Helvetica |
| `caprasimo-400.woff2` | Caprasimo | OFL 1.1 | Cooper Black (2005) |
| `opensans-*.woff2` | Open Sans | OFL 1.1 | Tahoma (2005) |

Heros sostituisce Anton e Istok Web nei manifesti: la data era in Helvetica
neretto, non in Impact.

| file | famiglia | licenza | sta per |
|---|---|---|---|
| `limelight.woff2` | Limelight | OFL 1.1 | testata déco, 1998 |
| `overlock.woff2` | Overlock 900 | OFL 1.1 | titolo tipo Hobo, 1998 |
| `texgyrebonum-bold.otf` | TeX Gyre Bonum, da CTAN | GUST Font License | Bookman, 1998 |
