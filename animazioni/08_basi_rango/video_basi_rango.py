"""Video «Basi, dimensione, coordinate e rango» con voce per GAL. Copre il §08 della guida (cap. 2.4 delle note).
Uso (da questa cartella):  ../.venv-voce/bin/python video_basi_rango.py  ->  basi_rango.mp4
Anteprime: ../.venv-voce/bin/python video_basi_rango.py anteprima coordinate:0.5"""
import os
import sys

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), ".."))
from libreria import *  # noqa: E402,F403

V = Video("basi_rango", "GAL • Basi, dimensione, coordinate e rango (§08 della guida, cap. 2.4 delle note)")
B1, B2 = np.array([1.0, 1]), np.array([1.0, -1])
VV = np.array([4.0, 2])                                   # [v]_B = (3, 1)
assert np.allclose(3 * B1 + 1 * B2, VV) and abs(np.linalg.det(np.array([B1, B2]).T) + 2) < 1e-9
AA = np.array([[1, 0, 1], [0, 1, 1], [1, 1, 2]])
assert np.linalg.matrix_rank(AA) == 2


def griglia_base(ax, b1, b2, colore, alpha=0.5, n=8):
    for k in range(-n, n + 1):
        for p, d in ((k * b1, b2), (k * b2, b1)):
            q1, q2 = p - 12 * d, p + 12 * d
            ax.plot([q1[0], q2[0]], [q1[1], q2[1]], color=colore, lw=1.0, alpha=alpha, zorder=2)


@V.scena("titolo", "", voce="Basi, dimensione, coordinate e rango. Quante direzioni servono davvero, e come descrivere un vettore con esse.",
         speciale=speciale_titolo("GAL • §08 della guida", "Basi, dimensione,\ncoordinate e rango", "Le direzioni minime\nper raggiungere tutto lo spazio."))
def titolo(ax, t, D):
    piano(ax, (-4, 4, -3.5, 3.5)); griglia_base(ax, B1, B2, VERDE, 0.4 * fade(t, 0.6))
    freccia(ax, (0, 0), B1, E1); freccia(ax, (0, 0), B2, E2)


@V.scena("base", "Base = generatori senza doppioni",
         voce="Una base è una famiglia di vettori che genera lo spazio ed è linearmente indipendente. Lo span dice cosa raggiungi, la base dice le direzioni minime per raggiungerlo. Lo stesso piano ha moltissime basi: qui la base canonica, e poi uno, uno e uno, meno uno. La dimensione è il numero di vettori di una base, e non dipende dalla scelta.",
         righe=[("Base di V: generatori + indipendenti", {"colore": VERDE, "peso": "bold"}), ("dim V = numero di vettori di una base", {"colore": OCRA}),
                ("dim ℝ³ = 3,  dim 𝕂ⁿ = n", {}), ("dim Mₘₓₙ = mn,  dim 𝕂[t]≤d = d + 1", {}), ("Stesso spazio, tante basi", {"colore": MUTED, "a": 0.8})])
def base(ax, t, D):
    piano(ax, (-4, 4, -3.5, 3.5))
    a = prog(t, D, 0.15, 0.3)
    griglia_base(ax, np.array([1.0, 0]), np.array([0.0, 1]), GRIGIO, 0.5 * a)
    freccia(ax, (0, 0), (1, 0), E1, alpha=a); freccia(ax, (0, 0), (0, 1), E2, alpha=a)
    b = prog(t, D, 0.55, 0.7)
    griglia_base(ax, B1, B2, VERDE, 0.45 * b)
    freccia(ax, (0, 0), B1, VIOLA, alpha=b); freccia(ax, (0, 0), B2, OCRA, alpha=b)
    etichetta(ax, B1, "b₁", VIOLA, alpha=b); etichetta(ax, B2, "b₂", OCRA, alpha=b, dy=-0.5)


@V.scena("coordinate", "Coordinate in una base",
         voce="Le coordinate dicono quanti passi fare lungo ogni vettore della base. Il vettore v uguale quattro, due, nella base formata da uno, uno e uno, meno uno, ha coordinate tre e uno: tre volte b uno più una volta b due. Il vettore è sempre lo stesso: è cambiato solo il modo di descriverlo. E le coordinate sono uniche.",
         righe=[("ℬ = ((1,1), (1,−1)),  det = −2 ≠ 0", {"colore": VERDE}), ("α + β = 4,  α − β = 2", {"colore": OCRA}),
                ("α = 3, β = 1", {"colore": OCRA, "peso": "bold"}), ("[v]_ℬ = (3, 1)", {"colore": VIOLA, "peso": "bold", "size": 20, "a": 0.55}),
                ("v = (4, 2) in base canonica:\nstesso vettore, altra descrizione", {"colore": MUTED, "passo": 0.16, "a": 0.78})])
def coordinate(ax, t, D):
    piano(ax, (-1, 6, -2, 5))
    griglia_base(ax, B1, B2, VERDE, 0.3)
    freccia(ax, (0, 0), B1, VIOLA); freccia(ax, (0, 0), B2, OCRA)
    a = prog(t, D, 0.25, 0.5)
    p = 3 * a * B1
    freccia(ax, (0, 0), p, VIOLA, lw=4, alpha=a); etichetta(ax, p, "3·b₁", VIOLA, alpha=a, dy=-0.55)
    b = prog(t, D, 0.5, 0.7)
    freccia(ax, p, p + b * B2, OCRA, lw=4, alpha=b, ls="--"); etichetta(ax, p + B2, "+ 1·b₂", OCRA, alpha=b, dx=0.2, dy=-0.3)
    if b > 0.99:
        freccia(ax, (0, 0), VV, ROSSO, lw=4); punto(ax, VV, ROSSO); etichetta(ax, VV, "v = (4, 2)", ROSSO, size=16, dy=0.25)


@V.scena("criteri", "Tre criteri per riconoscere una base",
         voce="Se la dimensione è n e hai esattamente n vettori, basta verificare una sola cosa: indipendenti oppure generatori. In R n, n vettori sono una base se il rango è n, e se il determinante è diverso da zero. Qui l'area del parallelogramma vale due: base. Se i vettori fossero allineati, l'area sarebbe zero. Attenzione: il determinante esiste solo per matrici quadrate.",
         righe=[("n vettori in dim n: basta una delle due", {}), ("base di ℝⁿ ⇔ rg(A) = n ⇔ det A ≠ 0", {"colore": VERDE, "peso": "bold"}),
                ("|det| = 2 → area 2 → base ✓", {"colore": OCRA, "a": 0.5}), ("Allineati: area 0, non è una base ✗", {"colore": ROSSO, "a": 0.65}),
                ("2 vettori in ℝ³: matrice 3×2,\nniente determinante: usa il rango", {"colore": ROSSO, "peso": "bold", "passo": 0.16, "a": 0.8})])
def criteri(ax, t, D):
    piano(ax, (-3, 4, -3, 3.5))
    a = prog(t, D, 0.15, 0.4)
    poligono(ax, [[0, 0], B1, B1 + B2, B2], VERDE, 0.25 * a)
    freccia(ax, (0, 0), B1, VIOLA); freccia(ax, (0, 0), B2, OCRA)
    etichetta(ax, (1, 0), "area = 2", OCRA, alpha=a, size=17, dx=-0.5, dy=-0.2)
    b = prog(t, D, 0.55, 0.85)
    B2c = lerp(B2, [1.5, 1.5], b)
    if b > 0:
        poligono(ax, [[0, 0], B1, B1 + B2c, B2c], ROSSO, 0.0)
        freccia(ax, (0, 0), B2c, ROSSO, alpha=b)
        etichetta(ax, B2c, "allineati: area 0", ROSSO, alpha=b, size=14, dy=0.3)


@V.scena("dimensioni", "Dimensione e coordinate ovunque",
         voce="Lo stesso vale per i polinomi. Il polinomio due meno tre t più cinque t quadro ha coordinate due, meno tre, cinque rispetto alla base uno, t, t quadro. Tradurre in coefficienti trasforma tutto in un normale problema di matrici. Per esempio uno più t, t più t quadro e uno più t quadro hanno determinante due: sono una base.",
         righe=[("Base canonica di ℝ[t]≤₂: (1, t, t²)", {}), ("2 − 3t + 5t²  ↔  (2, −3, 5)", {"colore": VERDE, "peso": "bold"}),
                ("p₁ = 1+t, p₂ = t+t², p₃ = 1+t²", {"colore": OCRA, "a": 0.45}), ("det = 2 ≠ 0 → base di ℝ[t]≤₂", {"colore": OCRA, "peso": "bold", "a": 0.65})])
def dimensioni(ax, t, D):
    lavagna(ax)
    scritta(ax, 5, 9.0, "2 − 3t + 5t²", 24, BLU, fade(t, 0.1 * D), peso="bold")
    scritta(ax, 5, 7.9, "↕", 22, MUTED, fade(t, 0.2 * D))
    matrice(ax, 5, 6.5, [[2], [-3], [5]], size=24, alpha=fade(t, 0.25 * D), dy=0.9)
    scritta(ax, 5, 4.6, "coordinate in (1, t, t²)", 14, MUTED, fade(t, 0.3 * D))
    a = fade(t, 0.45 * D)
    matrice(ax, 5, 2.4, [[1, 0, 1], [1, 1, 0], [0, 1, 1]], size=22, alpha=a, dx=1.1, dy=0.9)
    scritta(ax, 8.5, 2.4, "det = 2", 20, OCRA, fade(t, 0.65 * D), peso="bold")
    scritta(ax, 1.6, 2.4, "A =", 20, INK, a)


@V.scena("rango", "Rango e colonne pivot",
         voce="Il rango è la dimensione dello spazio delle colonne, ed è anche quella delle righe. Per trovare una base dello span: si mettono i generatori come colonne, si fa Gauss, si individuano le colonne pivot, e si prendono le colonne corrispondenti della matrice originale, non di quella ridotta. Qui i pivot sono nelle prime due colonne: v uno e v due sono una base, dimensione due.",
         righe=[("rg(A) = dim Col(A) = dim Rig(A)", {"colore": VERDE, "peso": "bold"}), ("1. generatori come colonne", {}), ("2. Gauss: trova le colonne pivot", {}),
                ("3. prendi quelle colonne\ndella matrice ORIGINALE", {"colore": ROSSO, "peso": "bold", "passo": 0.16}), ("→ base {v₁, v₂},  dim = 2", {"colore": OCRA, "peso": "bold"})])
def rango(ax, t, D):
    lavagna(ax)
    a = fade(t, 0.1 * D)
    scritta(ax, 2.8, 8.6, "A", 20, BLU, a, peso="bold")
    pivot = t > 0.55 * D
    colA = {(i, j): (OCRA if j < 2 and pivot else INK) for i in range(3) for j in range(3)}
    matrice(ax, 2.8, 6.8, AA.tolist(), size=22, dx=1.1, dy=0.9, alpha=a, colori=colA)
    f = fade(t, 0.3 * D)
    scritta(ax, 5.4, 6.8, "→", 26, MUTED, f)
    E = [[1, 0, 1], [0, 1, 1], [0, 0, 0]]
    matrice(ax, 8.0, 6.8, E, size=22, dx=1.1, dy=0.9, alpha=f, colori={(i, j): (VERDE if j < 2 and pivot else INK) for i in range(3) for j in range(3)})
    scritta(ax, 6.4, 8.4, "R₃ ← R₃ − R₁ − R₂", 13, MUTED, f)
    g = fade(t, 0.62 * D)
    scritta(ax, 5, 4.0, "pivot: colonne 1 e 2", 17, VERDE, g, peso="bold")
    scritta(ax, 5, 2.9, "base di Col(A):", 17, INK, g)
    matrice(ax, 3.0, 1.4, [[1], [0], [1]], size=20, alpha=g, colori={(i, 0): E1 for i in range(3)}, dy=0.75)
    matrice(ax, 6.0, 1.4, [[0], [1], [1]], size=20, alpha=g, colori={(i, 0): E2 for i in range(3)}, dy=0.75)
    scritta(ax, 4.5, 1.4, ",", 24, INK, g)
    scritta(ax, 8.4, 1.4, "dim = 2", 18, OCRA, fade(t, 0.8 * D), peso="bold")


@V.scena("nullita", "Nucleo e variabili libere", d3=True, rot=30, azim=40, elev=22,
         voce="La dimensione del nucleo è n meno il rango. Qui n è tre e il rango è due, quindi il nucleo ha dimensione uno: è la retta generata da uno, uno, meno uno, che dice che v uno più v due meno v tre fa zero. È la versione geometrica del conteggio delle variabili libere in Rouché-Capelli.",
         righe=[("dim ker A = n − rg A", {"colore": VERDE, "peso": "bold", "size": 20}), ("Qui n = 3, rg = 2 → dim ker A = 1", {"colore": OCRA}),
                ("ker A = Span(1, 1, −1)", {"colore": ROSSO, "peso": "bold"}), ("v₁ + v₂ − v₃ = 0", {"colore": ROSSO}), ("= variabili libere di Rouché-Capelli", {"colore": MUTED})])
def nullita(ax, t, D):
    piano3(ax, np.cross([1, 0, 1], [0, 1, 1]), VERDE, 0, alpha=0.18, s=2.6)
    a = prog(t, D, 0.3, 0.5)
    retta3(ax, (0, 0, 0), (1, 1, -1), ROSSO, alpha=a, lw=4)
    freccia3(ax, (0, 0, 0), (1, 0, 1), E1); freccia3(ax, (0, 0, 0), (0, 1, 1), E2)
    etichetta3(ax, (1.8, 1.8, -1.8), "ker A", ROSSO, alpha=a)


@V.scena("riepilogo", "Da ricordare",
         voce="Da ricordare. Una base genera ed è indipendente. La dimensione è il numero di vettori della base. Le coordinate in una base sono uniche. Con n vettori in dimensione n, basta il rango o il determinante. Le basi dello span si prendono dalle colonne pivot della matrice originale.",
         righe=[("• Base = generatori + indipendenti.", {}), ("• dim V = |base|, non dipende dalla scelta.", {}), ("• Coordinate in una base: uniche.", {}),
                ("• n vettori in dim n: rg = n ⇔ det ≠ 0.", {}), ("• Base dello span: colonne pivot ORIGINALI.", {}), ("• dim ker A = n − rg A.", {})])
def riepilogo(ax, t, D):
    piano(ax, (-4, 4, -3.5, 3.5)); griglia_base(ax, B1, B2, VERDE, 0.4)
    freccia(ax, (0, 0), B1, VIOLA); freccia(ax, (0, 0), B2, OCRA)


V.main()
