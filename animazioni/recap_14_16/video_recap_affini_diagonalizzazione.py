"""Video con voce «Recap: sottospazi affini, applicazioni lineari, diagonalizzazione» (§14–16 della guida).
Circa 7 minuti, 1280x720, narrazione in italiano generata in locale con Piper.

Serve: python con numpy e matplotlib, ffmpeg, e Piper (pip install piper-tts) con la voce
it_IT-paola-medium (https://huggingface.co/rhasspy/piper-voices, cartella it/it_IT/paola/medium).

Uso:
  python video_recap_affini_diagonalizzazione.py audio  MODELLO.onnx   -> genera recap_audio/*.wav
  python video_recap_affini_diagonalizzazione.py video                 -> recap_affini_diagonalizzazione.mp4
  python video_recap_affini_diagonalizzazione.py anteprima chiave:secondo ...   -> PNG di prova
Ogni scena ha un testo parlato; la durata della scena è la durata dell'audio più una piccola pausa."""
import sys, os, json, wave, subprocess
import numpy as np
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.animation import FFMpegWriter
from video_spazi_euclidei import (BLU, VERDE, OCRA, ROSSO, VIOLA, E1, E2, GRIGIO, CARTA, I2,
                                  ease, fade, piano, freccia, etichetta, retta, testo, sottotitolo)

FPS = 24
QUI = os.path.dirname(os.path.abspath(__file__))
DIR_AUDIO = os.path.join(QUI, "recap_audio")
USCITA = os.path.join(QUI, "recap_affini_diagonalizzazione.mp4")
PAUSA = 0.9          # secondi di silenzio dopo ogni scena


# ---------- lavagna: righe di testo (anche formule) che compaiono una alla volta ----------
def lavagna(ax, t, righe, t_righe, size=19, y0=0.9, passo=0.115, x=0.04):
    ax.set_xlim(0, 1); ax.set_ylim(0, 1); ax.axis("off")
    y = y0
    for (s, opz), t0 in zip(righe, t_righe):
        a = fade(t, t0)
        if a > 0 and isinstance(s, dict):
            matrice_quadre(ax, x, y, s["nome"], s["mat"], opz.get("size", size), a)
        elif a > 0:
            ax.text(opz.get("x", x), y, s, fontsize=opz.get("size", size), color=opz.get("colore", "#1b2433"),
                    va="top", alpha=a, fontweight=opz.get("peso", "normal"), linespacing=1.4,
                    family=opz.get("font", "DejaVu Sans"))
        y -= opz.get("passo", passo)


def matrice_quadre(ax, x, y, nome, M, size, alpha):
    """Matrice con parentesi quadre (come negli appunti), angolo in alto a sinistra in (x, y)."""
    h = 0.055 * size / 18          # altezza di una riga
    w = 0.075 * size / 18          # larghezza di una colonna
    ax.text(x, y - h * len(M) / 2, nome, fontsize=size, va="center", alpha=alpha, style="italic",
            family="DejaVu Serif")
    x0 = x + 0.035 * size / 18 * (len(nome) + 1)
    righe, colonne = len(M), len(M[0])
    for i, riga in enumerate(M):
        for j, v in enumerate(riga):
            ax.text(x0 + w * (j + 0.5), y - h * (i + 0.5), v, fontsize=size, ha="center", va="center",
                    alpha=alpha, family="DejaVu Sans Mono")
    x1 = x0 + w * colonne
    yb = y - h * righe
    d = 0.012
    for xs, segno in ((x0 - 0.008, 1), (x1 + 0.008, -1)):
        ax.plot([xs + segno * d, xs, xs, xs + segno * d], [y, y, yb, yb], color="#1b2433", lw=1.6, alpha=alpha)


def tempi(n, durata, inizio=0.6):
    """Istanti in cui far comparire n elementi, distribuiti sulla durata del parlato."""
    if n <= 1:
        return [inizio]
    fine = max(inizio + 0.5, durata * 0.8)
    return [inizio + i * (fine - inizio) / (n - 1) for i in range(n)]


# ---------- disegni del pannello sinistro ----------
def d_titolo(ax, t, D):
    piano(ax)
    retta(ax, (1, 1), GRIGIO, lw=1.5, alpha=0.5, ls="--")
    retta(ax, (1, 1), BLU, lw=2.5, punto=(0, 2), alpha=fade(t, 0.5))
    u = ease((t - 1.5) / 2.5)
    M = (1 - u) * I2 + u * np.array([[2.0, 1.0], [1.0, 2.0]])
    freccia(ax, (0, 0), M @ [1, 1], E1, alpha=fade(t, 1.0))
    freccia(ax, (0, 0), M @ [1, -1], E2, alpha=fade(t, 1.0))


def d_affine(ax, t, D):
    piano(ax)
    P = np.array([0.0, 2.0])
    u = ease((t - 3.0) / 3.0)
    retta(ax, (2, 1), GRIGIO, lw=2, ls="--", alpha=0.8)
    etichetta(ax, (2.6, 1.3), "W", GRIGIO, dy=-0.7)
    retta(ax, (2, 1), BLU, lw=3, punto=u * P, alpha=fade(t, 2.5))
    freccia(ax, (0, 0), P, VIOLA, alpha=fade(t, 1.2))
    etichetta(ax, P, "P", VIOLA, dx=-0.5, alpha=fade(t, 1.2))
    if u > 0.98:
        etichetta(ax, (-3.6, 0.6), "S = P + W", BLU, size=18)


def d_cart_param(ax, t, D):
    piano(ax)
    retta(ax, (-1, 1), BLU, lw=3, punto=(2, 0))
    a = fade(t, 2.0)
    ax.plot(2, 0, "o", color=VIOLA, ms=9, alpha=a, zorder=7)
    etichetta(ax, (2, 0), "(2, 0)", VIOLA, dy=-0.6, alpha=a)
    freccia(ax, (2, 0), (1, 1), E2, alpha=fade(t, 3.5))
    etichetta(ax, (1, 1), "(−1, 1)", E2, alpha=fade(t, 3.5), dx=-1.4)
    etichetta(ax, (-3.8, 3.3), "x + y = 2", BLU, size=18, alpha=fade(t, 0.8))


def d_due_punti(ax, t, D):
    piano(ax)
    P, Q = np.array([-2.0, -1.0]), np.array([2.0, 1.0])
    for p, n in ((P, "P"), (Q, "Q")):
        ax.plot(*p, "o", color=VIOLA, ms=9, zorder=7)
        etichetta(ax, p, n, VIOLA, dx=0.1)
    freccia(ax, P, Q, OCRA, alpha=fade(t, 1.5))
    etichetta(ax, (0, 0), "Q − P", OCRA, dx=-0.3, dy=0.35, alpha=fade(t, 1.5))
    retta(ax, Q - P, BLU, lw=2.5, punto=P, alpha=fade(t, 3.0))


def d_posizioni(ax, t, D):
    piano(ax)
    u = ease((t - 3.0) / 4.0)
    ang = np.radians(26.57 + 50 * u)
    retta(ax, (2, 1), BLU, lw=3, punto=(0, 1))
    retta(ax, (np.cos(ang), np.sin(ang)), E1, lw=3, punto=(0, -1))
    etichetta(ax, (-3.8, 3.3), "parallele" if u < 0.05 else ("incidenti" if u > 0.95 else ""), OCRA, size=18)


def d_fasci(ax, t, D):
    piano(ax)
    a = fade(t, 0.5)
    fase2 = t > D * 0.55
    if not fase2:
        for k in range(7):
            ang = np.radians(10 + 25 * k + 20 * ease(t / D))
            retta(ax, (np.cos(ang), np.sin(ang)), BLU, lw=1.6, alpha=0.6 * a, punto=(1, 1))
        ax.plot(1, 1, "o", color=ROSSO, ms=9, zorder=7)
        etichetta(ax, (-3.8, 3.3), "fascio proprio", OCRA, size=17)
    else:
        for k in range(-3, 4):
            retta(ax, (1, -1), BLU, lw=1.6, alpha=0.6, punto=(0, k))
        etichetta(ax, (-3.8, 3.3), "fascio improprio", OCRA, size=17)


def d_colonne(ax, t, D):
    A = np.array([[2.0, -1.0], [1.0, 3.0]])
    u = ease((t - 2.0) / 3.5)
    M = (1 - u) * I2 + u * A
    piano(ax, M)
    c1, c2 = M @ [1, 0], M @ [0, 1]
    freccia(ax, (0, 0), c1, E1); freccia(ax, (0, 0), c2, E2)
    etichetta(ax, c1, "f(e₁)" if u > 0.98 else "e₁", E1, dy=-0.55)
    etichetta(ax, c2, "f(e₂)" if u > 0.98 else "e₂", E2, dx=-1.3)


def d_ker_im(ax, t, D):
    A = np.array([[1.0, 1.0], [2.0, 2.0]])
    u = ease((t - 3.0) / 4.0)
    M = (1 - u) * I2 + u * A
    piano(ax, M)
    a = fade(t, 1.0) * (1 - 0.6 * u)
    ax.plot([-8, 8], [8, -8], color=ROSSO, lw=3, ls="--", alpha=a, zorder=4)
    etichetta(ax, (-3.2, 3.2), "ker", ROSSO, alpha=a, dx=0.25)
    for s in (-3, -2, -1, 1, 2, 3):
        p = M @ np.array([-s, s], float)
        ax.plot(*p, "o", color=ROSSO, ms=7, alpha=fade(t, 1.5), zorder=6)
    ai = fade(t, 7.5)
    if ai > 0:
        ax.plot([-4, 4], [-8, 8], color=VERDE, lw=3.5, alpha=ai, zorder=4)
        etichetta(ax, (1.6, 3.2), "Im", VERDE, alpha=ai, dx=0.25)


def d_interp(ax, t, D):
    piano(ax, vista=(-5, 19, -13, 7))
    w1, w2 = np.array([1, 2.]), np.array([3, -1.])
    freccia(ax, (0, 0), w1, E1); freccia(ax, (0, 0), w2, E2)
    etichetta(ax, w1, "f(b₁)", E1, dx=-2.6); etichetta(ax, w2, "f(b₂)", E2, dy=-1.3)
    u1, u2, u3 = ease((t - D * 0.35) / 1.5), ease((t - D * 0.48) / 1.5), fade(t, D * 0.62)
    if u1 > 0:
        freccia(ax, (0, 0), -3 * u1 * w1, E1, lw=2.2, tratteggio=True)
    if u2 > 0:
        freccia(ax, -3 * w1, -3 * w1 + 5 * u2 * w2, E2, lw=2.2, tratteggio=True)
    if u3 > 0:
        freccia(ax, (0, 0), (12, -11), VIOLA, lw=3.5, alpha=u3)
        etichetta(ax, (12, -11), "(12, −11)", VIOLA, alpha=u3, dx=-2.5, dy=-1.6)
    u4 = fade(t, D * 0.8)
    if u4 > 0:
        freccia(ax, (0, 0), (17, 1), GRIGIO, lw=2, tratteggio=True, alpha=u4)
        etichetta(ax, (17, 1), "(17, 1) ✗", GRIGIO, alpha=u4, dx=-3.4, dy=0.5)


def d_autovettori(ax, t, D):
    A = np.array([[2.0, 1.0], [1.0, 2.0]])
    u = ease((t - 2.5) / 4.0)
    M = (1 - u) * I2 + u * A
    piano(ax, M)
    a = fade(t, 1.0)
    retta(ax, (1, 1), E1, lw=2, ls="--", alpha=0.6 * a)
    retta(ax, (1, -1), E2, lw=2, ls="--", alpha=0.6 * a)
    freccia(ax, (0, 0), M @ [1, 1], E1, alpha=a); freccia(ax, (0, 0), M @ [1, -1], E2, alpha=a)
    freccia(ax, (0, 0), M @ [1, 0], VIOLA, lw=2.4, alpha=fade(t, 1.5))
    if u > 0.98:
        etichetta(ax, M @ [1, 1], "×3", E1, dx=-0.9)
        etichetta(ax, M @ [1, -1], "×1", E2, dx=0.1, dy=-0.5)
        etichetta(ax, M @ [1, 0], "ruotato", VIOLA, dx=0.1, dy=-0.6, size=14)


def d_taglio(ax, t, D):
    A = np.array([[1.0, 1.0], [0.0, 1.0]])
    u = ease((t - 2.0) / 4.0)
    M = (1 - u) * I2 + u * A
    piano(ax, M)
    retta(ax, (1, 0), E1, lw=3, alpha=fade(t, 1.0))
    freccia(ax, (0, 0), M @ [0, 1], E2)
    freccia(ax, (0, 0), M @ [1, 0], E1)
    etichetta(ax, (-3.8, 3.3), "una sola retta ferma", OCRA, size=16, alpha=fade(t, D * 0.5))


def d_vuoto(ax, t, D):
    ax.axis("off")


# ---------- scene: chiave, titolo pannello, righe di testo, disegno, voce ----------
# Le righe a destra compaiono distribuite sul parlato. Se il disegno è None, la lavagna occupa tutto il pannello sinistro.
SCENE = [
    dict(k="titolo", parte="", disegno=d_titolo, titolo="Recap §14–16",
         righe=["Sottospazi affini", "Applicazioni lineari", "Autovalori e diagonalizzazione",
                "Cosa serve negli esercizi", "Come leggere le consegne"],
         voce="Ciao. In questo video ripassiamo tre capitoli: i sottospazi affini, le applicazioni lineari, "
              "e gli autovalori con la diagonalizzazione. Per ogni parte vediamo le cose che servono davvero "
              "negli esercizi, e come si legge una consegna per capire subito quale metodo usare."),
    # ---------------- parte 1 ----------------
    dict(k="affine", parte="Parte 1 • Sottospazi affini", disegno=d_affine, titolo="Sottospazio affine",
         righe=["S = P + W", "P: un punto di S", "W: la giacitura, un sottospazio", "dim S = dim W",
                "Esempio: le soluzioni di A x = b"],
         voce="Un sottospazio affine è un sottospazio vettoriale spostato. Si scrive S uguale P più W: "
              "P è un punto, W è la giacitura, cioè l'insieme delle direzioni in cui ci si può muovere. "
              "La dimensione di S è quella di W. L'esempio più importante sono le soluzioni di un sistema "
              "A x uguale b: una soluzione particolare più il nucleo di A."),
    dict(k="cartparam", parte="Parte 1 • Sottospazi affini", disegno=d_cart_param, titolo="Due modi di scriverlo",
         righe=["Cartesiane: equazioni, A x = b", "Parametriche: P + t v + s w",
                "Cartesiane → parametriche: risolvo", "Parametriche → cartesiane: rango",
                "In ℝ³: retta 2 equazioni, piano 1"],
         voce="Ogni sottospazio affine ha due scritture. Quella cartesiana usa equazioni, quella parametrica "
              "usa un punto e delle direzioni. Per passare dalle cartesiane alle parametriche risolvo il sistema. "
              "Per tornare indietro impongo che il rango delle direzioni non cambi aggiungendo x meno P. "
              "In R tre una retta ha due equazioni, un piano ne ha una."),
    dict(k="duepunti", parte="Parte 1 • Sottospazi affini", disegno=d_due_punti, titolo="Per due e tre punti",
         righe=["Retta per P e Q: P + t (Q − P)", "Piano per P, Q, R:", "P + t (Q − P) + s (R − P)",
                "⚠ Q − P e R − P indipendenti"],
         voce="Una retta è determinata da due punti: la direzione è Q meno P. Un piano è determinato da tre punti: "
              "le direzioni sono Q meno P ed R meno P. Attenzione: questi due vettori devono essere indipendenti, "
              "altrimenti i tre punti stanno su una retta."),
    dict(k="posizioni", parte="Parte 1 • Sottospazi affini", disegno=d_posizioni, titolo="Due rette in ℝ³",
         righe=["rg(v | w) = 1, poi 1: coincidenti", "rg(v | w) = 1, poi 2: parallele",
                "rg(v | w) = 2, poi 2: incidenti", "rg(v | w) = 2, poi 3: sghembe",
                "⚠ non parallele ≠ incidenti"],
         voce="Per due rette con direzioni v e w calcolo prima il rango di v e w, poi quello con anche Q meno P. "
              "Rango uno e uno: coincidenti. Uno e due: parallele. Due e due: incidenti. Due e tre: sghembe. "
              "Attenzione: in R tre due rette non parallele possono anche non incontrarsi. Sono sghembe."),
    dict(k="rettapiano", parte="Parte 1 • Sottospazi affini", disegno=None, titolo="Retta e piano",
         righe=["Retta parametrica dentro il piano", "Identità: retta contenuta",
                "Impossibile: parallela esterna", "Una soluzione: incidente"],
         lav=[(r"$r:\ (1, 0, 2) + s\,(2, 1, -1)$", {}),
              (r"$\pi_1: x - y + z = 3 \;\to\; 3 = 3$", {"colore": VERDE}),
              (r"$\pi_2: x + y + z = 1 \;\to\; s = -1$", {"colore": BLU}),
              (r"$\pi_3: x - y + z = 0 \;\to\; 3 = 0$", {"colore": ROSSO})],
         voce="Per una retta e un piano il metodo più veloce è sostituire la parametrica della retta "
              "nell'equazione del piano. Se ottengo un'identità, la retta è contenuta nel piano. "
              "Se ottengo un'equazione impossibile, è parallela ed esterna. Se ottengo un solo valore del parametro, "
              "si incontrano in un punto."),
    dict(k="fasci", parte="Parte 1 • Sottospazi affini", disegno=d_fasci, titolo="Fasci di piani",
         righe=["Proprio: piani per una retta", "λ F + μ G = 0, (λ, μ) ≠ (0, 0)",
                "Improprio: piani paralleli", "α x + β y + γ z = k"],
         voce="Il fascio proprio è l'insieme dei piani che contengono una retta: se la retta è data da due "
              "equazioni F e G, ogni piano che la contiene è lambda F più mu G uguale zero. Il fascio improprio "
              "è l'insieme dei piani paralleli: tengo fissi i coefficienti e cambio il termine noto."),
    dict(k="consegne1", parte="Parte 1 • Sottospazi affini", disegno=None, titolo="Come leggere le consegne",
         righe=["«parallela a…»: stessa direzione", "«contiene r e passa per P»: fascio",
                "«posizione reciproca»: ranghi", "«per quali k»: determinante con k"],
         lav=[("«retta per P e Q»  →  P + t (Q − P)", {"size": 16}),
              ("«piano per P, Q, R»  →  determinante = 0", {"size": 16}),
              ("«parallelo a π per P»  →  fascio improprio", {"size": 16}),
              ("«contiene r e passa per P»  →  fascio proprio", {"size": 16}),
              ("«posizione reciproca»  →  tabella dei ranghi", {"size": 16}),
              ("«per quali k sono incidenti»  →  det(k) = 0", {"size": 16})],
         voce="Riassumo come si leggono le consegne. Retta per due punti: la direzione è la differenza. "
              "Piano parallelo a un altro: fascio improprio. Piano che contiene una retta e passa per un punto: "
              "fascio proprio, poi impongo il punto. Posizione reciproca: tabella dei ranghi. "
              "E con un parametro k studio il determinante, e tratto a parte i valori che lo annullano."),
    # ---------------- parte 2 ----------------
    dict(k="colonne", parte="Parte 2 • Applicazioni lineari", disegno=d_colonne, titolo="Le colonne dicono tutto",
         righe=["Colonna j = f(e_j)", "f(x, y) = (2x − y, x + 3y)", "La griglia resta una griglia",
                "Con basi qualsiasi: coordinate nella base d'arrivo"],
         voce="Un'applicazione lineare è determinata da dove manda i vettori della base. Le immagini di e uno "
              "ed e due sono le colonne della matrice. Nel disegno, la griglia si deforma ma resta una griglia: "
              "rette restano rette e l'origine resta ferma. Con basi diverse dalla canonica, le colonne sono "
              "le coordinate delle immagini nella base d'arrivo."),
    dict(k="kerim", parte="Parte 2 • Applicazioni lineari", disegno=d_ker_im, titolo="Nucleo e immagine",
         righe=["ker f: risolvo A x = 0", "Im f: span delle colonne", "Base di Im: colonne pivot di A",
                "⚠ di A, non della forma a scala"],
         voce="Nucleo e immagine rispondono a due domande diverse. Il nucleo è chi va in zero: lo trovo "
              "risolvendo A x uguale zero. L'immagine è chi viene raggiunto: è lo span delle colonne. "
              "Una base dell'immagine sono le colonne della matrice A nelle posizioni dei pivot. Attenzione: "
              "si prendono le colonne di A, non quelle della forma a scala."),
    dict(k="nullita", parte="Parte 2 • Applicazioni lineari", disegno=None, titolo="Nullità più rango",
         righe=["dim ker + rg = dim V", "dim V: la dimensione del dominio", "Uso: trovo una delle due dimensioni"],
         lav=[(r"$\dim \ker f + \mathrm{rg}(f) = \dim V$", {"size": 24, "colore": BLU}),
              ("", {}),
              ({"nome": "A =", "mat": [["1", "1"], ["2", "2"]]}, {"size": 18, "passo": 0.17}),
              ("ker: retta,  Im: retta", {"size": 18}),
              ("1 + 1 = 2 = dim ℝ²", {"size": 20, "colore": VERDE})],
         voce="Il teorema di nullità più rango dice che la dimensione del dominio si divide tra nucleo e immagine. "
              "Nel nostro esempio di rango uno, il nucleo è una retta e l'immagine è una retta: uno più uno fa due. "
              "Negli esercizi basta calcolare una delle due dimensioni, e l'altra segue."),
    dict(k="iniett", parte="Parte 2 • Applicazioni lineari", disegno=None, titolo="Iniettiva, suriettiva",
         righe=["Iniettiva: ker = {0}", "Suriettiva: rg = dim W", "Stesse dimensioni: una basta",
                "dim V > dim W: mai iniettiva"],
         lav=[("iniettiva  ⟺  ker f = {0}", {"size": 20}),
              ("suriettiva  ⟺  rg f = dim W", {"size": 20}),
              ("dim V = dim W:  iniettiva ⟺ suriettiva", {"size": 18, "colore": VERDE}),
              ("dim V > dim W:  mai iniettiva", {"size": 18, "colore": ROSSO}),
              ("dim V < dim W:  mai suriettiva", {"size": 18, "colore": ROSSO})],
         voce="Una mappa lineare è iniettiva se e solo se il nucleo contiene solo lo zero. È suriettiva se e solo se "
              "il rango è uguale alla dimensione del codominio. Se dominio e codominio hanno la stessa dimensione, "
              "basta controllarne una. E per nullità più rango, se il dominio è più grande la mappa non può "
              "essere iniettiva."),
    dict(k="interp", parte="Parte 2 • Applicazioni lineari", disegno=d_interp, titolo="Interpolazione",
         righe=["Base B = ((1, 0), (1, 1))", "f(1, 0) = (1, 2), f(1, 1) = (3, −1)",
                "(2, 5) = −3·(1, 0) + 5·(1, 1)", "f(2, 5) = (12, −11)", "⚠ (17, 1) è sbagliato"],
         voce="Se la consegna dà le immagini dei vettori di una base, si usa l'interpolazione. Prima scrivo il vettore "
              "nella base data: due cinque è meno tre volte uno zero più cinque volte uno uno. Poi uso gli stessi "
              "coefficienti sulle immagini, e ottengo dodici, meno undici. L'errore tipico è usare due e cinque "
              "come coefficienti: viene diciassette, uno, che è sbagliato."),
    dict(k="rappr", parte="Parte 2 • Applicazioni lineari", disegno=None, titolo="Matrice e cambio di base",
         righe=["Colonna j: [f(b_j)] in base C", "[f(v)]_C = M · [v]_B", "Endomorfismo: A' = P⁻¹ A P",
                "P: nuova base in coordinate vecchie"],
         lav=[(r"$[f(v)]_{C} = M^{C}_{B}(f)\,[v]_{B}$", {"size": 22, "colore": BLU}),
              ("", {}),
              (r"$A' = P^{-1} A\, P$", {"size": 24, "colore": BLU}),
              ("colonne di P = nuova base", {"size": 17, "colore": VERDE})],
         voce="La matrice rappresentativa rispetto a due basi ha per colonna j le coordinate dell'immagine del "
              "j-esimo vettore, nella base d'arrivo. Per un endomorfismo, cambiando base la matrice diventa "
              "P inversa A P, dove P ha per colonne i vettori della nuova base."),
    dict(k="consegne2", parte="Parte 2 • Applicazioni lineari", disegno=None, titolo="Come leggere le consegne",
         righe=["«f(v₁) = …, f(v₂) = …»: interpolazione", "«ker e Im»: MEG su A",
                "«iniettiva / isomorfismo»: rango", "«al variare di k»: rango con k"],
         lav=[("«f è definita da f(v_i) = …»  →  interpolazione", {"size": 15}),
              ("«basi di ker f e Im f»  →  MEG su A", {"size": 15}),
              ("«iniettiva, suriettiva?»  →  rango", {"size": 15}),
              ("«matrice rispetto a B e C»  →  coordinate in C", {"size": 15}),
              ("«esiste f tale che…?»  →  base o relazioni", {"size": 15}),
              ("«polinomi, matrici»  →  base canonica", {"size": 15})],
         voce="Le consegne della seconda parte. Se ti danno le immagini di alcuni vettori: interpolazione. "
              "Se chiedono nucleo e immagine: metodo di Gauss sulla matrice. Iniettiva, suriettiva, isomorfismo: "
              "si confronta il rango con le dimensioni. Matrice rispetto a due basi: coordinate nella base d'arrivo. "
              "E se lo spazio è di polinomi o di matrici, si passa alle coordinate nella base canonica."),
    # ---------------- parte 3 ----------------
    dict(k="autovett", parte="Parte 3 • Diagonalizzazione", disegno=d_autovettori, titolo="Direzioni che restano",
         righe=["A v = λ v, con v ≠ 0", "(1, 1): allungato di 3", "(1, −1): resta uguale, λ = 1",
                "Gli altri vettori ruotano"],
         voce="Un autovettore è un vettore non nullo che la matrice allunga senza ruotarlo: A v uguale lambda v. "
              "Nel disegno la matrice due uno uno due allunga di tre la direzione uno uno, lascia ferma la "
              "direzione uno meno uno, mentre gli altri vettori, come quello viola, vengono ruotati."),
    dict(k="polcar", parte="Parte 3 • Diagonalizzazione", disegno=None, titolo="Polinomio caratteristico",
         righe=["p(t) = det(t I − A)", "Radici = autovalori", "2×2: t² − tr A · t + det A",
                "Controllo: somma = traccia, prodotto = det"],
         lav=[(r"$p(t) = \det(t\,I - A)$", {"size": 24, "colore": BLU}),
              ("", {}),
              (r"$2\times 2:\quad p(t) = t^2 - \mathrm{tr}(A)\,t + \det A$", {"size": 19}),
              (r"$\sum \lambda_i = \mathrm{tr}\,A,\qquad \prod \lambda_i = \det A$", {"size": 19, "colore": VERDE})],
         voce="Gli autovalori sono le radici del polinomio caratteristico, il determinante di t I meno A. "
              "Per una matrice due per due c'è una formula veloce: t al quadrato, meno la traccia per t, più "
              "il determinante. E un controllo utile: la somma degli autovalori è la traccia, il prodotto è il determinante."),
    dict(k="molteplicita", parte="Parte 3 • Diagonalizzazione", disegno=d_taglio, titolo="Quando non si diagonalizza",
         righe=["V_λ = ker(λ I − A)", "mg = n − rg(λ I − A)", "1 ≤ mg ≤ ma",
                "Taglio: ma(1) = 2, mg(1) = 1", "⚠ niente base di autovettori"],
         voce="L'autospazio di lambda è il nucleo di lambda I meno A, e la sua dimensione è la molteplicità geometrica. "
              "Vale sempre: uno minore o uguale alla geometrica, minore o uguale all'algebrica. Nel disegno la matrice "
              "uno uno zero uno ha l'autovalore uno doppio, ma una sola retta resta ferma: la molteplicità geometrica "
              "è uno, e la matrice non è diagonalizzabile."),
    dict(k="procedura", parte="Parte 3 • Diagonalizzazione", disegno=None, titolo="La procedura",
         righe=["1. p(t) e autovalori", "2. Gauss su λ I − A", "3. mg = ma per ogni λ",
                "4. P: autovettori, D: autovalori", "⚠ MEG mai su A per gli autovalori"],
         lav=[({"nome": "A =", "mat": [["3", "1", "1"], ["1", "3", "1"], ["1", "1", "3"]]}, {"size": 17, "passo": 0.22}),
              (r"$p(t) = (t-2)^2\,(t-5)$", {"size": 20}),
              ("V₂ = span{(−1, 1, 0), (−1, 0, 1)}", {"size": 17}),
              ("V₅ = span{(1, 1, 1)}", {"size": 17}),
              ("D = diag(2, 2, 5),   A P = P D", {"size": 19, "colore": BLU})],
         voce="La procedura. Uno: calcolo il polinomio caratteristico e gli autovalori. Due: per ogni autovalore "
              "riduco lambda I meno A con Gauss e trovo una base dell'autospazio. Tre: controllo che la geometrica "
              "sia uguale all'algebrica. Quattro: metto gli autovettori in colonna in P, e gli autovalori nello "
              "stesso ordine in D. Attenzione: il metodo di Gauss non si usa su A per trovare gli autovalori, "
              "perché li cambierebbe."),
    dict(k="parametri", parte="Parte 3 • Diagonalizzazione", disegno=None, titolo="Esercizi con parametro",
         righe=["Autovalori distinti: sempre ok", "Cerco i k con un autovalore doppio",
                "Solo lì controllo mg", "Esempio: diagonalizzabile solo per k = 0"],
         lav=[({"nome": "A =", "mat": [["1", "k"], ["0", "1"]]}, {"size": 18, "passo": 0.17}),
              (r"$p(t) = (t-1)^2$", {"size": 20}),
              ({"nome": "I − A =", "mat": [["0", "−k"], ["0", "0"]]}, {"size": 18, "passo": 0.17}),
              ("k ≠ 0:  mg = 1 < 2", {"size": 18, "colore": ROSSO}),
              ("k = 0:  mg = 2,  diagonalizzabile", {"size": 18, "colore": VERDE})],
         voce="Negli esercizi con un parametro, gli autovalori semplici non danno problemi. Il caso interessante è "
              "quando, per un valore particolare di k, due autovalori coincidono: solo lì si controlla la molteplicità "
              "geometrica. Nell'esempio uno k zero uno, la matrice è diagonalizzabile solo per k uguale zero."),
    dict(k="consegne3", parte="Parte 3 • Diagonalizzazione", disegno=None, titolo="Come leggere le consegne",
         righe=["«diagonalizzabile?»: mg solo dove ma ≥ 2", "«trova P e D»: basi degli autospazi",
                "«v è autovettore?»: calcolo A v", "«A^k»: P D^k P⁻¹"],
         lav=[("«autovalori e autospazi»  →  p(t), poi Gauss", {"size": 15}),
              ("«è diagonalizzabile?»  →  mg dove ma ≥ 2", {"size": 15}),
              ("«trova P e D»  →  autovettori in colonna", {"size": 15}),
              ("«per quali k»  →  autovalori che coincidono", {"size": 15}),
              ("«v è autovettore?»  →  A v multiplo di v?", {"size": 15}),
              ("«A e B sono simili?»  →  tr, det, p(t)", {"size": 15})],
         voce="Le consegne della terza parte. È diagonalizzabile? Controllo la geometrica solo per gli autovalori "
              "multipli. Trova P e D: metto le basi degli autospazi in colonna. Un vettore è autovettore? "
              "Calcolo A per v e guardo se è un multiplo di v. Due matrici sono simili? Devono avere almeno stessa "
              "traccia, stesso determinante e stesso polinomio caratteristico."),
    dict(k="filo", parte="Il filo comune", disegno=None, titolo="Tutto è un rango",
         righe=["Rette e piani: rango delle direzioni", "ker, Im: rango di A", "Autospazi: rango di λ I − A",
                "Sistemi: rango di A e di (A | b)"],
         lav=[("1.  traduco la consegna in una matrice", {"size": 18}),
              ("2.  la riduco con il MEG", {"size": 18}),
              ("3.  leggo il rango", {"size": 18}),
              ("", {}),
              ("parametro k:  trovo il valore che fa", {"size": 17, "colore": ROSSO}),
              ("calare il rango e lo studio a parte", {"size": 17, "colore": ROSSO})],
         voce="Il filo comune di questi tre capitoli è il rango. Per le rette e i piani è il rango delle direzioni. "
              "Per nucleo e immagine è il rango della matrice. Per gli autospazi è il rango di lambda I meno A. "
              "Il metodo è sempre lo stesso: traduco la consegna in una matrice, la riduco con Gauss, leggo il rango. "
              "E se c'è un parametro, cerco il valore che fa calare il rango e lo studio a parte."),
    dict(k="fine", parte="", disegno=d_titolo, titolo="Da ricordare",
         righe=["Affini: S = P + W, tabella dei ranghi", "Lineari: colonne = immagini, nullità + rango",
                "Diagonalizzazione: mg = ma", "Consegna → matrice → MEG → rango"],
         voce="Ricapitolando: per i sottospazi affini, punto più giacitura e la tabella dei ranghi. Per le applicazioni "
              "lineari, colonne uguale immagini e nullità più rango. Per la diagonalizzazione, la geometrica deve essere "
              "uguale all'algebrica. E in ogni esercizio: dalla consegna alla matrice, poi Gauss, poi il rango. "
              "Buono studio."),
]


# ---------- audio ----------
def genera_audio(modello):
    os.makedirs(DIR_AUDIO, exist_ok=True)
    durate = {}
    for s in SCENE:
        out = os.path.join(DIR_AUDIO, f"{s['k']}.wav")
        subprocess.run([os.path.join(os.path.dirname(sys.executable), "piper"), "-m", modello, "-f", out,
                        "--sentence-silence", "0.35", "--length-scale", "1.05"],
                       input=s["voce"].encode(), check=True, capture_output=True)
        with wave.open(out) as w:
            durate[s["k"]] = w.getnframes() / w.getframerate()
        print(f"{s['k']}: {durate[s['k']]:.1f} s", flush=True)
    with open(os.path.join(DIR_AUDIO, "durate.json"), "w") as f:
        json.dump(durate, f, indent=1)
    print("Totale parlato:", round(sum(durate.values()) / 60, 1), "min")


def unisci_audio(durate_scena, uscita):
    """Un solo WAV: ogni scena è il suo audio seguito da silenzio fino alla durata della scena."""
    frames, params = [], None
    for s in SCENE:
        with wave.open(os.path.join(DIR_AUDIO, f"{s['k']}.wav")) as w:
            params = params or w.getparams()
            dati = w.readframes(w.getnframes())
        n_tot = int(round(durate_scena[s["k"]] * params.framerate))
        dati += b"\x00" * (n_tot * params.sampwidth * params.nchannels - len(dati))
        frames.append(dati[: n_tot * params.sampwidth * params.nchannels])
    with wave.open(uscita, "wb") as w:
        w.setparams(params)
        w.writeframes(b"".join(frames))


# ---------- video ----------
def fotogramma(fig, s, t, D):
    fig.clf()
    ax = fig.add_axes([0.02, 0.08, 0.50, 0.89])
    tx = fig.add_axes([0.55, 0.08, 0.43, 0.89])
    righe = s["righe"]
    tr = tempi(len(righe), D - PAUSA)
    if s["disegno"] is not None:
        s["disegno"](ax, t, D)
    else:
        lav = s["lav"]
        lavagna(ax, t, lav, tempi(len(lav), D - PAUSA, inizio=0.3), passo=0.13)
    testo(tx, t, 0, s["titolo"], [(r, {"dopo": tr[i] - 0.4, "size": 17}) for i, r in enumerate(righe)])
    a = min(1.0, t / 0.35, (D - t) / 0.35)
    if a < 1:
        fig.patches.append(plt.Rectangle((0, 0), 1, 1, transform=fig.transFigure, color=CARTA,
                                         alpha=1 - max(a, 0), zorder=100))
    piede = "GAL • Recap §14–16 della guida"
    if s["parte"]:
        piede += "  •  " + s["parte"]
    sottotitolo(fig, piede, 0.8)


def durate_scene():
    with open(os.path.join(DIR_AUDIO, "durate.json")) as f:
        d = json.load(f)
    return {k: v + PAUSA for k, v in d.items()}


def genera_video():
    D = durate_scene()
    fig = plt.figure(figsize=(12.8, 7.2), dpi=100, facecolor=CARTA)
    enc = subprocess.run(["ffmpeg", "-hide_banner", "-encoders"], capture_output=True, text=True).stdout
    codec = "libx264" if "libx264" in enc else "libopenh264"
    muto = os.path.join(DIR_AUDIO, "video_muto.mp4")
    writer = FFMpegWriter(fps=FPS, codec=codec, bitrate=3000, extra_args=["-pix_fmt", "yuv420p"])
    totale = sum(D.values())
    n = 0
    with writer.saving(fig, muto, dpi=100):
        for s in SCENE:
            durata = D[s["k"]]
            for k in range(int(round(durata * FPS))):
                fotogramma(fig, s, k / FPS, durata)
                writer.grab_frame(facecolor=CARTA)
                n += 1
                if n % (FPS * 30) == 0:
                    print(f"{n / FPS:.0f}/{totale:.0f} s", flush=True)
    # l'audio usa le stesse durate arrotondate ai fotogrammi
    Dfr = {k: round(v * FPS) / FPS for k, v in D.items()}
    voce = os.path.join(DIR_AUDIO, "voce.wav")
    unisci_audio(Dfr, voce)
    subprocess.run(["ffmpeg", "-y", "-loglevel", "error", "-i", muto, "-i", voce, "-c:v", "copy",
                    "-c:a", "aac", "-b:a", "128k", "-shortest", USCITA], check=True)
    print("Fatto:", USCITA, f"({totale / 60:.1f} min)")


def anteprime(voci):
    D = durate_scene()
    fig = plt.figure(figsize=(12.8, 7.2), dpi=100, facecolor=CARTA)
    for v in voci:
        k, sec = v.split(":")
        s = next(x for x in SCENE if x["k"] == k)
        fotogramma(fig, s, float(sec), D[k])
        fig.savefig(os.path.join(DIR_AUDIO, f"anteprima_{k}_{sec}.png"), facecolor=CARTA)


if __name__ == "__main__":
    cmd = sys.argv[1] if len(sys.argv) > 1 else "video"
    if cmd == "audio":
        genera_audio(sys.argv[2])
    elif cmd == "anteprima":
        anteprime(sys.argv[2:])
    else:
        genera_video()
