"""Video «Autovalori e autovettori» per GAL (90 secondi, 1280x720).
Copre il §16 della guida (cap. 4 delle note): autovalori, polinomio caratteristico,
autospazi, diagonalizzazione, casi non diagonalizzabili, campo, esercizio con parametro.
Serve: python con numpy e matplotlib, e ffmpeg installato.
Uso:  python video_autovalori_autovettori.py  ->  autovalori_autovettori.mp4
Anteprime: python video_autovalori_autovettori.py anteprima prova idea:6 riepilogo:8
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
A_ES = np.array([[2.0, 1.0], [0.0, 3.0]])      # esempio del §16: λ = 2, 3
P_ES = np.array([[1.0, 1.0], [0.0, 1.0]])      # colonne (1, 0) e (1, 1)
J = np.array([[1.0, 1.0], [0.0, 1.0]])         # non diagonalizzabile
U1, U2 = np.array([1.0, 0.0]), np.array([1.0, 1.0])
VISTA = (-4, 4, -4, 4)

# controlli dei conti mostrati nel video
assert np.allclose(A_ES @ U1, 2 * U1) and np.allclose(A_ES @ U2, 3 * U2)
assert np.allclose(A_ES @ P_ES, P_ES @ np.diag([2.0, 3.0]))
assert np.allclose(sorted(np.linalg.eigvals(A_ES).real), [2, 3])
assert np.linalg.matrix_rank(I2 - J) == 1           # m_g(1) = 1


def ease(u):
    u = min(max(u, 0.0), 1.0)
    return 3 * u * u - 2 * u ** 3


def fade(t, t0, d=0.6):
    return ease((t - t0) / d)


def mat(a, b, c, d):
    """Matrice 2x2 in mathtext, con le parentesi tonde."""
    return r"\left(\genfrac{}{}{0}{}{%s}{%s}\ \ \genfrac{}{}{0}{}{%s}{%s}\right)" % (a, c, b, d)


def col(a, b):
    return r"\left(\genfrac{}{}{0}{}{%s}{%s}\right)" % (a, b)


def rot(th):
    return np.array([[np.cos(th), -np.sin(th)], [np.sin(th), np.cos(th)]])


# ---------- disegno del piano ----------
def piano(ax, M=None, vista=VISTA, alpha_griglia=0.45, base=None):
    """base: matrice le cui colonne generano la griglia (default: canonica)."""
    x0, x1, y0, y1 = vista
    ax.set_xlim(x0, x1); ax.set_ylim(y0, y1); ax.set_aspect("equal"); ax.axis("off")
    for k in range(int(np.floor(min(x0, y0))) - 1, int(np.ceil(max(x1, y1))) + 2):
        ax.plot([k, k], [y0 - 5, y1 + 5], color="#e3e7ed", lw=0.8, zorder=0)
        ax.plot([x0 - 5, x1 + 5], [k, k], color="#e3e7ed", lw=0.8, zorder=0)
    ax.axhline(0, color=GRIGIO, lw=1, zorder=1); ax.axvline(0, color=GRIGIO, lw=1, zorder=1)
    if M is not None:
        B = I2 if base is None else base
        N = 25
        for k in range(-N, N + 1):
            for p, q in (((k, -N), (k, N)), ((-N, k), (N, k))):
                a, b = M @ B @ np.array(p, float), M @ B @ np.array(q, float)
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


def retta(ax, d, colore, lw=3, alpha=1.0, ls="-", L=12):
    if alpha <= 0:
        return
    d = np.asarray(d, float) / np.linalg.norm(d)
    ax.plot([-L * d[0], L * d[0]], [-L * d[1], L * d[1]], color=colore, lw=lw, alpha=alpha, ls=ls, zorder=3)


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


def autovettori_es(ax, M, alpha=1.0, nomi=True):
    """Le due rette invarianti di A_ES e i vettori (1, 0), (1, 1) trasformati da M."""
    retta(ax, U1, E1, lw=2, alpha=0.45 * alpha, ls="--")
    retta(ax, U2, E2, lw=2, alpha=0.45 * alpha, ls="--")
    freccia(ax, (0, 0), M @ U1, E1, alpha=alpha); freccia(ax, (0, 0), M @ U2, E2, alpha=alpha)
    if nomi:
        etichetta(ax, M @ U1, "u₁", E1, alpha=alpha, dy=-0.55)
        etichetta(ax, M @ U2, "u₂", E2, alpha=alpha, dx=-0.6, dy=0.15)


@scena(5)
def titolo(fig, ax, tx, t):
    u = ease((t - 1.0) / 2.5)
    M = (1 - u) * I2 + u * A_ES
    piano(ax, M, alpha_griglia=0.3)
    autovettori_es(ax, M, nomi=False)
    tx.set_xlim(0, 1); tx.set_ylim(0, 1); tx.axis("off")
    a = fade(t, 0.2, 0.8)
    tx.text(0, 0.72, "GAL • §16 della guida", fontsize=15, color=VERDE, fontweight="bold", alpha=a)
    tx.text(0, 0.62, "Autovalori e\nautovettori", fontsize=42, color=BLU, fontweight="bold", va="top",
            family="DejaVu Serif", alpha=a, linespacing=1.1)
    tx.text(0, 0.30, "Le direzioni che una matrice\nallunga senza girarle.", fontsize=18,
            va="top", alpha=fade(t, 1.2), linespacing=1.5)


@scena(10)
def idea(fig, ax, tx, t):
    u = ease((t - 2.0) / 3.5)
    M = (1 - u) * I2 + u * A_ES
    piano(ax, M, alpha_griglia=0.35)
    v = np.array([0.0, 1.0])
    autovettori_es(ax, M)
    retta(ax, v, VIOLA, lw=2, alpha=0.4, ls="--")
    freccia(ax, (0, 0), M @ v, VIOLA)
    etichetta(ax, M @ v, "Av ✗" if u > 0.98 else "v", VIOLA, dx=0.1, dy=0.1)
    a = fade(t, 6.0)
    etichetta(ax, (2, 0), "×2", E1, alpha=a, dx=-0.1, dy=0.25, size=15)
    etichetta(ax, (3, 3), "×3", E2, alpha=a, dx=0.15, dy=-0.5, size=15)
    testo(tx, t, 0, "L'idea", [
        ("Applico A: quasi tutti i vettori\ncambiano direzione (v, viola).", {}),
        ("u₁ = (1, 0) e u₂ = (1, 1) invece restano\nsulla loro retta: cambiano solo lunghezza.",
         {"dopo": 3.0, "passo": 0.17}),
        (r"$A v = \lambda v,\qquad v \neq 0$", {"dopo": 5.6, "size": 22, "colore": VERDE, "passo": 0.1}),
        ("λ è l'autovalore, v l'autovettore.\nQui: Au₁ = 2u₁, Au₂ = 3u₂.", {"dopo": 6.8, "passo": 0.17}),
        ("v = 0 è escluso: andrebbe bene per ogni λ.", {"dopo": 8.6, "colore": ROSSO}),
    ])


@scena(10)
def polinomio(fig, ax, tx, t):
    piano(ax)
    th = np.pi * ease((t - 0.8) / 7.5)
    u = 1.2 * np.array([np.cos(th), np.sin(th)])
    Au = A_ES @ u
    par = abs(u[0] * Au[1] - u[1] * Au[0]) < 0.12
    # direzioni già trovate restano disegnate
    retta(ax, U1, E1, lw=2, alpha=0.6, ls="--")
    if th >= np.pi / 4:
        retta(ax, U2, E2, lw=2, alpha=0.6, ls="--")
    retta(ax, u, GRIGIO, lw=1, alpha=0.5, ls=":")
    freccia(ax, (0, 0), Au, VERDE if par else GRIGIO, lw=2.6)
    freccia(ax, (0, 0), u, VIOLA)
    etichetta(ax, u, "u", VIOLA, dx=0.05, dy=0.1)
    etichetta(ax, Au, "Au", VERDE if par else GRIGIO, dx=0.1, dy=0.1, size=15)
    etichetta(ax, (-3.8, -3.6), "Au ∥ u: trovato!" if par else "Au non ∥ u", VERDE if par else GRIGIO, size=17)
    testo(tx, t, 0, "Come si trovano", [
        ("Giro u e cerco dove Au è parallelo a u.\nCon i conti:", {}),
        (r"$A v=\lambda v \Leftrightarrow (\lambda I - A)v = 0$", {"dopo": 1.4, "size": 20, "colore": VERDE, "passo": 0.09}),
        ("Serve v ≠ 0, quindi det(λI − A) = 0.", {"dopo": 2.6, "passo": 0.1}),
        (r"$p_A(t)=\det(tI-A)=t^2-\mathrm{tr}(A)\,t+\det A$", {"dopo": 4.0, "size": 19, "colore": OCRA,
                                                               "passo": 0.1}),
        (r"$p_A(t)=t^2-5t+6=(t-2)(t-3)$", {"dopo": 5.6, "size": 20, "colore": VERDE, "passo": 0.1}),
        ("Autovalori: le radici, λ₁ = 2 e λ₂ = 3.", {"dopo": 7.2, "peso": "bold"}),
    ])


@scena(12)
def autospazi(fig, ax, tx, t):
    u = ease((t - 6.5) / 2.5)
    M = (1 - u) * I2 + u * A_ES
    piano(ax, M, alpha_griglia=0.3)
    a1, a2 = fade(t, 1.0), fade(t, 3.6)
    retta(ax, U1, E1, lw=3, alpha=0.8 * a1)
    retta(ax, U2, E2, lw=3, alpha=0.8 * a2)
    etichetta(ax, (-3.6, 0), "V₂", E1, alpha=a1, dy=0.25)
    etichetta(ax, (-2.6, -2.6), "V₃", E2, alpha=a2, dx=0.3, dy=-0.15)
    # punti degli autospazi: si allontanano dall'origine di un fattore λ
    for k in (-1.0, -0.5, 0.5, 1.0):
        ax.plot(*(M @ (k * U1)), "o", color=E1, ms=8, alpha=a1, zorder=6)
        ax.plot(*(M @ (k * U2)), "o", color=E2, ms=8, alpha=a2, zorder=6)
    testo(tx, t, 0, "Autospazi: un Gauss per λ", [
        (r"$V_\lambda=\ker(\lambda I-A)$", {"size": 21, "colore": VERDE, "passo": 0.1}),
        (r"$\lambda=2:\ \ 2I-A=" + mat(0, -1, 0, -1) + r"\ \Rightarrow\ y=0$",
         {"dopo": 1.0, "size": 19, "colore": E1, "passo": 0.13}),
        ("V₂ = Span(1, 0)", {"dopo": 1.8, "colore": E1, "passo": 0.08}),
        (r"$\lambda=3:\ \ 3I-A=" + mat(1, -1, 0, 0) + r"\ \Rightarrow\ x=y$",
         {"dopo": 3.6, "size": 19, "colore": E2, "passo": 0.13}),
        ("V₃ = Span(1, 1)", {"dopo": 4.4, "colore": E2, "passo": 0.1}),
        ("Ogni punto di V₂ va a distanza ×2,\nogni punto di V₃ a distanza ×3.", {"dopo": 6.6, "passo": 0.17}),
        (r"$1 \leq m_g(\lambda) \leq m_a(\lambda)$", {"dopo": 9.0, "size": 19, "colore": OCRA}),
    ])


@scena(12)
def diagonalizzazione(fig, ax, tx, t):
    u = ease((t - 2.0) / 3.5)
    M = (1 - u) * I2 + u * A_ES
    piano(ax, M, alpha_griglia=0.5, base=P_ES)
    autovettori_es(ax, M)
    a = fade(t, 6.0)
    for p in ((1, 0), (0, 1), (1, 1)):
        q = P_ES @ np.array(p, float)
        ax.plot(*(M @ q), "o", color=OCRA, ms=7, alpha=a, zorder=6)
    testo(tx, t, 0, "Diagonalizzare", [
        ("Uso u₁, u₂ come base: la griglia verde\nsegue le due rette e A la allunga e basta.", {}),
        (r"$P=" + mat(1, 1, 0, 1) + r",\qquad D=" + mat(2, 0, 0, 3) + "$",
         {"dopo": 4.0, "size": 20, "colore": OCRA, "passo": 0.14}),
        (r"$P^{-1}AP=D \Leftrightarrow AP=PD$", {"dopo": 5.4, "size": 21, "colore": VERDE, "passo": 0.1}),
        (r"$AP=" + mat(2, 3, 0, 3) + r"=PD$", {"dopo": 6.8, "size": 20, "colore": VERDE, "passo": 0.13}),
        ("Colonne di P: autovettori. Diagonale di D:\ngli autovalori nello stesso ordine.", {"dopo": 8.0,
                                                                                         "passo": 0.17}),
        (r"Errore tipico: $D=" + mat(3, 0, 0, 2) + r"$ con questa P  ✗", {"dopo": 9.6, "size": 17,
                                                                          "colore": ROSSO}),
    ])


@scena(11)
def non_diagonalizzabile(fig, ax, tx, t):
    u = ease((t - 1.5) / 3.5)
    M = (1 - u) * I2 + u * J
    piano(ax, M, alpha_griglia=0.35)
    retta(ax, U1, E1, lw=3, alpha=0.7)
    etichetta(ax, (-3.6, 0), "V₁", E1, dy=0.25)
    v = np.array([0.0, 1.5])
    retta(ax, v, VIOLA, lw=2, alpha=0.35, ls="--")
    freccia(ax, (0, 0), M @ np.array([1.5, 0.0]), E1)
    freccia(ax, (0, 0), M @ v, VIOLA)
    etichetta(ax, M @ v, "Jv ✗" if u > 0.98 else "v", VIOLA, dx=0.1, dy=0.1)
    testo(tx, t, 0, "Quando non basta", [
        (r"$J=" + mat(1, 1, 0, 1) + r"\qquad p_J(t)=(t-1)^2$", {"size": 20, "colore": VERDE, "passo": 0.13}),
        ("λ = 1 è radice doppia: m_a(1) = 2.", {"dopo": 1.4}),
        (r"$I-J=" + mat(0, -1, 0, 0) + r"\ \Rightarrow\ y=0$", {"dopo": 3.6, "size": 19, "colore": E1,
                                                                "passo": 0.13}),
        ("Una sola retta resta ferma: m_g(1) = 1.", {"dopo": 4.6, "colore": E1}),
        ("m_g(1) = 1 < 2 = m_a(1)\n→  J non è diagonalizzabile.", {"dopo": 6.4, "colore": ROSSO, "peso": "bold",
                                                               "passo": 0.17}),
        ("Radici tutte reali non bastano:\nservono anche abbastanza autovettori.", {"dopo": 8.0}),
    ])


@scena(8)
def campo(fig, ax, tx, t):
    th = np.pi / 2 * ease((t - 1.0) / 3.5)
    M = rot(th)
    piano(ax, M, alpha_griglia=0.35)
    for k in range(8):
        d = 2.0 * np.array([np.cos(k * np.pi / 4), np.sin(k * np.pi / 4)])
        retta(ax, d, GRIGIO, lw=0.8, alpha=0.35, ls=":")
        freccia(ax, (0, 0), M @ d, VIOLA if k % 2 else E2, lw=2.2, alpha=0.85)
    testo(tx, t, 0, "Attenti al campo", [
        (r"$R=" + mat(0, -1, 1, 0) + r"\qquad p_R(t)=t^2+1$", {"size": 20, "colore": VERDE, "passo": 0.13}),
        ("Ruota di 90°: nessuna retta resta ferma.", {"dopo": 1.4}),
        ("Su ℝ: nessun autovalore → non diag.", {"dopo": 4.0, "colore": ROSSO}),
        ("Su ℂ: λ = ±i distinti → diagonalizzabile.", {"dopo": 5.2, "colore": VERDE, "passo": 0.12}),
        ("Prima di partire scrivi il campo 𝕂\nrichiesto dal testo.", {"dopo": 6.6, "peso": "bold"}),
    ])


@scena(12)
def esercizio(fig, ax, tx, t):
    a_par = 1.5 * (1 - ease((t - 7.0) / 2.5))           # a scende da 1,5 a 0
    A = np.array([[2.0, a_par], [0.0, 2.0]])
    u = ease((t - 0.8) / 2.5)
    M = (1 - u) * I2 + u * A
    piano(ax, M, alpha_griglia=0.3)
    if a_par > 0.02:
        retta(ax, U1, E1, lw=3, alpha=0.7)
        v = np.array([0.0, 1.0])
        retta(ax, v, VIOLA, lw=2, alpha=0.35, ls="--")
        freccia(ax, (0, 0), M @ U1, E1)
        freccia(ax, (0, 0), M @ v, VIOLA)
    else:
        for k in range(8):
            d = np.array([np.cos(k * np.pi / 4), np.sin(k * np.pi / 4)])
            freccia(ax, (0, 0), M @ d, E1 if k % 2 == 0 else E2, lw=2.4)
        etichetta(ax, (-3.8, -3.6), "a = 0: tutto è autovettore", VERDE, size=16)
    etichetta(ax, (-3.8, 3.3), f"a = {a_par:.1f}".replace(".", ","), OCRA, size=17)
    testo(tx, t, 0, "Esercizio con parametro", [
        (r"$A_a=" + mat(2, "a", 0, 2) + r"\quad p(t)=(t-2)^2,\ \ m_a(2)=2$",
         {"size": 19, "colore": VERDE, "passo": 0.13}),
        (r"$(2I-A_a)v=0 \Leftrightarrow a\,y=0$", {"dopo": 1.4, "size": 19, "colore": OCRA, "passo": 0.1}),
        ("Errore tipico: «divido per a, quindi y = 0,\nmai diagonalizzabile»  ✗",
         {"dopo": 3.0, "colore": GRIGIO, "passo": 0.17}),
        ("a ≠ 0: y = 0, m_g(2) = 1  →  non diag.", {"dopo": 4.8, "colore": ROSSO}),
        ("a = 0: A₀ = 2I, m_g(2) = 2  →  già diagonale.", {"dopo": 7.4, "colore": VERDE, "passo": 0.12}),
        ("Risposta: diagonalizzabile ⟺ a = 0.", {"dopo": 9.6, "peso": "bold", "size": 18}),
    ])


@scena(10)
def riepilogo(fig, ax, tx, t):
    piano(ax, A_ES, alpha_griglia=0.25, base=P_ES)
    autovettori_es(ax, A_ES, alpha=0.7)
    testo(tx, t, 0, "Da ricordare", [
        ("• Av = λv con v ≠ 0.", {}),
        ("• Autovalori: radici di p_A(t) = det(tI − A).", {"dopo": 1.0}),
        ("• Autospazio: V_λ = ker(λI − A), con Gauss.", {"dopo": 2.0}),
        ("• 1 ≤ m_g(λ) ≤ m_a(λ).", {"dopo": 3.0}),
        ("• Diagonalizzabile ⟺ radici in 𝕂 e m_g = m_a.", {"dopo": 4.0}),
        ("• Controlla AP = PD, non calcolare P⁻¹.", {"dopo": 5.0, "passo": 0.12}),
        ("Prova tu sulla pagina interattiva.", {"dopo": 6.0, "colore": VERDE, "peso": "bold"}),
    ])


def main(uscita="autovalori_autovettori.mp4", solo=None):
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
        sottotitolo(fig, "GAL • Autovalori e autovettori (§16 della guida, cap. 4 delle note)", 0.8)

    if solo:   # anteprime PNG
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
