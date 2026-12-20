CFG = dict(
    cartella="03_matrici", file="matrici.html", title="Laboratorio matrici", video="matrici.mp4",
    kicker="GAL • §03 della guida • cap. 1.1 delle note",
    h1="Il prodotto di matrici, visto come composizione",
    lead="Ogni matrice 2×2 muove il piano. <span class=\"m\">AB</span> vuol dire: prima <span class=\"m\">B</span>, poi <span class=\"m\">A</span>. Cambia le matrici, scegli cosa guardare e confronta la «L» grigia con la sua immagine: scambiando l’ordine il risultato cambia.",
    aria="Piano con una L e la sua immagine sotto la matrice scelta", scrub=True,
    legenda=[("--e1", "1ª colonna"), ("--e2", "2ª colonna"), ("--grigio", "L di partenza"), ("--verde", "immagine")],
    panel="""
      <div class="card">
        <h3>Le matrici A e B</h3>
        <div class="matrix-row"><div><b class="m">A</b><div class="matrix" id="ma"></div></div><div><b class="m">B</b><div class="matrix" id="mb"></div></div></div>
        <div class="presets" id="presets"></div>
        <h3>Cosa guardare</h3>
        <div class="seg" id="mode"></div>
      </div>
      <div class="card" aria-live="polite">
        <h3>Cosa sta succedendo</h3>
        <dl class="facts" id="facts"></dl>
        <div class="pills" id="pills"></div>
        <p class="explain" id="explain"></p>
      </div>""",
    boxes=[("semplici", "In parole semplici", "<p>Una matrice è una tabella, ma soprattutto una trasformazione: le sue colonne dicono dove vanno <span class=\"m\">e</span>₁ ed <span class=\"m\">e</span>₂. Il prodotto <span class=\"m\">AB</span> mette in fila due trasformazioni.</p>"),
           ("metodo", "Cosa osservare", "<p>Metti taglio e rotazione e passa da «AB» a «BA»: la L finisce in due posti diversi. Con «proiezione x» e «proiezione y» il prodotto è 0 anche se nessuna delle due è la matrice nulla.</p>"),
           ("esame", "Attenzione all’esame", "<p><span class=\"m\">AB</span> ≠ <span class=\"m\">BA</span>, quindi (<span class=\"m\">A</span>+<span class=\"m\">B</span>)² ≠ <span class=\"m\">A</span>² + 2<span class=\"m\">AB</span> + <span class=\"m\">B</span>². <span class=\"m\">AB</span> = 0 non implica <span class=\"m\">A</span> = 0 o <span class=\"m\">B</span> = 0. (<span class=\"m\">AB</span>)ᵀ = <span class=\"m\">B</span>ᵀ<span class=\"m\">A</span>ᵀ.</p>")],
    es_kicker="esempio del §03", es_h2="Calcola AB riga per colonna",
    prova_titolo="Prova tu: calcola BA con le stesse matrici",
    prova="<p>B è 3×2 e A è 2×3, quindi BA esiste ed è 3×3.</p><p>Righe di BA: (2, 4, −2), (1, −4, −3), (3, 18, 1).</p><p>Controllo di una voce: riga 3 di B per colonna 2 di A = 3·2 + 4·3 = 18.</p>",
    footer="Esempi presi dal §03 della Guida ragionata di GAL (note del corso, cap. 1.1).",
    js=r"""
  const cv = $('#cv'), cv2 = $('#cv2');
  let A = [[1, 1], [0, 1]], B = [[0, -1], [1, 0]], mode = 'AB', tt = 1;
  const mul = (P, Q) => [[P[0][0] * Q[0][0] + P[0][1] * Q[1][0], P[0][0] * Q[0][1] + P[0][1] * Q[1][1]], [P[1][0] * Q[0][0] + P[1][1] * Q[1][0], P[1][0] * Q[0][1] + P[1][1] * Q[1][1]]];
  const det = M => M[0][0] * M[1][1] - M[0][1] * M[1][0];
  const tr = M => [[M[0][0], M[1][0]], [M[0][1], M[1][1]]];
  const eq = (P, Q) => P.flat().every((v, i) => Math.abs(v - Q.flat()[i]) < 1e-9);
  const L = [[0, 0], [1.4, 0], [1.4, .4], [.4, .4], [.4, 1.4], [0, 1.4]].map(p => [p[0] * 1.3, p[1] * 1.3]);
  const target = () => mode === 'A' ? A : mode === 'B' ? B : mode === 'AB' ? mul(A, B) : mul(B, A);
  const interp = (M, t) => [[1 + (M[0][0] - 1) * t, M[0][1] * t], [M[1][0] * t, 1 + (M[1][1] - 1) * t]];
  const ap = (M, p) => [M[0][0] * p[0] + M[0][1] * p[1], M[1][0] * p[0] + M[1][1] * p[1]];
  const mx = M => `<span class="mx"><span>${fmt(M[0][0])}</span><span>${fmt(M[0][1])}</span><span>${fmt(M[1][0])}</span><span>${fmt(M[1][1])}</span></span>`;

  const ctx = setup(cv, () => {
    const c = COL(), m = plane(cv, [-4, 4, -4, 4]); ctx.clearRect(0, 0, cv.W, cv.H);
    const Mi = interp(target(), tt); drawGrid(ctx, m, c, Mi);
    poly(ctx, m, L, c.grigio, c.grigio, 0.18);
    const P = L.map(p => ap(Mi, p)); poly(ctx, m, P, c.verde, c.verde, 0.32);
    arrow(ctx, m, [0, 0], [Mi[0][0], Mi[1][0]], c.e1, 3.5); arrow(ctx, m, [0, 0], [Mi[0][1], Mi[1][1]], c.e2, 3.5);
    tag(ctx, m, P[2], mode, c.verde, 8, -8, 18);
  });
  const redraw = () => cv.redraw();

  function matInputs(host, M, key) {
    host.innerHTML = [0, 1].flatMap(i => [0, 1].map(j => `<input type="number" step="0.5" value="${M[i][j]}" data-i="${i}" data-j="${j}" aria-label="${key}${i + 1}${j + 1}">`)).join('');
    $$('input', host).forEach(inp => inp.addEventListener('input', () => { const M2 = key === 'A' ? A : B; M2[+inp.dataset.i][+inp.dataset.j] = parseFloat(inp.value) || 0; update(); }));
  }
  const PRES = { 'taglio · rotazione 90°': [[[1, 1], [0, 1]], [[0, -1], [1, 0]]], 'proiezione x · proiezione y': [[[1, 0], [0, 0]], [[0, 0], [0, 1]]],
    'scala 2 · rotazione 90°': [[[2, 0], [0, 2]], [[0, -1], [1, 0]]], 'identità · taglio': [[[1, 0], [0, 1]], [[1, 1], [0, 1]]] };
  $('#presets').innerHTML = Object.keys(PRES).map(k => `<button>${k}</button>`).join('');
  $$('#presets button').forEach(b => b.addEventListener('click', () => { [A, B] = PRES[b.textContent].map(M => M.map(r => r.slice())); matInputs($('#ma'), A, 'A'); matInputs($('#mb'), B, 'B'); update(); }));
  $('#mode').innerHTML = ['A', 'B', 'AB', 'BA'].map(k => `<button data-k="${k}" class="${k === mode ? 'on' : ''}">${k}</button>`).join('');
  $$('#mode button').forEach(b => b.addEventListener('click', () => { mode = b.dataset.k; $$('#mode button').forEach(x => x.classList.toggle('on', x === b)); update(); $('#play').click(); }));

  function update() {
    const AB = mul(A, B), BA = mul(B, A), T = target(), d = det(T);
    $('#facts').innerHTML = `<dt>AB</dt><dd>${mx(AB)}</dd><dt>BA</dt><dd>${mx(BA)}</dd><dt>det (${mode})</dt><dd>${fmt(d)}</dd><dt>(AB)ᵀ</dt><dd>${mx(tr(AB))} = BᵀAᵀ ${mx(mul(tr(B), tr(A)))}</dd>`;
    const comm = eq(AB, BA), nul = AB.flat().every(v => Math.abs(v) < 1e-9);
    $('#pills').innerHTML = `<span class="pill ${comm ? 'si' : 'no'}">AB ${comm ? '=' : '≠'} BA</span><span class="pill ${Math.abs(d) > 1e-9 ? 'si' : 'no'}">${mode} ${Math.abs(d) > 1e-9 ? 'invertibile' : 'non invertibile'}</span>` + (nul ? '<span class="pill no">AB = 0</span>' : '');
    $('#explain').textContent = nul && A.flat().some(v => v) && B.flat().some(v => v) ? 'AB è la matrice nulla, ma né A né B lo sono: non si può semplificare.' : comm ? 'In questo caso particolare AB e BA coincidono.' : 'AB e BA sono diverse: l’ordine conta. Guarda dove va a finire la L con AB e con BA.';
    redraw();
  }
  animator($('#play'), $('#t'), $('#tlab'), v => { tt = v; redraw(); });
  matInputs($('#ma'), A, 'A'); matInputs($('#mb'), B, 'B'); update();

  /* esercizio: AB riga per colonna */
  const PA = [[1, 2, -1], [0, 3, 1]], PB = [[2, 0], [1, -2], [3, 4]], PC = [[1, -8], [6, -2]];
  const cells = [null, [0, 0], [0, 1], [1, 0], [1, 1]];
  const mulStr = (i, j) => [0, 1, 2].map(k => `${PA[i][k] < 0 ? '(' + fmt(PA[i][k]) + ')' : fmt(PA[i][k])}·${PB[k][j] < 0 ? '(' + fmt(PB[k][j]) + ')' : fmt(PB[k][j])}`).join(' + ');
  const steps = [{ t: 'Dimensioni', h: '<p>A è 2×3, B è 3×2: il prodotto esiste ed è 2×2. Il numero di colonne di A deve essere uguale al numero di righe di B.</p>' }];
  [[0, 0], [0, 1], [1, 0], [1, 1]].forEach(([i, j]) => steps.push({ t: `Voce (${i + 1}, ${j + 1})`, h: `<p>Riga ${i + 1} di A per colonna ${j + 1} di B:</p><p class="mono">${mulStr(i, j)} = <b>${fmt(PC[i][j])}</b></p>` }));
  steps.push({ t: 'Risultato', h: '<p>AB = ' + mx2(PC) + '. Errore tipico: moltiplicare entrata per entrata (non è il prodotto di matrici).</p>' });
  function mx2(M) { return `<span class="mx"><span>${fmt(M[0][0])}</span><span>${fmt(M[0][1])}</span><span>${fmt(M[1][0])}</span><span>${fmt(M[1][1])}</span></span>`; }
  const st = stepper(cv2, steps, $('#prev'), $('#next'), $('#dots'), $('#steptext'));
  const ctx2 = setup(cv2, () => {
    const c = COL(), w = cv2.W, h = cv2.H; ctx2.clearRect(0, 0, w, h);
    const cell = Math.min(w / 9, 46), i = st.idx(), sel = cells[Math.min(i, 4)] && i >= 1 && i <= 4 ? cells[i] : null;
    ctx2.font = `600 ${Math.round(cell * 0.45)}px "JetBrains Mono", monospace`; ctx2.textAlign = 'center'; ctx2.textBaseline = 'middle';
    const mat = (x, y, M, fn) => { M.forEach((r, a) => r.forEach((v, b) => { const px = x + b * cell, py = y + a * cell; const col = fn(a, b); if (col) { ctx2.fillStyle = col; ctx2.globalAlpha = .22; ctx2.fillRect(px - cell / 2, py - cell / 2, cell, cell); ctx2.globalAlpha = 1; } if (!Number.isNaN(v)) { ctx2.fillStyle = c.ink; ctx2.fillText(fmt(v), px, py); } }));
      ctx2.strokeStyle = c.ink; ctx2.lineWidth = 2; const top = y - cell * .55, bot = y + (M.length - .45) * cell, lx = x - cell * .55, rx = x + (M[0].length - .45) * cell;
      ctx2.beginPath(); ctx2.moveTo(lx + 7, top); ctx2.lineTo(lx, top); ctx2.lineTo(lx, bot); ctx2.lineTo(lx + 7, bot); ctx2.moveTo(rx - 7, top); ctx2.lineTo(rx, top); ctx2.lineTo(rx, bot); ctx2.lineTo(rx - 7, bot); ctx2.stroke(); };
    const ax = cell * 1.2, ay = h * 0.52, bx = ax + 3.6 * cell, by = ay - 3.6 * cell, cx = bx, cy = ay;
    mat(ax, ay, PA, (a) => sel && a === sel[0] ? c.e1 : null);
    mat(bx, by, PB, (a, b) => sel && b === sel[1] ? c.e2 : null);
    mat(cx, cy, PC.map((r, a) => r.map((v, b) => (i === 5 || (i >= 1 && (a * 2 + b) < i)) ? v : NaN)), (a, b) => sel && a === sel[0] && b === sel[1] ? c.verde : null);
    ctx2.fillStyle = c.muted; ctx2.font = '600 16px "Crimson Pro", serif'; ctx2.fillText('A', ax + cell, ay - cell * 1.1); ctx2.fillText('B', bx + cell * .5, by - cell * 1.1); ctx2.fillText('AB', cx + cell * .5, cy + cell * 2.1);
  });
  st.show();
"""
)
