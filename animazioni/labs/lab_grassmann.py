CFG = dict(
    cartella="10_grassmann", file="grassmann.html", title="Laboratorio Grassmann", video="grassmann.mp4",
    kicker="GAL • §10 della guida • cap. 2.6 delle note",
    h1="Intersezione, somma e formula di Grassmann",
    lead="Scegli una coppia di sottospazi <span class=\"m\">U</span> e <span class=\"m\">W</span> di ℝ³. La pagina calcola con Gauss le dimensioni di <span class=\"m\">U</span>, <span class=\"m\">W</span>, <span class=\"m\">U</span> + <span class=\"m\">W</span> e <span class=\"m\">U</span> ∩ <span class=\"m\">W</span> e controlla <span class=\"m\">dim U + dim W = dim(U ∩ W) + dim(U + W)</span>. Trascina il disegno per ruotarlo.",
    aria="Due sottospazi di R3 e la loro intersezione", scrub=False,
    legenda=[("--e1", "U"), ("--e2", "W"), ("--rosso", "U ∩ W"), ("--verde", "U + W")],
    panel="""
      <div class="card"><h3>Scegli U e W</h3><div class="presets" id="presets"></div><p class="colnote" id="desc"></p></div>
      <div class="card" aria-live="polite"><h3>Cosa sta succedendo</h3><dl class="facts" id="facts"></dl><div class="pills" id="pills"></div><p class="explain" id="explain"></p></div>""",
    boxes=[("semplici", "In parole semplici", "<p>Sommando le dimensioni di U e di W conti due volte le direzioni in comune: Grassmann le sottrae. L’intersezione sono i vettori in entrambi, la somma è tutto ciò che si costruisce con generatori di U e di W messi insieme.</p>"),
           ("metodo", "Cosa osservare", "<p>Passa da «due piani» a «piano e retta fuori»: l’intersezione scende da 1 a 0 e la somma diventa diretta. Quando dim(U ∩ W) = 0 i vettori riuniti sono indipendenti.</p>"),
           ("esame", "Attenzione all’esame", "<p>Non sommare i generatori a coppie: Span(e₁ + e₂) è solo una retta. L’unione di due sottospazi in generale non è un sottospazio. Grassmann dà dimensioni, non una base: per quella serve Gauss.</p>")],
    es_kicker="esercizio completo del §10", es_h2="U: x + 2y − z = 0, W = Span((1, 0, 1), (0, 1, 1))",
    prova_titolo="Prova tu: dim U = 3, dim W = 2, dim(U + W) = 4",
    prova="<p>Si legge subito dim(U ∩ W) = 3 + 2 − 4 = 1, senza scrivere nessuna matrice.</p><p>Per una base concreta dell’intersezione servono invece le equazioni o Gauss.</p>",
    footer="Esempi presi dal §10 della Guida ragionata di GAL (note del corso, cap. 2.6).",
    js=r"""
  const cv = $('#cv'), cv2 = $('#cv2'), L = 3;
  const E = (a, b, c) => [a, b, c];
  const PRE = [
    { n: 'due piani', d: 'U: x + 2y − z = 0,  W: −y + 3z = 0', U: [E(-2, 1, 0), E(1, 0, 1)], W: [E(1, 0, 0), E(0, 3, 1)] },
    { n: 'esercizio completo', d: 'U: x + 2y − z = 0,  W = Span((1,0,1), (0,1,1))', U: [E(-2, 1, 0), E(1, 0, 1)], W: [E(1, 0, 1), E(0, 1, 1)] },
    { n: 'Span(e₁,e₂) e Span(e₂,e₃)', d: 'si condivide la direzione e₂', U: [E(1, 0, 0), E(0, 1, 0)], W: [E(0, 1, 0), E(0, 0, 1)] },
    { n: 'piano e retta fuori', d: 'U = piano z = 0, W = Span(e₃)', U: [E(1, 0, 0), E(0, 1, 0)], W: [E(0, 0, 1)] },
    { n: 'retta nel piano', d: 'U = piano z = 0, W = Span((1,1,0))', U: [E(1, 0, 0), E(0, 1, 0)], W: [E(1, 1, 0)] },
    { n: 'due rette (assi)', d: 'U = Span(e₁), W = Span(e₂)', U: [E(1, 0, 0)], W: [E(0, 1, 0)] },
  ];
  let cur = 0;
  function rref(rows) {                                   /* righe -> forma a scala, restituisce {rows, piv} */
    const A = rows.map(r => r.slice()), m = A.length, nn = m ? A[0].length : 0, piv = []; let r = 0;
    for (let c = 0; c < nn && r < m; c++) {
      let p = r; for (let i = r + 1; i < m; i++) if (Math.abs(A[i][c]) > Math.abs(A[p][c])) p = i;
      if (Math.abs(A[p][c]) < 1e-9) continue;
      [A[r], A[p]] = [A[p], A[r]]; const d = A[r][c]; A[r] = A[r].map(v => v / d);
      for (let i = 0; i < m; i++) if (i !== r) { const f = A[i][c]; A[i] = A[i].map((v, k) => v - f * A[r][k]); }
      piv.push(c); r++;
    }
    return { A, piv };
  }
  const rank = vs => vs.length ? rref(vs).piv.length : 0;
  function nullspace(cols) {                              /* cols: colonne della matrice (vettori); soluzioni di sum x_i cols_i = 0 */
    const m = cols[0].length, nn = cols.length, M = Array.from({ length: m }, (_, i) => cols.map(c => c[i])), { A, piv } = rref(M), free = [...Array(nn).keys()].filter(i => !piv.includes(i));
    return free.map(f => { const x = Array(nn).fill(0); x[f] = 1; piv.forEach((p, r) => { x[p] = -A[r][f]; }); return x; });
  }
  function inter(P) {
    const cols = P.U.concat(P.W.map(w => w.map(v => -v))), ns = nullspace(cols);
    return ns.map(x => [0, 1, 2].map(k => P.U.reduce((s, u, i) => s + x[i] * u[k], 0)));
  }
  const drawSub = (ctx, cvv, B, color, alpha, c) => {
    if (B.length === 1) line3(ctx, cvv, [0, 0, 0], B[0], color, 4, L);
    else if (B.length === 2) span3(ctx, cvv, B[0], B[1], color, L, alpha, [0, 0, 0], 2.0);
  };
  const ctx = setup(cv, () => {
    const c = COL(), P = PRE[cur]; ctx.clearRect(0, 0, cv.W, cv.H); axes3(ctx, cv, c, L);
    drawSub(ctx, cv, P.U, c.e1, 0.2, c); drawSub(ctx, cv, P.W, c.e2, 0.2, c);
    const I = inter(P), IB = rref(I).A.slice(0, rank(I));
    IB.forEach(b => arrow3(ctx, cv, [0, 0, 0], b.map(v => v * 1.5), c.rosso, 3.5, L));
    if (IB.length === 1) line3(ctx, cv, [0, 0, 0], IB[0], c.rosso, 5, L); else if (IB.length === 2) span3(ctx, cv, IB[0], IB[1], c.rosso, L, 0.25, [0, 0, 0], 2.0);
    point3(ctx, cv, [0, 0, 0], c.rosso, 6, L);
    ctx.fillStyle = c.muted; ctx.font = '13px Inter, sans-serif'; ctx.fillText('trascina per ruotare', 10, cv.H - 10);
  });
  enableOrbit(cv, () => cv.redraw());
  $('#presets').innerHTML = PRE.map((p, i) => `<button data-i="${i}" class="${i === 0 ? 'on' : ''}">${p.n}</button>`).join('');
  $$('#presets button').forEach(b => b.addEventListener('click', () => { cur = +b.dataset.i; $$('#presets button').forEach(x => x.classList.toggle('on', x === b)); update(); }));
  function update() {
    const P = PRE[cur], dU = rank(P.U), dW = rank(P.W), dS = rank(P.U.concat(P.W)), I = inter(P), dI = rank(I), ok = dU + dW === dI + dS;
    $('#desc').textContent = P.d;
    $('#facts').innerHTML = `<dt>dim U</dt><dd>${dU}</dd><dt>dim W</dt><dd>${dW}</dd><dt>dim(U + W) = rg dei generatori</dt><dd>${dS}</dd><dt>dim(U ∩ W)</dt><dd>${dI}</dd><dt>Grassmann</dt><dd>${dU} + ${dW} = ${dI} + ${dS} ${ok ? '✓' : '✗'}</dd>`;
    $('#pills').innerHTML = `<span class="pill ${dI === 0 ? 'si' : 'no'}">${dI === 0 ? 'somma diretta' : 'somma non diretta'}</span><span class="pill ${dS === 3 ? 'si' : 'no'}">${dS === 3 ? 'U + W = ℝ³' : 'U + W ≠ ℝ³'}</span>`;
    $('#explain').textContent = dI === 0 ? 'Nessuna direzione in comune: ogni vettore di U + W si scrive in modo unico come u + w.' : `Le ${dI} direzione/i in comune sono contate due volte nella somma delle dimensioni: per questo si sottrae dim(U ∩ W).`;
    cv.redraw();
  }
  update();

  const steps = [
    { t: 'Dimensioni', h: '<p>U: x = −2y + z, base (−2,1,0), (1,0,1), dim U = 2. W: i due generatori sono indipendenti, dim W = 2.</p>', v: [2, 2, null, null] },
    { t: 'Intersezione', h: '<p>W generico: (s, t, s + t). In U: s + 2t − (s + t) = t = 0. Quindi U ∩ W = Span((1, 0, 1)), dim = 1.</p>', v: [2, 2, 1, null] },
    { t: 'Somma con Grassmann', h: '<p>dim(U + W) = 2 + 2 − 1 = 3. Poiché U + W ⊆ ℝ³ e ha dimensione 3, è tutto ℝ³.</p>', v: [2, 2, 1, 3] },
    { t: 'È diretta?', h: '<p>No: dim(U ∩ W) = 1 ≠ 0. Il vettore (1, 0, 1) sta in entrambi.</p>', v: [2, 2, 1, 3] },
  ];
  const st = stepper(cv2, steps, $('#prev'), $('#next'), $('#dots'), $('#steptext'));
  const ctx2 = setup(cv2, () => {
    const c = COL(); ctx2.clearRect(0, 0, cv2.W, cv2.H); const v = steps[st.idx()].v, w = cv2.W, h = cv2.H, u = Math.min(w / 8, 70);
    const bar = (y, parts, label) => { let x = w * 0.08; ctx2.fillStyle = c.muted; ctx2.font = '600 14px Inter, sans-serif'; ctx2.textAlign = 'left'; ctx2.fillText(label, x, y - 22);
      parts.forEach(([n, col, name]) => { if (n === null) return; ctx2.fillStyle = col; ctx2.globalAlpha = .3; ctx2.fillRect(x, y - 16, n * u, 32); ctx2.globalAlpha = 1; ctx2.strokeStyle = col; ctx2.lineWidth = 2; ctx2.strokeRect(x, y - 16, n * u, 32);
        ctx2.fillStyle = c.ink; ctx2.textAlign = 'center'; ctx2.font = '600 16px "JetBrains Mono", monospace'; ctx2.fillText(`${name} ${n}`, x + n * u / 2, y + 5); x += n * u; }); };
    bar(h * 0.32, [[v[0], c.e1, 'U'], [v[1], c.e2, 'W']], 'dim U + dim W'); bar(h * 0.62, [[v[2], c.rosso, 'U∩W'], [v[3], c.verde, 'U+W']], 'dim(U ∩ W) + dim(U + W)');
    if (v[3] !== null) { ctx2.fillStyle = c.blu; ctx2.font = '600 20px "JetBrains Mono", monospace'; ctx2.textAlign = 'center'; ctx2.fillText('2 + 2 = 1 + 3', w / 2, h * 0.86); }
  });
  st.show();
"""
)
