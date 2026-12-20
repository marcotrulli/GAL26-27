CFG = dict(
    cartella="14_sottospazi_affini", file="sottospazi_affini.html", title="Laboratorio sottospazi affini", video="sottospazi_affini.mp4",
    kicker="GAL • §14 della guida • cap. 2.7 delle note",
    h1="Rette nello spazio: coincidenti, parallele, incidenti o sghembe?",
    lead="Due rette <span class=\"m\">r₁ = P + tv</span> e <span class=\"m\">r₂ = Q + sw</span>. Cambia i numeri o scegli un esempio: la pagina calcola i ranghi di <span class=\"m\">M = (v | w)</span> e di <span class=\"m\">M̃ = (v | w | Q − P)</span> e ti dice la posizione, con il punto comune quando c’è. Trascina il disegno per ruotarlo.",
    aria="Due rette in R3", scrub=False,
    legenda=[("--e1", "r₁"), ("--e2", "r₂"), ("--rosso", "punto comune")],
    panel="""
      <div class="card"><h3>Le due rette</h3>
        <div class="ctl">P <span id="gP"></span> &nbsp; v <span id="gv"></span></div>
        <div class="ctl">Q <span id="gQ"></span> &nbsp; w <span id="gw"></span></div>
        <div class="presets" id="presets"></div></div>
      <div class="card" aria-live="polite"><h3>Cosa sta succedendo</h3><dl class="facts" id="facts"></dl><div class="pills" id="pills"></div><p class="explain" id="explain"></p></div>""",
    boxes=[("semplici", "In parole semplici", "<p>Prima guardi le direzioni: se sono multiple le rette hanno la stessa giacitura. Solo dopo controlli se passano per un punto comune. Le sghembe sono tipiche di ℝ³: non si incontrano e non sono parallele.</p>"),
           ("metodo", "Cosa osservare", "<p>rg M = 1: stessa direzione. rg M̃ misura se Q − P sta nello span delle direzioni. 1,1 coincidenti; 1,2 parallele; 2,2 incidenti; 2,3 sghembe.</p>"),
           ("esame", "Attenzione all’esame", "<p>Fuori da ℝ³ le categorie non bastano: ragiona con giaciture, rango e intersezione, non con un disegno. Due affini si incontrano se P₂ − P₁ ∈ U + W.</p>")],
    es_kicker="retta e piano del §14", es_h2="π: x + 2y − z = 3 e tre rette",
    prova_titolo="Prova tu: piano per P = (1,0,2), Q = (2,0,2), R = (1,1,1)",
    prova="<p>Direzioni: Q − P = (1,0,0), R − P = (0,1,−1). Piano: (1 + s, t, 2 − t).</p><p>Elimino i parametri: y = t, z = 2 − t ⇒ y + z = 2. Controllo: P, Q, R soddisfano y + z = 2.</p>",
    footer="Esempi presi dal §14 della Guida ragionata di GAL (note del corso, cap. 2.7).",
    js=r"""
  const cv = $('#cv'), cv2 = $('#cv2'), L = 3;
  const PRE = { 'incidenti': [[1, 0, 0], [1, 1, 0], [0, 1, 0], [1, -1, 0]], 'sghembe': [[0, 0, 0], [1, 0, 0], [0, 0, 1], [0, 1, 0]], 'parallele': [[0, 0, 0], [1, 1, 0], [0, 1, 1], [2, 2, 0]], 'coincidenti': [[0, 0, 0], [1, 1, 1], [1, 1, 1], [2, 2, 2]] };
  let P = [1, 0, 0], v = [1, 1, 0], Q = [0, 1, 0], w = [1, -1, 0];
  const ids = { gP: 0, gv: 1, gQ: 2, gw: 3 };
  Object.keys(ids).forEach(h => { $('#' + h).innerHTML = [0, 1, 2].map(k => `<input class="inline-in" style="width:58px" type="number" step="0.5" data-h="${h}" data-k="${k}">`).join(' '); });
  const sync = () => { const A = [P, v, Q, w]; $$('.inline-in[data-h]').forEach(i => { i.value = A[ids[i.dataset.h]][+i.dataset.k]; }); };
  $$('.inline-in[data-h]').forEach(i => i.addEventListener('input', () => { const A = [P, v, Q, w]; A[ids[i.dataset.h]][+i.dataset.k] = parseFloat(i.value) || 0; update(); }));
  $('#presets').innerHTML = Object.keys(PRE).map(k => `<button>${k}</button>`).join('');
  $$('#presets button').forEach(b => b.addEventListener('click', () => { [P, v, Q, w] = PRE[b.textContent].map(a => a.slice()); sync(); update(); }));
  const rank = cols => { const M = [0, 1, 2].map(i => cols.map(c => c[i])); let r = 0; const A = M.map(x => x.slice()); for (let c = 0; c < cols.length && r < 3; c++) { let p = r; for (let i = r; i < 3; i++) if (Math.abs(A[i][c]) > Math.abs(A[p][c])) p = i; if (Math.abs(A[p][c]) < 1e-9) continue; [A[r], A[p]] = [A[p], A[r]]; for (let i = r + 1; i < 3; i++) { const f = A[i][c] / A[r][c]; A[i] = A[i].map((x, k) => x - f * A[r][k]); } r++; } return r; };
  const sub = (a, b) => a.map((x, i) => x - b[i]);
  function classify() {
    const d = sub(Q, P), rM = rank([v, w]), rT = rank([v, w, d]);
    let pos = '', pt = null;
    if (rM === 1 && rT === 1) pos = 'coincidenti'; else if (rM === 1) pos = 'parallele distinte'; else if (rT === 2) { pos = 'incidenti'; } else pos = 'sghembe';
    if (pos === 'incidenti') {                              /* minimi quadrati su v t − w s = Q − P */
      const a = [v, w.map(x => -x)], G = [[0, 0], [0, 0]], r = [0, 0]; for (let i = 0; i < 2; i++) { for (let j = 0; j < 2; j++) G[i][j] = a[i].reduce((s, x, k) => s + x * a[j][k], 0); r[i] = a[i].reduce((s, x, k) => s + x * d[k], 0); }
      const dd = G[0][0] * G[1][1] - G[0][1] * G[1][0], t = (r[0] * G[1][1] - G[0][1] * r[1]) / dd; pt = P.map((x, k) => x + t * v[k]);
    }
    return { rM, rT, pos, pt };
  }
  const ctx = setup(cv, () => {
    const c = COL(), r = classify(); ctx.clearRect(0, 0, cv.W, cv.H); axes3(ctx, cv, c, L);
    if (v.some(x => x)) line3(ctx, cv, P, v, c.e1, 4, L); if (w.some(x => x)) line3(ctx, cv, Q, w, c.e2, 4, L);
    point3(ctx, cv, P, c.e1, 6, L, 'P'); point3(ctx, cv, Q, c.e2, 6, L, 'Q'); if (r.pt) point3(ctx, cv, r.pt, c.rosso, 8, L, 'comune');
    ctx.fillStyle = c.muted; ctx.font = '13px Inter, sans-serif'; ctx.fillText('trascina per ruotare', 10, cv.H - 10);
  });
  enableOrbit(cv, () => cv.redraw());
  function update() {
    const r = classify(), pv = a => `(${a.map(x => fmt(x)).join(', ')})`;
    $('#facts').innerHTML = `<dt>Q − P</dt><dd>${pv(sub(Q, P))}</dd><dt>rg M = rg (v | w)</dt><dd>${r.rM}</dd><dt>rg M̃ = rg (v | w | Q − P)</dt><dd>${r.rT}</dd><dt>posizione</dt><dd><b>${r.pos}</b></dd>` + (r.pt ? `<dt>punto comune</dt><dd>${pv(r.pt)}</dd>` : '');
    const good = r.pos === 'incidenti';
    $('#pills').innerHTML = `<span class="pill ${good || r.pos === 'coincidenti' ? 'si' : 'no'}">${r.pos === 'sghembe' || r.pos === 'parallele distinte' ? 'nessun punto comune' : 'ha punti in comune'}</span><span class="pill ${r.rM === 1 ? 'si' : 'no'}">${r.rM === 1 ? 'stessa giacitura' : 'giaciture diverse'}</span>`;
    $('#explain').textContent = { 'coincidenti': 'Stessa retta: ranghi 1 e 1.', 'parallele distinte': 'Stessa direzione ma Q − P non è multiplo: ranghi 1 e 2.', 'incidenti': 'Direzioni indipendenti e Q − P nel loro piano: si incontrano in un punto.', 'sghembe': 'Direzioni indipendenti ma Q − P esce dal loro piano: ranghi 2 e 3.' }[r.pos];
    cv.redraw();
  }
  sync(); update();

  const steps = [
    { t: 'Il piano', h: '<p>π: x + 2y − z = 3, con n = (1, 2, −1). Sostituisco il punto parametrico: n·(P + tv) = d, cioè t(n·v) = d − n·P.</p>' },
    { t: 'r₁ = (1,1,0) + t(1,0,1)', h: '<p>(1 + t) + 2 − t = 3 per ogni t: 3 = 3. La retta è contenuta nel piano ✓.</p>' },
    { t: 'r₂ = t(1,0,1)', h: '<p>t − t = 0 ≠ 3: nessuna soluzione. Retta parallela, esterna al piano.</p>' },
    { t: 'r₃ = t(1,0,0)', h: '<p>L’equazione diventa t = 3: un solo punto, (3, 0, 0).</p>' },
  ];
  const st = stepper(cv2, steps, $('#prev'), $('#next'), $('#dots'), $('#steptext'));
  const ctx2 = setup(cv2, () => {
    const c = COL(), i = st.idx(); ctx2.clearRect(0, 0, cv2.W, cv2.H); axes3(ctx2, cv2, c, L); plane3(ctx2, cv2, [1, 2, -1], 3, c.grigio, L, 0.18);
    if (i >= 1) line3(ctx2, cv2, [1, 1, 0], [1, 0, 1], c.verde, 4, L); if (i >= 2) line3(ctx2, cv2, [0, 0, 0], [1, 0, 1], c.rosso, 4, L);
    if (i >= 3) { line3(ctx2, cv2, [0, 0, 0], [1, 0, 0], c.ocra, 4, L); point3(ctx2, cv2, [3, 0, 0], c.rosso, 8, L, '(3,0,0)'); }
    ctx2.fillStyle = c.muted; ctx2.font = '13px Inter, sans-serif'; ctx2.fillText('trascina per ruotare', 10, cv2.H - 10);
  });
  enableOrbit(cv2, () => cv2.redraw()); st.show();
"""
)
