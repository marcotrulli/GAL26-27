"""Video «Sottospazi affini» con voce per GAL. Copre il §14 della guida (cap. 2.7 delle note).
Uso (da questa cartella):  ../.venv-voce/bin/python video_sottospazi_affini.py  ->  sottospazi_affini.mp4
Anteprime: ../.venv-voce/bin/python video_sottospazi_affini.py anteprima piano3punti:0.5"""
import os
import sys

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), ".."))
from libreria import *  # noqa: E402,F403

V = Video("sottospazi_affini", "GAL • Sottospazi affini (§14 della guida, cap. 2.7 delle note)")
PE, VE = np.array([1.0, 2, -1]), np.array([2.0, -1, 3])
PA, QA, RA = np.array([1.0, 0, 2]), np.array([2.0, 0, 2]), np.array([1.0, 1, 1])
NPL = np.array([0.0, 1, 1])
for p in (PA, QA, RA):
    assert NPL @ p == 2
NRP = np.array([1.0, 2, -1])                                     # piano x + 2y − z = 3
assert NRP @ np.array([1.0, 1, 0]) == 3 and NRP @ np.array([3.0, 0, 0]) == 3



@V.scena("titolo", "", voce="Sottospazi affini: rette e piani che si spostano. Un sottospazio più uno spostamento fisso.",
         speciale=speciale_titolo("GAL • §14 della guida", "Sottospazi affini", "S = P + W:\nun punto e una giacitura."))
def titolo(ax, t, D):
    piano(ax, (-4, 4, -3, 4))
    retta(ax, (0, 0), (2, 1), GRIGIO, alpha=0.6, ls="--"); retta(ax, (-1, 2), (2, 1), VERDE, alpha=fade(t, 0.8), lw=4)
    punto(ax, (-1, 2), E1, alpha=fade(t, 0.8))


@V.scena("definizione", "S = P + W",
         voce="Un sottospazio affine è un insieme della forma P più W, dove W è un sottospazio, la giacitura, e P è un punto. La giacitura dice in quale direzione ci si muove, il punto dice dove si trova. La retta tratteggiata passa dall'origine ed è W. Spostandola di P si ottiene S. La dimensione di S è quella di W.",
         righe=[("S = P + W = {P + w : w ∈ W}", {"colore": BLU, "peso": "bold", "size": 19}), ("P: dove si trova", {"colore": E1}), ("W (giacitura): in che direzione si estende", {"colore": GRIGIO}),
                ("dim S := dim W", {"colore": OCRA, "peso": "bold"}), ("punto 0 · retta 1 · piano 2 ·\niperpiano dim V − 1", {"colore": MUTED, "passo": 0.16, "a": 0.8})])
def definizione(ax, t, D):
    piano(ax, (-4, 4, -3, 4))
    d = np.array([2.0, 1.0])
    retta(ax, (0, 0), d, GRIGIO, lw=3, ls="--", alpha=0.8)
    etichetta(ax, (2.2, 0.7), "W", GRIGIO, size=17, dy=-0.7)
    u = prog(t, D, 0.3, 0.6)
    P = np.array([-1.0, 2.0])
    retta(ax, u * P, d, VERDE, lw=4, alpha=u)
    freccia(ax, (0, 0), u * P, E1, alpha=u, lw=3)
    if u > 0.99:
        punto(ax, P, E1); etichetta(ax, P, "P", E1, size=18); etichetta(ax, (2.5, 3.2), "S = P + W", VERDE, size=16)


@V.scena("retta3d", "Esempio in R³", d3=True, rot=40, azim=30, elev=22,
         voce="Esempio: il punto P uguale uno, due, meno uno, e il vettore v uguale due, meno uno, tre. La retta affine è P più t v. Ha dimensione uno. Passa dall'origine? Servirebbe uno più due t uguale a zero e due meno t uguale a zero: t uguale meno un mezzo e t uguale due, impossibile. Quindi non è un sottospazio vettoriale.",
         righe=[("P = (1, 2, −1),  v = (2, −1, 3)", {"colore": BLU}), ("S = P + Span(v) = {(1+2t, 2−t, −1+3t)}", {"colore": VERDE, "size": 14.5}),
                ("dim S = 1", {"colore": OCRA, "peso": "bold"}), ("0 ∈ S?  t = −½ e t = 2: impossibile", {"colore": ROSSO, "a": 0.55}),
                ("→ S non è un sottospazio vettoriale", {"colore": ROSSO, "peso": "bold", "a": 0.75})])
def retta3d(ax, t, D):
    retta3(ax, (0, 0, 0), VE, GRIGIO, lw=2.5, ls="--", L=3.4)
    a = prog(t, D, 0.25, 0.5)
    retta3(ax, PE, VE, VERDE, alpha=a, lw=4.5, L=2.2)
    punto3(ax, PE, E1, alpha=a, ms=11); etichetta3(ax, PE, "P", E1, alpha=a)
    freccia3(ax, PE, PE + 0.5 * VE, VIOLA, alpha=a, lw=3.5)
    punto3(ax, (0, 0, 0), ROSSO, alpha=prog(t, D, 0.5, 0.65), ms=12)


@V.scena("sistema", "Soluzioni di Ax = b",
         voce="Anche i sistemi non omogenei descrivono sottospazi affini. Se x P è una soluzione particolare, tutte le soluzioni sono x P più il nucleo di A. Qui x più y uguale tre: il punto tre, zero è una soluzione, e la direzione uno, meno uno è il nucleo. La dimensione è n meno il rango, ma solo se il sistema è compatibile.",
         righe=[("Sol(A|b) = x_P + ker A", {"colore": BLU, "peso": "bold", "size": 19}), ("x_P: soluzione particolare", {"colore": E1}), ("ker A: la giacitura", {"colore": GRIGIO}),
                ("x + y = 3:  x_P = (3, 0),  ker = Span(1, −1)", {"colore": OCRA, "a": 0.5, "size": 14.5}), ("dim = n − rg A, se rg A = rg(A|b)", {"colore": VERDE, "a": 0.75})])
def sistema(ax, t, D):
    piano(ax, (-2, 5, -3, 4))
    retta(ax, (0, 0), (1, -1), GRIGIO, lw=3, ls="--", alpha=0.8); etichetta(ax, (-1.8, 1.8), "ker A", GRIGIO, size=15)
    u = prog(t, D, 0.3, 0.55)
    retta(ax, u * np.array([3.0, 0]), (1, -1), VERDE, lw=4, alpha=u)
    freccia(ax, (0, 0), (3 * u, 0), E1, alpha=u)
    if u > 0.99:
        punto(ax, (3, 0), E1); etichetta(ax, (3, 0), "x_P", E1, size=16, dy=-0.55); etichetta(ax, (0.2, 3.3), "x + y = 3", VERDE, size=15)
    v = prog(t, D, 0.65, 0.85)
    for k, c in ((-1, VIOLA), (1, VIOLA)):
        freccia(ax, (3, 0), (3 + k * 1.2 * v, -k * 1.2 * v), c, alpha=v, lw=2.5)


@V.scena("piano3punti", "Piano per tre punti", d3=True, rot=40, azim=38, elev=24,
         voce="Per due punti passa una sola retta: P più t per Q meno P. Per tre punti non allineati passa un solo piano: P più s per Q meno P, più t per R meno P. Qui P, Q, R sono uno, zero, due; due, zero, due; uno, uno, uno. Le direzioni sono uno, zero, zero e zero, uno, meno uno. Eliminando i parametri si trova y più z uguale a due.",
         righe=[("Retta per P, Q:  P + t(Q − P)", {"colore": VERDE}), ("Piano per P, Q, R:\nP + s(Q − P) + t(R − P)", {"colore": VERDE, "passo": 0.16}),
                ("Q − P = (1,0,0),  R − P = (0,1,−1)", {"colore": OCRA, "a": 0.45}), ("(1+s, t, 2−t)  →  y + z = 2", {"colore": ROSSO, "peso": "bold", "a": 0.65}),
                ("Controllo: P, Q, R soddisfano y + z = 2 ✓", {"colore": MUTED, "a": 0.82})])
def piano3punti(ax, t, D):
    a = prog(t, D, 0.3, 0.6)
    piano3(ax, NPL, VERDE, 2.0, alpha=0.2 * a, s=2.4)
    for p, n in ((PA, "P"), (QA, "Q"), (RA, "R")):
        punto3(ax, p, E1, ms=11); etichetta3(ax, p, n, E1)
    freccia3(ax, PA, QA, E2, lw=3.5, alpha=prog(t, D, 0.15, 0.3)); freccia3(ax, PA, RA, E3, lw=3.5, alpha=prog(t, D, 0.2, 0.35))


@V.scena("posizioni", "Rette: quattro posizioni", d3=True, rot=30, azim=40, elev=30,
         voce="Due rette nello spazio possono essere coincidenti, parallele, incidenti o sghembe. Si guarda prima il rango delle direzioni, poi quello con la differenza dei punti. Rango uno e uno: coincidenti. Uno e due: parallele. Due e due: incidenti. Due e tre: sghembe, non si incontrano e non sono parallele. Qui prima due rette incidenti in uno, zero, zero, poi due sghembe.",
         righe=[("rg M, rg M̃   M = (v|w), M̃ = (v|w|Q−P)", {"colore": BLU, "size": 14.5}), ("1, 1 → coincidenti", {}), ("1, 2 → parallele distinte", {}), ("2, 2 → incidenti in un punto", {"colore": VERDE, "peso": "bold"}),
                ("2, 3 → sghembe", {"colore": ROSSO, "peso": "bold"}), ("Attenzione: in ℝ⁴ non basta questo vocabolario", {"colore": MUTED, "size": 13.5, "a": 0.82})])
def posizioni(ax, t, D):
    if t < 0.5 * D:
        a = prog(t, D, 0.05, 0.25)
        retta3(ax, (1, 0, 0), (1, 1, 0), E1, lw=4, alpha=a, L=2.6); retta3(ax, (0, 1, 0), (1, -1, 0), E2, lw=4, alpha=a, L=2.6)
        b = prog(t, D, 0.25, 0.4)
        punto3(ax, (1, 0, 0), ROSSO, alpha=b, ms=13); etichetta3(ax, (1, 0, 0), "(1,0,0)", ROSSO, alpha=b)
    else:
        a = prog(t, D, 0.55, 0.7)
        retta3(ax, (0, 0, 0), (1, 0, 0), E1, lw=4, alpha=a, L=3); retta3(ax, (0, 0, 1), (0, 1, 0), E2, lw=4, alpha=a, L=3)
        etichetta3(ax, (0, 2.4, 1), "sghembe: z = 0 contro z = 1", ROSSO, alpha=prog(t, D, 0.7, 0.85), size=13)


@V.scena("rettapiano", "Retta e piano", d3=True, rot=30, azim=50, elev=24,
         voce="Per una retta e un piano si sostituisce il punto parametrico nell'equazione. Il piano è x più due y meno z uguale a tre. La prima retta lo soddisfa per ogni t: è contenuta. La seconda ha la stessa direzione ma passa dall'origine: dà zero uguale tre, è parallela e non lo incontra. La terza lo incontra nel punto tre, zero, zero.",
         righe=[("π: x + 2y − z = 3", {"colore": BLU, "peso": "bold"}), ("r₁ = (1,1,0) + t(1,0,1): 3 = 3 → contenuta", {"colore": VERDE, "size": 14.5}),
                ("r₂ = t(1,0,1): 0 = 3 → parallela, esterna", {"colore": ROSSO, "size": 14.5, "a": 0.45}), ("r₃ = t(1,0,0): t = 3 → (3, 0, 0)", {"colore": OCRA, "size": 14.5, "a": 0.65}),
                ("n·(P + tv) = d  ⇒  t(n·v) = d − n·P", {"colore": MUTED, "a": 0.85, "size": 14})])
def rettapiano(ax, t, D):
    piano3(ax, NRP, GRIGIO, 3.0, alpha=0.2, s=2.6)
    retta3(ax, (1, 1, 0), (1, 0, 1), VERDE, lw=4, alpha=prog(t, D, 0.2, 0.35), L=2.4)
    retta3(ax, (0, 0, 0), (1, 0, 1), ROSSO, lw=4, alpha=prog(t, D, 0.45, 0.6), L=2.4)
    a = prog(t, D, 0.65, 0.8)
    retta3(ax, (0, 0, 0), (1, 0, 0), OCRA, lw=4, alpha=a, L=3.3)
    punto3(ax, (3, 0, 0), ROSSO, alpha=a, ms=12); etichetta3(ax, (3, 0, 0), "(3,0,0)", ROSSO, alpha=a)


@V.scena("errore", "Attenzione all'esame",
         voce="Due affini hanno un punto in comune quando la differenza dei punti sta nella somma delle giaciture: il rango di M deve essere uguale a quello di M con la colonna P due meno P uno. E fuori da R tre non basta dire parallele, incidenti, sghembe: ragiona sempre con giaciture, rango e intersezione, non con un disegno.",
         righe=[("S₁ ∩ S₂ ≠ ∅ ⇔ P₂ − P₁ ∈ U + W", {"colore": BLU, "peso": "bold"}), ("rg(M) = rg(M | P₂ − P₁)", {"colore": VERDE, "peso": "bold"}),
                ("Fuori da ℝ³: giaciture, rango,\nintersezione. Non il disegno.", {"colore": ROSSO, "peso": "bold", "passo": 0.16}), ("P − Q ∈ W: differenza di punti = direzione", {"colore": MUTED})])
def errore(ax, t, D):
    lavagna(ax)
    scritta(ax, 5, 8.2, "P₁ + u = P₂ + w", 26, BLU, fade(t, 0.15 * D), peso="bold")
    scritta(ax, 5, 6.4, "⇕", 24, MUTED, fade(t, 0.3 * D))
    scritta(ax, 5, 4.8, "P₂ − P₁ = u − w ∈ U + W", 22, VERDE, fade(t, 0.4 * D), peso="bold")
    scritta(ax, 5, 2.6, "matrice M = (u₁…uₚ | w₁…w_q)", 17, OCRA, fade(t, 0.6 * D))
    scritta(ax, 5, 1.4, "compatibile ⇒ si incontrano", 17, OCRA, fade(t, 0.75 * D))


@V.scena("riepilogo", "Da ricordare",
         voce="Da ricordare. Un affine è un punto più una giacitura, e la sua dimensione è quella della giacitura. Le soluzioni di A x uguale b sono una soluzione particolare più il nucleo. La retta per due punti e il piano per tre punti si costruiscono con le differenze. Per le posizioni, controlla prima le direzioni e poi il punto comune.",
         righe=[("• S = P + W,  dim S = dim W.", {}), ("• Sol(A|b) = x_P + ker A.", {}), ("• Retta: P + t(Q − P).\n  Piano: P + s(Q − P) + t(R − P).", {"passo": 0.16}),
                ("• Posizioni: prima direzioni,\n  poi punto comune.", {"passo": 0.16}), ("• Retta-piano: sostituisci nel piano.", {})])
def riepilogo(ax, t, D):
    piano(ax, (-4, 4, -3, 4)); retta(ax, (0, 0), (2, 1), GRIGIO, alpha=0.6, ls="--"); retta(ax, (-1, 2), (2, 1), VERDE, lw=4)


V.main()
