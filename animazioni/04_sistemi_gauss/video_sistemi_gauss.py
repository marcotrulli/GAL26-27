"""Video «Sistemi lineari e Gauss» per GAL (71 secondi, 1280x720).
Copre il §04 della guida (cap. 1.2 delle note): ogni equazione è una retta (o un piano), le mosse di Gauss
ruotano le rette senza spostare la soluzione, Rouché-Capelli, sistemi con parametro.
Serve: python con numpy e matplotlib, e ffmpeg installato.
Uso:  python video_sistemi_gauss.py  ->  sistemi_gauss.mp4
Anteprime: python video_sistemi_gauss.py anteprima prova mosse:9 parametro:10"""
import sys

import numpy as np
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.animation import FFMpegWriter

FPS = 30
BLU, VERDE, OCRA, ROSSO, VIOLA = "#1d3557", "#17707f", "#b07a1e", "#8e2f3c", "#6a4c93"
E1, E2, E3, GRIGIO, CARTA = "#c2410c", "#1d6fb8", "#2f855a", "#8a94a3", "#ffffff"
plt.rcParams.update({"font.family": "DejaVu Sans", "mathtext.fontset": "dejavuserif"})
VISTA = (-4, 4, -4, 4)

# x + y = 3, 2x − y = 0: soluzione (1, 2); dopo R₂ ← R₂ − 2R₁: −3y = −6
R1, R2 = np.array([1.0, 1.0, 3.0]), np.array([2.0, -1.0, 0.0])
SOL = np.array([1.0, 2.0])
# esempio del §04 in R³: soluzione (1, 1, 2)
A3, B3 = np.array([[1.0, 1, 1], [2, 3, 1], [1, 2, 3]]), np.array([4.0, 7, 9])
assert np.allclose(np.linalg.solve(np.array([R1[:2], R2[:2]]), [R1[2], R2[2]]), SOL)
assert np.allclose(np.linalg.solve(A3, B3), [1, 1, 2])
assert np.allclose(R2 - 2 * R1, [0, -3, -6])


def ease(u):
    u = min(max(u, 0.0), 1.0)
    return 3 * u * u - 2 * u ** 3


def fade(t, t0, d=0.6):
    return ease((t - t0) / d)


def aug(righe):
    """Matrice completa (a b | c) in mathtext, una colonna alla volta."""
    colonne = list(zip(*righe))
    pezzi = [r"\genfrac{}{}{0}{}{%s}{%s}" % c for c in colonne[:-1]]
    return r"\left(" + r"\ \ ".join(pezzi) + r"\ \left|\ \genfrac{}{}{0}{}{%s}{%s}\right.\right)" % colonne[-1]


def piano(ax, vista=VISTA):
    x0, x1, y0, y1 = vista
    ax.set_xlim(x0, x1); ax.set_ylim(y0, y1); ax.set_aspect("equal"); ax.axis("off")
    for k in range(int(np.floor(min(x0, y0))) - 1, int(np.ceil(max(x1, y1))) + 2):
        ax.plot([k, k], [y0 - 5, y1 + 5], color="#e3e7ed", lw=0.8, zorder=0)
        ax.plot([x0 - 5, x1 + 5], [k, k], color="#e3e7ed", lw=0.8, zorder=0)
    ax.axhline(0, color=GRIGIO, lw=1, zorder=1); ax.axvline(0, color=GRIGIO, lw=1, zorder=1)


def retta_eq(ax, r, colore, alpha=1.0, lw=3, ls="-"):
    """Retta a x + b y = c."""
    a, b, c = r
    if alpha <= 0 or abs(a) + abs(b) < 1e-12:
        return
    n = np.array([a, b]) / np.hypot(a, b)
    p = c / np.hypot(a, b) * n
    d = np.array([-n[1], n[0]])
    ax.plot([p[0] - 12 * d[0], p[0] + 12 * d[0]], [p[1] - 12 * d[1], p[1] + 12 * d[1]], color=colore, lw=lw,
            alpha=alpha, ls=ls, zorder=3)


def etichetta(ax, p, s, colore, dx=0.15, dy=0.15, size=16, alpha=1.0, ha="left"):
    if alpha <= 0:
        return
    ax.text(p[0] + dx, p[1] + dy, s, color=colore, fontsize=size, alpha=alpha, ha=ha, zorder=8,
            fontweight="bold", bbox=dict(fc=CARTA, ec="none", alpha=0.75 * alpha, pad=1.5))


def punto(ax, p, colore, alpha=1.0, ms=10):
    if alpha > 0:
        ax.plot(*p, "o", color=colore, ms=ms, alpha=alpha, zorder=7)


def testo(tx, t, t0, titolo, righe, colore_titolo=BLU):
    tx.set_xlim(0, 1); tx.set_ylim(0, 1); tx.axis("off")
    a = fade(t, t0)
    tx.text(0.0, 0.93, titolo, fontsize=25, fontweight="bold", color=colore_titolo, va="top",
            family="DejaVu Serif", alpha=a)
    tx.plot([0, 0.95], [0.84, 0.84], color=VERDE, lw=1.2, alpha=a)
    y = 0.78
    for i, (s, opz) in enumerate(righe):
        ritardo = opz.get("dopo", 0.9 * i)
        b = fade(t, t0 + 0.4 + ritardo)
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
    piano(ax)
    retta_eq(ax, R1, E1, alpha=fade(t, 0.4))
    retta_eq(ax, R2, E2, alpha=fade(t, 1.0))
    punto(ax, SOL, VIOLA, alpha=fade(t, 1.8))
    tx.set_xlim(0, 1); tx.set_ylim(0, 1); tx.axis("off")
    a = fade(t, 0.2, 0.8)
    tx.text(0, 0.72, "GAL • §04 della guida", fontsize=15, color=VERDE, fontweight="bold", alpha=a)
    tx.text(0, 0.62, "Sistemi lineari\ne Gauss", fontsize=42, color=BLU, fontweight="bold", va="top",
            family="DejaVu Serif", alpha=a, linespacing=1.1)
    tx.text(0, 0.30, "Le mosse di Gauss girano le rette,\nma la soluzione resta ferma.", fontsize=18,
            va="top", alpha=fade(t, 1.2), linespacing=1.5)


@scena(10)
def equazioni(fig, ax, tx, t):
    piano(ax)
    retta_eq(ax, R1, E1, alpha=fade(t, 0.8))
    etichetta(ax, (-2.5, 5.5 - 2.5 - 0.2), "x + y = 3", E1, alpha=fade(t, 0.8), size=14)
    retta_eq(ax, R2, E2, alpha=fade(t, 2.4))
    etichetta(ax, (-1.9, -3.8), "2x − y = 0", E2, alpha=fade(t, 2.4), size=14)
    punto(ax, SOL, VIOLA, alpha=fade(t, 4.4))
    etichetta(ax, SOL, "(1, 2)", VIOLA, dx=0.2, dy=0.1, alpha=fade(t, 4.4))
    testo(tx, t, 0, "Un'equazione, una retta", [
        ("Ogni equazione in x, y è una retta:\ni suoi punti sono le sue soluzioni.", {"passo": 0.16}),
        ("Il sistema chiede i punti comuni\na tutte le rette.", {"dopo": 2.2, "passo": 0.16}),
        ("x + y = 3,  2x − y = 0  →  (x, y) = (1, 2)", {"dopo": 4.2, "colore": VIOLA, "peso": "bold"}),
        (r"$(A\,|\,b) = " + aug([(1, 1, 3), (2, -1, 0)]) + "$", {"dopo": 6.0, "size": 21, "colore": OCRA,
                                                                    "passo": 0.13}),
        ("La barra separa coefficienti e termini noti.", {"dopo": 7.4, "colore": "#5b6678"}),
    ])


@scena(12)
def mosse(fig, ax, tx, t):
    piano(ax)
    u = ease((t - 3.0) / 3.5)
    nuova = R2 - 2 * u * R1                        # R₂ ← R₂ − 2R₁, un po' alla volta
    retta_eq(ax, R1, E1)
    retta_eq(ax, R2, E2, alpha=0.25 * fade(t, 3.0), ls="--", lw=2)
    retta_eq(ax, nuova, E2)
    punto(ax, SOL, VIOLA)
    etichetta(ax, SOL, "(1, 2) resta qui", VIOLA, dx=0.2, dy=0.15, alpha=fade(t, 6.6), size=14)
    testo(tx, t, 0, "Le mosse di Gauss", [
        ("Tre mosse non cambiano le soluzioni:", {}),
        ("• scambiare due righe", {"dopo": 0.7}),
        ("• moltiplicare una riga per c ≠ 0", {"dopo": 1.2}),
        ("• sommare a una riga un multiplo di un'altra", {"dopo": 1.7, "passo": 0.12}),
        (r"$R_2 \leftarrow R_2 - 2R_1:\quad -3y = -6$", {"dopo": 3.0, "size": 20, "colore": OCRA, "passo": 0.1}),
        ("La retta blu ruota intorno a (1, 2):\nil punto comune non si sposta.", {"dopo": 6.6, "passo": 0.16}),
        ("Ora è a scala: y = 2, poi x = 3 − 2 = 1.", {"dopo": 8.8, "colore": VERDE, "peso": "bold"}),
    ])


@scena(11)
def scala(fig, ax, tx, t):
    ax.remove()
    ax3 = fig.add_axes([0.02, 0.08, 0.50, 0.89], projection="3d")
    ax3.set_axis_off()
    ax3.view_init(elev=28, azim=-20 + 25 * t / 11)
    g = np.linspace(-1, 3, 40)
    X, Y = np.meshgrid(g, g)
    for i, colore in enumerate((E1, E2, E3)):
        a = fade(t, 0.6 + 1.2 * i)
        if a > 0:
            Z = (B3[i] - A3[i, 0] * X - A3[i, 1] * Y) / A3[i, 2]
            Z = np.where((Z > -1) & (Z < 5), Z, np.nan)        # taglio il piano al cubo visibile
            ax3.plot_surface(X, Y, Z, color=colore, alpha=0.28 * a, shade=False, linewidth=0)
    # rette di intersezione a due a due, tutte passanti per (1, 1, 2)
    a = fade(t, 3.8)
    if a > 0:
        for (i, j), colore in (((0, 1), VIOLA), ((1, 2), VIOLA), ((0, 2), VIOLA)):
            d = np.cross(A3[i], A3[j])
            d = d / np.linalg.norm(d)
            P = np.array([1.0, 1.0, 2.0]) + np.outer(np.linspace(-1.6, 1.6, 2), d)
            ax3.plot(*P.T, color=colore, lw=1.8, alpha=0.8 * a)
    a = fade(t, 4.8)
    if a > 0:
        ax3.scatter(1, 1, 2, color=VIOLA, s=80, alpha=a, depthshade=False)
        ax3.text(1.2, 1.2, 2.4, "(1, 1, 2)", color=VIOLA, fontsize=14, fontweight="bold", alpha=a)
    ax3.set_xlim(-1, 3); ax3.set_ylim(-1, 3); ax3.set_zlim(-1, 5)
    testo(tx, t, 0, "In R³: piani", [
        ("x + y + z = 4,  2x + 3y + z = 7,  x + 2y + 3z = 9", {"size": 15}),
        ("Tre piani, un punto comune.", {"dopo": 1.0, "passo": 0.1}),
        (r"$\rightarrow\ " + r"\left(\genfrac{}{}{0}{}{1}{0}\ \genfrac{}{}{0}{}{1}{1}\ \genfrac{}{}{0}{}{1}{-1}"
         r"\ \left|\ \genfrac{}{}{0}{}{4}{-1}\right.\right)" + "$", {"dopo": 2.4, "size": 20, "colore": OCRA,
                                                                     "passo": 0.12}),
        ("…ultima riga: 3z = 6.  Risalgo dal basso:", {"dopo": 3.8}),
        ("z = 2,  y = 1,  x = 1", {"dopo": 5.0, "colore": VIOLA, "peso": "bold", "passo": 0.1}),
        ("3 pivot = 3 incognite: nessuna variabile libera.", {"dopo": 6.6, "colore": VERDE}),
    ])


@scena(12)
def rouche(fig, ax, tx, t):
    piano(ax)
    fase_ = 0 if t < 4 else (1 if t < 8 else 2)
    if fase_ == 0:
        retta_eq(ax, R1, E1); retta_eq(ax, R2, E2); punto(ax, SOL, VIOLA)
        etichetta(ax, (-3.8, 3.4), "una soluzione", VIOLA, size=15)
    elif fase_ == 1:
        retta_eq(ax, (1, 1, 2), E1); retta_eq(ax, (2, 2, 5), E2)
        etichetta(ax, (-3.8, 3.4), "parallele: nessuna", ROSSO, size=15)
    else:
        retta_eq(ax, (1, 1, 2), E1, lw=5); retta_eq(ax, (2, 2, 4), E2, ls="--")
        etichetta(ax, (-3.8, 3.4), "coincidenti: infinite", VERDE, size=15)
    testo(tx, t, 0, "Rouché-Capelli", [
        (r"$Ax = b$ risolubile $\Leftrightarrow\ \mathrm{rg}(A) = \mathrm{rg}(A\,|\,b)$", {"size": 19,
                                                                                         "colore": OCRA,
                                                                                         "passo": 0.1}),
        ("rg(A) = rg(A|b) = n  →  una soluzione", {"dopo": 1.2, "colore": VIOLA}),
        (r"$" + aug([(1, 1, 2), (0, 0, 1)]) + r"$:  0 = 1,  rg(A) = 1 < 2", {"dopo": 4.0, "size": 18,
                                                                              "colore": ROSSO, "passo": 0.12}),
        (r"$" + aug([(1, 1, 2), (0, 0, 0)]) + r"$:  rg = 1 < n = 2", {"dopo": 8.0, "size": 18,
                                                                     "colore": VERDE, "passo": 0.12}),
        ("→ n − r = 1 parametro: (2 − t, t)", {"dopo": 9.0, "colore": VERDE}),
    ])


@scena(12)
def parametro(fig, ax, tx, t):
    piano(ax)
    lam = 6 - 4 * ease((t - 2.0) / 6.0)              # λ scende da 6 a 2
    retta_eq(ax, (1, 1, 1), E1, lw=4 if lam < 2.02 else 3)
    retta_eq(ax, (2, lam, 2), E2, ls="--" if lam < 2.02 else "-")
    punto(ax, (1, 0), VIOLA, alpha=1 if lam > 2.02 else 0.3)
    etichetta(ax, (-3.8, 3.4), f"λ = {lam:.1f}".replace(".", ","), OCRA, size=17)
    if lam < 2.02:
        etichetta(ax, (-3.8, -3.6), "λ = 2: le rette coincidono", VERDE, size=14)
    testo(tx, t, 0, "Esercizio con parametro", [
        ("x + y = 1,  2x + λy = 2", {}),
        (r"$\rightarrow\ " + aug([(1, 1, 1), (0, r"\lambda - 2", 0)]) + "$", {"dopo": 0.8, "size": 20,
                                                                              "colore": OCRA, "passo": 0.13}),
        ("λ ≠ 2: pivot λ − 2 ≠ 0 → unica soluzione (1, 0)", {"dopo": 2.2, "colore": VIOLA}),
        ("λ = 2: riga nulla → infinite: (1 − t, t)", {"dopo": 8.2, "colore": VERDE, "passo": 0.11}),
        ("Errore tipico: dividere per λ − 2\nsenza separare il caso λ = 2 ✗", {"dopo": 9.4, "colore": ROSSO}),
    ])


@scena(9)
def riepilogo(fig, ax, tx, t):
    piano(ax)
    retta_eq(ax, R1, E1, alpha=0.6); retta_eq(ax, R2, E2, alpha=0.6); punto(ax, SOL, VIOLA, alpha=0.6)
    testo(tx, t, 0, "Da ricordare", [
        ("• Equazione = retta (R²) o piano (R³).", {}),
        ("• Le 3 mosse di Gauss non cambiano le soluzioni.", {"dopo": 1.0}),
        ("• Rango = numero di pivot della forma a scala.", {"dopo": 2.0}),
        ("• rg(A) < rg(A|b): impossibile.", {"dopo": 3.0}),
        ("• rg = n: una soluzione; r < n: n − r parametri.", {"dopo": 4.0}),
        ("• Con un parametro: prima i casi, poi dividi.", {"dopo": 5.0, "passo": 0.12}),
        ("Prova tu sulla pagina interattiva\ne nell'app di studio.", {"dopo": 6.0, "colore": VERDE, "peso": "bold"}),
    ])


def main(uscita="sistemi_gauss.mp4", solo=None):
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
        sottotitolo(fig, "GAL • Sistemi lineari e Gauss (§04 della guida, cap. 1.2 delle note)", 0.8)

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
