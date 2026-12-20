"""Video «La mappa del corso e la strategia di studio» con voce per GAL. Copre §01 e §18 della guida.
Uso (da questa cartella):  ../.venv-voce/bin/python video_mappa_corso.py  ->  mappa_corso.mp4
Anteprime: ../.venv-voce/bin/python video_mappa_corso.py anteprima mappa:0.5"""
import os
import sys

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), ".."))
from libreria import *  # noqa: E402,F403

V = Video("mappa_corso", "GAL • La mappa del corso e la strategia (§01 e §18 della guida)")


def nodo(ax, x, y, titolo, sotto, colore, a, w=3.5, h=1.7):
    rettangolo(ax, x - w / 2, y - h / 2, w, h, colore, 0.14 * a)
    scritta(ax, x, y + 0.3, titolo, 15, colore, a, peso="bold"); scritta(ax, x, y - 0.4, sotto, 12.5, INK, a)


def freccia_l(ax, a, b, a_):
    if a_ > 0:
        ax.annotate("", xy=b, xytext=a, arrowprops=dict(arrowstyle="-|>", color=GRIGIO, lw=2.5, alpha=a_, mutation_scale=22))


@V.scena("titolo", "", voce="La mappa del corso e la strategia di studio. Come collegare tutta GAL in un'unica lingua.",
         speciale=speciale_titolo("GAL • §01 e §18 della guida", "La mappa\ndel corso", "Un'unica domanda,\nvista da tanti punti di vista."))
def titolo(ax, t, D):
    lavagna(ax)
    for i, (n, c) in enumerate([("A", E1), ("Gauss", VERDE), ("Span", OCRA), ("dim", VIOLA)]):
        x, y = 2.5 + (i % 2) * 5, 6.5 - (i // 2) * 3.2
        nodo(ax, x, y, n, "", c, fade(t, 0.3 + 0.3 * i), w=2.8, h=1.4)


@V.scena("domanda", "Una sola domanda",
         voce="GAL non è una raccolta di formule separate. Studia una sola domanda da tanti punti di vista: quali vettori posso ottenere combinandone altri, e quanti gradi di libertà rimangono? Se hai tre frecce nel piano, una è di troppo: il piano ha solo due direzioni indipendenti.",
         righe=[("Quali vettori posso ottenere\ncombinandone altri?", {"colore": BLU, "peso": "bold", "passo": 0.16, "size": 19}), ("Quanti gradi di libertà rimangono?", {"colore": VERDE, "peso": "bold", "size": 19}),
                ("3 frecce nel piano: una è di troppo", {"colore": OCRA, "a": 0.6}), ("GAL insegna a riconoscere\nquelle inutili", {"colore": MUTED, "passo": 0.16, "a": 0.78})])
def domanda(ax, t, D):
    piano(ax, (-3, 4, -2.5, 4))
    freccia(ax, (0, 0), (2, 1), E1, alpha=fade(t, 0.2 * D)); freccia(ax, (0, 0), (-1, 2), E2, alpha=fade(t, 0.3 * D))
    a = prog(t, D, 0.55, 0.7)
    freccia(ax, (0, 0), (1, 3), ROSSO, alpha=a, ls="--"); etichetta(ax, (1, 3), "di troppo", ROSSO, alpha=a, size=14)


@V.scena("mappa", "Gli strumenti",
         voce="Ecco la mappa. Una matrice A ha per colonne dei vettori. Gauss, con pivot, rango e sistemi, dice cosa succede alle colonne. Lo span e la base dicono cosa generano. La dimensione dice quante direzioni servono davvero. Tutto il corso gira intorno a queste quattro idee.",
         righe=[("Matrice A: colonne = vettori", {"colore": E1}), ("Gauss: pivot, rango, sistemi", {"colore": VERDE}), ("Span / base: cosa generano?", {"colore": OCRA}),
                ("Dimensione: quante direzioni?", {"colore": VIOLA})])
def mappa(ax, t, D):
    lavagna(ax)
    nodo(ax, 2.3, 7.5, "MATRICE A", "colonne = vettori", E1, fade(t, 0.1 * D))
    nodo(ax, 7.7, 7.5, "GAUSS", "pivot, rango, sistemi", VERDE, fade(t, 0.3 * D))
    nodo(ax, 2.3, 3.0, "SPAN / BASE", "cosa generano?", OCRA, fade(t, 0.5 * D))
    nodo(ax, 7.7, 3.0, "DIMENSIONE", "quante direzioni?", VIOLA, fade(t, 0.7 * D))
    freccia_l(ax, (4.2, 7.5), (5.8, 7.5), fade(t, 0.3 * D)); freccia_l(ax, (2.3, 6.5), (2.3, 4.0), fade(t, 0.5 * D)); freccia_l(ax, (7.7, 6.5), (7.7, 4.0), fade(t, 0.6 * D))
    freccia_l(ax, (4.2, 3.0), (5.8, 3.0), fade(t, 0.7 * D))


@V.scena("sei", "Le sei domande",
         voce="Sei domande da saper risolvere. Un sistema ha zero, una o infinite soluzioni? Gauss e Rouché-Capelli. Una matrice è invertibile? Rango massimo o determinante diverso da zero. Dei vettori sono indipendenti? Si risolve la combinazione uguale a zero. Base e dimensione? Colonne pivot della matrice iniziale. Da equazioni a span e viceversa? Gauss. Intersezione e somma? Grassmann.",
         righe=[("1. Soluzioni del sistema → Gauss, Rouché", {"size": 15}), ("2. Invertibile? → rango pieno, det ≠ 0", {"size": 15}), ("3. Indipendenti? → Aλ = 0", {"size": 15}),
                ("4. Base, dimensione → pivot ORIGINALI", {"size": 15}), ("5. Equazioni ⇄ span → Gauss", {"size": 15}), ("6. ∩ e + → Grassmann", {"size": 15})])
def sei(ax, t, D):
    lavagna(ax)
    cols = [VERDE, OCRA, E1, VIOLA, E2, ROSSO]
    nomi = ["Gauss", "det", "rango", "pivot", "equazioni", "Grassmann"]
    for i in range(6):
        a = fade(t, (0.1 + 0.12 * i) * D)
        x, y = 2.6 + (i % 2) * 4.8, 8.0 - (i // 2) * 2.8
        rettangolo(ax, x - 2.1, y - 0.9, 4.2, 1.8, cols[i], 0.14 * a)
        scritta(ax, x - 1.5, y, str(i + 1), 24, cols[i], a, peso="bold"); scritta(ax, x + 0.4, y, nomi[i], 17, INK, a, peso="bold")


@V.scena("tabella1", "Prima parte del corso",
         voce="Dopo la prima parte, la lingua è comune. Affini: punti in comune si trovano con le equazioni parametriche o con Gauss, il parallelismo si legge dalle giaciture. Una funzione è lineare se rispetta le combinazioni. Il nucleo si trova risolvendo f di v uguale zero. L'immagine applicando f a una base. Iniettiva: nucleo zero. Suriettiva: rango uguale alla dimensione di arrivo.",
         righe=[("Una f è lineare? f(λu+μv) = λf(u)+μf(v)", {"size": 14.5}), ("Nucleo: risolvi Ax = 0", {"size": 14.5}), ("Immagine: f su una base → span", {"size": 14.5}),
                ("Iniettiva ⇔ ker f = {0}", {"size": 14.5}), ("Suriettiva ⇔ rg f = dim W", {"size": 14.5}), ("Affini: confronta giaciture e ranghi", {"size": 14.5})])
def tabella1(ax, t, D):
    lavagna(ax)
    righe = [("lineare?", "f(λu+μv)"), ("nucleo", "Ax = 0"), ("immagine", "base → span"), ("iniettiva", "ker = {0}"), ("suriettiva", "rg = dim W")]
    for i, (a_, b_) in enumerate(righe):
        a = fade(t, (0.1 + 0.14 * i) * D)
        y = 8.6 - 1.7 * i
        rettangolo(ax, 0.6, y - 0.65, 8.8, 1.3, VERDE if i % 2 == 0 else OCRA, 0.10 * a)
        scritta(ax, 1.0, y, a_, 17, BLU, a, peso="bold", ha="left"); scritta(ax, 9.0, y, b_, 16, INK, a, ha="right")


@V.scena("tabella2", "Seconda parte del corso",
         voce="Nella seconda parte: gli autovalori sono le radici del polinomio caratteristico, determinante di t I meno A. Gli autovettori sono il nucleo di lambda I meno A per ogni autovalore. Diagonalizzare richiede m g uguale m a. Con un prodotto scalare non standard si usa x trasposto G y. Una base ortonormale si ottiene con Gram-Schmidt. Una matrice simmetrica si diagonalizza con il teorema spettrale.",
         righe=[("Autovalori: det(tI − A) = 0", {"size": 14.5}), ("Autovettori: ker(λI − A)", {"size": 14.5}), ("Diagonalizzabile: m_g = m_a", {"size": 14.5}),
                ("Prodotto scalare: ⟨v,w⟩ = xᵀG y", {"size": 14.5}), ("Base ortonormale: Gram-Schmidt", {"size": 14.5}), ("Simmetrica: teorema spettrale", {"size": 14.5})])
def tabella2(ax, t, D):
    lavagna(ax)
    righe = [("autovalori", "det(tI − A) = 0"), ("autovettori", "ker(λI − A)"), ("diagonalizzare", "m_g = m_a"), ("ortonormale", "Gram-Schmidt"), ("simmetrica", "A = PDPᵀ")]
    for i, (a_, b_) in enumerate(righe):
        a = fade(t, (0.1 + 0.14 * i) * D)
        y = 8.6 - 1.7 * i
        rettangolo(ax, 0.6, y - 0.65, 8.8, 1.3, VIOLA if i % 2 == 0 else E2, 0.10 * a)
        scritta(ax, 1.0, y, a_, 17, BLU, a, peso="bold", ha="left"); scritta(ax, 9.0, y, b_, 16, INK, a, ha="right")


@V.scena("quattro", "Quattro matrici da non confondere",
         voce="Quattro matrici che si confondono facilmente. La matrice di una mappa lineare manda coordinate in coordinate. La matrice di cambio base converte le coordinate. Un endomorfismo in una nuova base diventa P inversa A P: è una similitudine. Una matrice di Gram diventa P trasposta G P: è una congruenza. Le due formule non sono scambiabili: chiediti se rappresenti una funzione o un prodotto tra vettori.",
         righe=[("[f(v)]_𝒞 = A [v]_ℬ", {"size": 15}), ("[v]_𝒞 = T [v]_ℬ", {"size": 15}), ("A′ = P⁻¹ A P  (similitudine)", {"colore": VERDE, "peso": "bold", "size": 15}),
                ("G′ = Pᵀ G P  (congruenza)", {"colore": OCRA, "peso": "bold", "size": 15}), ("Non scambiabili: funzione\no prodotto tra vettori?", {"colore": ROSSO, "peso": "bold", "passo": 0.16, "a": 0.8})])
def quattro(ax, t, D):
    lavagna(ax)
    scritta(ax, 5, 8.5, "A′ = P⁻¹ A P", 30, VERDE, fade(t, 0.35 * D), peso="bold")
    scritta(ax, 5, 7.3, "funzione lineare → similitudine", 15, VERDE, fade(t, 0.4 * D))
    scritta(ax, 5, 5.0, "G′ = Pᵀ G P", 30, OCRA, fade(t, 0.55 * D), peso="bold")
    scritta(ax, 5, 3.8, "prodotto scalare → congruenza", 15, OCRA, fade(t, 0.6 * D))
    scritta(ax, 5, 1.6, "≠  non si scambiano ✗", 20, ROSSO, fade(t, 0.82 * D), peso="bold")


@V.scena("riepilogo", "Da ricordare",
         voce="Da ricordare. Un'unica domanda: quali vettori ottengo e quanti gradi di libertà restano. Sei domande base risolte con Gauss, rango, span, dimensione e Grassmann. Poi la seconda parte: nucleo, autovalori, prodotto scalare e forme. Prima di ogni esercizio, riconosci quale tecnica serve, e poi calcola.",
         righe=[("• Una domanda: cosa ottengo, quanti gradi?", {}), ("• Gauss, rango, span, dimensione, Grassmann.", {}), ("• Poi: nucleo, autovalori, prodotto scalare.", {}),
                ("• Prima riconosci la tecnica,\n  poi calcola.", {"passo": 0.16}), ("• P⁻¹AP ≠ PᵀGP.", {})])
def riepilogo(ax, t, D):
    lavagna(ax)
    nodo(ax, 2.3, 7.5, "MATRICE A", "colonne = vettori", E1, 1); nodo(ax, 7.7, 7.5, "GAUSS", "pivot, rango", VERDE, 1)
    nodo(ax, 2.3, 3.0, "SPAN / BASE", "cosa generano?", OCRA, 1); nodo(ax, 7.7, 3.0, "DIMENSIONE", "quante direzioni?", VIOLA, 1)


V.main()
