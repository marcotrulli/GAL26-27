"""Grafico animato: un widget Qt con un canvas matplotlib, il pulsante «▶ Anima» e lo slider t.
Ogni tipo di scena (vedi calcoli.py) ha una funzione disegna_<tipo>(ax, scena, u) con u da 0 a 1.
In R² si usa un piano con griglia; in R³ un grafico 3D che si ruota trascinando col mouse."""
from __future__ import annotations

import numpy as np
from matplotlib.backends.backend_qtagg import FigureCanvasQTAgg
from matplotlib.collections import LineCollection
from matplotlib.figure import Figure
from mpl_toolkits.mplot3d.art3d import Poly3DCollection
from PySide6.QtCore import QElapsedTimer, Qt, QTimer
from PySide6.QtWidgets import QHBoxLayout, QLabel, QPushButton, QSlider, QVBoxLayout, QWidget

from .stile import CARTA, E1, E2, E3, GRIGIO, GRIGLIA, OCRA, ROSSO, TESTO2, VERDE, VIOLA, COLONNE

DURATA_MS = 2600


def ease(u):
    u = min(max(u, 0.0), 1.0)
    return 3 * u * u - 2 * u ** 3


def fase(u, a, b):
    """Porta u in [a, b] su [0, 1] con l'ease."""
    return ease((u - a) / (b - a))


def fmt(x):
    x = 0.0 if abs(x) < 1e-9 else x
    s = f"{x:.2f}".rstrip("0").rstrip(".")
    return s.replace(".", ",").replace("-", "−")


def tupla(v):
    return "(" + "; ".join(fmt(x) for x in v) + ")" if any(abs(x - round(x)) > 1e-9 for x in v) else \
        "(" + ", ".join(fmt(x) for x in v) + ")"


# ------------------------------------------------------------------ primitive 2D

def piano(ax, R, M=None, alpha=0.4):
    """Griglia fissa, assi e (se M è data) griglia trasformata. Ogni griglia è un solo LineCollection:
    centinaia di ax.plot separati rendevano ogni fotogramma lento."""
    ax.set_xlim(-R, R); ax.set_ylim(-R, R); ax.set_aspect("equal"); ax.axis("off")
    passo = max(1, int(np.ceil(R / 8)))
    ks = np.arange(-int(R) - 1, int(R) + 2, passo, dtype=float)
    E = R + 1
    seg = np.concatenate([np.stack([np.c_[ks, -E + 0 * ks], np.c_[ks, E + 0 * ks]], axis=1),
                          np.stack([np.c_[-E + 0 * ks, ks], np.c_[E + 0 * ks, ks]], axis=1)])
    ax.add_collection(LineCollection(seg, colors=GRIGLIA, linewidths=0.8, zorder=0))
    ax.add_collection(LineCollection([[(-E, 0), (E, 0)], [(0, -E), (0, E)]], colors=GRIGIO, linewidths=1, zorder=1))
    if M is not None:
        N = int(R * 3) + 4
        k = np.arange(-N, N + 1, passo, dtype=float)
        P = np.concatenate([np.c_[k, -N + 0 * k], np.c_[-N + 0 * k, k]])
        Q = np.concatenate([np.c_[k, N + 0 * k], np.c_[N + 0 * k, k]])
        seg = np.stack([P @ M.T, Q @ M.T], axis=1)
        ax.add_collection(LineCollection(seg, colors=VERDE, linewidths=0.9, alpha=alpha, zorder=2))


def freccia(ax, a, b, colore, lw=2.6, alpha=1.0, tratteggio=False, z=5):
    a, b = np.asarray(a, float), np.asarray(b, float)
    if np.linalg.norm(b - a) < 1e-6 or alpha <= 0:
        return
    ax.annotate("", xy=b, xytext=a, zorder=z,
                arrowprops=dict(arrowstyle="-|>", color=colore, lw=lw, alpha=alpha, shrinkA=0, shrinkB=0,
                                linestyle="--" if tratteggio else "-", mutation_scale=14 + 2 * lw))


def etichetta(ax, p, s, colore, dx=0.0, dy=0.0, size=12, alpha=1.0, ha="left"):
    if alpha <= 0:
        return
    ax.text(p[0] + dx, p[1] + dy, s, color=colore, fontsize=size, alpha=alpha, ha=ha, zorder=8, fontweight="bold",
            bbox=dict(fc=CARTA, ec="none", alpha=0.75 * alpha, pad=1.2))


def retta(ax, d, colore, lw=1.6, alpha=1.0, ls="--", L=60):
    d = np.asarray(d, float)
    if np.linalg.norm(d) < 1e-9:
        return
    d = d / np.linalg.norm(d)
    ax.plot([-L * d[0], L * d[0]], [-L * d[1], L * d[1]], color=colore, lw=lw, alpha=alpha, ls=ls, zorder=3)


def arco(ax, a1, a2, r, colore, alpha=1.0):
    s = np.linspace(a1, a2, 60)
    ax.plot(r * np.cos(s), r * np.sin(s), color=colore, lw=2.2, alpha=alpha, zorder=4)


def angolo_retto(ax, p, d1, d2, colore, s):
    d1 = np.asarray(d1, float) / np.linalg.norm(d1) * s
    d2 = np.asarray(d2, float) / np.linalg.norm(d2) * s
    p = np.asarray(p, float)
    Q = np.array([p + d1, p + d1 + d2, p + d2])
    ax.plot(Q[:, 0], Q[:, 1], color=colore, lw=1.6, zorder=6)


def poligono(ax, punti, colore, alpha=0.18):
    P = np.array(punti)
    ax.fill(P[:, 0], P[:, 1], color=colore, alpha=alpha, zorder=2, lw=0)


# ------------------------------------------------------------------ primitive 3D

def spazio(ax, R):
    ax.set_xlim(-R, R); ax.set_ylim(-R, R); ax.set_zlim(-R, R)
    ax.set_box_aspect((1, 1, 1))
    for i, (d, nome) in enumerate(((np.array([1, 0, 0]), "x"), (np.array([0, 1, 0]), "y"),
                                   (np.array([0, 0, 1]), "z"))):
        ax.plot(*np.array([-R * d, R * d]).T, color=GRIGIO, lw=0.9)
        ax.text(*(R * 1.05 * d), nome, color=GRIGIO, fontsize=10)
    ax.set_xticks([]); ax.set_yticks([]); ax.set_zticks([])
    for a in (ax.xaxis, ax.yaxis, ax.zaxis):
        a.pane.set_facecolor((0.97, 0.97, 0.98, 1)); a.pane.set_edgecolor(GRIGLIA)


def freccia3(ax, a, b, colore, lw=2.4, alpha=1.0, tratteggio=False):
    a, b = np.asarray(a, float), np.asarray(b, float)
    d = b - a
    n = np.linalg.norm(d)
    if n < 1e-6 or alpha <= 0:
        return
    ax.quiver(*a, *d, color=colore, lw=lw, alpha=alpha, arrow_length_ratio=min(0.25, 0.45 / n),
              linestyle="--" if tratteggio else "-")


def etichetta3(ax, p, s, colore, size=11, alpha=1.0):
    if alpha > 0:
        ax.text(*p, " " + s, color=colore, fontsize=size, fontweight="bold", alpha=alpha)


def solido(ax, M, colore, alpha=0.15):
    """Immagine del cubo unitario tramite M (parallelepipedo)."""
    V = np.array([[x, y, z] for x in (0, 1) for y in (0, 1) for z in (0, 1)], float) @ M.T
    facce = [[0, 1, 3, 2], [4, 5, 7, 6], [0, 1, 5, 4], [2, 3, 7, 6], [0, 2, 6, 4], [1, 3, 7, 5]]
    ax.add_collection3d(Poly3DCollection([V[f] for f in facce], facecolor=colore, alpha=alpha,
                                         edgecolor=colore, lw=0.8))


def parallelogramma3(ax, u, v, colore, alpha=0.18):
    P = np.array([np.zeros(3), u, u + v, v])
    ax.add_collection3d(Poly3DCollection([P], facecolor=colore, alpha=alpha, edgecolor=colore, lw=0.8))


# ------------------------------------------------------------------ scene

def _raggio(*punti):
    m = max([np.max(np.abs(np.asarray(p, float))) for p in punti if p is not None] + [1.0])
    return max(2.0, m * 1.25)


def _dim(scena):
    """Dimensione dello spazio in cui si disegna."""
    if scena["tipo"] in ("quadrica", "geometria"):
        return scena["n"]
    if scena["tipo"] == "gram_schmidt":
        return len(scena["b"][0])
    if scena["tipo"] in ("colonne", "matrice"):
        return np.asarray(scena["A"]).shape[0]
    if scena["tipo"] == "sistema":
        return np.asarray(scena["A"]).shape[1]
    for k in ("v", "u", "A"):
        if k in scena:
            return np.asarray(scena[k]).shape[0]
    return 2


def _vettori(ax, d3, frecce):
    """frecce: lista di (da, a, colore, nome, opzioni)."""
    for da, a, col, nome, *opz in frecce:
        o = opz[0] if opz else {}
        if d3:
            freccia3(ax, da, a, col, alpha=o.get("alpha", 1), tratteggio=o.get("tr", False))
            if nome:
                etichetta3(ax, a, nome, col, alpha=o.get("alpha", 1))
        else:
            freccia(ax, da, a, col, alpha=o.get("alpha", 1), tratteggio=o.get("tr", False), lw=o.get("lw", 2.6))
            if nome:
                etichetta(ax, a, nome, col, dx=0.08, dy=0.08, alpha=o.get("alpha", 1))


def scena_vettore(ax, s, u, d3):
    v = s["v"]
    O = np.zeros_like(v)
    _vettori(ax, d3, [(O, ease(u) * v, VIOLA, f"{s['nomi'][0]} = {tupla(v)}" if u > 0.95 else "")])
    a = fase(u, 0.5, 1)
    if not d3 and a > 0:
        ax.plot([v[0], v[0]], [0, v[1]], color=GRIGIO, ls=":", lw=1.2, alpha=a)
        ax.plot([0, v[0]], [v[1], v[1]], color=GRIGIO, ls=":", lw=1.2, alpha=a)
    if d3 and a > 0:
        ax.plot([v[0], v[0]], [v[1], v[1]], [0, v[2]], color=GRIGIO, ls=":", lw=1.2, alpha=a)
        ax.plot([0, v[0], v[0]], [v[1], v[1], 0], [0, 0, 0], color=GRIGIO, ls=":", lw=1.2, alpha=a)
        ax.plot([v[0], 0], [0, 0], [0, 0], color=GRIGIO, ls=":", lw=1.2, alpha=a)
    return _raggio(v), "Il vettore è una freccia dall'origine al punto delle sue coordinate."


def scena_matrice(ax, s, u, d3):
    A = s["A"]
    m, n = A.shape
    O = np.zeros(m)
    fr = [(O, ease(u) * A[:, j], COLONNE[j % 5], f"col {j + 1}" if u > 0.95 else "") for j in range(n)]
    if m == n and not d3:
        M = (1 - ease(u)) * np.eye(2) + ease(u) * A
        piano(ax, _raggio(A, np.eye(2)), M)
        poligono(ax, [M @ p for p in ([0, 0], [1, 0], [1, 1], [0, 1])], OCRA)
    elif not d3:
        piano(ax, _raggio(A, np.eye(m)))
    elif m == n and d3:
        solido(ax, (1 - ease(u)) * np.eye(3) + ease(u) * A, OCRA, 0.1)
    _vettori(ax, d3, fr)
    return _raggio(A, np.eye(m)), "Le colonne sono le immagini di e₁, e₂ (, e₃): la griglia mostra tutto il piano trasformato." \
        if m == n else "Le colonne sono vettori dello spazio di arrivo."


def scena_somma(ax, s, u, d3):
    a, b, r = s["u"], s["v"], s["r"]
    nu, nv = s["nomi"]
    O = np.zeros_like(a)
    t1, t2, t3 = fase(u, 0, 0.3), fase(u, 0.3, 0.7), fase(u, 0.7, 1)
    fr = [(O, a, E1, nu), (O, b, E2, nv, {"alpha": 1 - 0.6 * t2})]
    if t2 > 0:
        fr.append((t2 * a, t2 * a + b, E2, "", {"tr": True}))
        fr.append((b, b + a, E1, "", {"tr": True, "alpha": 0.5 * t3}))
    if t3 > 0:
        fr.append((O, t3 * r, VERDE, f"{nu} + {nv} = {tupla(r)}" if t3 > 0.95 else ""))
    _vettori(ax, d3, fr)
    if not d3 and t3 > 0:
        poligono(ax, [O, a, r, b], VERDE, 0.08 * t3)
    return _raggio(a, b, r), "Regola del parallelogramma: si attacca la coda del secondo alla punta del primo."


def scena_multiplo(ax, s, u, d3):
    a, k, r = s["u"], s["k"], s["r"]
    O = np.zeros_like(a)
    kk = 1 + (k - 1) * fase(u, 0.2, 1)
    if not d3:
        retta(ax, a, GRIGIO, alpha=0.5)
    _vettori(ax, d3, [(O, a, E1, s["nomi"][0], {"alpha": 0.45}), (O, kk * a, VERDE, f"{fmt(kk)}·{s['nomi'][0]}")])
    return _raggio(a, r), "Il multiplo resta sulla stessa retta: cambia lunghezza e, se k < 0, verso."


def scena_combinazione(ax, s, u, d3):
    a, b, al, be, r = s["u"], s["v"], s["a"], s["b"], s["r"]
    nu, nv = s["nomi"]
    O = np.zeros_like(a)
    t1, t2, t3 = fase(u, 0, 0.35), fase(u, 0.35, 0.7), fase(u, 0.7, 1)
    pa = (1 + (al - 1) * t1) * a
    fr = [(O, a, E1, nu, {"alpha": 0.35}), (O, b, E2, nv, {"alpha": 0.35}),
          (O, pa, E1, f"{fmt(al)}·{nu}" if t1 > 0.95 else "", {"tr": True})]
    if t2 > 0:
        fr.append((pa, pa + t2 * be * b, E2, f"{fmt(be)}·{nv}" if t2 > 0.95 else "", {"tr": True}))
    if t3 > 0:
        fr.append((O, t3 * r, VERDE, tupla(r) if t3 > 0.95 else ""))
    _vettori(ax, d3, fr)
    return _raggio(a, b, r, al * a), "Prima si allungano i vettori, poi si mettono in fila."


def scena_scalare(ax, s, u, d3):
    a, b, val = s["u"], s["v"], s["val"]
    nu, nv = s["nomi"]
    O = np.zeros_like(a)
    nb = np.linalg.norm(b)
    p = (a @ b) / (nb ** 2) * b if nb > 1e-12 else O
    t = fase(u, 0.25, 0.75)
    col = VERDE if val > 1e-9 else (ROSSO if val < -1e-9 else OCRA)
    if not d3:
        retta(ax, b, GRIGIO, alpha=0.5)
        if t > 0:
            ax.plot([a[0], a[0] + t * (p - a)[0]], [a[1], a[1] + t * (p - a)[1]], color=GRIGIO, ls=":", lw=1.5)
            if t > 0.95 and np.linalg.norm(a - p) > 1e-6 and np.linalg.norm(p) > 1e-6:
                angolo_retto(ax, p, a - p, -p, GRIGIO, 0.06 * _raggio(a, b))
    elif t > 0:
        ax.plot(*np.array([a, a + t * (p - a)]).T, color=GRIGIO, ls=":", lw=1.5)
    fr = [(O, a, E1, nu), (O, b, E2, nv)]
    if t > 0.95:
        fr.append((O, p, col, "proiezione", {"lw": 4}))
    _vettori(ax, d3, fr)
    testo = "Positivo: angolo acuto." if val > 1e-9 else ("Zero: ortogonali." if abs(val) <= 1e-9 else
                                                          "Negativo: angolo ottuso.")
    return _raggio(a, b), f"⟨{nu}, {nv}⟩ = {fmt(val)} = (lunghezza con segno della proiezione) · ‖{nv}‖. {testo}"


def scena_norma(ax, s, u, d3):
    a = s["u"]
    O = np.zeros_like(a)
    t = fase(u, 0, 0.5)
    if d3:
        P = [O, np.array([a[0], 0, 0]), np.array([a[0], a[1], 0]), a]
        for i in range(3):
            if t > i / 3:
                ax.plot(*np.array([P[i], P[i + 1]]).T, color=COLONNE[i], lw=2.5)
        if t > 0.5:
            ax.plot(*np.array([O, P[2]]).T, color=GRIGIO, ls=":", lw=1.2)
    else:
        c1 = np.array([a[0], 0])
        ax.plot([0, t * a[0]], [0, 0], color=E1, lw=3)
        if t > 0.5:
            ax.plot([a[0], a[0]], [0, a[1] * fase(u, 0.25, 0.6)], color=E2, lw=3)
        if u > 0.6 and abs(a[0]) > 1e-6 and abs(a[1]) > 1e-6:
            angolo_retto(ax, c1, -c1, a - c1, GRIGIO, 0.06 * _raggio(a))
    _vettori(ax, d3, [(O, a, VIOLA, f"‖{s['nomi'][0]}‖ = {fmt(s['val'])}" if u > 0.7 else s["nomi"][0])])
    return _raggio(a), "Pitagora: la norma è la diagonale del rettangolo (o del parallelepipedo) delle componenti."


def scena_angolo(ax, s, u, d3):
    a, b = s["u"], s["v"]
    nu, nv = s["nomi"]
    O = np.zeros_like(a)
    th = np.arccos(np.clip(a @ b / (np.linalg.norm(a) * np.linalg.norm(b)), -1, 1))
    t = fase(u, 0.2, 0.9)
    R = _raggio(a, b)
    if d3:
        e1 = a / np.linalg.norm(a)
        w = b - (b @ e1) * e1
        e2 = w / np.linalg.norm(w) if np.linalg.norm(w) > 1e-9 else np.zeros(3)
        ss = np.linspace(0, t * th, 40)
        r = 0.3 * R
        P = np.array([r * (np.cos(x) * e1 + np.sin(x) * e2) for x in ss])
        ax.plot(*P.T, color=OCRA, lw=2.4)
    else:
        a1 = np.arctan2(a[1], a[0])
        a2 = np.arctan2(b[1], b[0])
        d = (a2 - a1 + np.pi) % (2 * np.pi) - np.pi
        arco(ax, a1, a1 + t * d, 0.3 * R, OCRA)
        if t > 0.95:
            m = a1 + d / 2
            etichetta(ax, 0.42 * R * np.array([np.cos(m), np.sin(m)]), f"{np.degrees(th):.1f}°".replace(".", ","),
                      OCRA, ha="center")
    _vettori(ax, d3, [(O, a, E1, nu), (O, b, E2, nv)])
    return R, f"θ = {np.degrees(th):.2f}°".replace(".", ",") + ": si legge dal coseno, cos θ = ⟨u, v⟩ / (‖u‖‖v‖)."


def scena_proiezione(ax, s, u, d3):
    a, b, p = s["u"], s["v"], s["p"]
    nu, nv = s["nomi"]
    O = np.zeros_like(a)
    t1, t2 = fase(u, 0.1, 0.5), fase(u, 0.5, 0.9)
    if not d3:
        retta(ax, b, VERDE, alpha=0.6)
    else:
        L = 2 * _raggio(a, b)
        d = b / np.linalg.norm(b)
        ax.plot(*np.array([-L * d, L * d]).T, color=VERDE, ls="--", lw=1.4, alpha=0.6)
    q = a + t1 * (p - a)
    if d3:
        ax.plot(*np.array([a, q]).T, color=ROSSO, ls="--", lw=2)
    else:
        ax.plot([a[0], q[0]], [a[1], q[1]], color=ROSSO, ls="--", lw=2, zorder=4)
        if t1 > 0.95 and np.linalg.norm(a - p) > 1e-6 and np.linalg.norm(b) > 1e-6:
            angolo_retto(ax, p, a - p, b, ROSSO, 0.06 * _raggio(a, b))
    fr = [(O, b, E2, nv), (O, a, VIOLA, nu)]
    if t2 > 0:
        fr.append((O, t2 * p, VERDE, f"π = {tupla(p)}" if t2 > 0.95 else "", {"lw": 3.4}))
    _vettori(ax, d3, fr)
    return _raggio(a, b, p), "Il tratteggio rosso è u − π(u): perpendicolare alla retta, è la distanza."


def scena_vettoriale(ax, s, u, d3):
    a, b, r = s["u"], s["v"], s["r"]
    nu, nv = s["nomi"]
    O = np.zeros(3)
    t1, t2 = fase(u, 0, 0.4), fase(u, 0.4, 1)
    if t1 > 0:
        parallelogramma3(ax, a, b, OCRA, 0.2 * t1)
    fr = [(O, a, E1, nu), (O, b, E2, nv)]
    if t2 > 0:
        fr.append((O, t2 * r, VERDE, f"{nu}×{nv} = {tupla(r)}" if t2 > 0.95 else ""))
    _vettori(ax, True, fr)
    return _raggio(a, b, r), f"Perpendicolare a {nu} e {nv}; lunghezza = area del parallelogramma ocra (regola della mano destra)."


def scena_trasforma(ax, s, u, d3):
    A, v = s["A"], s["v"]
    nA, nv = s["nomi"]
    n = A.shape[0]
    t = fase(u, 0.1, 0.85)
    M = (1 - t) * np.eye(n) + t * A
    O = np.zeros(n)
    R = _raggio(A, A @ v, v, np.eye(n), A.sum(axis=1))
    if d3:
        solido(ax, M, OCRA, 0.1)
    else:
        piano(ax, R, M)
        poligono(ax, [M @ p for p in ([0, 0], [1, 0], [1, 1], [0, 1])], OCRA)
    fr = [(O, M[:, j], COLONNE[j], f"{nA}e{'₁₂₃'[j]}" if t > 0.95 else f"e{'₁₂₃'[j]}") for j in range(n)]
    fr.append((O, v, VIOLA, nv, {"alpha": 0.35}))
    fr.append((O, M @ v, VIOLA, f"{nA}{nv} = {tupla(A @ v)}" if t > 0.95 else ""))
    _vettori(ax, d3, fr)
    return R, "La griglia si deforma: ogni punto x va in Ax. Il quadratino (o cubetto) ocra diventa le colonne di A."


def scena_colonne(ax, s, u, d3):
    A, v = s["A"], s["v"]
    nA, nv = s["nomi"]
    m, n = A.shape
    O = np.zeros(m)
    fr, p = [], O.copy()
    for j in range(n):
        fr.append((O, A[:, j], COLONNE[j % 5], f"col {j + 1}", {"alpha": 0.4}))
    for j in range(n):
        t = fase(u, j / (n + 1), (j + 1) / (n + 1))
        if t > 0:
            fr.append((p, p + t * v[j] * A[:, j], COLONNE[j % 5], "", {"tr": True}))
        p = p + v[j] * A[:, j]
    t = fase(u, n / (n + 1), 1)
    if t > 0:
        fr.append((O, t * (A @ v), VIOLA, f"{nA}{nv} = {tupla(A @ v)}" if t > 0.95 else ""))
    _vettori(ax, d3, fr)
    pts = [A[:, j] for j in range(n)] + [A @ v] + [sum(v[k] * A[:, k] for k in range(j + 1)) for j in range(n)]
    return _raggio(*pts), f"{nA}{nv} = combinazione delle colonne con i coefficienti {tupla(v)}."


def scena_composizione(ax, s, u, d3):
    A, B = s["A"], s["B"]
    nA, nB = s["nomi"]
    n = A.shape[0]
    t1, t2 = fase(u, 0.05, 0.45), fase(u, 0.55, 0.95)
    M = (1 - t1) * np.eye(n) + t1 * B
    M = ((1 - t2) * np.eye(n) + t2 * A) @ M
    R = _raggio(A @ B, B, A @ B @ np.ones(n), B @ np.ones(n), np.eye(n))
    if d3:
        solido(ax, M, OCRA, 0.12)
    else:
        piano(ax, R, M)
        poligono(ax, [M @ p for p in ([0, 0], [1, 0], [1, 1], [0, 1])], OCRA)
    _vettori(ax, d3, [(np.zeros(n), M[:, j], COLONNE[j], f"col {j + 1}") for j in range(n)])
    fase_txt = f"prima {nB}" if u < 0.5 else f"poi {nA}: il risultato è {nA}{nB}"
    return R, f"{nA}{nB} applica prima {nB} e poi {nA} ({fase_txt})."


def scena_determinante(ax, s, u, d3):
    A, d = s["A"], s["det"]
    n = A.shape[0]
    t = fase(u, 0.1, 0.85)
    M = (1 - t) * np.eye(n) + t * A
    R = _raggio(A, A.sum(axis=1), np.eye(n))
    col = OCRA if abs(d) > 1e-9 else ROSSO
    if d3:
        solido(ax, M, col, 0.25)
    else:
        piano(ax, R, M, alpha=0.25)
        Q = [M @ p for p in ([0, 0], [1, 0], [1, 1], [0, 1])]
        poligono(ax, Q, col, 0.35)
        if t > 0.95:
            etichetta(ax, sum(Q) / 4, f"area = |det| = {fmt(abs(d))}", col, ha="center")
    _vettori(ax, d3, [(np.zeros(n), M[:, j], COLONNE[j], "") for j in range(n)])
    if abs(d) < 1e-9:
        msg = "det = 0: tutto si schiaccia su una retta (o un piano), il volume sparisce."
    else:
        msg = f"det = {fmt(d)}: " + ("l'area" if n == 2 else "il volume") + f" viene moltiplicata per {fmt(abs(d))}" + (
            ", e l'orientamento si rovescia." if d < 0 else ".")
    return R, msg


def scena_inversa(ax, s, u, d3):
    A, Ai = s["A"], s["Ainv"]
    n = A.shape[0]
    t1, t2 = fase(u, 0.05, 0.45), fase(u, 0.55, 0.95)
    M = ((1 - t2) * np.eye(n) + t2 * Ai) @ ((1 - t1) * np.eye(n) + t1 * A)
    R = _raggio(A, A.sum(axis=1), np.eye(n))
    if d3:
        solido(ax, M, OCRA, 0.12)
    else:
        piano(ax, R, M)
        poligono(ax, [M @ p for p in ([0, 0], [1, 0], [1, 1], [0, 1])], OCRA)
    _vettori(ax, d3, [(np.zeros(n), M[:, j], COLONNE[j], "") for j in range(n)])
    return R, ("Prima A deforma il piano" if u < 0.5 else "poi A⁻¹ lo riporta com'era") + ": A⁻¹A = I."


def scena_sistema(ax, s, u, d3):
    A, b, esito = s["A"], s["b"], s["esito"]
    m, n = A.shape
    x = s.get("x")
    R = _raggio(*(b / np.maximum(np.abs(A).max(axis=1), 1e-9)), x, np.ones(n) * 2)
    for i in range(m):
        a = fase(u, i / (m + 1), (i + 1) / (m + 1))
        if a <= 0:
            continue
        col = COLONNE[i % 5]
        if not d3:
            nrm = A[i] @ A[i]
            if nrm < 1e-12:
                continue
            p0 = b[i] / nrm * A[i]
            d = np.array([-A[i][1], A[i][0]])
            L = 3 * R
            ax.plot([p0[0] - L * d[0], p0[0] + L * d[0]], [p0[1] - L * d[1], p0[1] + L * d[1]], color=col, lw=2.2,
                    alpha=a, zorder=3)
        else:
            g = np.linspace(-R, R, 2)
            k = int(np.argmax(np.abs(A[i])))
            if abs(A[i][k]) < 1e-12:
                continue
            P, Q = np.meshgrid(g, g)
            altri = [j for j in range(3) if j != k]
            Z = (b[i] - A[i][altri[0]] * P - A[i][altri[1]] * Q) / A[i][k]
            coords = [None, None, None]
            coords[altri[0]], coords[altri[1]], coords[k] = P, Q, Z
            ax.plot_surface(*coords, color=col, alpha=0.25 * a, shade=False)
    if esito == "unica" and u > 0.9:
        if d3:
            ax.scatter(*x, color=VIOLA, s=60, depthshade=False)
            etichetta3(ax, x, tupla(x), VIOLA)
        else:
            ax.plot(*x, "o", color=VIOLA, ms=9, zorder=7)
            etichetta(ax, x, tupla(x), VIOLA, dx=0.1, dy=0.1)
    msg = {"unica": "Le equazioni si incontrano in un solo punto: la soluzione.",
           "nessuna": "Le equazioni non hanno punti in comune: sistema impossibile.",
           "infinite": "Le equazioni condividono una retta (o un piano): infinite soluzioni."}[esito]
    return R, ("Ogni equazione è una retta. " if not d3 else "Ogni equazione è un piano. ") + msg


def scena_autovalori(ax, s, u, d3):
    """Griglia che si deforma da I ad A: le rette degli autovettori restano ferme, i vettori si allungano di λ.
    Con diag=True la griglia è quella della base di autovettori (colonne di P)."""
    A, vv = s["A"], s["autovettori"]
    n = A.shape[0]
    t = fase(u, 0.15, 0.85)
    M = (1 - t) * np.eye(n) + t * A
    pts = [np.eye(n), A] + [lam * v for lam, v in vv] + [v for _, v in vv]
    R = _raggio(*pts)
    if d3:
        if s["diag"] and len(vv) == 3:
            P = np.column_stack([v for _, v in vv])
            solido(ax, M @ P, OCRA, 0.12)
        else:
            solido(ax, M, OCRA, 0.1)
        for k, (lam, v) in enumerate(vv):
            d = v / np.linalg.norm(v) * 2 * R
            ax.plot(*np.array([-d, d]).T, color=COLONNE[k % 5], ls="--", lw=1.4, alpha=0.7)
    else:
        if s["diag"] and len(vv) == 2:
            P = np.column_stack([v for _, v in vv])
            piano(ax, R, M @ P, alpha=0.45)
            poligono(ax, [M @ P @ np.array(p, float) for p in ([0, 0], [1, 0], [1, 1], [0, 1])], OCRA, 0.15)
        else:
            piano(ax, R, M)
        for k, (lam, v) in enumerate(vv):
            retta(ax, v, COLONNE[k % 5], alpha=0.7)
    fr = []
    for k, (lam, v) in enumerate(vv):
        fr.append((np.zeros(n), M @ v, COLONNE[k % 5], f"λ = {fmt(lam)}" if t > 0.95 else ""))
    if not vv or len(vv) < n:
        # un vettore che non è autovettore, per confronto
        w = np.ones(n) if n == 2 else np.array([0.0, 1.0, 1.0])
        if all(abs(np.linalg.norm(np.cross(np.r_[w, 0][:3] if n == 2 else w,
                                           np.r_[v, 0][:3] if n == 2 else v))) > 1e-6 for _, v in vv):
            fr.append((np.zeros(n), M @ w, VIOLA, "Av" if t > 0.95 else "v"))
    _vettori(ax, d3, fr)
    if not vv:
        msg = "Nessun autovalore reale: nessuna retta resta ferma (su ℂ gli autovettori esistono)."
    elif s["diag"]:
        msg = "Nella base di autovettori la griglia si allunga soltanto: A agisce come la diagonale D."
    elif len(vv) < n and s.get("complessi"):
        msg = "Solo le rette tratteggiate restano ferme: gli altri autovalori non sono reali."
    elif len(vv) < n:
        msg = "Le rette tratteggiate restano ferme, ma sono meno di n: mancano autovettori per una base."
    else:
        msg = "Le rette tratteggiate (autospazi) restano ferme: i vettori su di esse si allungano di λ."
    return R, msg


def _piano3(ax, d1, d2, R, colore, alpha):
    """Piano generato da d1 e d2 (per l'origine), come superficie trasparente."""
    g = np.linspace(-1.5 * R, 1.5 * R, 2)
    S, T_ = np.meshgrid(g, g)
    a, b = d1 / np.linalg.norm(d1), d2 - (d2 @ d1) / (d1 @ d1) * d1
    b = b / np.linalg.norm(b)
    X = S[..., None] * a + T_[..., None] * b
    ax.plot_surface(X[..., 0], X[..., 1], X[..., 2], color=colore, alpha=alpha, shade=False)


def _retta3(ax, d, R, colore, alpha=0.8, ls="-", lw=2.2):
    d = np.asarray(d, float) / np.linalg.norm(d) * 2 * R
    ax.plot(*np.array([-d, d]).T, color=colore, ls=ls, lw=lw, alpha=alpha)


def scena_nucleo(ax, s, u, d3):
    """Quadrata: il piano si deforma, il nucleo (rosso) si schiaccia nell'origine, resta l'immagine (verde).
    Non quadrata: si disegna lo spazio di arrivo con le colonne e l'immagine che generano."""
    A, ker, im = s["A"], s["ker"], s["im"]
    m, n = A.shape
    t = fase(u, 0.15, 0.8)
    R = _raggio(A, np.eye(m))
    rg = len(im)
    if s["quadrata"]:
        M = (1 - t) * np.eye(n) + t * A
        if d3:
            solido(ax, M, OCRA, 0.1)
        else:
            piano(ax, R, M)
        for v in ker:                       # il nucleo: punti che vanno a 0
            if d3:
                _retta3(ax, v, R, ROSSO, alpha=0.8 * (1 - 0.6 * t), ls="--")
            else:
                retta(ax, v, ROSSO, lw=2.2, alpha=0.8 * (1 - 0.6 * t))
            for k in (-1.5, -0.75, 0.75, 1.5):
                p = M @ (k * v / np.linalg.norm(v) * R * 0.6)
                if d3:
                    ax.scatter(*p, color=ROSSO, s=22, depthshade=False)
                else:
                    ax.plot(*p, "o", color=ROSSO, ms=6, zorder=6)
        _vettori(ax, d3, [(np.zeros(n), M[:, j], COLONNE[j], "") for j in range(n)])
    else:
        if not d3:
            piano(ax, R)
        _vettori(ax, d3, [(np.zeros(m), t * A[:, j], COLONNE[j % 5], f"col {j + 1}" if t > 0.95 else "")
                          for j in range(n)])
    a = fase(u, 0.8, 1)
    if a > 0 and 0 < rg < m:
        if rg == 1:
            (_retta3(ax, im[0], R, VERDE, alpha=a) if d3 else retta(ax, im[0], VERDE, lw=3, alpha=a, ls="-"))
        elif rg == 2 and d3:
            _piano3(ax, im[0], im[1], R, VERDE, 0.18 * a)
    if rg == m:
        msg = "Rango pieno: l'immagine è tutto lo spazio di arrivo."
    elif rg == 0:
        msg = "Mappa nulla: tutto va in 0."
    else:
        msg = f"Il verde è l'immagine (dimensione {rg})."
    if ker:
        msg += f" Il rosso è il nucleo (dimensione {len(ker)}): finisce nell'origine."
    return R, msg


def scena_cambio_base(ax, s, u, d3):
    """La griglia della nuova base (colonne di P) e come A la trasforma."""
    A, P = s["A"], s["P"]
    n = A.shape[0]
    t = fase(u, 0.15, 0.85)
    M = (1 - t) * np.eye(n) + t * A
    R = _raggio(A @ P, P, np.eye(n))
    if d3:
        solido(ax, M @ P, OCRA, 0.12)
    else:
        piano(ax, R, M @ P)
        poligono(ax, [M @ P @ np.array(p, float) for p in ([0, 0], [1, 0], [1, 1], [0, 1])], OCRA, 0.15)
    _vettori(ax, d3, [(np.zeros(n), P[:, j], COLONNE[j], f"b{'₁₂₃'[j]}", {"alpha": 0.35}) for j in range(n)] +
             [(np.zeros(n), M @ P[:, j], COLONNE[j], f"A b{'₁₂₃'[j]}" if t > 0.95 else "") for j in range(n)])
    return R, "La griglia è quella della base B: le colonne di A_B dicono dove vanno b₁, b₂ in coordinate B."


def scena_gram_schmidt(ax, s, u, d3):
    """Un vettore alla volta: si toglie la proiezione sui precedenti (tratteggio), poi si normalizza."""
    bs, cs, ds = s["b"], s["c"], s["d"]
    n = len(bs[0])
    O = np.zeros(n)
    k = len(cs)
    fr = []
    for j, b in enumerate(bs):
        fr.append((O, b, GRIGIO, f"b{'₁₂₃'[j]}" if j < 3 else "", {"alpha": 0.5}))
    tappe = k + 1
    for j, c in enumerate(cs):
        t = fase(u, j / tappe, (j + 1) / tappe)
        if t <= 0:
            continue
        b = bs[j] if j < len(bs) else c
        if j > 0:
            togli = b - c                      # somma delle proiezioni sui precedenti
            fr.append((b, b - t * togli, OCRA, "", {"tr": True}))
        fr.append((O, b - t * (b - c), COLONNE[j % 5], f"c{'₁₂₃'[j]}" if t > 0.95 else ""))
    tn = fase(u, k / tappe, 1)
    if tn > 0:
        for j, d in enumerate(ds):
            fr.append((O, tn * d, VIOLA, f"d{'₁₂₃'[j]}" if tn > 0.95 else "", {"lw": 3.4}))
        if not d3:
            th = np.linspace(0, 2 * np.pi, 100)
            ax.plot(np.cos(th), np.sin(th), color=GRIGIO, ls="--", lw=1.2, alpha=0.7 * tn)
    _vettori(ax, d3, fr)
    return _raggio(*bs, *cs), "Ogni cⱼ è bⱼ meno le sue proiezioni sui precedenti (ocra); i dⱼ viola hanno lunghezza 1."


def scena_proiezione_w(ax, s, u, d3):
    v, p, cs = s["v"], s["p"], s["c"]
    n = len(v)
    O = np.zeros(n)
    R = _raggio(v, p, *cs)
    t1, t2 = fase(u, 0.1, 0.5), fase(u, 0.5, 0.9)
    if d3:
        if len(cs) == 1:
            _retta3(ax, cs[0], R, VERDE, alpha=0.7, ls="--")
        elif len(cs) >= 2:
            _piano3(ax, cs[0], cs[1], R, VERDE, 0.18)
        ax.plot(*np.array([v, v + t1 * (p - v)]).T, color=ROSSO, ls="--", lw=2)
    else:
        if len(cs) == 1:
            retta(ax, cs[0], VERDE, alpha=0.7)
        q = v + t1 * (p - v)
        ax.plot([v[0], q[0]], [v[1], q[1]], color=ROSSO, ls="--", lw=2, zorder=4)
        if t1 > 0.95 and np.linalg.norm(v - p) > 1e-6 and cs:
            angolo_retto(ax, p, v - p, cs[0], ROSSO, 0.06 * R)
    fr = [(O, c, E2, f"c{'₁₂₃'[j]}", {"alpha": 0.6}) for j, c in enumerate(cs[:3])] + [(O, v, VIOLA, s["nomi"][0])]
    if t2 > 0:
        fr.append((O, t2 * p, VERDE, f"π_W = {tupla(p)}" if t2 > 0.95 else "", {"lw": 3.4}))
    _vettori(ax, d3, fr)
    return R, "Il verde è W, la freccia verde la proiezione; il tratteggio rosso è perpendicolare a W: la distanza."


def scena_forma(ax, s, u, d3):
    """Curve q = 1 (verde) e q = −1 (rosso) della forma quadratica, con gli assi principali (autovettori)."""
    A = s["A"]
    w, V = np.linalg.eigh(A)
    R = 3.0
    a = fase(u, 0.1, 0.7)
    x = np.linspace(-R, R, 300)
    X, Y = np.meshgrid(x, x)
    Q = A[0, 0] * X ** 2 + 2 * A[0, 1] * X * Y + A[1, 1] * Y ** 2
    piano(ax, R)
    for c, col in ((1, VERDE), (-1, ROSSO)):
        if Q.min() < c < Q.max():
            ax.contour(X, Y, Q, levels=[c], colors=[col], linewidths=2.6, alpha=a, zorder=4)
    for k in range(2):
        retta(ax, V[:, k], COLONNE[k], lw=1.4, alpha=0.6 * fase(u, 0.6, 1))
        etichetta(ax, V[:, k] * R * 0.75, f"λ = {fmt(w[k])}", COLONNE[k], alpha=fase(u, 0.7, 1), size=11)
    if np.all(w > 1e-9):
        msg = "Definita positiva: q = 1 è un'ellisse, q = −1 non esiste."
    elif np.all(w < -1e-9):
        msg = "Definita negativa: solo q = −1 (un'ellisse)."
    elif w.min() < -1e-9 < 1e-9 < w.max():
        msg = "Indefinita: q = 1 e q = −1 sono iperboli, separate dalle rette dove q = 0."
    else:
        msg = "Semi-definita: le curve sono coppie di rette parallele (un autovalore è 0)."
    return R, msg + " Gli assi tratteggiati sono gli autovettori."


def _rotazione2(P):
    """Angolo della rotazione 2×2 con le colonne di P (se det P < 0 si cambia verso alla seconda colonna)."""
    Q = P.copy()
    if np.linalg.det(Q) < 0:
        Q[:, 1] *= -1
    return np.arctan2(Q[1, 0], Q[0, 0]), Q


def _scala_quadrica(s):
    lam, cp = s["lam"], s["cp"]
    if cp not in (None, 0.0) and lam:
        return max(np.sqrt(abs(cp / l)) for l in lam)
    return 2.0


def _conica(ax, s, u):
    A, b, c, v0, P = s["A"], s["b"], s["c"], s["v0"], s["P"]
    th, Q = _rotazione2(P)
    t = fase(u, 0.35, 0.95)                      # 0: posizione originale, 1: forma canonica
    sc = _scala_quadrica(s)
    R = max(3.0, 1.3 * (np.max(np.abs(v0)) + 2 * sc)) if t < 0.5 else max(3.0, 2.2 * sc)
    piano(ax, R)
    g = np.linspace(-R, R, 400)
    Y1, Y2 = np.meshgrid(g, g)
    # punto Y del disegno = Q_t^T (x − t·v0)  =>  x = Q_t Y + t·v0, con Q_t rotazione di t·θ
    ct, st = np.cos(t * th), np.sin(t * th)
    X1 = ct * Y1 - st * Y2 + t * v0[0]
    X2 = st * Y1 + ct * Y2 + t * v0[1]
    Z = A[0, 0] * X1 ** 2 + 2 * A[0, 1] * X1 * X2 + A[1, 1] * X2 ** 2 + 2 * b[0] * X1 + 2 * b[1] * X2 + c
    if Z.min() <= 0 <= Z.max():
        ax.contour(Y1, Y2, Z, levels=[0], colors=[VERDE], linewidths=3, zorder=4)
    # centro (o vertice) e assi principali, trasformati allo stesso modo
    Rt = np.array([[ct, st], [-st, ct]])
    centro = Rt @ (v0 - t * v0)
    for k in range(2):
        d = Rt @ Q[:, k]
        ax.plot([centro[0] - 3 * R * d[0], centro[0] + 3 * R * d[0]],
                [centro[1] - 3 * R * d[1], centro[1] + 3 * R * d[1]], color=COLONNE[k], ls="--", lw=1.4, alpha=0.8)
    ax.plot(*centro, "o", color=VIOLA, ms=8, zorder=7)
    etichetta(ax, centro, "centro" if s["cp"] is not None else "vertice", VIOLA, dx=0.1, dy=0.1, size=11)
    if t < 0.05:
        msg = f"{s['nome'].capitalize()}: assi tratteggiati = autovettori di A."
    elif t < 0.95:
        msg = "Traslo il centro (o il vertice) nell'origine e ruoto gli assi su quelli cartesiani."
    else:
        msg = f"Forma canonica metrica: la stessa {s['nome']}, con gli assi allineati."
    return R, msg


def _superfici_canoniche(s, R):
    """Pezzi di superficie nelle coordinate canoniche z (colonne di P), come liste (Z1, Z2, Z3)."""
    lam, cp, lin, nome = s["lam"], s["cp"], s["lin"], s["nome"]
    p = len(lam)
    tt = np.linspace(0, 2 * np.pi, 48)
    out = []
    if cp is None:                                   # senza centro: z_{p+1} = −Σ λ z² / (2‖b'‖)
        g = np.linspace(-R, R, 40)
        if p == 2:
            Z1, Z2 = np.meshgrid(g, g)
            out.append((Z1, Z2, -(lam[0] * Z1 ** 2 + lam[1] * Z2 ** 2) / lin))
        else:
            Z1, Z3 = np.meshgrid(g, g)
            out.append((Z1, -(lam[0] * Z1 ** 2) / lin, Z3))
        return out
    if "vuot" in nome or "punto" in nome or "retta doppia" in nome:
        return out
    sg = [np.sign(l) * np.sign(-cp) if cp != 0 else np.sign(l) for l in lam]
    a = [np.sqrt(abs(cp / l)) if cp != 0 else 1 / np.sqrt(abs(l)) for l in lam]
    if p == 3:
        vv = np.linspace(-1.6, 1.6, 30)
        if cp == 0:                                  # cono: asse sull'indice con segno diverso
            k = [i for i in range(3) if sg[i] == (-1 if sum(sg) > 0 else 1)][0]
            i, j = [m for m in range(3) if m != k]
            S, Tt = np.meshgrid(np.linspace(-R, R, 30), tt)
            Z = [None] * 3
            Z[i], Z[j], Z[k] = a[i] * S * np.cos(Tt), a[j] * S * np.sin(Tt), a[k] * S
            out.append(tuple(Z))
        elif all(x > 0 for x in sg):                 # ellissoide
            Tt, V = np.meshgrid(tt, np.linspace(0, np.pi, 30))
            out.append((a[0] * np.cos(Tt) * np.sin(V), a[1] * np.sin(Tt) * np.sin(V), a[2] * np.cos(V)))
        elif sum(1 for x in sg if x > 0) == 2:       # una falda
            k = [i for i in range(3) if sg[i] < 0][0]
            i, j = [m for m in range(3) if m != k]
            S, Tt = np.meshgrid(vv, tt)
            Z = [None] * 3
            Z[i], Z[j], Z[k] = a[i] * np.cosh(S) * np.cos(Tt), a[j] * np.cosh(S) * np.sin(Tt), a[k] * np.sinh(S)
            out.append(tuple(Z))
        else:                                        # due falde
            k = [i for i in range(3) if sg[i] > 0][0]
            i, j = [m for m in range(3) if m != k]
            S, Tt = np.meshgrid(np.linspace(0, 1.6, 20), tt)
            for verso in (1, -1):
                Z = [None] * 3
                Z[i], Z[j], Z[k] = a[i] * np.sinh(S) * np.cos(Tt), a[j] * np.sinh(S) * np.sin(Tt), verso * a[k] * np.cosh(S)
                out.append(tuple(Z))
    elif p == 2:                                     # cilindri e piani incidenti (z3 libera)
        S = np.linspace(-R, R, 20)
        if cp == 0:
            g = np.linspace(-R, R, 20)
            Z2, Z3 = np.meshgrid(g, g)
            k = np.sqrt(abs(lam[1] / lam[0]))
            out += [(k * Z2, Z2, Z3), (-k * Z2, Z2, Z3)]
        elif all(x > 0 for x in sg):
            Tt, Z3 = np.meshgrid(tt, S)
            out.append((a[0] * np.cos(Tt), a[1] * np.sin(Tt), Z3))
        else:
            i = 0 if sg[0] > 0 else 1
            j = 1 - i
            W, Z3 = np.meshgrid(np.linspace(-1.6, 1.6, 30), S)
            for verso in (1, -1):
                Z = [None, None, Z3]
                Z[i], Z[j] = verso * a[i] * np.cosh(W), a[j] * np.sinh(W)
                out.append(tuple(Z))
    elif p == 1 and cp != 0 and sg[0] > 0:           # piani paralleli z1 = ±a
        g = np.linspace(-R, R, 10)
        Z2, Z3 = np.meshgrid(g, g)
        out += [(a[0] + 0 * Z2, Z2, Z3), (-a[0] + 0 * Z2, Z2, Z3)]
    return out


def scena_quadrica(ax, s, u, d3):
    if not d3:
        return _conica(ax, s, u)
    v0, P = s["v0"], s["P"]
    sc = _scala_quadrica(s)
    R = 1.6 * sc + 1
    a = fase(u, 0.05, 0.5)
    for Z1, Z2, Z3 in _superfici_canoniche(s, R):
        pts = np.stack([Z1, Z2, Z3], axis=-1) @ P.T + v0
        ax.plot_surface(pts[..., 0], pts[..., 1], pts[..., 2], color=VERDE, alpha=0.35 * a, shade=True,
                        linewidth=0.2, edgecolor=VERDE)
    for k in range(3):
        d = P[:, k] * 1.3 * R
        ax.plot(*np.array([v0 - d, v0 + d]).T, color=COLONNE[k], ls="--", lw=1.4, alpha=0.8 * fase(u, 0.4, 0.7))
    ax.scatter(*v0, color=VIOLA, s=40, depthshade=False)
    ax.view_init(elev=22, azim=-58 + 70 * ease(u))
    if "vuot" in s["nome"]:
        msg = f"{s['nome'].capitalize()}: nessun punto reale."
    else:
        msg = f"{s['nome'].capitalize()}. Tratteggiati: gli assi principali (autovettori di A) per il " + (
            "centro." if s["cp"] is not None else "vertice.")
    return max(R + np.max(np.abs(v0)), 2.0), msg


def scena_geometria(ax, s, u, d3):
    """Elementi (punti, frecce, segmenti, rette, piani) che compaiono uno dopo l'altro."""
    el = s["elementi"]
    pts = []
    for e in el:
        for k in ("p", "a", "b"):
            if k in e:
                pts.append(np.asarray(e[k], float))
    R = _raggio(*pts) + 1
    if not d3:
        piano(ax, R)
    N = max(1, len(el))
    for i, e in enumerate(el):
        a = fase(u, i / (N + 0.5), (i + 1) / (N + 0.5))
        if a <= 0:
            continue
        col, nome = e.get("col", VERDE), e.get("nome", "")
        if e["k"] == "punto":
            p = e["p"]
            if d3:
                ax.scatter(*p, color=col, s=45, alpha=a, depthshade=False)
                etichetta3(ax, p, nome, col, alpha=a)
            else:
                ax.plot(*p, "o", color=col, ms=8, alpha=a, zorder=7)
                etichetta(ax, p, nome, col, dx=0.1, dy=0.1, alpha=a)
        elif e["k"] == "freccia":
            _vettori(ax, d3, [(e["a"], e["a"] + a * (e["b"] - e["a"]), col, nome if a > 0.95 else "",
                               {"tr": e.get("tr", False)})])
        elif e["k"] == "segmento":
            A_, B_ = e["a"], e["a"] + a * (e["b"] - e["a"])
            ax.plot(*np.array([A_, B_]).T, color=col, ls="--", lw=2.2, alpha=a, zorder=5)
            if a > 0.95 and nome:
                m = (e["a"] + e["b"]) / 2
                (etichetta3(ax, m, nome, col) if d3 else etichetta(ax, m, nome, col, dx=0.1, dy=0.1, size=11))
        elif e["k"] == "retta":
            p, d = e["p"], e["d"] / np.linalg.norm(e["d"])
            L_ = 3 * R * a
            ax.plot(*np.array([p - L_ * d, p + L_ * d]).T, color=col, lw=e.get("lw", 2.4), alpha=0.9, zorder=3)
            if nome and a > 0.95:
                q = p + 0.6 * R * d
                (etichetta3(ax, q, nome, col) if d3 else etichetta(ax, q, nome, col, dx=0.1, dy=0.1))
        elif e["k"] == "piano" and d3:
            p, uu, vv = e["p"], e["u"], e["v"]
            uu = uu / np.linalg.norm(uu)
            vv = vv - (vv @ uu) * uu
            vv = vv / np.linalg.norm(vv)
            g = np.linspace(-1.2 * R, 1.2 * R, 2)
            S, Tt = np.meshgrid(g, g)
            X_ = p + S[..., None] * uu + Tt[..., None] * vv
            ax.plot_surface(X_[..., 0], X_[..., 1], X_[..., 2], color=col, alpha=0.22 * a, shade=False)
    return R, "Gli elementi compaiono nell'ordine dei passaggi."


GRIGLIA_PROPRIA = {"geometria", "quadrica", "forma", "nucleo", "cambio_base", "autovalori", "matrice", "trasforma", "composizione", "determinante", "inversa"}
SCENE = {k[len("scena_"):]: f for k, f in globals().items() if k.startswith("scena_")}


# ------------------------------------------------------------------ widget

class Grafico(QWidget):
    def __init__(self, parent=None):
        super().__init__(parent)
        self.fig = Figure(figsize=(6, 6), dpi=100, facecolor=CARTA)
        self.canvas = FigureCanvasQTAgg(self.fig)
        self.canvas.setMinimumSize(320, 320)
        self.didascalia = QLabel()
        self.didascalia.setWordWrap(True)
        self.didascalia.setStyleSheet(f"color: {TESTO2}; font-size: 13px; padding: 2px 4px;")
        self.play = QPushButton("▶ Anima")
        self.play.setObjectName("primario")
        self.slider = QSlider(Qt.Horizontal)
        self.slider.setRange(0, 1000)
        self.etic_t = QLabel("t = 1")
        self.etic_t.setMinimumWidth(52)
        barra = QHBoxLayout()
        barra.addWidget(self.play); barra.addWidget(self.slider, 1); barra.addWidget(self.etic_t)
        lay = QVBoxLayout(self)
        lay.setContentsMargins(0, 0, 0, 0)
        lay.addWidget(self.canvas, 1)
        lay.addLayout(barra)
        lay.addWidget(self.didascalia)
        self.scena, self.u, self.ax, self.d3 = None, 1.0, None, False
        self.timer = QTimer(self)
        self.timer.setInterval(33)
        self.timer.timeout.connect(self._passo)
        self.orologio = QElapsedTimer()
        self.play.clicked.connect(self.anima)
        self.slider.valueChanged.connect(self._da_slider)
        self.mostra(None)

    def mostra(self, scena, messaggio=""):
        """Imposta una nuova scena e la anima. scena=None mostra un riquadro vuoto con il messaggio."""
        self.timer.stop()
        self.scena = scena
        self.fig.clf()
        self.d3 = scena is not None and _dim(scena) == 3
        self.ax = self.fig.add_axes([0.02, 0.02, 0.96, 0.96], projection="3d" if self.d3 else None)
        if self.d3:
            self.ax.view_init(elev=22, azim=-58)
        abil = scena is not None
        self.play.setEnabled(abil); self.slider.setEnabled(abil)
        if not abil:
            self.ax.axis("off")
            self.ax.text(0.5, 0.5, messaggio or "Nessun disegno per questa operazione.", ha="center", va="center",
                         color=TESTO2, fontsize=12, wrap=True, transform=self.ax.transAxes)
            self.didascalia.setText("")
            self.canvas.draw_idle()
            return
        self.anima()

    def anima(self):
        if self.scena is None:
            return
        self.orologio.start()
        self.timer.start()

    def _passo(self):
        u = self.orologio.elapsed() / DURATA_MS
        if u >= 1:
            u = 1.0
            self.timer.stop()
        self.slider.blockSignals(True)
        self.slider.setValue(int(u * 1000))
        self.slider.blockSignals(False)
        self._disegna(u)

    def _da_slider(self, val):
        self.timer.stop()
        self._disegna(val / 1000)

    def _disegna(self, u):
        if self.scena is None:
            return
        self.u = u
        ax = self.ax
        if self.d3:
            elev, azim = ax.elev, ax.azim
            ax.cla()
            ax.view_init(elev=elev, azim=azim)
        else:
            ax.cla()
        f = SCENE[self.scena["tipo"]]
        R, testo = f(ax, self.scena, u, self.d3)
        if self.d3:
            spazio(ax, R)
        elif self.scena["tipo"] not in GRIGLIA_PROPRIA:
            piano(ax, R)
        self.etic_t.setText(f"t = {u:.2f}".replace(".", ","))
        self.didascalia.setText(testo)
        self.canvas.draw_idle()
