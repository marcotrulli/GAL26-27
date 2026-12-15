"""Video «Spazi euclidei» per GAL (circa 88 secondi, 1280x720).
Introduce il §17 della guida (cap. 5 delle note): prodotto scalare, angoli, ortogonalità,
proiezioni, Gram-Schmidt, teorema spettrale e forme quadratiche.
Serve: python con numpy e matplotlib, e ffmpeg installato.
Uso:  python video_spazi_euclidei.py  ->  spazi_euclidei.mp4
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
V_ES, W_ES = np.array([2.0, 1.0]), np.array([1.0, 3.0])      # <v, w> = 5, angolo 45°
A_IND = np.array([[1.0, 2.0], [2.0, 1.0]])                   # x² + 4xy + y² (§17.21, §17.25)
A_DEF = np.array([[2.0, 1.0], [1.0, 1.0]])                   # 2x² + 2xy + y² (§17.25)
VISTA = (-4, 4, -4, 4)


def ease(u):
    u = min(max(u, 0.0), 1.0)
    return 3 * u * u - 2 * u ** 3


def fade(t, t0, d=0.6):
    return ease((t - t0) / d)


# ---------- disegno del piano ----------
def piano(ax, M=None, vista=VISTA, alpha_griglia=0.45):
    x0, x1, y0, y1 = vista
    ax.set_xlim(x0, x1); ax.set_ylim(y0, y1); ax.set_aspect("equal"); ax.axis("off")
    for k in range(int(np.floor(min(x0, y0))) - 1, int(np.ceil(max(x1, y1))) + 2):
        ax.plot([k, k], [y0 - 5, y1 + 5], color="#e3e7ed", lw=0.8, zorder=0)
        ax.plot([x0 - 5, x1 + 5], [k, k], color="#e3e7ed", lw=0.8, zorder=0)
    ax.axhline(0, color=GRIGIO, lw=1, zorder=1); ax.axvline(0, color=GRIGIO, lw=1, zorder=1)
    if M is not None:
        N = 25
        for k in range(-N, N + 1):
            for p, q in (((k, -N), (k, N)), ((-N, k), (N, k))):
                a, b = M @ np.array(p, float), M @ np.array(q, float)
                ax.plot([a[0], b[0]], [a[1], b[1]], color=VERDE, lw=1, alpha=alpha_griglia, zorder=2)


def freccia(ax, a, b, colore, lw=3, alpha=1.0, tratteggio=False, z=5):
    a, b = np.asarray(a, float), np.asarray(b, float)
    if np.linalg.norm(b - a) < 1e-3 or alpha <= 0:
        return
    ax.annotate("", xy=b, xytext=a, zorder=z,
                arrowprops=dict(arrowstyle="-|>", color=colore, lw=lw, alpha=alpha,
                                linestyle="--" if tratteggio else "-", mutation_scale=18 + 2 * lw,
                                shrinkA=0, shrinkB=0))


def etichetta(ax, p, s, colore, dx=0.15, dy=0.15, size=17, alpha=1.0, ha="left"):
    if alpha <= 0:
        return
    ax.text(p[0] + dx, p[1] + dy, s, color=colore, fontsize=size, alpha=alpha, ha=ha, zorder=8,
            fontweight="bold", bbox=dict(fc=CARTA, ec="none", alpha=0.75 * alpha, pad=1.5))


def retta(ax, d, colore, lw=3, alpha=1.0, ls="-", L=12, punto=(0, 0)):
    d = np.asarray(d, float) / np.linalg.norm(d)
    p = np.asarray(punto, float)
    ax.plot([p[0] - L * d[0], p[0] + L * d[0]], [p[1] - L * d[1], p[1] + L * d[1]],
            color=colore, lw=lw, alpha=alpha, ls=ls, zorder=3)


def arco(ax, a1, a2, r, colore, alpha=1.0, lw=2.2):
    """Arco dall'angolo a1 all'angolo a2 (radianti) con raggio r."""
    if alpha <= 0:
        return
    s = np.linspace(a1, a2, 60)
    ax.plot(r * np.cos(s), r * np.sin(s), color=colore, lw=lw, alpha=alpha, zorder=4)


def angolo_retto(ax, p, d1, d2, colore, s=0.28, alpha=1.0):
    if alpha <= 0:
        return
    d1 = np.asarray(d1, float) / np.linalg.norm(d1) * s
    d2 = np.asarray(d2, float) / np.linalg.norm(d2) * s
    p = np.asarray(p, float)
    Q = np.array([p + d1, p + d1 + d2, p + d2])
    ax.plot(Q[:, 0], Q[:, 1], color=colore, lw=1.8, alpha=alpha, zorder=6)


def livello(ax, A, valori, colori, alpha=1.0, vista=VISTA):
    """Curve di livello q(x, y) = c della forma quadratica di matrice A."""
    if alpha <= 0:
        return
    x = np.linspace(vista[0], vista[1], 260)
    X, Y = np.meshgrid(x, x)
    Q = A[0, 0] * X ** 2 + 2 * A[0, 1] * X * Y + A[1, 1] * Y ** 2
    for c, col in zip(valori, colori):
        if Q.min() < c < Q.max():
            ax.contour(X, Y, Q, levels=[c], colors=[col], linewidths=3, alpha=alpha, zorder=4,
                       linestyles="solid")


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


def sottotitolo(fig, s, alpha):
    fig.text(0.5, 0.035, s, ha="center", fontsize=13, color="#5b6678", alpha=alpha)


# ---------- scene ----------
SCENE = []


def scena(durata):
    def reg(f):
        SCENE.append((durata, f))
        return f
    return reg


def coppia_vw(ax, alpha=1.0, nomi=True):
    freccia(ax, (0, 0), V_ES, VIOLA, alpha=alpha); freccia(ax, (0, 0), W_ES, E2, alpha=alpha)
    if nomi:
        etichetta(ax, V_ES, "v", VIOLA, alpha=alpha, dy=-0.5)
        etichetta(ax, W_ES, "w", E2, alpha=alpha, dx=0.1)


@scena(5)
def titolo(fig, ax, tx, t):
    piano(ax)
    coppia_vw(ax)
    arco(ax, np.arctan2(1, 2), np.arctan2(3, 1), 0.9, OCRA, alpha=fade(t, 0.8))
    tx.set_xlim(0, 1); tx.set_ylim(0, 1); tx.axis("off")
    a = fade(t, 0.2, 0.8)
    tx.text(0, 0.72, "GAL • §17 della guida", fontsize=15, color=VERDE, fontweight="bold", alpha=a)
    tx.text(0, 0.62, "Spazi\neuclidei", fontsize=42, color=BLU, fontweight="bold", va="top",
            family="DejaVu Serif", alpha=a, linespacing=1.1)
    tx.text(0, 0.30, "Misurare lunghezze, angoli\ne distanze con il prodotto scalare.", fontsize=18,
            va="top", alpha=fade(t, 1.2), linespacing=1.5)


@scena(9)
def mappa(fig, ax, tx, t):
    piano(ax)
    a1, a2, a3, a5 = fade(t, 0.6), fade(t, 1.6), fade(t, 2.6), fade(t, 4.6)
    coppia_vw(ax, alpha=a1)
    arco(ax, np.arctan2(1, 2), np.arctan2(3, 1), 0.9, OCRA, alpha=a2)
    if a3 > 0:
        retta(ax, (1, 1), VERDE, lw=2.5, alpha=0.6 * a3)
        p = np.array([1.5, 1.5])
        ax.plot([V_ES[0], p[0]], [V_ES[1], p[1]], color=ROSSO, lw=2, ls="--", alpha=a3, zorder=4)
    livello(ax, A_DEF, [4], [OCRA], alpha=0.8 * a5)
    testo(tx, t, 0, "Cosa c'è nel §17", [
        ("1. Forme bilineari e prodotto scalare  (17.1–3)", {"size": 15.5}),
        ("2. Norma, angolo, ortogonalità  (17.4–6)", {"size": 15.5, "dopo": 1.0}),
        ("3. Gram-Schmidt, proiezioni, distanze  (17.7–13)", {"size": 15.5, "dopo": 2.0}),
        ("4. Matrici ortogonali, teorema spettrale  (17.14–19)", {"size": 15.5, "dopo": 3.0}),
        ("5. Forme quadratiche e Sylvester  (17.20–27)", {"size": 15.5, "dopo": 4.0, "passo": 0.14}),
        ("§15–16: cosa fa una matrice.\n§17: come si misura.", {"dopo": 5.6, "colore": OCRA, "peso": "bold"}),
    ])


@scena(9)
def prodotto(fig, ax, tx, t):
    piano(ax)
    coppia_vw(ax)
    a = fade(t, 4.6)
    arco(ax, np.arctan2(1, 2), np.arctan2(3, 1), 0.9, OCRA, alpha=a)
    etichetta(ax, (0.75, 0.95), "45°", OCRA, alpha=a, size=15)
    b = fade(t, 2.6)
    etichetta(ax, V_ES / 2, "√5", VIOLA, alpha=b, dx=0.1, dy=-0.55, size=14)
    etichetta(ax, W_ES / 2, "√10", E2, alpha=b, dx=-0.85, dy=0.0, size=14)
    testo(tx, t, 0, "Il prodotto scalare", [
        ("Prende due vettori e restituisce un numero.\nQuello standard di ℝ²:", {}),
        (r"$\langle v,w\rangle = v_1w_1+v_2w_2 = 2\cdot 1+1\cdot 3 = 5$", {"dopo": 1.0, "size": 20,
                                                                           "colore": VERDE, "passo": 0.11}),
        (r"$\|v\|=\sqrt{\langle v,v\rangle}=\sqrt{5},\quad \|w\|=\sqrt{10}$", {"dopo": 2.4, "size": 20,
                                                                               "colore": VIOLA, "passo": 0.11}),
        (r"$\cos\theta=\dfrac{5}{\sqrt{5}\,\sqrt{10}}=\dfrac{1}{\sqrt{2}}\;\Rightarrow\;\theta=45°$",
         {"dopo": 4.2, "size": 20, "colore": OCRA, "passo": 0.15}),
        ("Lunghezze e angoli nascono tutti da ⟨·, ·⟩.", {"dopo": 6.0, "peso": "bold"}),
    ])


@scena(9)
def segno(fig, ax, tx, t):
    piano(ax)
    phi0 = np.arctan2(1, 2)
    u = ease((t - 1.2) / 6.0)
    th = np.radians(15 + 150 * u)                 # angolo tra v e w, da 15° a 165°
    w = 3.0 * np.array([np.cos(phi0 + th), np.sin(phi0 + th)])
    s = float(V_ES @ w)
    col = VERDE if s > 0.15 else (ROSSO if s < -0.15 else OCRA)
    freccia(ax, (0, 0), V_ES, VIOLA); etichetta(ax, V_ES, "v", VIOLA, dy=-0.5)
    freccia(ax, (0, 0), w, E2); etichetta(ax, w, "w", E2, dx=0.1)
    arco(ax, phi0, phi0 + th, 0.8, col)
    if abs(s) <= 0.15:
        angolo_retto(ax, (0, 0), V_ES, w, OCRA, s=0.45)
    etichetta(ax, (-3.8, -3.6), f"⟨v, w⟩ = {s:+.1f}".replace("-", "−"), col, size=19)
    testo(tx, t, 0, "Il segno dice l'angolo", [
        ("Ruoto w e guardo ⟨v, w⟩:", {}),
        ("• angolo acuto   →  ⟨v, w⟩ > 0", {"dopo": 1.0, "colore": VERDE}),
        ("• angolo retto   →  ⟨v, w⟩ = 0", {"dopo": 3.6, "colore": OCRA}),
        ("• angolo ottuso  →  ⟨v, w⟩ < 0", {"dopo": 5.0, "colore": ROSSO, "passo": 0.14}),
        ("v e w sono ortogonali se ⟨v, w⟩ = 0.\nVale in ogni dimensione, anche senza disegno.",
         {"dopo": 6.4, "peso": "bold"}),
    ])


@scena(13)
def proiezione(fig, ax, tx, t):
    piano(ax)
    v, b, p = np.array([2.0, 0.0]), np.array([1.0, 1.0]), np.array([1.0, 1.0])
    retta(ax, b, VERDE, lw=3)
    etichetta(ax, (-3.2, -3.2), "W", VERDE, dx=0.3, dy=-0.2)
    freccia(ax, (0, 0), b, E1, lw=2.6, alpha=fade(t, 0.8))
    etichetta(ax, (0.5, 0.5), "b", E1, dx=-0.45, dy=0.05, alpha=fade(t, 0.8))
    freccia(ax, (0, 0), v, VIOLA); etichetta(ax, v, "v", VIOLA, dy=-0.55)
    a2 = fade(t, 3.2)
    if a2 > 0:
        ax.plot(*p, "o", color=VERDE, ms=10, alpha=a2, zorder=7)
        etichetta(ax, p, "π(v)", VERDE, alpha=a2, dx=-1.15, dy=0.25)
    a3 = fade(t, 4.6)
    if a3 > 0:
        ax.plot([v[0], p[0]], [v[1], p[1]], color=ROSSO, lw=2.6, ls="--", alpha=a3, zorder=5)
        angolo_retto(ax, p, v - p, -b, ROSSO, alpha=a3)
        etichetta(ax, (1.55, 0.55), "√2", ROSSO, alpha=a3, size=15)
    # un altro punto z di W è più lontano (Pitagora)
    a4 = fade(t, 7.0) * (1 - fade(t, 9.4))
    if a4 > 0:
        z = np.array([2.4, 2.4])
        ax.plot(*z, "o", color=GRIGIO, ms=8, alpha=a4, zorder=7)
        ax.plot([v[0], z[0]], [v[1], z[1]], color=GRIGIO, lw=2, ls=":", alpha=a4, zorder=5)
        etichetta(ax, z, "z: più lontano", GRIGIO, alpha=a4, dx=-3.0, dy=0.25, size=14)
    a5 = fade(t, 9.6)
    if a5 > 0:
        ax.plot(2, 2, "o", color=GRIGIO, ms=9, alpha=a5, zorder=7)
        etichetta(ax, (2, 2), "(2, 2) ✗", GRIGIO, alpha=a5, dx=0.25, dy=-0.45, size=15)
    testo(tx, t, 0, "Proiezione ortogonale", [
        ("W = Span(b), b = (1, 1);  v = (2, 0).\nIl punto di W più vicino a v:", {}),
        (r"$\pi_W(v)=\dfrac{\langle v,b\rangle}{\|b\|^2}\,b=\dfrac{2}{2}\,(1,1)=(1,1)$",
         {"dopo": 1.8, "size": 20, "colore": VERDE, "passo": 0.15}),
        ("Il resto v − π(v) = (1, −1) è ortogonale a W:\nd(v, W) = ‖(1, −1)‖ = √2.", {"dopo": 4.4, "colore": ROSSO,
                                                                                     "passo": 0.16}),
        ("Ogni altro z ∈ W è più lontano (Pitagora).", {"dopo": 6.8}),
        ("Errore tipico: dimenticare ‖b‖² = 2\n→ 2·(1, 1) = (2, 2), sbagliato.", {"dopo": 9.4, "colore": ROSSO}),
    ])


@scena(9)
def gram_schmidt(fig, ax, tx, t):
    piano(ax)
    b1, b2 = np.array([1.0, 1.0]), np.array([1.0, 0.0])
    proj = 0.5 * b1
    c2 = b2 - proj
    th = np.linspace(0, 2 * np.pi, 200)
    a_c = fade(t, 5.6)
    ax.plot(np.cos(th), np.sin(th), color=GRIGIO, lw=1.4, ls="--", alpha=0.8 * a_c, zorder=3)
    freccia(ax, (0, 0), b1, E1); etichetta(ax, b1, "b₁ = c₁", E1, dx=-0.4, dy=0.15)
    freccia(ax, (0, 0), b2, E2, alpha=1 - 0.6 * fade(t, 3.6)); etichetta(ax, b2, "b₂", E2, dy=0.1, alpha=1 - 0.6 * fade(t, 3.6))
    u = ease((t - 1.6) / 1.4)
    if u > 0:
        freccia(ax, (0, 0), u * proj, OCRA, lw=2.2, tratteggio=True)
        ax.plot([proj[0], b2[0]], [proj[1], b2[1]], color=OCRA, lw=1.5, ls=":", alpha=u, zorder=4)
    u2 = ease((t - 3.4) / 1.4)
    if u2 > 0:
        freccia(ax, (0, 0), u2 * c2, VIOLA, lw=3)
        etichetta(ax, c2, "c₂", VIOLA, alpha=u2, dx=0.1, dy=-0.5)
        angolo_retto(ax, (0, 0), b1, c2, VIOLA, s=0.22, alpha=u2)
    testo(tx, t, 0, "Gram-Schmidt", [
        ("Da una base qualsiasi a una ortonormale.\nb₁ = (1, 1),  b₂ = (1, 0).", {}),
        (r"$c_2 = b_2-\dfrac{\langle b_2,c_1\rangle}{\|c_1\|^2}\,c_1 = (1,0)-\dfrac{1}{2}(1,1)$",
         {"dopo": 1.6, "size": 19, "colore": OCRA, "passo": 0.15}),
        (r"$c_2 = \left(\frac{1}{2},-\frac{1}{2}\right),\quad \langle c_1,c_2\rangle = 0$",
         {"dopo": 3.4, "size": 19, "colore": VIOLA, "passo": 0.12}),
        ("Poi si normalizza:\nd₁ = (1, 1)/√2,   d₂ = (1, −1)/√2", {"dopo": 5.4}),
    ])


@scena(13)
def spettrale(fig, ax, tx, t):
    u = ease((t - 3.0) / 3.5)
    M = (1 - u) * I2 + u * A_IND
    piano(ax, M, alpha_griglia=0.35)
    a = fade(t, 1.0)
    retta(ax, (1, 1), E1, lw=2.2, alpha=0.55 * a, ls="--")
    retta(ax, (1, -1), E2, lw=2.2, alpha=0.55 * a, ls="--")
    angolo_retto(ax, (0, 0), (1, 1), (1, -1), OCRA, s=0.4, alpha=a)
    d1, d2 = np.array([1.0, 1.0]), np.array([1.0, -1.0])
    freccia(ax, (0, 0), M @ d1, E1); freccia(ax, (0, 0), M @ d2, E2)
    etichetta(ax, M @ d1, "A(1, 1) = 3·(1, 1)" if u > 0.98 else "(1, 1)", E1,
              dx=-3.3 if u > 0.98 else 0.1, dy=0.25 if u > 0.98 else -0.4, size=14)
    etichetta(ax, M @ d2, "A(1, −1) = −1·(1, −1)" if u > 0.98 else "(1, −1)", E2,
              dx=-1.3 if u > 0.98 else 0.1, dy=0.35 if u > 0.98 else -0.5, size=14)
    testo(tx, t, 0, "Teorema spettrale", [
        ("A simmetrica:  A = Aᵀ = (1 2; 2 1).", {}),
        ("Le direzioni che A solo allunga sono\nperpendicolari: (1, 1) con λ = 3,\n(1, −1) con λ = −1.",
         {"dopo": 1.2, "passo": 0.2}),
        (r"$A = A^T \Leftrightarrow P^T A P = D,\ \ P$ ortogonale", {"dopo": 6.8, "size": 20, "colore": VERDE,
                                                           "passo": 0.1}),
        ("P = (d₁ | d₂),  D = diag(3, −1),  Pᵀ = P⁻¹", {"dopo": 8.2, "colore": OCRA, "passo": 0.11}),
        ("Gram-Schmidt serve solo dentro\nun autospazio di dimensione ≥ 2.", {"dopo": 10.0, "colore": "#5b6678"}),
    ])


@scena(12)
def forme(fig, ax, tx, t):
    piano(ax)
    u = ease((t - 6.2) / 2.0)
    A = (1 - u) * A_IND + u * A_DEF
    a = fade(t, 0.8)
    livello(ax, A, [1, -1], [VERDE, ROSSO], alpha=a)
    if u < 0.02:
        retta(ax, (1, 1), E1, lw=1.6, alpha=0.5 * a, ls="--")
        retta(ax, (1, -1), E2, lw=1.6, alpha=0.5 * a, ls="--")
        etichetta(ax, (1.6, 2.6), "q = 1", VERDE, alpha=a, size=15)
        etichetta(ax, (1.7, -2.4), "q = −1", ROSSO, alpha=a, size=15)
    elif u > 0.98:
        etichetta(ax, (0.6, 1.3), "q = 1", VERDE, size=15)
    testo(tx, t, 0, "Esercizio: il segno di q", [
        ("q(v) = vᵀ A v: la forma quadratica.\nTermine misto: metà per parte.", {}),
        ("q = x² + 4xy + y²  →  A = (1 2; 2 1)\ndet A = −3 < 0  →  indefinita (1, 1, 0)",
         {"dopo": 1.6, "colore": ROSSO, "passo": 0.17}),
        ("q = 2x² + 2xy + y²  →  A = (2 1; 1 1)\ndet A = 1 > 0, tr A = 3 > 0  →  definita positiva",
         {"dopo": 6.0, "colore": VERDE, "passo": 0.17}),
        ("Errore tipico: A = (1 4; 4 1) ✗\ndarebbe x² + 8xy + y².", {"dopo": 9.0, "colore": ROSSO}),
    ])


@scena(9)
def riepilogo(fig, ax, tx, t):
    piano(ax)
    coppia_vw(ax, alpha=0.6)
    retta(ax, (1, 1), VERDE, lw=2, alpha=0.35)
    livello(ax, A_DEF, [4], [OCRA], alpha=0.5)
    testo(tx, t, 0, "Da ricordare", [
        ("• ⟨v, w⟩ = xᵀ G y; standard: v₁w₁ + … + vₙwₙ.", {}),
        ("• ‖v‖ = √⟨v, v⟩,  cos θ = ⟨v, w⟩ / (‖v‖‖w‖).", {"dopo": 1.0}),
        ("• ortogonali ⟺ ⟨v, w⟩ = 0.", {"dopo": 2.0}),
        ("• π(v) = Σ ⟨v, bᵢ⟩/‖bᵢ‖² · bᵢ  (base ortogonale di W).", {"dopo": 3.0}),
        ("• A = Aᵀ ⟺ Pᵀ A P = D con P ortogonale.", {"dopo": 4.0}),
        ("• q(v) = vᵀAv; in ℝ² bastano det e traccia.", {"dopo": 5.0, "passo": 0.12}),
        ("Prova tu sulla pagina interattiva.", {"dopo": 6.0, "colore": VERDE, "peso": "bold"}),
    ])


def main(uscita="spazi_euclidei.mp4", solo=None):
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
        sottotitolo(fig, "GAL • Spazi euclidei (§17 della guida, cap. 5 delle note)", 0.8)

    if solo:   # anteprime PNG: python video_spazi_euclidei.py anteprima nome_scena:secondo ...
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
