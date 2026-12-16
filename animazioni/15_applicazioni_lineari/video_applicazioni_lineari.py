"""Video «Applicazioni lineari» per GAL (circa 80 secondi, 1280x720).
Serve: python con numpy e matplotlib, e ffmpeg installato.
Uso:  python video_applicazioni_lineari.py  ->  applicazioni_lineari.mp4
Ogni scena ha a sinistra il piano e a destra il testo di spiegazione."""
import sys
import numpy as np
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.animation import FFMpegWriter

FPS = 30
BLU, VERDE, OCRA, ROSSO, VIOLA = "#1d3557", "#17707f", "#b07a1e", "#8e2f3c", "#6a4c93"
E1, E2, GRIGIO, CARTA = "#c2410c", "#1d6fb8", "#8a94a3", "#ffffff"
plt.rcParams.update({"font.family": "DejaVu Sans", "mathtext.fontset": "dejavuserif"})

I2 = np.eye(2)
A_GUIDA = np.array([[2.0, -1.0], [1.0, 3.0]])
A_RANGO1 = np.array([[1.0, 1.0], [2.0, 2.0]])


def ease(u):
    u = min(max(u, 0.0), 1.0)
    return 3 * u * u - 2 * u ** 3


def fade(t, t0, d=0.6):
    return ease((t - t0) / d)


# ---------- disegno del piano ----------
def piano(ax, M, vista=(-5, 5, -5, 5), griglia=True, alpha_griglia=0.45):
    x0, x1, y0, y1 = vista
    ax.set_xlim(x0, x1); ax.set_ylim(y0, y1); ax.set_aspect("equal"); ax.axis("off")
    for k in range(int(np.floor(min(x0, y0))) - 1, int(np.ceil(max(x1, y1))) + 2):
        ax.plot([k, k], [y0 - 5, y1 + 5], color="#e3e7ed", lw=0.8, zorder=0)
        ax.plot([x0 - 5, x1 + 5], [k, k], color="#e3e7ed", lw=0.8, zorder=0)
    ax.axhline(0, color=GRIGIO, lw=1, zorder=1); ax.axvline(0, color=GRIGIO, lw=1, zorder=1)
    if griglia:
        N = 25
        for k in range(-N, N + 1):
            for p, q in (((k, -N), (k, N)), ((-N, k), (N, k))):
                a, b = M @ np.array(p, float), M @ np.array(q, float)
                ax.plot([a[0], b[0]], [a[1], b[1]], color=VERDE, lw=1, alpha=alpha_griglia, zorder=2)


def freccia(ax, a, b, colore, lw=3, alpha=1.0, tratteggio=False, z=5):
    a, b = np.asarray(a, float), np.asarray(b, float)
    if np.linalg.norm(b - a) < 1e-3:
        return
    ax.annotate("", xy=b, xytext=a, zorder=z,
                arrowprops=dict(arrowstyle="-|>", color=colore, lw=lw, alpha=alpha,
                                linestyle="--" if tratteggio else "-", mutation_scale=18 + 2 * lw,
                                shrinkA=0, shrinkB=0))


def etichetta(ax, p, s, colore, dx=0.15, dy=0.15, size=17, alpha=1.0, ha="left"):
    ax.text(p[0] + dx, p[1] + dy, s, color=colore, fontsize=size, alpha=alpha, ha=ha, zorder=8,
            fontweight="bold", bbox=dict(fc=CARTA, ec="none", alpha=0.75 * alpha, pad=1.5))


def parallelogramma(ax, M, colore=OCRA, alpha=0.2):
    P = np.array([M @ v for v in ([0, 0], [1, 0], [1, 1], [0, 1])])
    ax.fill(P[:, 0], P[:, 1], color=colore, alpha=alpha, zorder=3, lw=0)


# ---------- pannello di testo ----------
def testo(tx, t, t0, titolo, righe, colore_titolo=BLU):
    """righe: lista di (testo, opzioni) che compaiono una dopo l'altra."""
    tx.set_xlim(0, 1); tx.set_ylim(0, 1); tx.axis("off")
    a = fade(t, t0)
    tx.text(0.0, 0.93, titolo, fontsize=25, fontweight="bold", color=colore_titolo, va="top",
            family="DejaVu Serif", alpha=a)
    tx.plot([0, 0.95], [0.84, 0.84], color=VERDE, lw=1.2, alpha=a)
    y = 0.78
    for i, (s, opz) in enumerate(righe):
        ritardo = opz.get("dopo", 0.9 * i)
        b = fade(t, t0 + 0.4 + ritardo)
        size = opz.get("size", 16.5)
        tx.text(opz.get("x", 0.0), y, s, fontsize=size, color=opz.get("colore", "#1b2433"), va="top",
                alpha=b, linespacing=1.45, fontweight=opz.get("peso", "normal"))
        y -= opz.get("passo", 0.075 * (s.count("\n") + 1) + 0.035)


def matrice(tx, x, y, M, alpha=1.0, nome="A =", size=20, colori=(E1, E2)):
    k = size / 20
    tx.text(x, y, nome, fontsize=size, va="center", alpha=alpha, family="DejaVu Serif", style="italic")
    xp = x + 0.085 * k
    for s, dx in (("(", 0.0), (")", 0.215 * k)):
        tx.text(xp + dx, y, s, fontsize=size * 3, va="center", ha="left", alpha=alpha,
                family="DejaVu Sans", fontweight="light", color="#1b2433")
    for j in range(2):
        for i in range(2):
            v = (f"{M[i, j]:g}").replace("-", "−")
            tx.text(xp + (0.082 + 0.085 * j) * k, y + (0.042 - 0.084 * i) * k, v, fontsize=size, va="center",
                    ha="center", color=colori[j], alpha=alpha, fontweight="bold", family="DejaVu Sans Mono")


def sottotitolo(fig, s, alpha):
    fig.text(0.5, 0.035, s, ha="center", fontsize=13, color="#5b6678", alpha=alpha)


# ---------- scene ----------
SCENE = []


def scena(durata):
    def reg(f):
        SCENE.append((durata, f))
        return f
    return reg


@scena(5)
def titolo(fig, ax, tx, t):
    piano(ax, I2)
    freccia(ax, (0, 0), (1, 0), E1); freccia(ax, (0, 0), (0, 1), E2)
    etichetta(ax, (1, 0), "e₁", E1, dy=-0.55); etichetta(ax, (0, 1), "e₂", E2, dx=-0.6)
    tx.set_xlim(0, 1); tx.set_ylim(0, 1); tx.axis("off")
    a = fade(t, 0.2, 0.8)
    tx.text(0, 0.72, "GAL • §15 della guida", fontsize=15, color=VERDE, fontweight="bold", alpha=a)
    tx.text(0, 0.62, "Applicazioni\nlineari", fontsize=42, color=BLU, fontweight="bold", va="top",
            family="DejaVu Serif", alpha=a, linespacing=1.1)
    tx.text(0, 0.30, "Cosa fa una matrice al piano:\nnucleo, immagine, rango.", fontsize=18, va="top",
            alpha=fade(t, 1.2), linespacing=1.5)


@scena(9)
def linearita(fig, ax, tx, t):
    piano(ax, I2)
    freccia(ax, (0, 0), (1, 0), E1); freccia(ax, (0, 0), (0, 1), E2)
    etichetta(ax, (1, 0), "e₁", E1, dy=-0.55); etichetta(ax, (0, 1), "e₂", E2, dx=-0.6)
    testo(tx, t, 0, "Cos'è una mappa lineare", [
        ("f : V → W è lineare se rispetta le combinazioni:", {}),
        (r"$f(\lambda u+\mu v)=\lambda\, f(u)+\mu\, f(v)$", {"size": 23, "colore": VERDE, "x": 0.03,
                                                             "passo": 0.12}),
        ("Sul piano vuol dire tre cose:\n• l'origine resta ferma:  f(0) = 0\n• le rette restano rette\n"
         "• le parallele restano parallele", {"dopo": 2.2}),
        ("La griglia si deforma, ma resta una griglia.", {"dopo": 4.5, "colore": OCRA, "peso": "bold"}),
    ])


@scena(10)
def colonne(fig, ax, tx, t):
    u = ease((t - 2.5) / 3.5)
    M = (1 - u) * I2 + u * A_GUIDA
    piano(ax, M)
    parallelogramma(ax, M)
    c1, c2 = M @ [1, 0], M @ [0, 1]
    freccia(ax, (0, 0), c1, E1); freccia(ax, (0, 0), c2, E2)
    nome = u > 0.98
    etichetta(ax, c1, "f(e₁)" if nome else "e₁", E1, dy=-0.55)
    etichetta(ax, c2, "f(e₂)" if nome else "e₂", E2, dx=-1.3)
    testo(tx, t, 0, "Le colonne dicono tutto", [
        ("Basta sapere dove vanno e₁ ed e₂.", {}),
        ("Le loro immagini sono le colonne di A:", {"dopo": 0.8, "passo": 0.2}),
        ("f(e₁) = (2, 1)  in arancione\nf(e₂) = (−1, 3)  in blu", {"dopo": 6.2}),
        ("È l'esempio della guida:\nf(x, y) = (2x − y, x + 3y).", {"dopo": 7.5, "colore": "#5b6678"}),
    ])
    matrice(tx, 0.05, 0.545, A_GUIDA, alpha=fade(t, 1.4))


@scena(9)
def vettore(fig, ax, tx, t):
    M = A_GUIDA
    piano(ax, M)
    c1, c2 = M @ [1, 0], M @ [0, 1]
    freccia(ax, (0, 0), c1, E1, alpha=0.5); freccia(ax, (0, 0), c2, E2, alpha=0.5)
    etichetta(ax, c1, "f(e₁)", E1, dy=-0.55, alpha=0.6); etichetta(ax, c2, "f(e₂)", E2, dx=-1.3, alpha=0.6)
    u1, u2, u3 = ease((t - 1.5) / 1.5), ease((t - 3.2) / 1.5), fade(t, 4.8)
    if u1 > 0:
        freccia(ax, (0, 0), u1 * c1, E1, lw=2.2, tratteggio=True)
    if u2 > 0:
        freccia(ax, c1, c1 + u2 * c2, E2, lw=2.2, tratteggio=True)
    if u3 > 0:
        fv = M @ [1, 1]
        freccia(ax, (0, 0), fv, VIOLA, lw=3.5, alpha=u3)
        etichetta(ax, fv, "f(v) = (1, 4)", VIOLA, alpha=u3, dx=0.2)
    testo(tx, t, 0, "Un vettore qualsiasi", [
        ("Prendo v = (1, 1) = e₁ + e₂.", {}),
        ("Per linearità:", {"dopo": 1.2, "passo": 0.08}),
        (r"$f(v)=1\cdot f(e_1)+1\cdot f(e_2)$", {"dopo": 1.4, "size": 21, "colore": VERDE, "passo": 0.09}),
        (r"$\;\;\;\;\;\;\;=(2,1)+(-1,3)=(1,4)$", {"dopo": 4.6, "size": 21, "colore": VIOLA, "passo": 0.13}),
        ("Prima un passo lungo f(e₁), poi uno lungo f(e₂):\nè proprio il prodotto A·v.", {"dopo": 5.8}),
    ])


@scena(8)
def determinante(fig, ax, tx, t):
    M = A_GUIDA
    piano(ax, M)
    puls = 0.18 + 0.17 * (0.5 + 0.5 * np.sin(2 * np.pi * max(t - 1, 0) / 1.6)) * fade(t, 1)
    parallelogramma(ax, M, alpha=puls)
    c1, c2 = M @ [1, 0], M @ [0, 1]
    freccia(ax, (0, 0), c1, E1); freccia(ax, (0, 0), c2, E2)
    etichetta(ax, (0.55, 2.1), "area 7", OCRA, size=19, alpha=fade(t, 1.5))
    testo(tx, t, 0, "Rango 2: niente si perde", [
        ("Il quadratino di lato 1 diventa\nun parallelogramma di area |det A|:", {}),
        (r"$\det A = 2\cdot 3-(-1)\cdot 1 = 7 \neq 0$", {"dopo": 1.2, "size": 21, "colore": OCRA,
                                                          "passo": 0.12}),
        ("Le colonne sono indipendenti, quindi\n• ker f = {0}     → iniettiva\n• Im f = ℝ²       → suriettiva",
         {"dopo": 2.8}),
        ("f è biettiva.", {"dopo": 5.0, "colore": VERDE, "peso": "bold"}),
    ])


@scena(13)
def rango1(fig, ax, tx, t):
    u = ease((t - 4.0) / 4.0)
    M = (1 - u) * I2 + u * A_RANGO1
    piano(ax, M)
    # nucleo: la retta Span(−1, 1) e alcuni suoi punti
    a_ker = fade(t, 1.5) * (1 - 0.65 * u)
    if a_ker > 0:
        ax.plot([-8, 8], [8, -8], color=ROSSO, lw=3, ls="--", alpha=a_ker, zorder=4)
        etichetta(ax, (-3.2, 3.2), "ker f", ROSSO, alpha=a_ker, dx=0.25)
    for s in (-3, -2, -1, 1, 2, 3):
        p = M @ np.array([-s, s], float)
        ax.plot(*p, "o", color=ROSSO, ms=8, alpha=fade(t, 2.0), zorder=6)
    a_im = fade(t, 8.2)
    if a_im > 0:
        ax.plot([-4, 4], [-8, 8], color=VERDE, lw=3.5, alpha=a_im, zorder=4)
        etichetta(ax, (2.1, 4.2), "Im f", VERDE, alpha=a_im, dx=0.25)
    c1, c2 = M @ [1, 0], M @ [0, 1]
    freccia(ax, (0, 0), c2, E2); freccia(ax, (0, 0), c1, E1, lw=2.4)
    testo(tx, t, 0, "Rango 1: il piano si schiaccia", [
        ("Ora le colonne sono parallele:", {"passo": 0.24}),
        ("f(x, y) = (x + y, 2x + 2y)", {"dopo": 0.8, "colore": "#5b6678"}),
        ("Nucleo: risolvo A x = 0  →  x = −y\nker f = Span(−1, 1)   (retta rossa)", {"dopo": 1.8, "passo": 0.16}),
        ("Durante la deformazione i punti rossi\nfiniscono tutti nell'origine.", {"dopo": 4.2, "passo": 0.16}),
        ("Immagine: leggo le colonne\nIm f = Span(1, 2)   (retta verde)", {"dopo": 8.4, "colore": VERDE}),
    ])
    matrice(tx, 0.05, 0.605, A_RANGO1, alpha=fade(t, 0.6), size=17)


@scena(9)
def nullita_rango(fig, ax, tx, t):
    piano(ax, A_RANGO1)
    ax.plot([-8, 8], [8, -8], color=ROSSO, lw=2, ls="--", alpha=0.35, zorder=4)
    ax.plot([-4, 4], [-8, 8], color=VERDE, lw=3.5, zorder=4)
    ax.plot(0, 0, "o", color=ROSSO, ms=10, zorder=6)
    etichetta(ax, (2.1, 4.2), "Im f", VERDE, dx=0.25)
    testo(tx, t, 0, "Nullità + rango", [
        ("Teorema (nullità più rango):", {"peso": "bold"}),
        (r"$\dim\ker f+\dim \mathrm{Im}\, f=\dim V$", {"dopo": 0.6, "size": 22, "colore": VERDE, "passo": 0.12}),
        ("Qui:   1  +  1  =  2 = dim ℝ²", {"dopo": 1.8, "size": 19, "peso": "bold"}),
        ("Una dimensione si perde nel nucleo,\nl'altra sopravvive nell'immagine.", {"dopo": 3.0}),
        ("• nucleo ≠ {0}  → non iniettiva\n• Im f ≠ ℝ²      → non suriettiva", {"dopo": 5.0, "colore": ROSSO}),
    ])


VISTA_ES = (-5, 19, -13, 7)


@scena(16)
def interpolazione(fig, ax, tx, t):
    piano(ax, I2, vista=VISTA_ES, griglia=False)
    b1, b2, w1, w2 = np.array([1, 0.]), np.array([1, 1.]), np.array([1, 2.]), np.array([3, -1.])
    fase2 = t >= 7.0
    if not fase2:
        freccia(ax, (0, 0), b1, E1); freccia(ax, (0, 0), b2, E2)
        etichetta(ax, b1, "b₁", E1, dy=-1.2); etichetta(ax, b2, "b₂", E2, dy=0.3)
        freccia(ax, (0, 0), (2, 5), VIOLA, lw=3.2); etichetta(ax, (2, 5), "v = (2, 5)", VIOLA)
        u1, u2 = ease((t - 3.0) / 1.2), ease((t - 4.3) / 1.4)
        if u1 > 0:
            freccia(ax, (0, 0), (-3 * u1, 0), E1, lw=2.2, tratteggio=True)
        if u2 > 0:
            freccia(ax, (-3, 0), (-3 + 5 * u2, 5 * u2), E2, lw=2.2, tratteggio=True)
        if u1 > 0.9:
            etichetta(ax, (-3, 0), "−3 b₁", E1, dy=-1.3, dx=-0.6)
    else:
        freccia(ax, (0, 0), w1, E1); freccia(ax, (0, 0), w2, E2)
        etichetta(ax, w1, "f(b₁)", E1, dx=-2.6); etichetta(ax, w2, "f(b₂)", E2, dy=-1.3)
        u1, u2, u3 = ease((t - 8.5) / 1.2), ease((t - 9.8) / 1.5), fade(t, 11.4)
        if u1 > 0:
            freccia(ax, (0, 0), -3 * u1 * w1, E1, lw=2.2, tratteggio=True)
        if u2 > 0:
            freccia(ax, -3 * w1, -3 * w1 + 5 * u2 * w2, E2, lw=2.2, tratteggio=True)
        if u3 > 0:
            freccia(ax, (0, 0), (12, -11), VIOLA, lw=3.5, alpha=u3)
            etichetta(ax, (12, -11), "f(v) = (12, −11)", VIOLA, alpha=u3, dx=-3.5, dy=-1.6)
        u4 = fade(t, 13.4)
        if u4 > 0:
            freccia(ax, (0, 0), (17, 1), GRIGIO, lw=2, tratteggio=True, alpha=u4)
            etichetta(ax, (17, 1), "(17, 1) ✗", GRIGIO, alpha=u4, dx=-3.4, dy=0.5)
    testo(tx, t, 0, "Esercizio: interpolazione", [
        ("Base $\\mathcal{B}$ = ((1, 0), (1, 1)),\nf(1, 0) = (1, 2),  f(1, 1) = (3, −1).\nQuanto vale f(2, 5)?", {}),
        ("1) Coordinate in $\\mathcal{B}$:\n    (2, 5) = −3·(1, 0) + 5·(1, 1)", {"dopo": 2.2, "colore": OCRA}),
        ("2) Stessi coefficienti sulle immagini:\n    f(2, 5) = −3·(1, 2) + 5·(3, −1) = (12, −11)",
         {"dopo": 7.6, "colore": VIOLA}),
        ("Errore tipico: usare 2 e 5 come se fossero\ncoordinate in $\\mathcal{B}$ → (17, 1), sbagliato.",
         {"dopo": 12.8, "colore": ROSSO}),
    ])


@scena(9)
def riepilogo(fig, ax, tx, t):
    piano(ax, A_GUIDA, alpha_griglia=0.25)
    parallelogramma(ax, A_GUIDA, alpha=0.12)
    freccia(ax, (0, 0), (2, 1), E1); freccia(ax, (0, 0), (-1, 3), E2)
    testo(tx, t, 0, "Da ricordare", [
        ("• Le colonne di A sono f(e₁), …, f(eₙ).", {}),
        ("• ker f: risolvi A x = 0.", {"dopo": 1.0}),
        ("• Im f = Span delle colonne,\n   dim Im f = rg A.", {"dopo": 2.0}),
        ("• dim ker f + rg f = dim V.", {"dopo": 3.0}),
        ("• iniettiva ⟺ ker f = {0};\n   suriettiva ⟺ rg f = dim W.", {"dopo": 4.0}),
        ("Prova tu sulla pagina interattiva.", {"dopo": 5.6, "colore": VERDE, "peso": "bold"}),
    ])


def main(uscita="applicazioni_lineari.mp4"):
    fig = plt.figure(figsize=(12.8, 7.2), dpi=100, facecolor=CARTA)
    # libx264 se c'è; su Fedora (ffmpeg-free) c'è solo libopenh264
    import subprocess
    enc = subprocess.run(["ffmpeg", "-hide_banner", "-encoders"], capture_output=True, text=True).stdout
    codec = "libx264" if "libx264" in enc else "libopenh264"
    writer = FFMpegWriter(fps=FPS, codec=codec, bitrate=4000, extra_args=["-pix_fmt", "yuv420p"])
    totale = sum(d for d, _ in SCENE)
    with writer.saving(fig, uscita, dpi=100):
        n = 0
        for durata, f in SCENE:
            for k in range(int(durata * FPS)):
                t = k / FPS
                fig.clf()
                ax = fig.add_axes([0.02, 0.08, 0.50, 0.89])
                tx = fig.add_axes([0.55, 0.08, 0.43, 0.89])
                f(fig, ax, tx, t)
                # dissolvenza in apertura e chiusura di ogni scena
                a = min(1.0, t / 0.35, (durata - t) / 0.35)
                if a < 1:
                    fig.patches.append(plt.Rectangle((0, 0), 1, 1, transform=fig.transFigure, color=CARTA,
                                                     alpha=1 - max(a, 0), zorder=100))
                sottotitolo(fig, "GAL • Applicazioni lineari (§15 della guida, cap. 3 delle note)", 0.8)
                writer.grab_frame(facecolor=CARTA)
                n += 1
                if n % 150 == 0:
                    print(f"{n / FPS:.0f}/{totale} s", flush=True)
    print("Fatto:", uscita)


if __name__ == "__main__":
    main(*sys.argv[1:])
