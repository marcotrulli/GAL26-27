"""Genera le pagine interattive dei nuovi argomenti (un solo file HTML ciascuna, senza librerie).

Uso (dalla cartella animazioni/):  python3 labs/genera_lab.py            -> tutte
                                    python3 labs/genera_lab.py matrici    -> una sola
Ogni argomento è un file  labs/lab_<nome>.py  che definisce il dizionario CFG.
Il foglio di stile è quello di 05_determinante/determinante.html (stessi colori e layout degli altri laboratori),
il codice comune (piano, trascinamento, 3D, passi guidati) è in labs/lab_comune.js."""
import importlib.util
import os
import re
import sys

QUI = os.path.dirname(os.path.abspath(__file__))
ANIM = os.path.dirname(QUI)


def stile():
    s = open(os.path.join(ANIM, "05_determinante", "determinante.html"), encoding="utf-8").read()
    return re.search(r"<style>(.*?)</style>", s, re.S).group(1)


EXTRA_CSS = """
.inline-in { width: 70px; font: 600 15px var(--f-mono); text-align: center; padding: 4px 2px; border: 1px solid var(--line); border-radius: 5px; background: var(--bg); color: var(--ink); }
.ctl { display: flex; align-items: center; gap: 10px; flex-wrap: wrap; font-size: 14px; }
.ctl input[type=range] { flex: 1; min-width: 120px; }
.seg { display: flex; flex-wrap: wrap; gap: 6px; }
button.on { background: var(--verde); color: var(--paper); border-color: var(--verde); }
.quiz { display: grid; gap: 8px; }
.opt { text-align: left; padding: 8px 12px; }
.opt.ok { border-color: var(--verde); background: var(--verde-bg); }
.opt.ko { border-color: var(--rosso); background: var(--rosso-bg); }
table.t { border-collapse: collapse; font-size: 14px; width: 100%; }
table.t td, table.t th { border-bottom: 1px solid var(--line); padding: 5px 8px; text-align: left; }
"""


def pagina(c):
    scrub = ""
    if c.get("scrub"):
        scrub = """<div class="scrub"><button id="play" class="primary">▶ Anima</button>
        <input id="t" type="range" min="0" max="1" step="0.01" value="%s" aria-label="Avanzamento"><span class="mono" id="tlab">t = 1</span></div>""" % c.get("scrub_val", "1")
    legenda = "".join(f'<span style="--c: var({v})">{n}</span>' for v, n in c["legenda"])
    boxes = "".join(f'<div class="box {k}"><b>{t}</b><div>{h}</div></div>' for k, t, h in c["boxes"])
    js = open(os.path.join(QUI, "lab_comune.js"), encoding="utf-8").read()
    return f"""<!doctype html>
<html lang="it">
<meta charset="utf-8">
<title>{c['title']}</title>
<meta name="viewport" content="width=device-width, initial-scale=1">
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Crimson+Pro:ital,wght@0,500;0,700;1,500&family=Inter:wght@400;500;600&family=JetBrains+Mono:wght@400;600&display=swap">
<style>{stile()}{EXTRA_CSS}</style>
<div class="wrap">
  <header>
    <div class="eyebrow">{c['kicker']}</div>
    <h1>{c['h1']}</h1>
    <p class="lead">{c['lead']}</p>
  </header>

  <section class="lab" aria-label="Laboratorio">
    <div class="stage">
      <canvas id="cv" aria-label="{c['aria']}"></canvas>
      {scrub}
      <div class="legend">{legenda}</div>
    </div>
    <div class="panel">
{c['panel']}
    </div>
  </section>

  <section class="boxes">{boxes}</section>

  <section class="card" aria-label="Esercizio guidato">
    <div class="eyebrow">Esercizio guidato • {c['es_kicker']}</div>
    <h2>{c['es_h2']}</h2>
    <div class="steps">
      <div class="stage"><canvas id="cv2" aria-label="Disegno dell'esercizio guidato"></canvas></div>
      <div class="panel">
        <div class="steptext" id="steptext"></div>
        <div class="stepnav"><button id="prev">← Indietro</button><button id="next" class="primary">Avanti →</button><div class="dots" id="dots"></div></div>
        <details><summary>{c['prova_titolo']}</summary><div>{c['prova']}</div></details>
      </div>
    </div>
  </section>

  <footer>{c['footer']} Video collegato: {c['video']}. Pagina di studio personale. <a href="../index.html">← Tutte le animazioni</a></footer>
</div>

<script>
{js}
(() => {{
{c['js']}
}})();
</script>
"""


def main(nomi):
    for f in sorted(os.listdir(QUI)):
        m = re.match(r"lab_(\w+)\.py$", f)
        if not m or (nomi and m.group(1) not in nomi):
            continue
        spec = importlib.util.spec_from_file_location(f, os.path.join(QUI, f))
        mod = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(mod)
        c = mod.CFG
        out = os.path.join(ANIM, c["cartella"], c["file"])
        with open(out, "w", encoding="utf-8") as fh:
            fh.write(pagina(c))
        print("scritto", out)


if __name__ == "__main__":
    main(sys.argv[1:])
