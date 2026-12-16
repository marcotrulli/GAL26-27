"""Video «Coniche e quadriche» per GAL (90 secondi, 1280x720).
Copre il §19 della guida (cap. 6 delle note): matrici A, b, c; centro; traslazione e rotazione
verso la forma canonica; coniche senza centro; quadriche di R³; esercizio con l'errore tipico.
Serve: python con numpy e matplotlib, e ffmpeg installato.
Uso:  python video_coniche_quadriche.py  ->  coniche_quadriche.mp4
Anteprime: python video_coniche_quadriche.py anteprima prova centro:8 rotazione:10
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

# conica dell'esempio svolto del §19: 3x² + 2xy + 3y² + 2x + 6y + 1 = 0
A_ES, B_ES, C_ES = np.array([[3.0, 1.0], [1.0, 3.0]]), np.array([1.0, 3.0]), 1.0
V0_ES = np.array([0.0, -1.0])                        # centro: A v0 = −b
CP_ES = float(B_ES @ V0_ES + C_ES)                    # c' = −2
# parabola ruotata: x² + 2xy + y² − 2x + 2y = 0 (senza centro, vertice nell'origine)
A_PAR, B_PAR, C_PAR = np.array([[1.0, 1.0], [1.0, 1.0]]), np.array([-1.0, 1.0]), 0.0
VISTA = (-4, 4, -4, 4)

# controlli dei conti mostrati nel video
assert np.allclose(A_ES @ V0_ES, -B_ES) and abs(CP_ES + 2) < 1e-12
assert np.allclose(sorted(np.linalg.eigvalsh(A_ES)), [2, 4])
assert np.allclose(sorted(np.linalg.eigvalsh(np.array([[1.0, 2.0], [2.0, 1.0]]))), [-1, 3])
_k = np.array([1.0, -1.0]) / np.sqrt(2)
assert abs(abs(B_PAR @ _k) - np.sqrt(2)) < 1e-12        # ‖b'‖ = √2 per la parabola


def ease(u):
    u = min(max(u, 0.0), 1.0)
    return 3 * u * u - 2 * u ** 3


def fade(t, t0, d=0.6):
    return ease((t - t0) / d)


def mat(a, b, c, d):
    return r"\left(\genfrac{}{}{0}{}{%s}{%s}\ \ \genfrac{}{}{0}{}{%s}{%s}\right)" % (a, c, b, d)


def col(a, b):
    return r"\left(\genfrac{}{}{0}{}{%s}{%s}\right)" % (a, b)


# ---------- disegno del piano ----------
def piano(ax, vista=VISTA):
    x0, x1, y0, y1 = vista
    ax.set_xlim(x0, x1); ax.set_ylim(y0, y1); ax.set_aspect("equal"); ax.axis("off")
    for k in range(int(np.floor(min(x0, y0))) - 1, int(np.ceil(max(x1, y1))) + 2):
        ax.plot([k, k], [y0 - 5, y1 + 5], color="#e3e7ed", lw=0.8, zorder=0)
        ax.plot([x0 - 5, x1 + 5], [k, k], color="#e3e7ed", lw=0.8, zorder=0)
    ax.axhline(0, color=GRIGIO, lw=1, zorder=1); ax.axvline(0, color=GRIGIO, lw=1, zorder=1)


def etichetta(ax, p, s, colore, dx=0.15, dy=0.15, size=16, alpha=1.0, ha="left"):
    if alpha <= 0:
        return
    ax.text(p[0] + dx, p[1] + dy, s, color=colore, fontsize=size, alpha=alpha, ha=ha, zorder=8,
            fontweight="bold", bbox=dict(fc=CARTA, ec="none", alpha=0.75 * alpha, pad=1.5))


def curva(ax, A, b, c, colore=VERDE, alpha=1.0, lw=3.2, T=None, ls="solid"):
    """Disegna {x : xᵀAx + 2bᵀx + c = 0}. T(Y1, Y2) -> (X1, X2) trasforma le coordinate del disegno."""
    if alpha <= 0:
        return
    g = np.linspace(-4.2, 4.2, 420)
    Y1, Y2 = np.meshgrid(g, g)
    X1, X2 = (Y1, Y2) if T is None else T(Y1, Y2)
    Z = A[0, 0] * X1 ** 2 + 2 * A[0, 1] * X1 * X2 + A[1, 1] * X2 ** 2 + 2 * b[0] * X1 + 2 * b[1] * X2 + c
    if Z.min() < 0 < Z.max():
        ax.contour(Y1, Y2, Z, levels=[0], colors=[colore], linewidths=lw, alpha=alpha, zorder=4, linestyles=ls)


def asse(ax, p, d, colore, alpha=1.0, lw=1.8):
    d = np.asarray(d, float) / np.linalg.norm(d)
    ax.plot([p[0] - 12 * d[0], p[0] + 12 * d[0]], [p[1] - 12 * d[1], p[1] + 12 * d[1]], color=colore, lw=lw,
            ls="--", alpha=alpha, zorder=3)


def punto(ax, p, colore, alpha=1.0, ms=10):
    if alpha > 0:
        ax.plot(*p, "o", color=colore, ms=ms, alpha=alpha, zorder=7)


# ---------- pannello di testo ----------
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
        size = opz.get("size", 16.5)
        tx.text(opz.get("x", 0.0), y, s, fontsize=size, color=opz.get("colore", "#1b2433"), va="top",
                alpha=b, linespacing=1.45, fontweight=opz.get("peso", "normal"))
        y -= opz.get("passo", 0.075 * (s.count("\n") + 1) + 0.035)


def sottotitolo(fig, s, alpha):
    fig.text(0.5, 0.035, s, ha="center", fontsize=13, color="#5b6678", alpha=alpha)


SCENE = []


def scena(durata):
    def reg(f):
        SCENE.append((durata, f))
        return f
    return reg


def autovettori(A):
    w, V = np.linalg.eigh(A)
    return w, V


def verso_canonica(A, v0, u):
    """T per disegnare la conica dopo una traslazione di u·v0 e una rotazione di u·θ (assi → assi cartesiani)."""
    w, V = autovettori(A)
    if np.linalg.det(V) < 0:
        V[:, 1] *= -1
    th = np.arctan2(V[1, 0], V[0, 0])
    c, s = np.cos(u * th), np.sin(u * th)

    def T(Y1, Y2):
        return c * Y1 - s * Y2 + u * v0[0], s * Y1 + c * Y2 + u * v0[1]
    return T, V, th


# ---------- scene ----------
@scena(5)
def titolo(fig, ax, tx, t):
    piano(ax)
    u = ease((t - 1.0) / 3.0)
    T, V, th = verso_canonica(A_ES, V0_ES, u)
    curva(ax, A_ES, B_ES, C_ES, T=T)
    tx.set_xlim(0, 1); tx.set_ylim(0, 1); tx.axis("off")
    a = fade(t, 0.2, 0.8)
    tx.text(0, 0.72, "GAL • §19 della guida", fontsize=15, color=VERDE, fontweight="bold", alpha=a)
    tx.text(0, 0.62, "Coniche e\nquadriche", fontsize=42, color=BLU, fontweight="bold", va="top",
            family="DejaVu Serif", alpha=a, linespacing=1.1)
    tx.text(0, 0.30, "Equazioni di grado 2: sposto e ruoto\ngli assi finché diventano semplici.", fontsize=18,
            va="top", alpha=fade(t, 1.2), linespacing=1.5)


@scena(10)
def definizione(fig, ax, tx, t):
    piano(ax)
    curva(ax, A_ES, B_ES, C_ES, alpha=fade(t, 0.5))
    testo(tx, t, 0, "Che cos'è una conica", [
        ("Gli zeri di un polinomio di grado 2 in x, y:", {}),
        (r"$q(x) = x^T A x + 2\,b^T x + c = 0$", {"dopo": 1.0, "size": 21, "colore": VERDE, "passo": 0.1}),
        ("3x² + 2xy + 3y² + 2x + 6y + 1 = 0:", {"dopo": 2.6}),
        (r"$A=" + mat(3, 1, 1, 3) + r",\quad b=" + col(1, 3) + r",\quad c = 1$",
         {"dopo": 3.6, "size": 20, "colore": OCRA, "passo": 0.14}),
        ("Fuori diagonale e in b va la METÀ\ndei coefficienti di xy, x, y.", {"dopo": 5.4, "peso": "bold",
                                                                          "passo": 0.16}),
        ("Errore tipico: b = (2, 6) ✗", {"dopo": 7.4, "colore": ROSSO}),
    ])


@scena(10)
def famiglie(fig, ax, tx, t):
    piano(ax)
    a1, a2, a3 = fade(t, 0.6), fade(t, 2.4), fade(t, 4.2)
    curva(ax, np.diag([1.0, 2.0]), np.zeros(2), -3.0, colore=VERDE, alpha=a1)
    curva(ax, np.array([[0, 0.5], [0.5, 0]]), np.zeros(2), -1.0, colore=E1, alpha=a2)
    curva(ax, np.diag([1.0, 0.0]), np.array([0.0, -1.0]), 0.0, colore=E2, alpha=a3)
    etichetta(ax, (1.2, 1.1), "ellisse", VERDE, alpha=a1, size=14)
    etichetta(ax, (2.3, 0.45), "iperbole", E1, alpha=a2, size=14)
    etichetta(ax, (-3.6, 3.2), "parabola", E2, alpha=a3, size=14)
    testo(tx, t, 0, "Tre famiglie", [
        ("x² + 2y² = 3: ellisse (chiusa)", {"colore": VERDE}),
        ("xy = 1: iperbole (due rami)", {"dopo": 1.8, "colore": E1}),
        ("x² − 2y = 0: parabola (un ramo)", {"dopo": 3.6, "colore": E2, "passo": 0.14}),
        ("Se det A' = 0 la conica è degenere:\nrette, un punto o l'insieme vuoto.", {"dopo": 5.8, "passo": 0.17}),
        (r"$A' = \left(\genfrac{}{}{0}{}{A}{b^T}\ \ \genfrac{}{}{0}{}{b}{c}\right)$",
         {"dopo": 7.0, "size": 22, "colore": OCRA}),
    ])


@scena(12)
def centro(fig, ax, tx, t):
    piano(ax)
    u = ease((t - 6.5) / 3.0)
    T = lambda Y1, Y2: (Y1 + u * V0_ES[0], Y2 + u * V0_ES[1])  # noqa: E731
    curva(ax, A_ES, B_ES, C_ES, T=T)
    c_att = (1 - u) * V0_ES
    punto(ax, c_att, VIOLA, alpha=fade(t, 3.0))
    etichetta(ax, c_att, "v₀ = (0, −1)" if u < 0.05 else "v₀ → 0", VIOLA, dx=0.2, dy=-0.55, alpha=fade(t, 3.0),
              size=14)
    testo(tx, t, 0, "1. Il centro", [
        ("Il centro di simmetria risolve", {}),
        (r"$A\,x = -b:\quad 3x + y = -1,\ \ x + 3y = -3$", {"dopo": 0.8, "size": 19, "colore": OCRA,
                                                          "passo": 0.1}),
        ("→ v₀ = (0, −1)", {"dopo": 2.4, "colore": VIOLA, "peso": "bold"}),
        ("Traslo: x = y + v₀. La parte lineare sparisce,\nla costante diventa", {"dopo": 4.4, "passo": 0.16}),
        (r"$c' = b^T v_0 + c = -3 + 1 = -2$", {"dopo": 5.6, "size": 20, "colore": VERDE, "passo": 0.1}),
        (r"$3y_1^2 + 2y_1y_2 + 3y_2^2 - 2 = 0$", {"dopo": 9.4, "size": 19, "colore": VERDE}),
    ])


@scena(12)
def rotazione(fig, ax, tx, t):
    piano(ax)
    u = ease((t - 4.5) / 3.5)
    w, V = autovettori(A_ES)
    Vr = V.copy()
    if np.linalg.det(Vr) < 0:
        Vr[:, 1] *= -1
    th = np.arctan2(Vr[1, 0], Vr[0, 0])
    c, s = np.cos(u * th), np.sin(u * th)
    T = lambda Y1, Y2: (c * Y1 - s * Y2 + V0_ES[0], s * Y1 + c * Y2 + V0_ES[1])  # noqa: E731
    curva(ax, A_ES, B_ES, C_ES, T=T)
    Rm = np.array([[c, s], [-s, c]])
    a = fade(t, 1.0)
    for k, colore in ((0, E1), (1, E2)):
        asse(ax, (0, 0), Rm @ Vr[:, k], colore, alpha=a)
    etichetta(ax, Rm @ Vr[:, 0] * 2.2, "λ = 2", E1, alpha=a, size=14)
    etichetta(ax, Rm @ Vr[:, 1] * 1.6, "λ = 4", E2, alpha=a, size=14)
    testo(tx, t, 0, "2. La rotazione", [
        ("Gli autovettori di A danno gli assi:", {}),
        (r"$p_A(t) = t^2 - 6t + 8 = (t-2)(t-4)$", {"dopo": 0.8, "size": 19, "colore": OCRA, "passo": 0.1}),
        ("Ruoto con P ortogonale (teorema spettrale):\ni termini misti spariscono.", {"dopo": 3.0, "passo": 0.17}),
        ("Forma canonica metrica:", {"dopo": 8.0}),
        (r"$2z_1^2 + 4z_2^2 - 2 = 0$", {"dopo": 8.6, "size": 21, "colore": VERDE, "passo": 0.1}),
        ("Affine (solo i segni): w₁² + w₂² − 1 = 0 → ellisse", {"dopo": 9.8, "colore": VERDE, "size": 15.5}),
    ])


@scena(12)
def senza_centro(fig, ax, tx, t):
    piano(ax)
    curva(ax, A_PAR, B_PAR, C_PAR, alpha=fade(t, 0.4))
    k = np.array([1.0, -1.0])
    a = fade(t, 4.2)
    asse(ax, (0, 0), k, OCRA, alpha=a, lw=2.4)
    etichetta(ax, (2.2, -2.2), "asse", OCRA, alpha=a, size=14)
    punto(ax, (0, 0), VIOLA, alpha=fade(t, 6.4))
    etichetta(ax, (0, 0), "vertice", VIOLA, dx=0.25, dy=0.2, alpha=fade(t, 6.4), size=14)
    testo(tx, t, 0, "3. Senza centro", [
        ("x² + 2xy + y² − 2x + 2y = 0:", {}),
        (r"$A x = -b$ impossibile: niente centro.", {"dopo": 1.0, "size": 18, "colore": ROSSO, "passo": 0.09}),
        ("Proietto b sul nucleo di A:", {"dopo": 2.6}),
        (r"$b' = \pi_{\ker A}(b) = (-1, 1),\quad \|b'\| = \sqrt{2}$", {"dopo": 3.2, "size": 18,
                                                                       "colore": OCRA, "passo": 0.1}),
        ("Asse: A²x = −Ab;  vertice: asse ∩ conica.", {"dopo": 4.6}),
        ("Metrica:", {"dopo": 7.4, "passo": 0.06}),
        (r"$2z_1^2 + 2\sqrt{2}\,z_2 = 0$", {"dopo": 7.6, "size": 21, "colore": VERDE, "passo": 0.1}),
        ("Affine: w₁² + 2w₂ = 0 → parabola", {"dopo": 9.0, "colore": VERDE}),
    ])


@scena(10)
def quadriche(fig, ax, tx, t):
    ax.remove()
    ax3 = fig.add_axes([0.02, 0.08, 0.50, 0.89], projection="3d")
    ax3.set_axis_off()
    ax3.view_init(elev=16, azim=-82 + 16 * t / 10)
    tt = np.linspace(0, 2 * np.pi, 40)
    S, Tt = np.meshgrid(np.linspace(-1.3, 1.3, 24), tt)
    forme = [  # (traslazione, superficie, colore, nome, istante)
        ((-4.9, 0, 0), (np.cos(Tt) * np.sin(S + 1.3) * 1.0, np.sin(Tt) * np.sin(S + 1.3), 1.2 * np.cos(S + 1.3)),
         VERDE, "ellissoide", 0.6),
        ((-1.6, 0, 0), (np.cosh(S) * np.cos(Tt) * 0.8, np.cosh(S) * np.sin(Tt) * 0.8, 1.2 * np.sinh(S)), E1,
         "iperboloide\na una falda", 2.0),
        ((1.7, 0, 0), (S * np.cos(Tt) * 0.9, S * np.sin(Tt) * 0.9, 1.1 * S), E2, "cono (D)", 3.4),
    ]
    for (dx, dy, dz), (X, Y, Z), colore, nome, t0 in forme:
        a = fade(t, t0)
        if a > 0:
            ax3.plot_surface(X + dx, Y + dy, Z + dz, color=colore, alpha=0.45 * a, linewidth=0.2, edgecolor=colore)
            ax3.text(dx, dy, -3.0, nome, color=colore, fontsize=12, ha="center", fontweight="bold", alpha=a)
    a = fade(t, 4.8)
    if a > 0:
        g = np.linspace(-1.1, 1.1, 20)
        Xp, Yp = np.meshgrid(g, g)
        ax3.plot_surface(Xp + 5.0, Yp, (Xp ** 2 - Yp ** 2) * 0.9, color=VIOLA, alpha=0.45 * a,
                         linewidth=0.2, edgecolor=VIOLA)
        ax3.text(5.0, 0, -3.0, "paraboloide\niperbolico", color=VIOLA, fontsize=12, ha="center", fontweight="bold",
                 alpha=a)
    ax3.set_xlim(-6.4, 6.4); ax3.set_ylim(-2.2, 2.2); ax3.set_zlim(-3.4, 2.6)
    ax3.set_box_aspect((2.9, 1, 1.2))
    testo(tx, t, 0, "4. In R³: quadriche", [
        ("Stessa procedura con matrici 3×3.", {}),
        ("A centro:  λ₁z₁² + λ₂z₂² + λ₃z₃² + c' = 0", {"dopo": 1.0, "colore": OCRA}),
        ("Senza centro:  λ₁z₁² + λ₂z₂² + 2‖b'‖z₃ = 0", {"dopo": 2.2, "colore": OCRA, "passo": 0.14}),
        ("Il nome si legge dai segni:\nun segno diverso → iperboloide,\nc' = 0 → cono, niente centro → paraboloide.",
         {"dopo": 4.0, "passo": 0.24}),
        ("Due autovalori uguali: di rotazione.", {"dopo": 7.0, "colore": VERDE}),
    ])


@scena(10)
def esercizio(fig, ax, tx, t):
    piano(ax)
    A = np.array([[1.0, 2.0], [2.0, 1.0]])
    curva(ax, A, np.zeros(2), -2.0, alpha=fade(t, 2.0))
    a = fade(t, 6.4)
    if a > 0:   # la conica sbagliata, con 4 fuori diagonale
        curva(ax, np.array([[1.0, 4.0], [4.0, 1.0]]), np.zeros(2), -2.0, colore=GRIGIO, alpha=0.8 * a, lw=2,
              ls="dashed")
        etichetta(ax, (-3.8, 3.3), "A con 4 ✗", GRIGIO, alpha=a, size=14)
    testo(tx, t, 0, "Esercizio tipo esame", [
        ("Classifica x² + 4xy + y² − 2 = 0.", {}),
        (r"$A = " + mat(1, 2, 2, 1) + r",\ b = 0,\ c = -2$", {"dopo": 1.0, "size": 20, "colore": OCRA,
                                                              "passo": 0.13}),
        ("Centro: l'origine. c' = −2.  λ = 3, −1.", {"dopo": 2.6}),
        (r"$3z_1^2 - z_2^2 - 2 = 0\ \Rightarrow$ iperbole", {"dopo": 4.0, "size": 20, "colore": VERDE,
                                                            "passo": 0.11}),
        ("Errore tipico: 4 fuori diagonale ✗\n(il termine misto va diviso a metà).", {"dopo": 6.2,
                                                                                   "colore": ROSSO}),
    ])


@scena(9)
def riepilogo(fig, ax, tx, t):
    piano(ax)
    curva(ax, A_ES, B_ES, C_ES, alpha=0.6)
    curva(ax, A_PAR, B_PAR, C_PAR, colore=E2, alpha=0.6)
    testo(tx, t, 0, "Da ricordare", [
        ("• A, b, c: metà dei coefficienti misti e lineari.", {}),
        ("• Centro: A x = −b. Poi c' = bᵀv₀ + c.", {"dopo": 1.0}),
        ("• Senza centro: b' = proiezione di b su ker A.", {"dopo": 2.0}),
        ("• Metrica: gli autovalori. Affine: solo i segni.", {"dopo": 3.0}),
        ("• det A' = 0: degenere (D).", {"dopo": 4.0}),
        ("• Il nome dalla tabella del §19.", {"dopo": 5.0, "passo": 0.12}),
        ("Prova tu sulla pagina interattiva\ne nell'app di studio.", {"dopo": 6.0, "colore": VERDE, "peso": "bold"}),
    ])


def main(uscita="coniche_quadriche.mp4", solo=None):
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
        sottotitolo(fig, "GAL • Coniche e quadriche (§19 della guida, cap. 6 delle note)", 0.8)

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
