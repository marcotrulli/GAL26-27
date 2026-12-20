/* Libreria comune dei laboratori GAL: canvas 2D, piano cartesiano, trascinamento, mini motore 3D, passi guidati.
   Viene incollata dentro ogni pagina da genera_lab.py (le pagine restano un solo file HTML, senza librerie). */
const $ = (s, r = document) => r.querySelector(s);
const $$ = (s, r = document) => [...r.querySelectorAll(s)];
const css = n => getComputedStyle(document.documentElement).getPropertyValue(n).trim();
const COL = () => ({ ink: css('--ink'), muted: css('--muted'), line: css('--line'), grid: css('--grid0'), paper: css('--paper'),
  blu: css('--blu'), verde: css('--verde'), ocra: css('--ocra'), rosso: css('--rosso'), viola: css('--viola'), grigio: css('--grigio'),
  e1: css('--e1'), e2: css('--e2'), verdeBg: css('--verde-bg'), rossoBg: css('--rosso-bg') });
const fmt = (x, d = 2) => { const r = Math.round(x * 10 ** d) / 10 ** d; return (Object.is(r, -0) ? 0 : r).toString().replace('.', ',').replace('-', '−'); };
const clamp = (x, a, b) => Math.min(b, Math.max(a, x));
const ease = u => { u = clamp(u, 0, 1); return u * u * (3 - 2 * u); };

/* canvas che si adatta a dimensione, schermi ad alta densità, tema e font */
function setup(cv, draw) {
  const ctx = cv.getContext('2d');
  const fit = () => {
    const r = cv.getBoundingClientRect(), d = window.devicePixelRatio || 1;
    cv.width = Math.round(r.width * d); cv.height = Math.round(r.height * d);
    ctx.setTransform(d, 0, 0, d, 0, 0); cv.W = r.width; cv.H = r.height; draw();
  };
  new ResizeObserver(fit).observe(cv);
  matchMedia('(prefers-color-scheme: dark)').addEventListener('change', () => draw());
  if (document.fonts && document.fonts.ready) document.fonts.ready.then(() => draw());
  cv.redraw = () => draw();
  return ctx;
}

/* piano cartesiano: vista = [xmin, xmax, ymin, ymax], quadrato */
function plane(cv, v) {
  const s = Math.min(cv.W / (v[1] - v[0]), cv.H / (v[3] - v[2]));
  const ox = (cv.W - s * (v[1] - v[0])) / 2, oy = (cv.H - s * (v[3] - v[2])) / 2;
  return { s, X: x => ox + (x - v[0]) * s, Y: y => oy + (v[3] - y) * s,
    ix: px => (px - ox) / s + v[0], iy: py => v[3] - (py - oy) / s, v };
}
function drawGrid(ctx, m, c, M) {
  const [x0, x1, y0, y1] = m.v; ctx.lineWidth = 1; ctx.strokeStyle = c.grid;
  ctx.beginPath();
  for (let k = Math.ceil(x0); k <= x1; k++) { ctx.moveTo(m.X(k), m.Y(y0)); ctx.lineTo(m.X(k), m.Y(y1)); }
  for (let k = Math.ceil(y0); k <= y1; k++) { ctx.moveTo(m.X(x0), m.Y(k)); ctx.lineTo(m.X(x1), m.Y(k)); }
  ctx.stroke();
  ctx.strokeStyle = c.grigio; ctx.lineWidth = 1.3; ctx.beginPath();
  ctx.moveTo(m.X(x0), m.Y(0)); ctx.lineTo(m.X(x1), m.Y(0)); ctx.moveTo(m.X(0), m.Y(y0)); ctx.lineTo(m.X(0), m.Y(y1)); ctx.stroke();
  if (M) {                                  /* griglia deformata dalla matrice M = [[a,b],[c,d]] */
    ctx.strokeStyle = c.verde; ctx.globalAlpha = 0.35; ctx.lineWidth = 1; ctx.beginPath();
    const R = 12;
    for (let k = -R; k <= R; k++) for (const [p, q] of [[[k, -R], [k, R]], [[-R, k], [R, k]]]) {
      const a = [M[0][0] * p[0] + M[0][1] * p[1], M[1][0] * p[0] + M[1][1] * p[1]], b = [M[0][0] * q[0] + M[0][1] * q[1], M[1][0] * q[0] + M[1][1] * q[1]];
      ctx.moveTo(m.X(a[0]), m.Y(a[1])); ctx.lineTo(m.X(b[0]), m.Y(b[1]));
    }
    ctx.stroke(); ctx.globalAlpha = 1;
  }
}
function arrow(ctx, m, a, b, color, w = 3, dash) {
  const x0 = m.X(a[0]), y0 = m.Y(a[1]), x1 = m.X(b[0]), y1 = m.Y(b[1]), L = Math.hypot(x1 - x0, y1 - y0);
  if (L < 2) return;
  ctx.strokeStyle = color; ctx.fillStyle = color; ctx.lineWidth = w; ctx.setLineDash(dash || []);
  ctx.beginPath(); ctx.moveTo(x0, y0); ctx.lineTo(x1 - (x1 - x0) / L * 8, y1 - (y1 - y0) / L * 8); ctx.stroke(); ctx.setLineDash([]);
  const ang = Math.atan2(y1 - y0, x1 - x0);
  ctx.beginPath(); ctx.moveTo(x1, y1); ctx.lineTo(x1 - 12 * Math.cos(ang - 0.4), y1 - 12 * Math.sin(ang - 0.4));
  ctx.lineTo(x1 - 12 * Math.cos(ang + 0.4), y1 - 12 * Math.sin(ang + 0.4)); ctx.closePath(); ctx.fill();
}
function line2(ctx, m, p, d, color, w = 3, dash) {          /* retta per p con direzione d */
  const n = Math.hypot(d[0], d[1]) || 1, u = [d[0] / n, d[1] / n], L = 40;
  ctx.strokeStyle = color; ctx.lineWidth = w; ctx.setLineDash(dash || []); ctx.beginPath();
  ctx.moveTo(m.X(p[0] - L * u[0]), m.Y(p[1] - L * u[1])); ctx.lineTo(m.X(p[0] + L * u[0]), m.Y(p[1] + L * u[1])); ctx.stroke(); ctx.setLineDash([]);
}
function poly(ctx, m, P, fill, stroke, alpha = 0.22) {
  ctx.beginPath(); P.forEach((p, i) => (i ? ctx.lineTo(m.X(p[0]), m.Y(p[1])) : ctx.moveTo(m.X(p[0]), m.Y(p[1])))); ctx.closePath();
  ctx.globalAlpha = alpha; ctx.fillStyle = fill; ctx.fill(); ctx.globalAlpha = 1;
  if (stroke) { ctx.strokeStyle = stroke; ctx.lineWidth = 1.6; ctx.stroke(); }
}
function dot(ctx, m, p, color, r = 6) { ctx.fillStyle = color; ctx.beginPath(); ctx.arc(m.X(p[0]), m.Y(p[1]), r, 0, 7); ctx.fill(); }
function tag(ctx, m, p, s, color, dx = 10, dy = -10, size = 15) {
  ctx.font = `600 ${size}px "Crimson Pro", Georgia, serif`; ctx.fillStyle = color; ctx.textAlign = 'left'; ctx.fillText(s, m.X(p[0]) + dx, m.Y(p[1]) + dy);
}

/* trascinamento di punti (mouse e dito), con aggancio a passo 0,5 */
function makeDrag(cv, getMap, items, after) {
  let cur = null;
  const pos = e => { const r = cv.getBoundingClientRect(); return [e.clientX - r.left, e.clientY - r.top]; };
  cv.addEventListener('pointerdown', e => {
    const m = getMap(), [px, py] = pos(e); let best = null, bd = 26;
    items.forEach(it => { const p = it.get(), d = Math.hypot(m.X(p[0]) - px, m.Y(p[1]) - py); if (d < bd) { bd = d; best = it; } });
    if (best) { cur = best; cv.setPointerCapture(e.pointerId); }
  });
  cv.addEventListener('pointermove', e => {
    if (!cur) return; const m = getMap(), [px, py] = pos(e);
    const sn = v => Math.round(v * 2) / 2, lim = m.v;
    cur.set(clamp(sn(m.ix(px)), lim[0] + 0.5, lim[1] - 0.5), clamp(sn(m.iy(py)), lim[2] + 0.5, lim[3] - 0.5)); after();
  });
  const end = () => { cur = null; };
  cv.addEventListener('pointerup', end); cv.addEventListener('pointercancel', end);
}

/* mini motore 3D ortografico: ruota trascinando sullo sfondo */
const CAM = { yaw: -0.9, pitch: 0.45 };
function proj(cv, p, L) {
  const cy = Math.cos(CAM.yaw), sy = Math.sin(CAM.yaw), cp = Math.cos(CAM.pitch), sp = Math.sin(CAM.pitch);
  const x1 = cy * p[0] - sy * p[1], y1 = sy * p[0] + cy * p[1], z1 = p[2];
  const s = Math.min(cv.W, cv.H) / (2.5 * L);
  return [cv.W / 2 + s * x1, cv.H / 2 - s * (cp * z1 - sp * y1), cp * y1 + sp * z1];
}
function enableOrbit(cv, redraw) {
  let down = null;
  cv.addEventListener('pointerdown', e => { down = [e.clientX, e.clientY, CAM.yaw, CAM.pitch]; cv.setPointerCapture(e.pointerId); });
  cv.addEventListener('pointermove', e => { if (!down) return; CAM.yaw = down[2] + (e.clientX - down[0]) * 0.01; CAM.pitch = clamp(down[3] + (e.clientY - down[1]) * 0.01, -1.4, 1.4); redraw(); });
  cv.addEventListener('pointerup', () => { down = null; }); cv.addEventListener('pointercancel', () => { down = null; });
}
function axes3(ctx, cv, c, L = 3) {
  ctx.lineWidth = 1.2; ctx.strokeStyle = c.grigio; ctx.fillStyle = c.grigio; ctx.font = '13px Inter, sans-serif';
  [['x', [1, 0, 0]], ['y', [0, 1, 0]], ['z', [0, 0, 1]]].forEach(([n, d]) => {
    const a = proj(cv, d.map(v => -v * L), L), b = proj(cv, d.map(v => v * L), L);
    ctx.beginPath(); ctx.moveTo(a[0], a[1]); ctx.lineTo(b[0], b[1]); ctx.stroke();
    const t = proj(cv, d.map(v => v * L * 1.1), L); ctx.fillText(n, t[0] - 4, t[1] + 4);
  });
}
function plane3(ctx, cv, n, d, color, L = 3, alpha = 0.2) {         /* piano n·x = d */
  const nn = Math.hypot(...n), nu = n.map(v => v / nn), a = Math.abs(nu[0]) < 0.9 ? [1, 0, 0] : [0, 1, 0];
  let u = [nu[1] * a[2] - nu[2] * a[1], nu[2] * a[0] - nu[0] * a[2], nu[0] * a[1] - nu[1] * a[0]]; const un = Math.hypot(...u); u = u.map(v => v / un);
  const w = [nu[1] * u[2] - nu[2] * u[1], nu[2] * u[0] - nu[0] * u[2], nu[0] * u[1] - nu[1] * u[0]], p0 = nu.map(v => v * d / nn), s = L * 0.95;
  const P = [[1, 1], [-1, 1], [-1, -1], [1, -1]].map(([i, j]) => proj(cv, [0, 1, 2].map(k => p0[k] + s * (i * u[k] + j * w[k])), L));
  ctx.beginPath(); P.forEach((p, i) => (i ? ctx.lineTo(p[0], p[1]) : ctx.moveTo(p[0], p[1]))); ctx.closePath();
  ctx.globalAlpha = alpha; ctx.fillStyle = color; ctx.fill(); ctx.globalAlpha = 1; ctx.strokeStyle = color; ctx.lineWidth = 1.3; ctx.stroke();
}
function span3(ctx, cv, a, b, color, L = 3, alpha = 0.2, p0 = [0, 0, 0], s = 1.6) {
  const P = [[1, 1], [-1, 1], [-1, -1], [1, -1]].map(([i, j]) => proj(cv, [0, 1, 2].map(k => p0[k] + s * (i * a[k] + j * b[k])), L));
  ctx.beginPath(); P.forEach((p, i) => (i ? ctx.lineTo(p[0], p[1]) : ctx.moveTo(p[0], p[1]))); ctx.closePath();
  ctx.globalAlpha = alpha; ctx.fillStyle = color; ctx.fill(); ctx.globalAlpha = 1; ctx.strokeStyle = color; ctx.lineWidth = 1.3; ctx.stroke();
}
function line3(ctx, cv, p, d, color, w = 3, L = 3, dash) {
  const n = Math.hypot(...d), u = d.map(v => v / n), a = proj(cv, p.map((v, k) => v - 2 * L * u[k]), L), b = proj(cv, p.map((v, k) => v + 2 * L * u[k]), L);
  ctx.strokeStyle = color; ctx.lineWidth = w; ctx.setLineDash(dash || []); ctx.beginPath(); ctx.moveTo(a[0], a[1]); ctx.lineTo(b[0], b[1]); ctx.stroke(); ctx.setLineDash([]);
}
function arrow3(ctx, cv, a, b, color, w = 3, L = 3) {
  const A = proj(cv, a, L), B = proj(cv, b, L), len = Math.hypot(B[0] - A[0], B[1] - A[1]); if (len < 2) return;
  const ang = Math.atan2(B[1] - A[1], B[0] - A[0]); ctx.strokeStyle = color; ctx.fillStyle = color; ctx.lineWidth = w;
  ctx.beginPath(); ctx.moveTo(A[0], A[1]); ctx.lineTo(B[0] - Math.cos(ang) * 8, B[1] - Math.sin(ang) * 8); ctx.stroke();
  ctx.beginPath(); ctx.moveTo(B[0], B[1]); ctx.lineTo(B[0] - 12 * Math.cos(ang - 0.4), B[1] - 12 * Math.sin(ang - 0.4)); ctx.lineTo(B[0] - 12 * Math.cos(ang + 0.4), B[1] - 12 * Math.sin(ang + 0.4)); ctx.closePath(); ctx.fill();
}
function point3(ctx, cv, p, color, r = 6, L = 3, label) {
  const P = proj(cv, p, L); ctx.fillStyle = color; ctx.beginPath(); ctx.arc(P[0], P[1], r, 0, 7); ctx.fill();
  if (label) { ctx.font = '600 15px "Crimson Pro", Georgia, serif'; ctx.fillText(label, P[0] + 9, P[1] - 9); }
}

/* animazione con pulsante e slider */
function animator(btn, slider, label, onT, dur = 2600) {
  let raf = null;
  const set = v => { slider.value = v; if (label) label.textContent = 't = ' + fmt(+v); onT(+v); };
  slider.addEventListener('input', () => { set(slider.value); });
  btn.addEventListener('click', () => {
    cancelAnimationFrame(raf); const t0 = performance.now();
    const step = now => { const u = clamp((now - t0) / dur, 0, 1); set(ease(u)); if (u < 1) raf = requestAnimationFrame(step); };
    set(0); raf = requestAnimationFrame(step);
  });
  set(slider.value);
}

/* esercizio guidato: passi {t: titolo, h: testo HTML, d: funzione di disegno} */
function stepper(cv, steps, prev, next, dots, text, drawFn) {
  let i = 0;
  const show = () => {
    dots.innerHTML = steps.map((_, k) => `<i class="${k === i ? 'on' : ''}"></i>`).join('');
    text.innerHTML = `<div class="big">${steps[i].t}</div>${steps[i].h}`;
    prev.disabled = i === 0; next.disabled = i === steps.length - 1; cv.redraw && cv.redraw();
  };
  prev.addEventListener('click', () => { i = Math.max(0, i - 1); show(); });
  next.addEventListener('click', () => { i = Math.min(steps.length - 1, i + 1); show(); });
  return { idx: () => i, show };
}
