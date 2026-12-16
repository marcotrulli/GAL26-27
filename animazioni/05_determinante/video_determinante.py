"""Video «Determinante» per GAL (89 secondi, 1280x720).
Copre il §05 della guida (cap. 1.3 delle note): area con segno, det = 0, Laplace, Gauss e le tre mosse,
Binet e det(λA), esercizio con parametro e l'errore tipico.
Serve: python con numpy e matplotlib, e ffmpeg installato.
Uso:  python video_determinante.py  ->  determinante.mp4
Anteprime: python video_determinante.py anteprima prova area:9 gauss:10"""
import sys

import numpy as np
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.animation import FFMpegWriter
from mpl_toolkits.mplot3d.art3d import Poly3DCollection

FPS = 30
BLU, VERDE, OCRA, ROSSO, VIOLA = "#1d3557", "#17707f", "#b07a1e", "#8e2f3c", "#6a4c93"
E1, E2, E3, GRIGIO, CARTA = "#c2410c", "#1d6fb8", "#2f855a", "#8a94a3", "#ffffff"
plt.rcParams.update({"font.family": "DejaVu Sans", "mathtext.fontset": "dejavuserif"})
VISTA = (-2.5, 6.5, -1.0, 8.0)
I2 = np.eye(2)

A_ES = np.array([[2.0, 1.0], [3.0, 4.0]])                         # det = 5 (§05)
L3 = np.array([[2.0, 0, 1], [1, 3, 0], [4, 0, 2]])                # Laplace: det = 0 (§05)
G3 = np.array([[1.0, 2, 1], [2, 1, 0], [1, 1, 2]])                # Gauss: det = −5 (§05)
assert abs(np.linalg.det(A_ES) - 5) < 1e-9 and abs(np.linalg.det(L3)) < 1e-9
assert abs(np.linalg.det(G3) + 5) < 1e-9


def ease(u):
    u = min(max(u, 0.0), 1.0)
    return 3 * u * u - 2 * u ** 3


def fade(t, t0, d=0.6):
    return ease((t - t0) / d)


def mat(a, b, c, d):
    return r"\left(\genfrac{}{}{0}{}{%s}{%s}\ \ \genfrac{}{}{0}{}{%s}{%s}\right)" % (a, c, b, d)


def piano(ax, vista=VISTA, M=None, alpha=0.35):
    x0, x1, y0, y1 = vista
    ax.set_xlim(x0, x1); ax.set_ylim(y0, y1); ax.set_aspect("equal"); ax.axis("off")
    for k in range(int(np.floor(min(x0, y0))) - 1, int(np.ceil(max(x1, y1))) + 2):
        ax.plot([k, k], [y0 - 5, y1 + 5], color="#e3e7ed", lw=0.8, zorder=0)
        ax.plot([x0 - 5, x1 + 5], [k, k], color="#e3e7ed", lw=0.8, zorder=0)
    ax.axhline(0, color=GRIGIO, lw=1, zorder=1); ax.axvline(0, color=GRIGIO, lw=1, zorder=1)
    if M is not None:
        for k in range(-20, 21):
            for p, q in (((k, -20), (k, 20)), ((-20, k), (20, k))):
                a, b = M @ np.array(p, float), M @ np.array(q, float)
                ax.plot([a[0], b[0]], [a[1], b[1]], color=VERDE, lw=0.9, alpha=alpha, zorder=2)


def freccia(ax, a, b, colore, lw=3, alpha=1.0):
    a, b = np.asarray(a, float), np.asarray(b, float)
    if np.linalg.norm(b - a) < 1e-3 or alpha <= 0:
        return
    ax.annotate("", xy=b, xytext=a, zorder=5,
                arrowprops=dict(arrowstyle="-|>", color=colore, lw=lw, alpha=alpha, mutation_scale=18 + 2 * lw,
                                shrinkA=0, shrinkB=0))


def etichetta(ax, p, s, colore, dx=0.12, dy=0.12, size=16, alpha=1.0, ha="left"):
    if alpha > 0:
        ax.text(p[0] + dx, p[1] + dy, s, color=colore, fontsize=size, alpha=alpha, ha=ha, zorder=8,
                fontweight="bold", bbox=dict(fc=CARTA, ec="none", alpha=0.75 * alpha, pad=1.5))


def parallelogramma(ax, v, w, alpha=1.0, testo=True):
    """Parallelogramma di v e w colorato secondo il segno di det(v | w), con le due frecce."""
    d = v[0] * w[1] - v[1] * w[0]
    col = VERDE if d > 1e-6 else (ROSSO if d < -1e-6 else GRIGIO)
    P = np.array([[0, 0], v, v + w, w])
    ax.fill(P[:, 0], P[:, 1], color=col, alpha=0.22 * alpha, zorder=2, lw=0)
    ax.plot(*np.vstack([P, P[:1]]).T, color=col, lw=1.4, alpha=0.8 * alpha, zorder=3)
    freccia(ax, (0, 0), v, E1, alpha=alpha); freccia(ax, (0, 0), w, E2, alpha=alpha)
    if testo:
        c = P.mean(axis=0)
        etichetta(ax, c, f"det = {d:+.1f}".replace(".", ",").replace("-", "−"), col, dx=0, dy=0, ha="center",
                  size=15, alpha=alpha)
    return d


def matrice3(tx, x, y, M, colore, alpha=1.0, size=17, dx=0.055, dy=0.05):
    """Matrice disegnata a mano nel pannello di testo: (x, y) è l'angolo in alto a sinistra."""
    if alpha <= 0:
        return
    m, n = len(M), len(M[0])
    for i in range(m):
        for j in range(n):
            tx.text(x + 0.03 + j * dx, y - i * dy, str(M[i][j]).replace("-", "−"), fontsize=size, color=colore,
                    ha="center", va="top", alpha=alpha, family="DejaVu Serif")
    h = m * dy + 0.012
    s = np.linspace(0, 1, 30)
    for lato, x0 in ((1, x + 0.004), (-1, x + 0.03 + (n - 1) * dx + 0.026)):
        xs = x0 + lato * (0.012 * (1 - (2 * s - 1) ** 2)) * -1 + lato * 0.012
        tx.plot(xs, y + 0.006 - s * h, color=colore, lw=1.3, alpha=alpha)


def testo(tx, t, t0, titolo, righe, colore_titolo=BLU):
    tx.set_xlim(0, 1); tx.set_ylim(0, 1); tx.axis("off")
    a = fade(t, t0)
    tx.text(0.0, 0.93, titolo, fontsize=25, fontweight="bold", color=colore_titolo, va="top",
            family="DejaVu Serif", alpha=a)
    tx.plot([0, 0.95], [0.84, 0.84], color=VERDE, lw=1.2, alpha=a)
    y = 0.78
    for i, (s, opz) in enumerate(righe):
        b = fade(t, t0 + 0.4 + opz.get("dopo", 0.9 * i))
        tx.text(opz.get("x", 0.0), y, s, fontsize=opz.get("size", 16.5), color=opz.get("colore", "#1b2433"),
                va="top", alpha=b, linespacing=1.45, fontweight=opz.get("peso", "normal"))
        y -= opz.get("passo", 0.075 * (s.count("\n") + 1) + 0.035)


def sottotitolo(fig, s, alpha):
    fig.text(0.5, 0.035, s, ha="center", fontsize=13, color="#5b6678", alpha=alpha)


SCENE = []


def scena(durata):
    def reg(f):
        SCENE.append((durata, f))
        return f
    return reg


@scena(5)
def titolo(fig, ax, tx, t):
    u = ease((t - 1.0) / 2.5)
    M = (1 - u) * I2 + u * A_ES
    piano(ax, M=M, alpha=0.25)
    parallelogramma(ax, M[:, 0], M[:, 1], testo=u > 0.95)
    tx.set_xlim(0, 1); tx.set_ylim(0, 1); tx.axis("off")
    a = fade(t, 0.2, 0.8)
    tx.text(0, 0.72, "GAL • §05 della guida", fontsize=15, color=VERDE, fontweight="bold", alpha=a)
    tx.text(0, 0.62, "Il\ndeterminante", fontsize=42, color=BLU, fontweight="bold", va="top",
            family="DejaVu Serif", alpha=a, linespacing=1.1)
    tx.text(0, 0.30, "Un numero che dice di quanto una matrice\ningrandisce le aree, e se si può invertire.",
            fontsize=17, va="top", alpha=fade(t, 1.2), linespacing=1.5)


@scena(11)
def area(fig, ax, tx, t):
    u = ease((t - 1.5) / 3.5)
    M = (1 - u) * I2 + u * A_ES
    piano(ax, M=M, alpha=0.3)
    parallelogramma(ax, M[:, 0], M[:, 1], testo=t > 1.0)
    etichetta(ax, M[:, 0], "(2, 3)" if u > 0.95 else "e₁", E1, dy=-0.5)
    etichetta(ax, M[:, 1], "(1, 4)" if u > 0.95 else "e₂", E2)
    testo(tx, t, 0, "Area con segno", [
        ("Le colonne di A sono le immagini di e₁ ed e₂:\nil quadrato di area 1 diventa un parallelogramma.",
         {"passo": 0.17}),
        (r"$\det " + mat(2, 1, 3, 4) + r" = ad - bc = 2\cdot 4 - 1\cdot 3 = 5$", {"dopo": 4.4, "size": 20,
                                                                              "colore": VERDE, "passo": 0.13}),
        ("|det A| è l'area del parallelogramma:\nogni area viene moltiplicata per 5.", {"dopo": 6.0, "passo": 0.17}),
        ("det ≠ 0: rango 2, A è invertibile.", {"dopo": 8.0, "colore": VERDE, "peso": "bold"}),
    ])


@scena(10)
def segno(fig, ax, tx, t):
    piano(ax)
    v = np.array([2.0, 3.0])
    th0 = np.arctan2(4, 1)
    th = th0 - np.radians(60) * ease((t - 1.5) / 6.0)        # w gira e attraversa la retta di v (a t ≈ 3,5)
    w = np.hypot(1, 4) * np.array([np.cos(th), np.sin(th)])
    d = parallelogramma(ax, v, w)
    if abs(d) < 0.6:
        ax.plot([-3 * v[0], 3 * v[0]], [-3 * v[1], 3 * v[1]], color=GRIGIO, ls="--", lw=1.2, zorder=1)
    testo(tx, t, 0, "Il segno", [
        ("Faccio girare la seconda colonna w.", {}),
        ("• det > 0: v → w in senso antiorario", {"dopo": 1.0, "colore": VERDE}),
        ("• det = 0: v e w sono allineati", {"dopo": 3.0, "colore": GRIGIO}),
        ("• det < 0: l'orientazione si rovescia", {"dopo": 5.0, "colore": ROSSO, "passo": 0.13}),
        ("Scambiare le due colonne (o due righe)\ncambia il segno: det(w | v) = −det(v | w).", {"dopo": 7.0}),
    ])


@scena(11)
def zero(fig, ax, tx, t):
    lam = 2 * ease((t - 1.5) / 5.5)                          # λ da 0 a 2
    M = np.array([[1.0, lam], [2.0, 4.0]])
    piano(ax, M=M, alpha=0.3)
    parallelogramma(ax, M[:, 0], M[:, 1])
    etichetta(ax, (-2.3, 7.3), f"λ = {lam:.1f}".replace(".", ","), OCRA, size=17)
    if lam > 1.98:
        etichetta(ax, (-2.3, -0.8), "tutto il piano su una retta", ROSSO, size=14)
    testo(tx, t, 0, "Quando det = 0", [
        (r"$A_\lambda = " + mat(1, r"\lambda", 2, 4) + r",\qquad \det A_\lambda = 4 - 2\lambda$",
         {"size": 20, "colore": OCRA, "passo": 0.13}),
        ("λ ≠ 2: det ≠ 0, rango 2, invertibile.", {"dopo": 1.6, "colore": VERDE}),
        ("λ = 2: le colonne (1, 2) e (2, 4) sono parallele.\nL'area si schiaccia a 0.", {"dopo": 6.8, "colore": ROSSO,
                                                                                    "passo": 0.17}),
        (r"$\det A = 0 \Leftrightarrow \mathrm{rg}\,A < n \Leftrightarrow A$ non invertibile",
         {"dopo": 8.4, "size": 18, "colore": BLU}),
    ])


@scena(11)
def laplace(fig, ax, tx, t):
    ax.remove()
    ax3 = fig.add_axes([0.02, 0.08, 0.50, 0.89], projection="3d")
    ax3.set_axis_off()
    g = ease((t - 6.0) / 3.0)                                 # alla fine guardo il piano di taglio: è piatto
    ax3.view_init(elev=22 * (1 - g), azim=-55 - 35 * g)
    c = [L3[:, j] for j in range(3)]
    a = fade(t, 5.0)
    if a > 0:
        V = np.array([x * c[0] + y * c[1] + z * c[2] for x in (0, 1) for y in (0, 1) for z in (0, 1)])
        facce = [[0, 1, 3, 2], [4, 5, 7, 6], [0, 1, 5, 4], [2, 3, 7, 6], [0, 2, 6, 4], [1, 3, 7, 5]]
        ax3.add_collection3d(Poly3DCollection([V[f] for f in facce], facecolor=GRIGIO, alpha=0.25 * a,
                                              edgecolor=GRIGIO, lw=0.8))
    for j, colore in enumerate((E1, E2, E3)):
        ax3.quiver(0, 0, 0, *c[j], color=colore, lw=2.6, arrow_length_ratio=0.12)
        ax3.text(*(c[j] * 1.08), f"col {j + 1}", color=colore, fontsize=12, fontweight="bold")
    ax3.set_xlim(0, 4); ax3.set_ylim(0, 4); ax3.set_zlim(0, 4)
    testo(tx, t, 0, "Laplace (3×3)", [
        ("Sviluppo lungo la riga o colonna con più zeri.\nSegni a scacchiera: + − + / − + − / + − +",
         {"passo": 0.17}),
        ("det", {"dopo": 1.8, "size": 18, "colore": VERDE, "passo": 0.005}),
        (r"$= 3\cdot\det" + mat(2, 1, 4, 2) + r" = 3\,(4-4) = 0$", {"x": 0.27, "dopo": 2.4, "size": 18,
                                                                  "colore": VERDE, "passo": 0.17}),
        ("(colonna 2: un solo numero non nullo, il 3)", {"dopo": 3.0, "size": 14, "colore": "#5b6678"}),
        ("|det| è il volume del parallelepipedo:\ncolonna 1 = 2 · colonna 3, quindi è piatto.",
         {"dopo": 5.0, "passo": 0.17}),
        ("Volume 0: le colonne sono dipendenti.", {"dopo": 7.0, "colore": ROSSO, "peso": "bold"}),
    ])
    matrice3(tx, 0.07, 0.62, L3.astype(int).tolist(), VERDE, alpha=fade(t, 2.2), size=16)


@scena(12)
def gauss(fig, ax, tx, t):
    piano(ax)
    v = np.array([3.0, 1.0])
    k = 1.5 * np.sin(np.pi * ease((t - 1.0) / 6.0))          # w ← w + k v: taglio, poi torna
    w = np.array([1.0, 2.0]) + k * v
    parallelogramma(ax, v, w)
    etichetta(ax, (-2.3, 7.3), f"w + {k:.1f}·v".replace(".", ","), OCRA, size=16)
    testo(tx, t, 0, "Gauss e le tre mosse", [
        ("Sommare a una riga un multiplo di un'altra\nnon cambia l'area: è un taglio.", {"passo": 0.17}),
        ("• Rᵢ ↔ Rⱼ: il det cambia segno", {"dopo": 2.4, "colore": ROSSO}),
        ("• Rᵢ ← c Rᵢ: il det si moltiplica per c", {"dopo": 3.2, "colore": OCRA}),
        ("• Rᵢ ← Rᵢ + c Rⱼ: il det non cambia", {"dopo": 4.0, "colore": VERDE, "passo": 0.13}),
        ("A triangolare: det = prodotto della diagonale.", {"dopo": 5.6}),
        ("det", {"dopo": 7.4, "size": 18, "colore": VERDE, "passo": 0.005}),
        (r"$= 1\cdot(-3)\cdot\frac{5}{3} = -5$", {"x": 0.33, "dopo": 8.2, "size": 19, "colore": VERDE}),
    ])
    matrice3(tx, 0.07, 0.165, [[1, 2, 1], [0, -3, -2], [0, 0, "5/3"]], VERDE, alpha=fade(t, 7.8), size=14, dx=0.075)


@scena(10)
def binet(fig, ax, tx, t):
    B = np.array([[2.0, 0.0], [0.0, 1.0]])                   # det B = 2
    C = np.array([[1.0, 1.0], [0.0, 1.5]])                   # det C = 1,5
    u1, u2 = ease((t - 1.0) / 2.5), ease((t - 4.5) / 2.5)
    M = ((1 - u2) * I2 + u2 * C) @ ((1 - u1) * I2 + u1 * B)
    piano(ax, M=M, alpha=0.3)
    parallelogramma(ax, M[:, 0], M[:, 1])
    testo(tx, t, 0, "Binet e det(λA)", [
        (r"$\det(AB) = \det A\cdot\det B$", {"size": 21, "colore": VERDE, "passo": 0.1}),
        ("Prima B raddoppia le aree (det 2),\npoi A le moltiplica per 1,5: in tutto 3.", {"dopo": 1.0, "passo": 0.17}),
        (r"$\det(A^T) = \det A,\qquad \det(A^{-1}) = 1/\det A$", {"dopo": 6.4, "size": 19, "colore": OCRA,
                                                                   "passo": 0.1}),
        (r"$\det(\lambda A) = \lambda^n \det A$", {"dopo": 7.6, "size": 21, "colore": OCRA}),
    ])


@scena(10)
def errore(fig, ax, tx, t):
    piano(ax)
    v, w = np.array([1.0, 0.5]), np.array([0.5, 1.5])
    s = 1 + ease((t - 1.5) / 3.0)                            # 2A: ogni colonna raddoppia
    parallelogramma(ax, s * v, s * w)
    a = fade(t, 5.5)
    if a > 0:
        P = np.array([[0, 0], 2 * v, 2 * v + w, w])          # come sarebbe con det × 2 (sbagliato)
        ax.plot(*np.vstack([P, P[:1]]).T, color=GRIGIO, ls="--", lw=2, alpha=a, zorder=4)
        etichetta(ax, (-2.3, 7.3), "area × 2 ✗", GRIGIO, alpha=a, size=15)
    testo(tx, t, 0, "L'errore tipico", [
        ("A è 2×2 con det A = 1,25. Quanto vale det(2A)?", {}),
        ("Ogni colonna raddoppia: l'area fa × 4.", {"dopo": 2.0}),
        (r"$\det(2A) = 2^2\det A = 5$", {"dopo": 3.6, "size": 21, "colore": VERDE, "passo": 0.1}),
        ("Errore tipico: det(2A) = 2 det A ✗", {"dopo": 5.4, "colore": ROSSO, "passo": 0.11}),
        ("Con Gauss: ricordati il −1 a ogni scambio\ne di dividere per c se moltiplichi una riga.",
         {"dopo": 7.0}),
    ])


@scena(9)
def riepilogo(fig, ax, tx, t):
    piano(ax, M=A_ES, alpha=0.2)
    parallelogramma(ax, A_ES[:, 0], A_ES[:, 1], alpha=0.6, testo=False)
    testo(tx, t, 0, "Da ricordare", [
        ("• 2×2: det = ad − bc. 3×3: Laplace o Gauss.", {}),
        ("• |det| = area (volume); il segno dà il verso.", {"dopo": 1.0}),
        ("• det ≠ 0 ⟺ rango n ⟺ invertibile.", {"dopo": 2.0}),
        ("• Scambio: −1. Riga per c: × c. Somma: nulla.", {"dopo": 3.0}),
        ("• det(AB) = det A det B;  det(λA) = λⁿ det A.", {"dopo": 4.0, "passo": 0.12}),
        ("Prova tu sulla pagina interattiva\ne nell'app di studio.", {"dopo": 5.4, "colore": VERDE, "peso": "bold"}),
    ])


def main(uscita="determinante.mp4", solo=None):
    fig = plt.figure(figsize=(12.8, 7.2), dpi=100, facecolor=CARTA)
    import subprocess
    enc = subprocess.run(["ffmpeg", "-hide_banner", "-encoders"], capture_output=True, text=True).stdout
    codec = "libx264" if "libx264" in enc else "libopenh264"
    totale = sum(d for d, _ in SCENE)

    def fotogramma(durata, f, t):
        fig.clf()
        ax = fig.add_axes([0.02, 0.08, 0.50, 0.89])
        tx = fig.add_axes([0.55, 0.08, 0.43, 0.89])
        f(fig, ax, tx, t)
        a = min(1.0, t / 0.35, (durata - t) / 0.35)
        if a < 1:
            fig.patches.append(plt.Rectangle((0, 0), 1, 1, transform=fig.transFigure, color=CARTA,
                                             alpha=1 - max(a, 0), zorder=100))
        sottotitolo(fig, "GAL • Determinante (§05 della guida, cap. 1.3 delle note)", 0.8)

    if solo:
        for voce in solo:
            nome, sec = voce.split(":")
            durata, f = next((d, g) for d, g in SCENE if g.__name__ == nome)
            fotogramma(durata, f, float(sec))
            fig.savefig(f"{uscita}_{nome}_{sec}.png", facecolor=CARTA)
        return

    writer = FFMpegWriter(fps=FPS, codec=codec, bitrate=4000, extra_args=["-pix_fmt", "yuv420p"])
    with writer.saving(fig, uscita, dpi=100):
        n = 0
        for durata, f in SCENE:
            for k in range(int(durata * FPS)):
                fotogramma(durata, f, k / FPS)
                writer.grab_frame(facecolor=CARTA)
                n += 1
                if n % 150 == 0:
                    print(f"{n / FPS:.0f}/{totale} s", flush=True)
    print("Fatto:", uscita, f"({totale} s)")


if __name__ == "__main__":
    if len(sys.argv) > 2 and sys.argv[1] == "anteprima":
        main(sys.argv[2], solo=sys.argv[3:])
    else:
        main(*sys.argv[1:2])
