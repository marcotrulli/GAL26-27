CFG = dict(
    cartella="07_span_indipendenza", file="span_indipendenza.html", title="Laboratorio span e indipendenza", video="span_indipendenza.mp4",
    kicker="GAL • §07 della guida • cap. 2.3 delle note",
    h1="Combinazioni, span e indipendenza",
    lead="Trascina <span class=\"m\">v</span>₁ e <span class=\"m\">v</span>₂ (gli ingredienti) e <span class=\"m\">b</span> (il bersaglio). Gli slider λ₁ e λ₂ sono le manopole: il punto viola è la ricetta <span class=\"m\">λ₁v₁ + λ₂v₂</span>. La pagina dice se <span class=\"m\">v</span>₁, <span class=\"m\">v</span>₂ sono indipendenti, cosa generano e se <span class=\"m\">b</span> sta nello span.",
    aria="Piano con v1, v2, b e la combinazione lineare", scrub=False,
    legenda=[("--e1", "v₁"), ("--e2", "v₂"), ("--viola", "λ₁v₁ + λ₂v₂"), ("--ocra", "b"), ("--verde", "span")],
    panel="""
      <div class="card"><h3>Le manopole</h3>
        <div class="ctl"><label for="l1">λ₁</label><input id="l1" type="range" min="-3" max="3" step="0.5" value="1.5"><span class="mono" id="l1v"></span></div>
        <div class="ctl"><label for="l2">λ₂</label><input id="l2" type="range" min="-3" max="3" step="0.5" value="1"><span class="mono" id="l2v"></span></div>
        <div class="presets" id="presets"></div>
        <p class="colnote">Trascina le punte di v₁, v₂ e b: aggancio alla griglia di passo 0,5.</p></div>
      <div class="card" aria-live="polite"><h3>Cosa sta succedendo</h3><dl class="facts" id="facts"></dl><div class="pills" id="pills"></div><p class="explain" id="explain"></p></div>""",
    boxes=[("semplici", "In parole semplici", "<p>I vettori sono gli ingredienti, una combinazione è una ricetta, lo span è l’insieme di tutte le ricette. Due ingredienti diversi riempiono il piano; se sono allineati, uno è inutile e lo span è solo una retta.</p>"),
           ("metodo", "Cosa osservare", "<p>Porta v₂ sulla retta di v₁: il determinante diventa 0, lo span si schiaccia su una retta e compare una combinazione non banale uguale a zero. b è nello span solo se il sistema λ₁v₁ + λ₂v₂ = b ha soluzione.</p>"),
           ("esame", "Attenzione all’esame", "<p>Tre vettori in ℝ³ non generano per forza ℝ³: se uno è combinazione degli altri il rango è minore di 3. Quattro vettori in ℝ³ sono sempre dipendenti. Il test LI/LD si fa con il rango della matrice con i vettori in colonna.</p>")],
    es_kicker="esempio del §07", es_h2="b = (2, 1, 1) sta in Span((1, 1, 0), (1, 0, 1))?",
    prova_titolo="Prova tu: (1, 0, 1), (0, 1, 1), (1, 1, 2) sono indipendenti?",
    prova="<p>Cerco λ₁(1,0,1) + λ₂(0,1,1) + λ₃(1,1,2) = 0.</p><p>Prima riga: λ₁ + λ₃ = 0. Seconda: λ₂ + λ₃ = 0. Terza: λ₁ + λ₂ + 2λ₃ = 0 (conseguenza delle prime due).</p><p>Con λ₃ = −1 viene λ₁ = λ₂ = 1: soluzione non nulla. I vettori sono dipendenti (v₃ = v₁ + v₂) e il rango è 2.</p>",
    footer="Esempi presi dal §07 della Guida ragionata di GAL (note del corso, cap. 2.3).",
    js=r"""
  const cv = $('#cv'), cv2 = $('#cv2');
  let v1 = [2, 1], v2 = [-1, 2], b = [2, 3.5], l1 = 1.5, l2 = 1;
  const det = (p, q) => p[0] * q[1] - p[1] * q[0];
  const getM = () => plane(cv, [-6, 6, -6, 6]);
  const ctx = setup(cv, () => {
    const c = COL(), m = getM(); ctx.clearRect(0, 0, cv.W, cv.H); drawGrid(ctx, m, c);
    const d = det(v1, v2), lin = Math.abs(d) < 1e-9;
    if (!lin) poly(ctx, m, [[-9, -9], [9, -9], [9, 9], [-9, 9]], c.verde, null, 0.08);
    else { const w = v1.some(x => x) ? v1 : v2; if (w.some(x => x)) line2(ctx, m, [0, 0], w, c.verde, 5); }
    const p = [l1 * v1[0] + l2 * v2[0], l1 * v1[1] + l2 * v2[1]], a = [l1 * v1[0], l1 * v1[1]];
    arrow(ctx, m, [0, 0], a, c.e1, 2.5, [6, 4]); arrow(ctx, m, a, p, c.e2, 2.5, [6, 4]);
    arrow(ctx, m, [0, 0], v1, c.e1, 3.5); arrow(ctx, m, [0, 0], v2, c.e2, 3.5);
    dot(ctx, m, p, c.viola, 8); tag(ctx, m, p, 'λ₁v₁+λ₂v₂', c.viola, 10, -10, 16);
    dot(ctx, m, b, c.ocra, 8); tag(ctx, m, b, 'b', c.ocra, 10, -8, 20);
    tag(ctx, m, v1, 'v₁', c.e1, 10, -8, 19); tag(ctx, m, v2, 'v₂', c.e2, 10, -8, 19);
  });
  makeDrag(cv, getM, [{ get: () => v1, set: (x, y) => { v1 = [x, y]; } }, { get: () => v2, set: (x, y) => { v2 = [x, y]; } }, { get: () => b, set: (x, y) => { b = [x, y]; } }], () => update());
  const PR = { 'indipendenti': [[2, 1], [-1, 2], [2, 3.5]], 'dipendenti (v₂ = 2v₁)': [[2, 1], [4, 2], [2, 3.5]], 'b nello span (retta)': [[2, 1], [4, 2], [6, 3]] };
  $('#presets').innerHTML = Object.keys(PR).map(k => `<button>${k}</button>`).join('');
  $$('#presets button').forEach(x => x.addEventListener('click', () => { [v1, v2, b] = PR[x.textContent]; update(); }));
  ['l1', 'l2'].forEach((id, i) => $('#' + id).addEventListener('input', e => { if (i) l2 = +e.target.value; else l1 = +e.target.value; update(); }));
  function update() {
    $('#l1v').textContent = fmt(l1); $('#l2v').textContent = fmt(l2);
    const d = det(v1, v2), lin = Math.abs(d) < 1e-9, zero = v1.every(x => x === 0) && v2.every(x => x === 0);
    const rg = zero ? 0 : lin ? 1 : 2; let sol = null, inSpan = false;
    if (!lin) { sol = [det(b, v2) / d, det(v1, b) / d]; inSpan = true; }
    else if (!zero) { const w = v1.some(x => x) ? v1 : v2, bd = det(b, w); inSpan = Math.abs(bd) < 1e-9; }
    $('#facts').innerHTML = `<dt>det (v₁ | v₂)</dt><dd>${fmt(d)}</dd><dt>rango</dt><dd>${rg}</dd><dt>dim Span</dt><dd>${rg}</dd>` + (sol ? `<dt>b = λ₁v₁ + λ₂v₂</dt><dd>λ₁ = ${fmt(sol[0])}, λ₂ = ${fmt(sol[1])}</dd>` : `<dt>b nello span?</dt><dd>${inSpan ? 'sì (infinite ricette)' : 'no'}</dd>`);
    $('#pills').innerHTML = `<span class="pill ${!lin ? 'si' : 'no'}">${!lin ? 'v₁, v₂ indipendenti' : 'v₁, v₂ dipendenti'}</span><span class="pill ${rg === 2 ? 'si' : 'no'}">${rg === 2 ? 'generano ℝ²' : 'non generano ℝ²'}</span><span class="pill ${inSpan ? 'si' : 'no'}">b ${inSpan ? '∈' : '∉'} Span</span>`;
    $('#explain').textContent = lin ? 'Le colonne sono allineate: una è combinazione dell’altra (lemma di scarto), lo span non cambia se la togli.' : 'Colonne indipendenti: rg = 2, ogni vettore del piano si scrive in modo unico come combinazione.';
    cv.redraw();
  }
  update();

  /* esercizio in R3 */
  const g1 = [1, 1, 0], g2 = [1, 0, 1], gb = [2, 1, 1], gc = [0, 1, 1];
  const steps = [
    { t: 'Il sistema', h: '<p>Cerco a, c con a(1,1,0) + c(1,0,1) = (2,1,1):</p><p class="mono">a + c = 2 &nbsp; a = 1 &nbsp; c = 1</p>' },
    { t: 'b sta nello span ✓', h: '<p>a = 1, c = 1 soddisfa le tre equazioni: b = v₁ + v₂. Il punto b giace sul piano generato da v₁ e v₂.</p>' },
    { t: 'E (0, 1, 1)?', h: '<p>Le ultime due equazioni danno ancora a = c = 1, ma la prima chiede a + c = 0. Impossibile: (0, 1, 1) ∉ Span ✗.</p>' },
    { t: 'In generale', h: '<p>Ax = b è compatibile ⇔ b appartiene allo span delle colonne di A. Stesso problema, parole diverse.</p>' },
  ];
  const st = stepper(cv2, steps, $('#prev'), $('#next'), $('#dots'), $('#steptext'));
  const ctx2 = setup(cv2, () => {
    const c = COL(), i = st.idx(), L = 3; ctx2.clearRect(0, 0, cv2.W, cv2.H); axes3(ctx2, cv2, c, L);
    plane3(ctx2, cv2, [1, -1, -1], 0, c.verde, L, 0.2);
    arrow3(ctx2, cv2, [0, 0, 0], g1, c.e1, 3, L); arrow3(ctx2, cv2, [0, 0, 0], g2, c.e2, 3, L);
    if (i >= 1) point3(ctx2, cv2, gb, c.verde, 8, L, 'b ✓');
    if (i >= 2) point3(ctx2, cv2, gc, c.rosso, 8, L, '(0,1,1) ✗');
    ctx2.fillStyle = c.muted; ctx2.font = '13px Inter, sans-serif'; ctx2.fillText('trascina per ruotare', 10, cv2.H - 10);
  });
  enableOrbit(cv2, () => cv2.redraw()); st.show();
"""
)
