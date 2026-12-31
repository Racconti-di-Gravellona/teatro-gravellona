// Clic su un'anteprima: la ingrandisce sopra la pagina.
// Senza JavaScript restano i link «apri» e «foto originale».
const zoom = document.createElement('dialog');
zoom.className = 'zoom';
zoom.innerHTML = '<p><a></a><button type="button">Chiudi</button></p><div></div>';
document.body.appendChild(zoom);
const [azione, chiudi, tela] = [zoom.querySelector('a'), zoom.querySelector('button'), zoom.querySelector('div')];

function ingrandisci(contenuto, href, testo) {
  azione.href = href;
  azione.textContent = testo;
  tela.replaceChildren(contenuto);
  zoom.showModal();
}

chiudi.addEventListener('click', () => zoom.close());
zoom.addEventListener('click', e => { if (e.target === zoom) zoom.close(); });
zoom.addEventListener('close', () => tela.replaceChildren());

function bottone(etichetta, azioneClic) {
  const b = document.createElement('button');
  b.type = 'button';
  b.className = 'lente';
  b.setAttribute('aria-label', 'Ingrandisci: ' + etichetta);
  b.addEventListener('click', azioneClic);
  return b;
}

// locandine ricostruite: il bottone copre il riquadro
document.querySelectorAll('.finestra').forEach(f => {
  const anteprima = f.querySelector('iframe');
  anteprima.tabIndex = -1;
  f.appendChild(bottone(anteprima.title, () => {
    const grande = document.createElement('iframe');
    grande.src = anteprima.getAttribute('src');
    grande.title = anteprima.title;
    ingrandisci(grande, anteprima.getAttribute('src').replace('&solo', ''), 'Apri per stampare');
  }));
});

// fotografie: stesso gesto, con l'immagine originale
document.querySelectorAll('.voce > a > img').forEach(img => {
  img.parentElement.addEventListener('click', e => {
    if (e.metaKey || e.ctrlKey || e.shiftKey) return;
    e.preventDefault();
    const grande = document.createElement('img');
    grande.src = img.parentElement.getAttribute('href');
    grande.alt = img.alt;
    ingrandisci(grande, grande.getAttribute('src'), 'Apri la foto intera');
  });
});
