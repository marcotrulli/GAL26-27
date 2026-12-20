CFG = dict(
    cartella="09_cartesiane_parametriche", file="cartesiane_parametriche.html", title="Laboratorio cartesiane e parametriche", video="cartesiane_parametriche.mp4",
    kicker="GAL • §09 della guida • cap. 2.5 delle note",
    h1="Da equazione a parametri, e ritorno",
    lead="Scrivi i coefficienti di un piano <span class=\"m\">ax + by + cz = 0</span>: la pagina isola una variabile, assegna i parametri e ti dà due generatori. Gli slider <span class=\"m\">s</span> e <span class=\"m\">t</span> muovono un punto del piano e verificano l’equazione. Trascina il disegno per ruotarlo.",
    aria="Piano in R3 con i due vettori generatori e un punto mobile", scrub=False,
    legenda=[("--e1", "w₁"), ("--e2", "w₂"), ("--viola", "s·w₁ + t·w₂"), ("--verde", "piano W")],
    panel="""
      <div class="card"><h3>Forma cartesiana</h3>
        <div class="ctl"><input class="inline-in" id="ca" type="number" step="1" value="1"> x + <input class="inline-in" id="cb" type="number" step="1" value="2"> y + <input class="inline-in" id="cc" type="number" step="1" value="-1"> z = 0</div>
        <div class="ctl"><label for="s">s</label><input id="s" type="range" min="-1.5" max="1.5" step="0.1" value="0.8"><span class="mono" id="sv"></span></div>
        <div class="ctl"><label for="t">t</label><input id="t" type="range" min="-1.5" max="1.5" step="0.1" value="0.8"><span class="mono" id="tv"></span></div></div>
      <div class="card" aria-live="polite"><h3>Forma parametrica</h3><dl class="facts" id="facts"></dl><div class="pills" id="pills"></div><p class="explain" id="explain"></p></div>""",
    boxes=[("semplici", "In parole semplici", "<p>La cartesiana dice quali vincoli rispetta un vettore; la parametrica dice come costruirlo. È lo stesso piano raccontato in due modi: r parametri oppure n − r equazioni.</p>"),
           ("metodo", "Cosa osservare", "<p>Cambia i coefficienti: i generatori si adattano. Muovi s e t: il punto resta sul piano e il valore di ax + by + cz resta 0. Con 0x + 0y + 0z = 0 non c’è vincolo e il piano diventa tutto ℝ³.</p>"),
           ("esame", "Attenzione all’esame", "<p>Per verificare l’appartenenza allo span usa il vettore intero, non una coordinata. Sostituisci i parametri in tutte le equazioni rimaste e controlla che non ci siano contraddizioni.</p>")],
    es_kicker="esempio in ℝ⁴ del §09", es_h2="Da Span((2, −2, 1, 0), (1, 0, −1, 1)) alle equazioni",
    prova_titolo="Prova tu: da x + 2y − z = 0 alla forma parametrica",
    prova="<p>Isola x = −2y + z. Con y = s, z = t: (x, y, z) = s(−2, 1, 0) + t(1, 0, 1).</p><p>Verifica: −2 + 2·1 − 0 = 0 e 1 + 0 − 1 = 0. Dimensione 2 = 3 − 1 equazione.</p>",
    footer="Esempi presi dal §09 della Guida ragionata di GAL (note del corso, cap. 2.5).",
    js=r"""
  const cv = $('#cv'), cv2 = $('#cv2');
  let n = [1, 2, -1], s = 0.8, t = 0.8, W1 = [-2, 1, 0], W2 = [1, 0, 1];
  const names = ['x', 'y', 'z'];
  function basis() {
    const k = n.findIndex(x => x !== 0); if (k < 0) return null;
    const free = [0, 1, 2].filter(i => i !== k), vec = i => { const w = [0, 0, 0]; w[i] = 1; w[k] = -n[i] / n[k]; return w; };
    return { k, free, w: free.map(vec) };
  }
  const L = 3;
  const ctx = setup(cv, () => {
    const c = COL(); ctx.clearRect(0, 0, cv.W, cv.H); axes3(ctx, cv, c, L);
    const B = basis();
    if (B) { plane3(ctx, cv, n, 0, c.verde, L, 0.2); arrow3(ctx, cv, [0, 0, 0], B.w[0], c.e1, 3.5, L); arrow3(ctx, cv, [0, 0, 0], B.w[1], c.e2, 3.5, L);
      const p = [0, 1, 2].map(i => s * B.w[0][i] + t * B.w[1][i]); point3(ctx, cv, p, c.viola, 8, L, 's·w₁+t·w₂'); }
    else { ctx.fillStyle = c.verde; ctx.globalAlpha = .08; ctx.fillRect(0, 0, cv.W, cv.H); ctx.globalAlpha = 1; }
    ctx.fillStyle = c.muted; ctx.font = '13px Inter, sans-serif'; ctx.fillText('trascina per ruotare', 10, cv.H - 10);
  });
  enableOrbit(cv, () => cv.redraw());
  const eqs = () => n.map((v, i) => v ? `${v === 1 ? '' : v === -1 ? '−' : fmt(v)}${names[i]}` : '').filter(Boolean).join(' + ').replace(/\+ −/g, '− ') || '0';
  const cf = v => (v === 1 ? '' : v === -1 ? '−' : fmt(v));
  const vec = w => `(${w.map(x => fmt(x)).join(', ')})`;
  function update() {
    n = ['ca', 'cb', 'cc'].map(id => parseFloat($('#' + id).value) || 0); s = +$('#s').value; t = +$('#t').value; $('#sv').textContent = fmt(s, 1); $('#tv').textContent = fmt(t, 1);
    const B = basis();
    if (!B) { $('#facts').innerHTML = '<dt>equazione</dt><dd>0 = 0</dd><dt>dimensione</dt><dd>3 (nessun vincolo)</dd>'; $('#pills').innerHTML = '<span class="pill si">W = ℝ³</span>'; $('#explain').textContent = 'Nessun coefficiente non nullo: nessun vincolo.'; cv.redraw(); return; }
    const [i, j] = B.free, p = [0, 1, 2].map(q => s * B.w[0][q] + t * B.w[1][q]), val = n[0] * p[0] + n[1] * p[1] + n[2] * p[2];
    $('#facts').innerHTML = `<dt>variabile isolata</dt><dd>${names[B.k]} = ${[i, j].map(q => n[q] ? `${cf(-n[q] / n[B.k])}${names[q]}` : '').filter(Boolean).join(' + ').replace(/\+ −/g, '− ') || '0'}</dd><dt>parametri</dt><dd>${names[i]} = s, ${names[j]} = t</dd><dt>w₁</dt><dd>${vec(B.w[0])}</dd><dt>w₂</dt><dd>${vec(B.w[1])}</dd><dt>punto (s, t)</dt><dd>${vec(p)}</dd><dt>${eqs()}</dt><dd>${fmt(val)} ✓</dd>`;
    $('#pills').innerHTML = '<span class="pill si">dim W = 2</span><span class="pill si">2 parametri + 1 equazione = 3</span>';
    $('#explain').textContent = 'W = Span(w₁, w₂). Ogni punto s·w₁ + t·w₂ soddisfa l’equazione: sostituiscilo e ottieni 0.'; cv.redraw();
  }
  ['ca', 'cb', 'cc', 's', 't'].forEach(id => $('#' + id).addEventListener('input', update)); update();

  /* esercizio in R4: solo calcoli, si disegnano le righe una alla volta */
  const steps = [
    { t: 'Combinazione generica', h: '<p>(x₁,x₂,x₃,x₄) = s(2,−2,1,0) + t(1,0,−1,1) = (2s + t, −2s, s − t, t).</p>' },
    { t: 'Ricavo i parametri', h: '<p>Da x₂ = −2s: s = −x₂/2. Da x₄ = t: t = x₄.</p>' },
    { t: 'Sostituisco', h: '<p>x₁ = −x₂ + x₄ e x₃ = −x₂/2 − x₄, cioè x₂ + 2x₃ + 2x₄ = 0. Nella prima: x₁ − 2x₃ − 3x₄ = 0.</p>' },
    { t: 'Controllo', h: '<p>w₁ = (2, −2, 1, 0): 2 − 2 = 0 e −2 + 2 = 0 ✓. w₂ = (1, 0, −1, 1): 1 + 2 − 3 = 0 e −2 + 2 = 0 ✓. dim W = 2 = 4 − 2 equazioni.</p>' },
  ];
  const lines = [['x₁ = 2s + t', 'x₂ = −2s', 'x₃ = s − t', 'x₄ = t'], ['s = −x₂/2', 't = x₄'], ['x₁ − 2x₃ − 3x₄ = 0', 'x₂ + 2x₃ + 2x₄ = 0'], ['dim W = 2', '2 + 2 = 4 ✓']];
  const st = stepper(cv2, steps, $('#prev'), $('#next'), $('#dots'), $('#steptext'));
  const ctx2 = setup(cv2, () => {
    const c = COL(); ctx2.clearRect(0, 0, cv2.W, cv2.H); const i = st.idx(), cols = [c.e1, c.e2, c.rosso, c.verde];
    ctx2.textAlign = 'left'; ctx2.font = `600 ${Math.max(15, cv2.W / 18)}px "JetBrains Mono", monospace`; let y = cv2.H * 0.12;
    for (let k = 0; k <= i; k++) lines[k].forEach(l => { ctx2.fillStyle = cols[k]; ctx2.fillText(l, cv2.W * 0.08, y); y += cv2.W / 11; y = Math.min(y, cv2.H - 10); });
  });
  st.show();
"""
)
