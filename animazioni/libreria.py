"""Libreria comune dei video con voce di GAL (colori, disegno 2D e 3D, scene, voce e montaggio).

Ogni video nuovo è uno script  NN_argomento/video_<argomento>.py  che fa:

    import os, sys
    sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), ".."))
    from libreria import *
    V = Video("argomento", "GAL • Titolo (§NN della guida, cap. N delle note)")

    @V.scena("chiave", "Titolo del pannello", voce="Testo parlato...", righe=[("riga", {}), ...])
    def disegno(ax, t, D):        # t = secondi dall'inizio della scena, D = durata della scena
        ...

    V.main()

La durata di ogni scena è quella della voce (Piper, it_IT-paola-medium) più una pausa: il disegno usa
frazioni di D, per esempio  prog(t, D, 0.2, 0.6)  va da 0 a 1 tra il 20% e il 60% della scena.
Uso:  python video_x.py                 -> voce + video + audio in x.mp4
      python video_x.py anteprima k:0.5 k2:0.9   -> PNG dei fotogrammi (k = chiave scena, numero = frazione di D)
Serve il python di  animazioni/.venv-voce  (numpy, matplotlib, piper-tts) e ffmpeg."""
import os
import subprocess
import sys
import wave

import numpy as np
import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.animation import FFMpegWriter
from mpl_toolkits.mplot3d.art3d import Poly3DCollection

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from voce_comune import parla  # noqa: E402

FPS = 30
BLU, VERDE, OCRA, ROSSO, VIOLA = "#1d3557", "#17707f", "#b07a1e", "#8e2f3c", "#6a4c93"
E1, E2, E3, GRIGIO, CARTA = "#c2410c", "#1d6fb8", "#2f855a", "#8a94a3", "#ffffff"
INK, MUTED = "#1b2433", "#5b6678"
plt.rcParams.update({"font.family": "DejaVu Sans", "mathtext.fontset": "dejavuserif"})
ANTICIPO, CODA, MINIMO = 0.7, 1.1, 5.0


# ---------- movimento ----------
def ease(u):
    u = min(max(float(u), 0.0), 1.0)
    return min(1.0, max(0.0, 3 * u * u - 2 * u ** 3))


def fade(t, t0, d=0.6):
    return ease((t - t0) / d)


def prog(t, D, a, b):
    """Avanzamento 0..1 (con ease) tra le frazioni a e b della durata D."""
    return ease((t / D - a) / (b - a))


def lerp(a, b, u):
    return (1 - u) * np.asarray(a, float) + u * np.asarray(b, float)


# ---------- testo matematico ----------
def _pila(v):
    if len(v) == 1:
        return str(v[0])
    return r"\genfrac{}{}{0}{}{%s}{%s}" % (_pila(v[:-1]), v[-1])


def mat_tex(M):
    """Matrice (lista di righe) in mathtext: una colonna alla volta, con le parentesi tonde."""
    colonne = list(zip(*M))
    return r"\left(" + r"\ \ ".join(_pila(list(c)) for c in colonne) + r"\right)"


def num(x):
    """Numero in italiano: virgola decimale e segno meno vero."""
    if abs(x - round(x)) < 1e-9:
        return str(int(round(x))).replace("-", "−")
    return f"{x:.2f}".rstrip("0").replace(".", ",").replace("-", "−")


# ---------- piano 2D ----------
def piano(ax, vista=(-4, 4, -4, 4), M=None, alpha=0.35, griglia=True):
    x0, x1, y0, y1 = vista
    ax.set_xlim(x0, x1); ax.set_ylim(y0, y1); ax.set_aspect("equal"); ax.axis("off")
    if griglia:
        for k in range(int(np.floor(min(x0, y0))) - 1, int(np.ceil(max(x1, y1))) + 2):
            ax.plot([k, k], [y0 - 5, y1 + 5], color="#e3e7ed", lw=0.8, zorder=0)
            ax.plot([x0 - 5, x1 + 5], [k, k], color="#e3e7ed", lw=0.8, zorder=0)
    ax.axhline(0, color=GRIGIO, lw=1, zorder=1); ax.axvline(0, color=GRIGIO, lw=1, zorder=1)
    if M is not None:
        M = np.asarray(M, float)
        R = int(max(abs(x0), abs(x1), abs(y0), abs(y1))) * 3
        for k in range(-R, R + 1):
            for p, q in (((k, -R), (k, R)), ((-R, k), (R, k))):
                a, b = M @ np.array(p, float), M @ np.array(q, float)
                ax.plot([a[0], b[0]], [a[1], b[1]], color=VERDE, lw=0.9, alpha=alpha, zorder=2)


def freccia(ax, a, b, colore, lw=3, alpha=1.0, ls="-"):
    a, b = np.asarray(a, float), np.asarray(b, float)
    if np.linalg.norm(b - a) < 1e-3 or alpha <= 0:
        return
    ax.annotate("", xy=b, xytext=a, zorder=5,
                arrowprops=dict(arrowstyle="-|>", color=colore, lw=lw, alpha=alpha, mutation_scale=18 + 2 * lw,
                                shrinkA=0, shrinkB=0, ls=ls))


def etichetta(ax, p, s, colore, dx=0.12, dy=0.12, size=16, alpha=1.0, ha="left"):
    if alpha > 0:
        ax.text(p[0] + dx, p[1] + dy, s, color=colore, fontsize=size, alpha=alpha, ha=ha, zorder=8,
                fontweight="bold", bbox=dict(fc=CARTA, ec="none", alpha=0.75 * alpha, pad=1.5))


def punto(ax, p, colore, alpha=1.0, ms=10):
    if alpha > 0:
        ax.plot(*p, "o", color=colore, ms=ms, alpha=alpha, zorder=7)


def poligono(ax, P, colore, alpha=0.22, lw=1.4, ls="-", chiuso=True):
    P = np.asarray(P, float)
    if alpha > 0:
        ax.fill(P[:, 0], P[:, 1], color=colore, alpha=alpha, zorder=2, lw=0)
        Q = np.vstack([P, P[:1]]) if chiuso else P
        ax.plot(Q[:, 0], Q[:, 1], color=colore, lw=lw, alpha=min(1, 3.5 * alpha), ls=ls, zorder=3)


def retta(ax, p, d, colore, alpha=1.0, lw=3, ls="-"):
    """Retta per il punto p con direzione d (infinita)."""
    if alpha <= 0:
        return
    p, d = np.asarray(p, float), np.asarray(d, float)
    d = d / np.linalg.norm(d)
    ax.plot([p[0] - 14 * d[0], p[0] + 14 * d[0]], [p[1] - 14 * d[1], p[1] + 14 * d[1]], color=colore, lw=lw,
            alpha=alpha, ls=ls, zorder=3)


def lavagna(ax, lim=10):
    ax.set_xlim(0, lim); ax.set_ylim(0, lim); ax.set_aspect("equal"); ax.axis("off")


def matrice(ax, cx, cy, M, size=22, dx=1.1, dy=0.95, colori=None, alpha=1.0, parentesi=True, colore=INK):
    """Matrice come numeri su un foglio (coordinate 0..10). Restituisce i centri delle celle.
    colori: dizionario {(i, j): colore}; alpha: numero o dizionario {(i, j): alpha}."""
    M = [list(r) for r in M]
    m, n = len(M), len(M[0])
    centri = np.zeros((m, n, 2))
    for i in range(m):
        for j in range(n):
            x = cx + (j - (n - 1) / 2) * dx
            y = cy - (i - (m - 1) / 2) * dy
            centri[i, j] = (x, y)
            a = alpha.get((i, j), 1.0) if isinstance(alpha, dict) else alpha
            c = (colori or {}).get((i, j), colore)
            ax.text(x, y, M[i][j] if isinstance(M[i][j], str) else num(M[i][j]), ha="center", va="center",
                    fontsize=size, color=c, alpha=a, family="DejaVu Sans", fontweight="bold" if c != colore else "normal")
    if parentesi and alpha != 0:
        a = alpha if not isinstance(alpha, dict) else 1.0
        h = m * dy / 2 + 0.05
        for s in (-1, 1):
            x = cx + s * (n * dx / 2 + 0.05)
            ax.plot([x - s * 0.18, x, x, x - s * 0.18], [cy + h, cy + h, cy - h, cy - h], color=INK, lw=1.8,
                    alpha=a, solid_capstyle="round")
    return centri


def rettangolo(ax, x, y, w, h, colore, alpha=0.25, lw=2, ls="-"):
    ax.add_patch(plt.Rectangle((x, y), w, h, fc=matplotlib.colors.to_rgba(colore, alpha),
                               ec=matplotlib.colors.to_rgba(colore, min(1, alpha * 3)), lw=lw, ls=ls, zorder=1))


def scritta(ax, x, y, s, size=18, colore=INK, alpha=1.0, ha="center", peso="normal", va="center", **kw):
    if alpha > 0:
        ax.text(x, y, s, fontsize=size, color=colore, alpha=alpha, ha=ha, va=va, fontweight=peso, **kw)


# ---------- spazio 3D ----------
def asse3(fig, lim=3.0, elev=22, azim=-58, rot=0.0, t=0.0, D=10.0, assi=True):
    """Assi 3D nel riquadro di sinistra. rot = gradi di rotazione della telecamera in tutta la scena."""
    ax = fig.add_axes([-0.02, 0.02, 0.60, 0.97], projection="3d")
    ax.set_proj_type("ortho")
    ax.set_box_aspect((1, 1, 1))
    ax.set_xlim(-lim, lim); ax.set_ylim(-lim, lim); ax.set_zlim(-lim, lim)
    ax.view_init(elev=elev, azim=azim + rot * t / D)
    ax.set_axis_off()
    if assi:
        for v, nome in ((np.array([1, 0, 0]), "x"), (np.array([0, 1, 0]), "y"), (np.array([0, 0, 1]), "z")):
            p, q = -lim * v, lim * v
            ax.plot([p[0], q[0]], [p[1], q[1]], [p[2], q[2]], color=GRIGIO, lw=1.1, alpha=0.8)
            ax.text(*(1.08 * lim * v), nome, color=GRIGIO, fontsize=13, ha="center", va="center")
    return ax


def punto3(ax, p, colore, alpha=1.0, ms=9):
    if alpha > 0:
        ax.plot([p[0]], [p[1]], [p[2]], "o", color=colore, ms=ms, alpha=alpha)


def freccia3(ax, a, b, colore, lw=3, alpha=1.0):
    a, b = np.asarray(a, float), np.asarray(b, float)
    if np.linalg.norm(b - a) < 1e-3 or alpha <= 0:
        return
    d = b - a
    ax.quiver(a[0], a[1], a[2], d[0], d[1], d[2], color=colore, lw=lw, alpha=alpha, arrow_length_ratio=0.16)


def retta3(ax, p, d, colore, alpha=1.0, lw=3, ls="-", L=3.3):
    if alpha <= 0:
        return
    p, d = np.asarray(p, float), np.asarray(d, float)
    d = d / np.linalg.norm(d)
    ax.plot([p[0] - L * d[0], p[0] + L * d[0]], [p[1] - L * d[1], p[1] + L * d[1]], [p[2] - L * d[2], p[2] + L * d[2]],
            color=colore, lw=lw, alpha=alpha, ls=ls)


def segmento3(ax, a, b, colore, alpha=1.0, lw=2, ls="--"):
    if alpha > 0:
        ax.plot([a[0], b[0]], [a[1], b[1]], [a[2], b[2]], color=colore, lw=lw, alpha=alpha, ls=ls)


def etichetta3(ax, p, s, colore, size=15, alpha=1.0, dx=0.1, dy=0.1, dz=0.1):
    if alpha > 0:
        ax.text(p[0] + dx, p[1] + dy, p[2] + dz, s, color=colore, fontsize=size, alpha=alpha, fontweight="bold",
                bbox=dict(fc=CARTA, ec="none", alpha=0.7 * alpha, pad=1.2))


def base_ortogonale(n):
    n = np.asarray(n, float)
    n = n / np.linalg.norm(n)
    a = np.array([1.0, 0, 0]) if abs(n[0]) < 0.9 else np.array([0, 1.0, 0])
    u = np.cross(n, a); u /= np.linalg.norm(u)
    w = np.cross(n, u)
    return u, w


def piano3(ax, n, colore, d=0.0, alpha=0.22, s=2.6, bordo=True, ruota=0.0):
    """Piano n·x = d come quadrato di mezzo lato s. ruota = angolo (radianti) della base nel piano."""
    n = np.asarray(n, float)
    p0 = d * n / (n @ n)
    u, w = base_ortogonale(n)
    c, sn = np.cos(ruota), np.sin(ruota)
    u, w = c * u + sn * w, -sn * u + c * w
    P = np.array([p0 + s * u + s * w, p0 - s * u + s * w, p0 - s * u - s * w, p0 + s * u - s * w])
    if alpha > 0:
        pc = Poly3DCollection([P], facecolor=matplotlib.colors.to_rgba(colore, alpha),
                              edgecolor=matplotlib.colors.to_rgba(colore, min(1, 3 * alpha)) if bordo else "none",
                              linewidths=1.2)
        ax.add_collection3d(pc)


def piano3_span(ax, a, b, colore, alpha=0.22, s=1.0, p0=(0, 0, 0)):
    """Parallelogramma p0 + [-s, s]·a + [-s, s]·b (per i piani dati come span)."""
    a, b, p0 = np.asarray(a, float), np.asarray(b, float), np.asarray(p0, float)
    P = np.array([p0 + s * a + s * b, p0 - s * a + s * b, p0 - s * a - s * b, p0 + s * a - s * b])
    if alpha > 0:
        pc = Poly3DCollection([P], facecolor=matplotlib.colors.to_rgba(colore, alpha),
                              edgecolor=matplotlib.colors.to_rgba(colore, min(1, 3 * alpha)), linewidths=1.2)
        ax.add_collection3d(pc)


# ---------- pannello di testo ----------
def pannello(tx, t, D, titolo, righe, colore_titolo=BLU):
    tx.set_xlim(0, 1); tx.set_ylim(0, 1); tx.axis("off")
    a = fade(t, 0.15)
    tx.text(0.0, 0.93, titolo, fontsize=25, fontweight="bold", color=colore_titolo, va="top", family="DejaVu Serif",
            alpha=a)
    tx.plot([0, 0.95], [0.84, 0.84], color=VERDE, lw=1.2, alpha=a)
    n = len(righe)
    y = 0.78
    for i, (s, opz) in enumerate(righe):
        frac = opz.get("a", 0.10 + (0.62 * i / max(n, 1)))
        b = fade(t, frac * D)
        tx.text(opz.get("x", 0.0), y, s, fontsize=opz.get("size", 16.5), color=opz.get("colore", INK), va="top",
                alpha=b, linespacing=1.45, fontweight=opz.get("peso", "normal"))
        y -= opz.get("passo", 0.075 * (s.count("\n") + 1) + 0.035)


def speciale_titolo(kicker, grande, sotto):
    def f(tx, t, D):
        tx.set_xlim(0, 1); tx.set_ylim(0, 1); tx.axis("off")
        a = fade(t, 0.2, 0.8)
        tx.text(0, 0.72, kicker, fontsize=15, color=VERDE, fontweight="bold", alpha=a)
        tx.text(0, 0.62, grande, fontsize=40, color=BLU, fontweight="bold", va="top", family="DejaVu Serif", alpha=a,
                linespacing=1.1)
        tx.text(0, 0.28, sotto, fontsize=18, va="top", alpha=fade(t, 1.2), linespacing=1.5, color=INK)
    return f


def sottotitolo(fig, s, alpha=0.8):
    fig.text(0.5, 0.035, s, ha="center", fontsize=13, color=MUTED, alpha=alpha)


# ---------- video ----------
class Video:
    def __init__(self, nome, piede, cartella=None):
        self.nome, self.piede = nome, piede
        self.cartella = cartella or os.path.dirname(os.path.abspath(sys.argv[0]))
        self.scene = []

    def scena(self, k, titolo, voce, righe=(), speciale=None, d3=False, minimo=MINIMO, **opz3d):
        def reg(f):
            self.scene.append(dict(k=k, titolo=titolo, voce=voce, righe=list(righe), speciale=speciale, d3=d3,
                                   minimo=minimo, opz3d=opz3d, disegno=f))
            return f
        return reg

    # --- voce ---
    def audio(self):
        dir_audio = os.path.join(self.cartella, "voce_audio")
        for s in self.scene:
            s["wav"], da = parla(s["voce"], dir_audio)
            s["durata"] = round(max(s["minimo"], ANTICIPO + da + CODA) * FPS) / FPS
            s["parlato"] = da
        return sum(s["durata"] for s in self.scene)

    def monta_audio(self, uscita):
        frames, params = [], None
        for s in self.scene:
            with wave.open(s["wav"]) as w:
                params = params or w.getparams()
                dati = w.readframes(w.getnframes())
            passo = params.sampwidth * params.nchannels
            n_tot = int(round(s["durata"] * params.framerate))
            blocco = (b"\x00" * (int(ANTICIPO * params.framerate) * passo) + dati)[: n_tot * passo]
            blocco += b"\x00" * (n_tot * passo - len(blocco))
            frames.append(blocco)
        with wave.open(uscita, "wb") as w:
            w.setparams(params)
            w.writeframes(b"".join(frames))

    # --- immagine ---
    def fotogramma(self, fig, s, t):
        D = s["durata"]
        fig.clf()
        if s["d3"]:
            ax = asse3(fig, t=t, D=D, **s["opz3d"])
        else:
            ax = fig.add_axes([0.02, 0.08, 0.50, 0.89])
        tx = fig.add_axes([0.55, 0.08, 0.43, 0.89])
        s["disegno"](ax, t, D)
        if s["speciale"]:
            s["speciale"](tx, t, D)
        else:
            pannello(tx, t, D, s["titolo"], s["righe"])
        a = min(1.0, t / 0.35, (D - t) / 0.35)
        if a < 1:
            fig.patches.append(plt.Rectangle((0, 0), 1, 1, transform=fig.transFigure, color=CARTA,
                                             alpha=1 - max(a, 0), zorder=100))
        sottotitolo(fig, self.piede)

    def anteprime(self, voci):
        self.audio()
        fig = plt.figure(figsize=(12.8, 7.2), dpi=100, facecolor=CARTA)
        os.makedirs(os.path.join(self.cartella, "anteprime"), exist_ok=True)
        for v in voci:
            k, fr = v.split(":")
            s = next(x for x in self.scene if x["k"] == k)
            self.fotogramma(fig, s, float(fr) * s["durata"])
            fig.savefig(os.path.join(self.cartella, "anteprime", f"{k}_{fr}.png"), facecolor=CARTA)

    def render(self):
        totale = self.audio()
        for s in self.scene:
            print(f"{s['k']:18s} voce {s['parlato']:5.1f} s  scena {s['durata']:5.1f} s")
        print(f"Totale {totale:.0f} s")
        enc = subprocess.run(["ffmpeg", "-hide_banner", "-encoders"], capture_output=True, text=True).stdout
        codec = "libx264" if "libx264" in enc else "libopenh264"
        tmp = os.path.join(self.cartella, "voce_tmp")
        os.makedirs(tmp, exist_ok=True)
        muto, voce = os.path.join(tmp, "muto.mp4"), os.path.join(tmp, "voce.wav")
        fig = plt.figure(figsize=(12.8, 7.2), dpi=100, facecolor=CARTA)
        writer = FFMpegWriter(fps=FPS, codec=codec, bitrate=4000, extra_args=["-pix_fmt", "yuv420p"])
        n = 0
        with writer.saving(fig, muto, dpi=100):
            for s in self.scene:
                for k in range(int(round(s["durata"] * FPS))):
                    self.fotogramma(fig, s, k / FPS)
                    writer.grab_frame(facecolor=CARTA)
                    n += 1
                    if n % (FPS * 10) == 0:
                        print(f"{n / FPS:.0f}/{totale:.0f} s", flush=True)
        self.monta_audio(voce)
        uscita = os.path.join(self.cartella, self.nome + ".mp4")
        subprocess.run(["ffmpeg", "-y", "-loglevel", "error", "-i", muto, "-i", voce, "-c:v", "copy", "-c:a", "aac",
                        "-b:a", "128k", "-shortest", uscita], check=True)
        import shutil
        shutil.rmtree(tmp, ignore_errors=True)
        print("Fatto:", uscita, f"({totale:.0f} s)")

    def main(self):
        if len(sys.argv) > 1 and sys.argv[1] == "anteprima":
            self.anteprime(sys.argv[2:])
        elif len(sys.argv) > 1 and sys.argv[1] == "audio":
            print(f"Totale {self.audio():.0f} s")
        else:
            self.render()
