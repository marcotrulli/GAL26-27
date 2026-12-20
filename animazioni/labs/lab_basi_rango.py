CFG = dict(
    cartella="08_basi_rango", file="basi_rango.html", title="Laboratorio basi e coordinate", video="basi_rango.mp4",
    kicker="GAL • §08 della guida • cap. 2.4 delle note",
    h1="Basi, coordinate e rango",
    lead="Trascina <span class=\"m\">b</span>₁ e <span class=\"m\">b</span>₂ per scegliere una base di ℝ² e trascina <span class=\"m\">v</span>: la griglia verde è la griglia della base, e le coordinate <span class=\"m\">[v]</span>ℬ dicono quanti passi fare lungo <span class=\"m\">b</span>₁ e <span class=\"m\">b</span>₂. Il vettore non cambia, cambia solo come lo descrivi.",
    aria="Piano con la griglia della base b1, b2 e il vettore v", scrub=False,
    legenda=[("--viola", "b₁"), ("--ocra", "b₂"), ("--rosso", "v"), ("--verde", "griglia della base")],
    panel="""
      <div class="card"><h3>Scegli la base</h3><div class="presets" id="presets"></div>
        <p class="colnote">Trascina b₁, b₂ e v: aggancio alla griglia di passo 0,5.</p></div>
      <div class="card" aria-live="polite"><h3>Cosa sta succedendo</h3><dl class="facts" id="facts"></dl><div class="pills" id="pills"></div><p class="explain" id="explain"></p></div>""",
    boxes=[("semplici", "In parole semplici", "<p>Una base è un sistema di riferimento: due direzioni sufficienti e senza doppioni. Cambiando base cambiano i numeri (le coordinate), non il vettore.</p>"),
           ("metodo", "Cosa osservare", "<p>Rendi b₂ multiplo di b₁: la griglia collassa, il determinante diventa 0 e le coordinate non esistono più. Con n vettori in dimensione n basta det ≠ 0 (o rango n).</p>"),
           ("esame", "Attenzione all’esame", "<p>Il determinante vale solo per matrici quadrate: due vettori in ℝ³ danno una matrice 3×2, usa il rango. Per una base dello span prendi le colonne pivot della matrice <b>originale</b>.</p>")],
    es_kicker="esempio del §08", es_h2="Coordinate di v = (4, 2) in ℬ = ((1, 1), (1, −1))",
    prova_titolo="Prova tu: coordinate di (3, 1) nella stessa base",
    prova="<p>α(1,1) + β(1,−1) = (3,1) ⇔ α + β = 3, α − β = 1.</p><p>Somma: 2α = 4, α = 2 e β = 1. Quindi [v]ℬ = (2, 1).</p>",
    footer="Esempi presi dal §08 della Guida ragionata di GAL (note del corso, cap. 2.4).",
    js=r"""
  const cv = $('#cv'), cv2 = $('#cv2');
  let b1 = [1, 1], b2 = [1, -1], v = [4, 2];
  const det = (p, q) => p[0] * q[1] - p[1] * q[0];
  const getM = () => plane(cv, [-6, 6, -6, 6]);
  const baseGrid = (ctx, m, c, p, q) => { ctx.strokeStyle = c.verde; ctx.globalAlpha = .45; ctx.lineWidth = 1; ctx.beginPath();
    for (let k = -12; k <= 12; k++) for (const [o, d] of [[[k * p[0], k * p[1]], q], [[k * q[0], k * q[1]], p]]) { ctx.moveTo(m.X(o[0] - 20 * d[0]), m.Y(o[1] - 20 * d[1])); ctx.lineTo(m.X(o[0] + 20 * d[0]), m.Y(o[1] + 20 * d[1])); }
    ctx.stroke(); ctx.globalAlpha = 1; };
  const ctx = setup(cv, () => {
    const c = COL(), m = getM(); ctx.clearRect(0, 0, cv.W, cv.H); drawGrid(ctx, m, c);
    const d = det(b1, b2); if (Math.abs(d) > 1e-9) baseGrid(ctx, m, c, b1, b2);
    arrow(ctx, m, [0, 0], b1, c.viola, 3.5); arrow(ctx, m, [0, 0], b2, c.ocra, 3.5); arrow(ctx, m, [0, 0], v, c.rosso, 4);
    if (Math.abs(d) > 1e-9) { const a = det(v, b2) / d, be = det(b1, v) / d, p = [a * b1[0], a * b1[1]]; arrow(ctx, m, [0, 0], p, c.viola, 2.5, [6, 4]); arrow(ctx, m, p, v, c.ocra, 2.5, [6, 4]); }
    dot(ctx, m, v, c.rosso, 7); tag(ctx, m, b1, 'b₁', c.viola, 9, -8, 19); tag(ctx, m, b2, 'b₂', c.ocra, 9, -8, 19); tag(ctx, m, v, 'v', c.rosso, 9, -8, 21);
  });
  makeDrag(cv, getM, [{ get: () => b1, set: (x, y) => { b1 = [x, y]; } }, { get: () => b2, set: (x, y) => { b2 = [x, y]; } }, { get: () => v, set: (x, y) => { v = [x, y]; } }], () => update());
  const PR = { 'base canonica': [[1, 0], [0, 1], [4, 2]], 'ℬ = ((1,1),(1,−1))': [[1, 1], [1, -1], [4, 2]], 'base obliqua': [[2, 0], [1, 1.5], [3, 3]], 'non è una base': [[1, 1], [2, 2], [4, 2]] };
  $('#presets').innerHTML = Object.keys(PR).map(k => `<button>${k}</button>`).join('');
  $$('#presets button').forEach(x => x.addEventListener('click', () => { [b1, b2, v] = PR[x.textContent]; update(); }));
  function update() {
    const d = det(b1, b2), ok = Math.abs(d) > 1e-9;
    let f = `<dt>det (b₁ | b₂)</dt><dd>${fmt(d)}</dd><dt>area del parallelogramma</dt><dd>${fmt(Math.abs(d))}</dd><dt>v in base canonica</dt><dd>(${fmt(v[0])}, ${fmt(v[1])})</dd>`;
    if (ok) f += `<dt>[v]ℬ = (α, β)</dt><dd>(${fmt(det(v, b2) / d)}, ${fmt(det(b1, v) / d)})</dd>`;
    $('#facts').innerHTML = f;
    $('#pills').innerHTML = `<span class="pill ${ok ? 'si' : 'no'}">${ok ? 'ℬ è una base' : 'ℬ non è una base'}</span><span class="pill ${ok ? 'si' : 'no'}">rg = ${ok ? 2 : (b1.concat(b2).some(x => x) ? 1 : 0)}</span>`;
    $('#explain').textContent = ok ? 'v = α b₁ + β b₂, con α e β unici: le coordinate in una base sono sempre uniche.' : 'b₁ e b₂ sono allineati: non generano ℝ² e non sono indipendenti. Nessuna base.';
    cv.redraw();
  }
  update();

  const B1 = [1, 1], B2 = [1, -1], V = [4, 2];
  const steps = [
    { t: 'È una base?', h: '<p>det((1, 1) | (1, −1)) = −1 − 1 = −2 ≠ 0: due vettori indipendenti in ℝ², quindi una base.</p>' },
    { t: 'Il sistema', h: '<p>α(1, 1) + β(1, −1) = (4, 2):</p><p class="mono">α + β = 4 &nbsp; α − β = 2</p>' },
    { t: 'Risolvo', h: '<p>Sommando: 2α = 6, α = 3. Poi β = 1.</p>' },
    { t: '[v]ℬ = (3, 1)', h: '<p>v = 3 b₁ + 1 b₂. In base canonica v = (4, 2): lo stesso vettore, un’altra descrizione.</p>' },
  ];
  const st = stepper(cv2, steps, $('#prev'), $('#next'), $('#dots'), $('#steptext'));
  const getM2 = () => plane(cv2, [-1, 6, -2.5, 4.5]);
  const ctx2 = setup(cv2, () => {
    const c = COL(), m = getM2(), i = st.idx(); ctx2.clearRect(0, 0, cv2.W, cv2.H); drawGrid(ctx2, m, c);
    if (i >= 0) baseGrid(ctx2, m, c, B1, B2);
    arrow(ctx2, m, [0, 0], B1, c.viola, 3.5); arrow(ctx2, m, [0, 0], B2, c.ocra, 3.5);
    if (i >= 2) { arrow(ctx2, m, [0, 0], [3, 3], c.viola, 3, [6, 4]); arrow(ctx2, m, [3, 3], V, c.ocra, 3, [6, 4]); }
    if (i >= 1) { arrow(ctx2, m, [0, 0], V, c.rosso, 4); dot(ctx2, m, V, c.rosso, 7); tag(ctx2, m, V, 'v = (4, 2)', c.rosso, 9, -8, 18); }
    tag(ctx2, m, B1, 'b₁', c.viola, 9, -8, 18); tag(ctx2, m, B2, 'b₂', c.ocra, 9, 18, 18);
  });
  st.show();
"""
)
