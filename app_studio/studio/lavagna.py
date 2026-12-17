"""Lavagna dei passaggi: disegna le righe di un Risultato (testo, formule mathtext, matrici con parentesi)
in un'immagine. Va a capo da sola quando una riga è troppo lunga.

Prestazioni: ogni parola o formula viene rasterizzata una sola volta con il RendererAgg di matplotlib
e messa in cache come immagine RGBA. Una lavagna nuova incolla con numpy le immagini già pronte;
solo le parentesi delle matrici passano da matplotlib. Così ridisegnare (per esempio quando si
ridimensiona la finestra) costa pochi millisecondi."""
from __future__ import annotations

import functools

import matplotlib
matplotlib.use("Agg")
import numpy as np
from matplotlib import mathtext as _mt
from matplotlib.backends.backend_agg import RendererAgg
from matplotlib.colors import to_rgb
from matplotlib.font_manager import FontProperties

from . import calcoli as C
from .stile import CARTA, TESTO

matplotlib.rcParams.update({"font.family": "DejaVu Sans", "mathtext.fontset": "dejavuserif"})

# Il parser mathtext (pyparsing, circa 15 ms a formula) tiene in cache solo 50 formule: cache più grande.
_mt.MathTextParser._parse_cached = functools.lru_cache(4096)(_mt.MathTextParser._parse_cached.__wrapped__)

DIMENSIONI = {"titolo": 17, "sezione": 15, "normale": 12.5, "piccolo": 11}
MARGINE = 14          # px (logici)
SPAZIO = 6            # tra due pezzi della stessa riga
INTERLINEA = 9        # tra due righe
_MAX_CACHE = 1500


# ------------------------------------------------------------------ rasterizzazione con cache

@functools.lru_cache(_MAX_CACHE)
def _prop(size, serif, grassetto):
    return FontProperties(family="DejaVu Serif" if serif else "DejaVu Sans", size=size,
                          weight="bold" if grassetto else "normal")


@functools.lru_cache(_MAX_CACHE)
def _raster(s: str, size: float, colore: str, serif: bool, grassetto: bool, dpi: float):
    """-> array RGBA (uint8) del testo s, ritagliato. Le formule sono tra $...$."""
    ismath = s.startswith("$") and s.endswith("$") and len(s) > 1
    prop = _prop(size, serif, grassetto)
    misura = RendererAgg(1, 1, dpi)
    try:
        w, h, d = misura.get_text_width_height_descent(s, prop, ismath)
        if not ismath:   # altezza e linea di base uguali per tutte le parole: restano allineate
            _, h, d = misura.get_text_width_height_descent("ÁÉgjpq|", prop, False)
    except Exception:      # noqa: BLE001  formula non leggibile: la mostro come testo semplice
        return _raster(s.replace("$", ""), size, colore, serif, grassetto, dpi)
    pad = 2
    W, H = int(np.ceil(w)) + 2 * pad, int(np.ceil(h)) + 2 * pad
    R = RendererAgg(W, H, dpi)
    gc = R.new_gc()
    gc.set_foreground(colore)
    gc.set_antialiased(True)
    if ismath:
        R.draw_mathtext(gc, pad, H - pad - d, s, prop, 0)
    else:
        R.draw_text(gc, pad, H - pad - d, s, prop, 0)
    img = np.asarray(R.buffer_rgba()).copy()
    img.flags.writeable = False
    return img


def _paren(h: int, w: int, sinistra: bool, colore: str, spessore: float):
    """Parentesi tonda alta h pixel come immagine RGBA (curva di Bézier quadratica, antialias a mano)."""
    yy, xx = np.mgrid[0:h, 0:w].astype(float)
    s = np.linspace(0, 1, max(40, h * 2))
    x0, xc = (w - 1.5, 0.5) if sinistra else (0.5, w - 1.5)
    bx = (1 - s) ** 2 * x0 + 2 * (1 - s) * s * xc + s ** 2 * x0
    by = s * (h - 1)
    # distanza di ogni pixel dalla curva (campionata)
    d = np.min(np.hypot(xx[..., None] - bx, yy[..., None] - by), axis=-1)
    a = np.clip(spessore / 2 + 0.5 - d, 0, 1)
    img = np.zeros((h, w, 4), np.uint8)
    img[..., :3] = (np.array(to_rgb(colore)) * 255).astype(np.uint8)
    img[..., 3] = (a * 255).astype(np.uint8)
    return img


_paren_cache = functools.lru_cache(512)(_paren)


# ------------------------------------------------------------------ impaginazione

class _Pezzo:
    """Elemento misurato: larghezza, altezza (pixel) e lista di immagini da incollare (dx, dy, img)."""
    def __init__(self, w, h, immagini, spazio):
        self.w, self.h, self.immagini, self.spazio = w, h, immagini, spazio


def _testo(s, size, colore, serif, grassetto, dpi, spazio):
    img = _raster(s, size, colore, serif, grassetto, dpi)
    return _Pezzo(img.shape[1], img.shape[0], [(0, 0, img)], spazio)


def _cella(x, size, colore, dpi):
    """Gli interi si disegnano come testo semplice: evitano il parser mathtext, che è lento."""
    lx = C.L(x)
    if lx.lstrip("-").isdigit():
        return _raster(lx.replace("-", "−"), size, colore, True, False, dpi)
    return _raster(f"${lx}$", size, colore, False, False, dpi)


def _matrice(m, barra, size, colore, dpi, scala, spazio):
    celle = [[_cella(m[i, j], size, colore, dpi) for j in range(m.cols)] for i in range(m.rows)]
    px = dpi / 72 * size          # dimensione del font in pixel
    gap_c, gap_r, par_w = px * 0.75, px * 0.25, max(5, int(px * 0.42))
    larg = [max(celle[i][j].shape[1] for i in range(m.rows)) for j in range(m.cols)]
    alt = max(c.shape[0] for riga in celle for c in riga) + gap_r
    W = int(sum(larg) + gap_c * (m.cols - 1) + 2 * (par_w + px * 0.2))
    H = int(alt * m.rows + px * 0.2)
    imm = [(0, 0, _paren_cache(H, par_w, True, colore, 1.3 * scala)),
           (W - par_w, 0, _paren_cache(H, par_w, False, colore, 1.3 * scala))]
    x = par_w + px * 0.2
    for j in range(m.cols):
        for i in range(m.rows):
            c = celle[i][j]
            imm.append((int(x + (larg[j] - c.shape[1]) / 2), int(px * 0.1 + alt * i + (alt - c.shape[0]) / 2), c))
        if barra is not None and j == barra - 1:
            xb = int(x + larg[j] + gap_c / 2)
            linea = np.zeros((H - 4, max(1, int(scala)), 4), np.uint8)
            linea[..., :3] = (np.array(to_rgb(colore)) * 255).astype(np.uint8)
            linea[..., 3] = 255
            imm.append((xb, 2, linea))
        x += larg[j] + gap_c
    return _Pezzo(W, H, imm, spazio)


def _incolla(pagina, img, x, y):
    """Alpha blending di img (RGBA) su pagina (RGB float) in (x, y) dall'alto a sinistra."""
    h, w = img.shape[:2]
    H, W = pagina.shape[:2]
    x0, y0 = max(0, x), max(0, y)
    x1, y1 = min(W, x + w), min(H, y + h)
    if x1 <= x0 or y1 <= y0:
        return
    pezzo = img[y0 - y:y1 - y, x0 - x:x1 - x].astype(np.float32)
    a = pezzo[..., 3:4] / 255.0
    pagina[y0:y1, x0:x1] = pagina[y0:y1, x0:x1] * (1 - a) + pezzo[..., :3] * a


def disegna(righe, larghezza: int, scala: float = 1.0):
    """Restituisce (buffer RGBA, larghezza px, altezza px) alla scala richiesta (HiDPI)."""
    dpi = 100 * scala
    W = int(larghezza * scala)
    mg, sp_, il = MARGINE * scala, SPAZIO * scala, INTERLINEA * scala

    linee = []      # (lista di (x, pezzo), spazio sopra)
    for riga in righe:
        size = DIMENSIONI.get(riga.stile, 12.5)
        serif = grassetto = riga.stile in ("titolo", "sezione")
        pezzi = []
        for p in riga.pezzi:
            if p[0] == "t":
                for parola in p[1].split(" "):
                    if parola:
                        pezzi.append(_testo(parola.replace("$", r"\$"), size, riga.colore, serif, grassetto, dpi,
                                            size * 0.32 * scala))
            elif p[0] == "f":
                pz = _testo(f"${p[1]}$", size * 1.12, riga.colore, False, False, dpi, sp_)
                disponibile = W - 2 * mg - 18 * scala
                if pz.w > disponibile:     # formula più larga della lavagna: la rimpicciolisco
                    nuova = max(6.0, size * 1.12 * disponibile / pz.w)
                    pz = _testo(f"${p[1]}$", nuova, riga.colore, False, False, dpi, sp_)
                pezzi.append(pz)
            else:
                pezzi.append(_matrice(p[1], p[2], size * 1.05, riga.colore, dpi, scala, sp_))
        sopra = il * (2.2 if riga.stile == "sezione" else 1)
        x, attuale = mg, []
        for pz in pezzi:
            if attuale and x + pz.w > W - mg:
                linee.append((attuale, sopra))
                attuale, x, sopra = [], mg + 18 * scala, il * 0.5
            attuale.append((x, pz))
            x += pz.w + pz.spazio
        if attuale:
            linee.append((attuale, sopra))

    H = mg
    posizioni = []
    for attuale, sopra in linee:
        h = max(pz.h for _, pz in attuale)
        H += sopra
        posizioni.append((attuale, H + h / 2))
        H += h
    H = int(H + mg * 1.5)

    pagina = np.empty((H, W, 3), np.float32)
    pagina[:] = np.array(to_rgb(CARTA), np.float32) * 255
    for attuale, yc in posizioni:
        for x, pz in attuale:
            top = yc - pz.h / 2
            for dx, dy, img in pz.immagini:
                _incolla(pagina, img, int(round(x + dx)), int(round(top + dy)))
    out = np.empty((H, W, 4), np.uint8)
    out[..., :3] = np.clip(pagina, 0, 255).astype(np.uint8)
    out[..., 3] = 255
    return out.tobytes(), W, H


def lavoro(richiesta, larghezza: int, scala: float):
    """Calcolo + disegno dei passaggi, eseguito nel processo separato.
    richiesta = ("operazione", (indice, oggetti, scalari)) oppure ("oggetto", Oggetto)."""
    from .stile import ROSSO
    tipo, dati = richiesta
    try:
        if tipo == "operazione":
            k, oggetti, scalari = dati
            r = C.esegui(C.OPERAZIONI[k], oggetti, scalari)
        else:
            r = C.descrivi(dati)
    except Exception as err:   # noqa: BLE001  un conto imprevisto non deve chiudere l'app
        r = C.Risultato("errore")
        r.titolo_sezione("Operazione non possibile", ROSSO)
        r.testo(f"Calcolo non riuscito: {err}", ROSSO)
    return r, disegna(r.righe, larghezza, scala)


def riscalda(scala: float = 1.0, leggero: bool = False):
    """Riempie le cache con parole e formule frequenti, così le prime lavagne sono già veloci.
    leggero=True (all'avvio del processo che disegna) prepara solo i font, in meno di un secondo."""
    if leggero:
        import sympy as sp
        _raster("Avvio", 12.5, TESTO, False, False, 100 * scala)
        # la prima simplify di sympy importa moduli interni (circa 0,6 s): meglio farlo subito
        C.angolo(C.Oggetto("u", "vettore", sp.Matrix([2, 1])), C.Oggetto("v", "vettore", sp.Matrix([1, 3])))
        return
    import sympy as sp
    o = lambda n, t, m: C.Oggetto(n, t, sp.Matrix(m))  # noqa: E731
    u, v, w = o("u", "vettore", [2, 1]), o("v", "vettore", [1, 3]), o("w", "vettore", [1, 2, 2])
    A, B = o("A", "matrice", [[2, -1], [1, 3]]), o("B", "matrice", [[1, 2], [0, 1]])
    S, E = o("S", "matrice", [[1, 2, 0], [0, 1, 1], [2, 0, 1]]), o("E", "matrice", [[2, 1], [0, 3]])
    for r in (C.scalare(u, v), C.somma(u, v), C.norma(w), C.prodotto_mm(A, B), C.determinante(S),
              C.inversa(A), C.gauss(S), C.diagonalizza(E), C.descrivi(u), C.descrivi(A)):
        disegna(r.righe, 520, scala)


if __name__ == "__main__":     # prova veloce: python -m studio.lavagna
    import time

    import matplotlib.image as mpimg
    import sympy as sp
    A = C.Oggetto("A", "matrice", sp.Matrix([[1, 2, 0], [0, 1, 1], [2, 0, 1]]))
    res = C.inversa(A)
    for k in range(3):
        t0 = time.perf_counter()
        buf, w, h = disegna(res.righe, 620 + 20 * k)
        print(f"{(time.perf_counter() - t0) * 1000:.0f} ms")
    mpimg.imsave("prova_lavagna.png", np.frombuffer(buf, np.uint8).reshape(h, w, 4))
    print("prova_lavagna.png", w, h, TESTO)
