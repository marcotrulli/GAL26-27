CFG = dict(
    cartella="06_sottospazi", file="sottospazi.html", title="Laboratorio sottospazi", video="sottospazi.mp4",
    kicker="GAL • §06 della guida • cap. 2.1–2.2 delle note",
    h1="Sottospazio o no? Cerca il controesempio",
    lead="Un insieme <span class=\"m\">W</span> è un sottospazio se contiene 0 ed è chiuso per somma e per prodotto per scalari. Scegli un insieme, trascina <span class=\"m\">u</span> e <span class=\"m\">v</span> e muovi lo slider di λ: il laboratorio controlla S1, S2 e S3 e ti mostra quale condizione si rompe.",
    aria="Piano con un insieme W e due vettori u e v trascinabili", scrub=False,
    legenda=[("--e1", "u"), ("--e2", "v"), ("--viola", "u + v"), ("--ocra", "λu"), ("--verde", "insieme W")],
    panel="""
      <div class="card"><h3>L’insieme W</h3><div class="presets" id="sets"></div>
        <div class="ctl"><label for="lam">λ =</label><input id="lam" type="range" min="-2" max="2" step="0.5" value="-1"><span class="mono" id="lamv">−1</span></div>
        <p class="colnote">Trascina u (arancione) e v (blu): aggancio alla griglia di passo 0,5.</p></div>
      <div class="card" aria-live="polite"><h3>Le tre condizioni</h3><dl class="facts" id="facts"></dl><div class="pills" id="pills"></div><p class="explain" id="explain"></p></div>""",
    boxes=[("semplici", "In parole semplici", "<p>Un sottospazio è un insieme dentro cui puoi sommare e scalare senza mai uscire. Rette e piani passanti per l’origine lo sono; appena uno si sposta o ha un bordo, qualcosa si rompe.</p>"),
           ("metodo", "Cosa osservare", "<p>Il primo quadrante contiene 0 e le somme, ma con λ = −1 il vettore esce. L’unione degli assi è chiusa per scalari ma non per somma: (1, 0) + (0, 1) cade fuori.</p>"),
           ("esame", "Attenzione all’esame", "<p>Per un «sì» servono tutte e tre le condizioni. Per un «no» basta un controesempio. Contenere 0 non basta mai da solo.</p>")],
    es_kicker="Esempi A e B del §06", es_h2="x + 2y − z = 0 è un sottospazio? E = 1?",
    prova_titolo="Prova tu: {(x, y) : x + y = 2} è un sottospazio di ℝ²?",
    prova="<p>No: (0, 0) non soddisfa x + y = 2, quindi manca S1.</p><p>Controllo extra: (2, 0) e (0, 2) stanno nell’insieme, ma la somma (2, 2) ha x + y = 4.</p>",
    footer="Esempi presi dal §06 della Guida ragionata di GAL (note del corso, cap. 2.1–2.2).",
    js=r"""
  const cv = $('#cv'), cv2 = $('#cv2');
  let u = [2, 1], v = [-1, -0.5], lam = -1, key = 0;
  const eps = 1e-9;
  const SETS = [
    { n: 'retta x = 2y', has: (x, y) => Math.abs(x - 2 * y) < eps, ok: true, draw: (c, m, col) => line2(c, m, [0, 0], [2, 1], col.verde, 4) },
    { n: 'retta y = x + 1', has: (x, y) => Math.abs(y - x - 1) < eps, ok: false, draw: (c, m, col) => line2(c, m, [0, 1], [1, 1], col.verde, 4) },
    { n: 'primo quadrante', has: (x, y) => x >= -eps && y >= -eps, ok: false, draw: (c, m, col) => poly(c, m, [[0, 0], [5, 0], [5, 5], [0, 5]], col.verde, col.verde, 0.2) },
    { n: 'unione degli assi', has: (x, y) => Math.abs(x) < eps || Math.abs(y) < eps, ok: false, draw: (c, m, col) => { line2(c, m, [0, 0], [1, 0], col.verde, 4); line2(c, m, [0, 0], [0, 1], col.verde, 4); } },
    { n: 'tutto ℝ²', has: () => true, ok: true, draw: (c, m, col) => poly(c, m, [[-5, -5], [5, -5], [5, 5], [-5, 5]], col.verde, null, 0.12) },
    { n: 'solo {0}', has: (x, y) => Math.abs(x) < eps && Math.abs(y) < eps, ok: true, draw: (c, m, col) => dot(c, m, [0, 0], col.verde, 8) },
  ];
  const S = () => SETS[key], pt = p => `(${fmt(p[0])}, ${fmt(p[1])})`;
  const getM = () => plane(cv, [-4, 4, -4, 4]);
  const ctx = setup(cv, () => {
    const c = COL(), m = getM(); ctx.clearRect(0, 0, cv.W, cv.H); drawGrid(ctx, m, c); S().draw(ctx, m, c);
    const su = [u[0] + v[0], u[1] + v[1]], lu = [lam * u[0], lam * u[1]];
    dot(ctx, m, [0, 0], S().has(0, 0) ? c.verde : c.rosso, 7);
    arrow(ctx, m, [0, 0], u, c.e1, 3.5); arrow(ctx, m, [0, 0], v, c.e2, 3.5);
    arrow(ctx, m, [0, 0], su, S().has(u[0], u[1]) && S().has(v[0], v[1]) ? (S().has(su[0], su[1]) ? c.viola : c.rosso) : c.grigio, 2.5, [6, 5]);
    arrow(ctx, m, [0, 0], lu, S().has(u[0], u[1]) ? (S().has(lu[0], lu[1]) ? c.ocra : c.rosso) : c.grigio, 2.5, [3, 4]);
    tag(ctx, m, u, 'u', c.e1, 8, -8, 19); tag(ctx, m, v, 'v', c.e2, 8, -8, 19); tag(ctx, m, su, 'u+v', c.viola, 8, -8, 16); tag(ctx, m, lu, 'λu', c.ocra, 8, 18, 16);
  });
  makeDrag(cv, getM, [{ get: () => u, set: (x, y) => { u = [x, y]; } }, { get: () => v, set: (x, y) => { v = [x, y]; } }], () => update());

  $('#sets').innerHTML = SETS.map((s, i) => `<button data-i="${i}" class="${i === 0 ? 'on' : ''}">${s.n}</button>`).join('');
  $$('#sets button').forEach(b => b.addEventListener('click', () => { key = +b.dataset.i; $$('#sets button').forEach(x => x.classList.toggle('on', x === b)); update(); }));
  $('#lam').addEventListener('input', e => { lam = +e.target.value; $('#lamv').textContent = fmt(lam); update(); });

  function update() {
    const w = S(), inU = w.has(u[0], u[1]), inV = w.has(v[0], v[1]), su = [u[0] + v[0], u[1] + v[1]], lu = [lam * u[0], lam * u[1]];
    const s1 = w.has(0, 0), s2 = inU && inV ? w.has(su[0], su[1]) : null, s3 = inU ? w.has(lu[0], lu[1]) : null;
    const t = x => x === null ? '<span class="mono">—</span>' : x ? '<b style="color:var(--verde)">✓</b>' : '<b style="color:var(--rosso)">✗</b>';
    $('#facts').innerHTML = `<dt>S1: 0 ∈ W</dt><dd>${t(s1)}</dd><dt>u ∈ W, v ∈ W</dt><dd>${t(inU)} ${t(inV)}</dd><dt>S2: u + v = ${pt(su)}</dt><dd>${t(s2)}</dd><dt>S3: λu = ${pt(lu)}</dt><dd>${t(s3)}</dd>`;
    const bad = s1 === false || s2 === false || s3 === false;
    $('#pills').innerHTML = `<span class="pill ${w.ok ? 'si' : 'no'}">${w.ok ? 'W è un sottospazio' : 'W non è un sottospazio'}</span>` + (bad ? '<span class="pill no">controesempio trovato</span>' : '<span class="pill si">nessun controesempio (per ora)</span>');
    $('#explain').textContent = bad ? (s1 === false ? 'Manca lo zero: S1 fallisce, basta questo.' : s2 === false ? 'La somma di due vettori di W esce da W: S2 fallisce.' : 'Un multiplo di u esce da W: S3 fallisce.')
      : w.ok ? 'Qualunque u, v e λ scegli, restano dentro W: tutte e tre le condizioni valgono.' : 'Con questi vettori non si vede il problema: prova λ negativo, oppure u e v su rami diversi.';
    cv.redraw();
  }
  update();

  /* esercizio: piani A e B in R3 */
  const steps = [
    { t: 'A: x + 2y − z = 0', h: '<p>S1: (0, 0, 0) soddisfa 0 + 0 − 0 = 0 ✓.</p>' },
    { t: 'S2: somma', h: '<p>Se u e v soddisfano l’equazione, i membri si sommano: anche u + v la soddisfa ✓.</p>' },
    { t: 'S3: scalari', h: '<p>Se u la soddisfa, λu ha membro λ·0 = 0 ✓. A è un sottospazio (dim 2).</p>' },
    { t: 'B: x + 2y − z = 1', h: '<p>È lo stesso piano spostato. (0, 0, 0) dà 0 ≠ 1: S1 fallisce. B non è un sottospazio ✗.</p>' },
  ];
  const st = stepper(cv2, steps, $('#prev'), $('#next'), $('#dots'), $('#steptext'));
  const ctx2 = setup(cv2, () => {
    const c = COL(); ctx2.clearRect(0, 0, cv2.W, cv2.H); const i = st.idx(), L = 3;
    axes3(ctx2, cv2, c, L);
    plane3(ctx2, cv2, [1, 2, -1], 0, c.verde, L, 0.2);
    if (i === 3) plane3(ctx2, cv2, [1, 2, -1], 1, c.rosso, L, 0.22);
    point3(ctx2, cv2, [0, 0, 0], i === 3 ? c.rosso : c.verde, 7, L);
    if (i >= 1 && i <= 2) { arrow3(ctx2, cv2, [0, 0, 0], [-2, 1, 0], c.e1, 3, L); arrow3(ctx2, cv2, [0, 0, 0], [1, 0, 1], c.e2, 3, L); }
    if (i === 1) arrow3(ctx2, cv2, [0, 0, 0], [-1, 1, 1], c.viola, 3, L);
    ctx2.fillStyle = c.muted; ctx2.font = '13px Inter, sans-serif'; ctx2.fillText('trascina per ruotare', 10, cv2.H - 10);
  });
  enableOrbit(cv2, () => cv2.redraw()); st.show();
"""
)
