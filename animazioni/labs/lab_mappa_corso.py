CFG = dict(
    cartella="01_18_mappa_corso", file="mappa_corso.html", title="Laboratorio mappa del corso", video="mappa_corso.mp4",
    kicker="GAL • §01 e §18 della guida",
    h1="Quale tecnica uso? Allenati a riconoscerla",
    lead="GAL ha una sola domanda: quali vettori ottengo combinandone altri, e quanti gradi di libertà restano? Qui trovi domande tipiche di consegna: scegli la tecnica giusta e guarda in quale parte della mappa del corso cade.",
    aria="Mappa del corso con i sei gruppi di strumenti", scrub=False,
    legenda=[("--e1", "Gauss e sistemi"), ("--ocra", "span e basi"), ("--viola", "applicazioni e autovalori"), ("--verde", "geometria euclidea")],
    panel="""
      <div class="card" aria-live="polite"><h3>Domanda della consegna <span class="mono" id="qn"></span></h3><p class="big" id="q" style="font-family:var(--f-display);font-size:22px;color:var(--blu)"></p>
        <div class="quiz" id="opts"></div><p class="explain" id="fb"></p>
        <div class="stepnav"><button id="nq" class="primary">Prossima domanda →</button><span class="mono" id="score"></span></div></div>""",
    boxes=[("semplici", "In parole semplici", "<p>Quasi ogni esercizio è una traduzione: riconosci cosa ti chiedono, scegli lo strumento, calcola con Gauss, controlla. Imparare a riconoscere vale quanto saper calcolare.</p>"),
           ("metodo", "Cosa osservare", "<p>La mappa a sinistra si illumina dove cade la domanda: sistemi e rango (arancio), span e basi (ocra), applicazioni e autovalori (viola), geometria euclidea (verde).</p>"),
           ("esame", "Attenzione all’esame", "<p>P⁻¹AP serve per una funzione lineare, PᵀGP per un prodotto tra vettori: non si scambiano. Il determinante si usa solo con matrici quadrate.</p>")],
    es_kicker="strategia di studio del §18", es_h2="Un metodo in quattro mosse",
    prova_titolo="Prova tu: nucleo e rango di f(x, y, z) = (x − z, y − z)",
    prova="<p>A = (1 0 −1; 0 1 −1): due pivot, rg = 2, f suriettiva su ℝ². Nucleo: x = y = z = t, ker f = Span(1, 1, 1).</p><p>Controllo: dim ker + rg = 1 + 2 = 3 = dim ℝ³.</p>",
    footer="Domande ricavate dalla tabella del §18 della Guida ragionata di GAL.",
    js=r"""
  const cv = $('#cv'), cv2 = $('#cv2');
  const NODI = [{ n: 'Gauss e sistemi', x: .22, y: .22, c: '--e1' }, { n: 'span e basi', x: .78, y: .22, c: '--ocra' }, { n: 'applicazioni e autovalori', x: .22, y: .72, c: '--viola' }, { n: 'geometria euclidea', x: .78, y: .72, c: '--verde' }];
  const Q = [
    ['Quante soluzioni ha il sistema Ax = b?', 0, 'Gauss e Rouché-Capelli', ['Gram-Schmidt', 'Polinomio caratteristico', 'Lemma di Steinitz']],
    ['Calcolare il nucleo di una matrice A.', 2, 'Risolvere Ax = 0', ['Applicare f a una base', 'Calcolare det(A)', 'Proiettare su una base ortogonale']],
    ['Calcolare l’immagine di f.', 2, 'Applicare f a una base e prendere lo span', ['Risolvere f(v) = 0', 'Usare il teorema spettrale', 'Contare i pivot di Aᵀ']],
    ['Una base dello span di alcuni vettori.', 1, 'Colonne pivot della matrice originale', ['Colonne pivot della matrice ridotta', 'Righe della matrice ridotta', 'Autovettori della matrice']],
    ['I vettori v₁, …, vₖ sono indipendenti?', 1, 'Risolvere Aλ = 0: rg(A) = k', ['Calcolare il determinante di una 3×2', 'Calcolare gli autovalori', 'Applicare Gram-Schmidt']],
    ['Dimensione di U ∩ W, note dim U, dim W e dim(U + W).', 1, 'Grassmann', ['Rouché-Capelli', 'Teorema spettrale', 'Sylvester']],
    ['Una mappa è iniettiva?', 2, 'ker f = {0}', ['rg f = dim V', 'det f = 1', 'm_g = m_a']],
    ['Gli autovettori della matrice A.', 2, 'ker(λI − A) per ogni autovalore', ['det(tI − A) = 0 e basta', 'A = Aᵀ', 'Gram-Schmidt']],
    ['La matrice A è diagonalizzabile?', 2, 'm_g = m_a per ogni autovalore', ['rg A = n', 'det A ≠ 0', 'A = Aᵀ sempre']],
    ['Una base ortonormale a partire da una base qualunque.', 3, 'Gram-Schmidt e normalizzare', ['Gauss', 'Polinomio caratteristico', 'Binet']],
    ['Diagonalizzare una matrice simmetrica con P ortogonale.', 3, 'Teorema spettrale: Gram-Schmidt dentro ogni autospazio', ['Solo Gauss', 'Usare P⁻¹AP con P qualsiasi', 'Cartesio sul polinomio']],
    ['Una conica ha un centro? Dove?', 3, 'Risolvere A x = −b (Rouché-Capelli)', ['Calcolare det(A′) e basta', 'Applicare Grassmann', 'Cambiare base con Pᵀ G P']],
  ];
  let qi = 0, ans = false, hi = null, score = [0, 0], order = Q.map((_, i) => i).sort(() => Math.random() - .5);
  const drawMap = (ctx, w, h, hl) => {
    const c = COL(); ctx.clearRect(0, 0, w, h); const pos = i => [NODI[i].x * w, NODI[i].y * h];
    ctx.strokeStyle = c.line; ctx.lineWidth = 2; ctx.beginPath(); [[0, 1], [0, 2], [1, 3], [2, 3], [0, 3], [1, 2]].forEach(([a, b]) => { ctx.moveTo(...pos(a)); ctx.lineTo(...pos(b)); }); ctx.stroke();
    NODI.forEach((nd, i) => { const [x, y] = pos(i), on = hl === i, col = css(nd.c), bw = Math.min(w * .36, 190), bh = Math.min(h * .2, 70);
      ctx.fillStyle = col; ctx.globalAlpha = on ? .35 : .1; ctx.fillRect(x - bw / 2, y - bh / 2, bw, bh); ctx.globalAlpha = 1; ctx.strokeStyle = col; ctx.lineWidth = on ? 3.5 : 1.8; ctx.strokeRect(x - bw / 2, y - bh / 2, bw, bh);
      ctx.fillStyle = c.ink; ctx.font = `${on ? 600 : 500} ${Math.max(13, Math.min(17, w / 28))}px Inter, sans-serif`; ctx.textAlign = 'center'; ctx.textBaseline = 'middle'; ctx.fillText(nd.n, x, y); });
    ctx.fillStyle = c.muted; ctx.font = '600 15px "Crimson Pro", serif'; ctx.fillText('una sola domanda: cosa ottengo, quanti gradi di libertà?', w / 2, h * .47);
  };
  const ctx = setup(cv, () => drawMap(ctx, cv.W, cv.H, hi));
  function show() {
    const q = Q[order[qi % order.length]]; ans = false; hi = null; $('#qn').textContent = `(${qi + 1})`; $('#q').textContent = q[0]; $('#fb').textContent = '';
    const opts = [q[2], ...q[3]].map((t, i) => ({ t, ok: i === 0 })).sort(() => Math.random() - .5);
    $('#opts').innerHTML = opts.map((o, i) => `<button class="opt" data-ok="${o.ok}">${o.t}</button>`).join('');
    $$('#opts button').forEach(b => b.addEventListener('click', () => { if (ans) return; ans = true; const ok = b.dataset.ok === 'true'; score[1]++; if (ok) score[0]++;
      b.classList.add(ok ? 'ok' : 'ko'); $$('#opts button').forEach(x => { if (x.dataset.ok === 'true') x.classList.add('ok'); }); hi = q[1];
      $('#fb').textContent = ok ? `Giusto: ${q[2]}.` : `Meglio: ${q[2]}.`; $('#score').textContent = `${score[0]} / ${score[1]}`; cv.redraw(); }));
    cv.redraw();
  }
  $('#nq').addEventListener('click', () => { qi++; show(); }); show();

  const steps = [
    { t: '1. Riconosci la domanda', h: '<p>Che cosa chiede la consegna? Soluzioni di un sistema, una base, un nucleo, degli autovalori, una distanza, una forma canonica?</p>', hl: null },
    { t: '2. Scegli la tecnica', h: '<p>Usa la tabella del §18: ogni domanda ha uno strumento. Sistemi → Gauss; basi → pivot originali; nucleo → Ax = 0; autovalori → det(tI − A).</p>', hl: 0 },
    { t: '3. Calcola con Gauss', h: '<p>Quasi sempre i conti si riducono a una eliminazione: scrivi la matrice, riduci a scala, leggi pivot e variabili libere.</p>', hl: 1 },
    { t: '4. Controlla', h: '<p>Sostituisci il risultato: un vettore nel nucleo deve dare 0, un autovettore Av = λv, dim ker + rg = n. Un controllo di un minuto evita l’errore tipico.</p>', hl: 2 },
  ];
  const st = stepper(cv2, steps, $('#prev'), $('#next'), $('#dots'), $('#steptext'));
  const ctx2 = setup(cv2, () => drawMap(ctx2, cv2.W, cv2.H, steps[st.idx()].hl));
  st.show();
"""
)
