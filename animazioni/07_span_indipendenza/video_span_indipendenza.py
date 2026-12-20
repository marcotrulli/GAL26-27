"""Video «Combinazioni lineari, span e indipendenza» con voce per GAL. Copre il §07 della guida (cap. 2.3 delle note).
Uso (da questa cartella):  ../.venv-voce/bin/python video_span_indipendenza.py  ->  span_indipendenza.mp4
Anteprime: ../.venv-voce/bin/python video_span_indipendenza.py anteprima combinazione:0.5"""
import os
import sys

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), ".."))
from libreria import *  # noqa: E402,F403

V = Video("span_indipendenza", "GAL • Combinazioni, span e indipendenza (§07 della guida, cap. 2.3 delle note)")
V1, V2 = np.array([2.0, 1.0]), np.array([-1.0, 2.0])
B = 1.5 * V1 + 1.0 * V2                                   # (2, 3.5)
G1, G2, GB, GC = np.array([1.0, 1, 0]), np.array([1.0, 0, 1]), np.array([2.0, 1, 1]), np.array([0.0, 1, 1])
assert np.allclose(G1 + G2, GB)
NG = np.cross(G1, G2)                                      # normale del piano Span(v1, v2): (1, -1, -1)
assert abs(NG @ GB) < 1e-9 and abs(NG @ GC) > 0
W1, W2, W3 = np.array([1.0, 0, 1]), np.array([0.0, 1, 1]), np.array([1.0, 1, 2])
assert np.allclose(W1 + W2, W3)


@V.scena("titolo", "", voce="Combinazioni lineari, span e indipendenza. L'idea più importante del corso.",
         speciale=speciale_titolo("GAL • §07 della guida", "Combinazioni,\nspan e indipendenza", "Ingredienti, ricette\ne ingredienti inutili."))
def titolo(ax, t, D):
    piano(ax, (-4, 4, -3, 5))
    freccia(ax, (0, 0), V1, E1, alpha=fade(t, 0.4)); freccia(ax, (0, 0), V2, E2, alpha=fade(t, 0.9))
    poligono(ax, [[0, 0], V1, V1 + V2, V2], VERDE, 0.2 * fade(t, 1.5))


@V.scena("combinazione", "Combinazione lineare",
         voce="Una combinazione lineare è un vettore costruito con dei coefficienti: lambda uno per v uno, più lambda due per v due. I coefficienti sono le manopole. Qui prendo uno virgola cinque volte v uno, poi una volta v due, e arrivo nel punto due, tre virgola cinque. Lo span è l'insieme di tutte le ricette possibili.",
         righe=[("λ₁v₁ + … + λₖvₖ", {"colore": VERDE, "peso": "bold", "size": 20}), ("v₁, v₂: gli ingredienti", {"colore": E1}),
                ("λ₁, λ₂: quanto ne prendo", {"colore": OCRA}), ("1,5·v₁ + 1·v₂ = (2; 3,5)", {"colore": VIOLA, "peso": "bold", "a": 0.55}),
                ("Span(v₁, …, vₖ) = tutte le combinazioni", {"colore": BLU, "a": 0.78})])
def combinazione(ax, t, D):
    piano(ax, (-4, 5, -2, 6))
    freccia(ax, (0, 0), V1, E1); freccia(ax, (0, 0), V2, E2)
    etichetta(ax, V1, "v₁", E1, size=17, dy=-0.5); etichetta(ax, V2, "v₂", E2, size=17)
    a = prog(t, D, 0.25, 0.45)
    p = 1.5 * a * V1
    freccia(ax, (0, 0), p, E1, lw=4, alpha=a)
    b = prog(t, D, 0.5, 0.7)
    freccia(ax, p, p + b * V2, E2, lw=4, alpha=b, ls="--")
    if b > 0.99:
        freccia(ax, (0, 0), B, VIOLA, lw=4); punto(ax, B, VIOLA)
        etichetta(ax, B, "b", VIOLA, size=18)


def nuvola(ax, w1, w2, colore, alpha):
    for i in np.arange(-3, 3.01, 0.5):
        for j in np.arange(-3, 3.01, 0.5):
            p = i * w1 + j * w2
            ax.plot(*p, "o", color=colore, ms=5, alpha=alpha, zorder=4)


@V.scena("span2d", "Cosa genera lo span",
         voce="Con due vettori indipendenti si raggiunge ogni punto del piano: lo span è tutto R due. Se invece il secondo è un multiplo del primo, le combinazioni cadono tutte sulla stessa retta, e una direzione è andata persa.",
         righe=[("v₁, v₂ indipendenti:\nSpan = ℝ² (tutto il piano)", {"colore": VERDE, "passo": 0.16}),
                ("v₂ = 2v₁: solo una retta", {"colore": ROSSO, "a": 0.55}), ("Generare = poter costruire\nogni vettore dello spazio", {"colore": MUTED, "a": 0.78, "passo": 0.16})])
def span2d(ax, t, D):
    piano(ax, (-5, 5, -4.5, 4.5))
    a = prog(t, D, 0.1, 0.45)
    if t < 0.5 * D:
        nuvola(ax, V1 * 0.8, V2 * 0.8, VERDE, 0.7 * a)
        freccia(ax, (0, 0), V1, E1); freccia(ax, (0, 0), V2, E2)
    else:
        b = prog(t, D, 0.5, 0.62)
        for i in np.arange(-4, 4.01, 0.25):
            ax.plot(*(i * V1 * 0.8), "o", color=ROSSO, ms=5, alpha=0.8 * b, zorder=4)
        freccia(ax, (0, 0), V1, E1); freccia(ax, (0, 0), 2 * V1, ROSSO, alpha=b, ls="--")
        etichetta(ax, 2 * V1, "v₂ = 2v₁", ROSSO, alpha=b, size=14, dx=0.2)


@V.scena("span3d", "Span in ℝ³", d3=True, rot=40, azim=-50, elev=22,
         voce="In R tre, v uguale uno, zero, zero e w uguale zero, uno, zero generano il piano z uguale a zero. Si raggiunge ogni punto di quel piano, ma nessun vettore con la terza coordinata diversa da zero. Lo span è sempre un sottospazio.",
         righe=[("v = (1, 0, 0),  w = (0, 1, 0)", {}), ("Span(v, w) = {(s, t, 0)} = piano z = 0", {"colore": VERDE, "peso": "bold"}),
                ("(0, 0, 1) non si raggiunge", {"colore": ROSSO, "a": 0.6}), ("Uno span è sempre un sottospazio:\n0 = 0v₁ + … + 0vₖ", {"colore": MUTED, "a": 0.78, "passo": 0.16})])
def span3d(ax, t, D):
    piano3(ax, (0, 0, 1), VERDE, 0, alpha=0.22 * prog(t, D, 0.25, 0.5), s=2.4)
    freccia3(ax, (0, 0, 0), (2, 0, 0), E1); freccia3(ax, (0, 0, 0), (0, 2, 0), E2)
    etichetta3(ax, (2, 0, 0), "v", E1); etichetta3(ax, (0, 2, 0), "w", E2)
    a = prog(t, D, 0.55, 0.7)
    freccia3(ax, (0, 0, 0), (0, 0, 2), ROSSO, alpha=a); etichetta3(ax, (0, 0, 2), "(0,0,1)", ROSSO, alpha=a)


@V.scena("appartenenza", "b sta nello span?", d3=True, rot=30, azim=40, elev=24,
         voce="Per sapere se b appartiene allo span di v uno e v due, si risolve a v uno più c v due uguale a b. Con v uno uguale uno, uno, zero, v due uguale uno, zero, uno e b uguale due, uno, uno, si trova a uguale uno e c uguale uno: b è nello span. Il vettore zero, uno, uno invece no, perché servirebbe a più c uguale zero.",
         righe=[("v₁ = (1,1,0), v₂ = (1,0,1)", {}), ("b = (2,1,1):  a = c = 1 ✓", {"colore": VERDE, "peso": "bold"}),
                ("(0,1,1):  a = c = 1 ma a + c ≠ 0 ✗", {"colore": ROSSO, "peso": "bold", "a": 0.55}), ("Ax = b compatibile ⇔\nb ∈ Span delle colonne di A", {"colore": OCRA, "a": 0.78, "passo": 0.16})])
def appartenenza(ax, t, D):
    piano3(ax, NG, VERDE, 0, alpha=0.2, s=2.8)
    freccia3(ax, (0, 0, 0), G1, E1); freccia3(ax, (0, 0, 0), G2, E2)
    etichetta3(ax, G1, "v₁", E1); etichetta3(ax, G2, "v₂", E2)
    a = prog(t, D, 0.25, 0.45)
    punto3(ax, GB, VERDE, alpha=a, ms=12); etichetta3(ax, GB, "b ✓", VERDE, alpha=a)
    b = prog(t, D, 0.5, 0.7)
    punto3(ax, GC, ROSSO, alpha=b, ms=12); etichetta3(ax, GC, "(0,1,1) ✗", ROSSO, alpha=b)
    segmento3(ax, GC, GC - (NG @ GC) / (NG @ NG) * NG, ROSSO, alpha=b)


@V.scena("dipendenza", "Indipendenti o dipendenti?", d3=True, rot=30, azim=30, elev=22,
         voce="I vettori sono indipendenti se l'unico modo di ottenere zero è con tutti i coefficienti nulli. Qui v tre è la somma di v uno e v due: giace sul loro piano, e uno più uno meno uno fa zero con coefficienti non nulli. Sono dipendenti, e togliendo v tre lo span non cambia.",
         righe=[("LI: λ₁v₁ + … + λₖvₖ = 0 ⇒ tutti λᵢ = 0", {"colore": VERDE, "passo": 0.16}), ("Test: colonne in A, risolvi Aλ = 0", {"colore": OCRA}),
                ("v₃ = v₁ + v₂  →  1v₁ + 1v₂ − 1v₃ = 0", {"colore": ROSSO, "peso": "bold"}), ("LD, e Span(v₁,v₂,v₃) = Span(v₁,v₂)", {"colore": ROSSO}),
                ("LI ⇔ rg(A) = k", {"colore": BLU, "peso": "bold"})])
def dipendenza(ax, t, D):
    piano3(ax, np.cross(W1, W2), VERDE, 0, alpha=0.18, s=2.6)
    freccia3(ax, (0, 0, 0), W1, E1); freccia3(ax, (0, 0, 0), W2, E2)
    etichetta3(ax, W1, "v₁", E1); etichetta3(ax, W2, "v₂", E2)
    a = prog(t, D, 0.3, 0.5)
    segmento3(ax, W1, W1 + W2, E2, alpha=a); segmento3(ax, W2, W1 + W2, E1, alpha=a)
    freccia3(ax, (0, 0, 0), W3, ROSSO, lw=4, alpha=a); etichetta3(ax, W3, "v₃", ROSSO, alpha=a)


@V.scena("contare", "Contare prima di calcolare",
         voce="Il lemma di Steinitz: se uno spazio è generato da m vettori, ogni famiglia indipendente ne ha al più m. In R tre servono almeno tre vettori per generare, e al massimo tre possono essere indipendenti. Quattro vettori sono sempre dipendenti. Due non generano mai tutto lo spazio. Ma tre vettori non bastano a garantire nulla: se uno è combinazione degli altri, mancano direzioni.",
         righe=[("Steinitz: k indipendenti ≤ m generatori", {"colore": VERDE, "peso": "bold"}), ("In ℝ³: 4 vettori → sempre LD", {"colore": ROSSO}),
                ("In ℝ³: 2 vettori → non generano", {"colore": ROSSO}), ("3 vettori: dipende dal rango", {"colore": OCRA, "peso": "bold"})])
def contare(ax, t, D):
    lavagna(ax)
    scritta(ax, 5, 9.2, "Vettori in ℝ³", 20, BLU, 1, peso="bold")
    for n in range(1, 6):
        x = 0.9 + (n - 1) * 1.9
        a = fade(t, (0.1 + 0.1 * n) * D)
        rettangolo(ax, x, 3.2, 1.6, 4.4, GRIGIO, 0.12 * a)
        scritta(ax, x + 0.8, 7.0, str(n), 22, INK, a, peso="bold")
        gen = n >= 3
        li = n <= 3
        scritta(ax, x + 0.8, 5.6, "genera" if gen else "non\ngenera", 12, VERDE if gen else ROSSO, a)
        scritta(ax, x + 0.8, 4.2, "LI possibile" if li else "sempre\nLD", 12, VERDE if li else ROSSO, a)
    scritta(ax, 5, 1.8, "solo n = 3 può essere una base", 19, OCRA, fade(t, 0.8 * D), peso="bold")


@V.scena("riepilogo", "Da ricordare",
         voce="Da ricordare. Lo span è l'insieme di tutte le combinazioni lineari, ed è un sottospazio. Per generare R n servono rango n. Indipendenza vuol dire che zero si ottiene solo con coefficienti nulli: si controlla con il rango. Un vettore che è combinazione degli altri si può scartare.",
         righe=[("• Span = tutte le combinazioni.", {}), ("• Span è sempre un sottospazio.", {}), ("• Generano ℝᵐ ⇔ rg(A) = m.", {}),
                ("• LI ⇔ rg(A) = k.", {}), ("• Lemma di scarto: il ridondante si toglie.", {}), ("• Steinitz: LI ≤ generatori.", {})])
def riepilogo(ax, t, D):
    piano(ax, (-4, 5, -2, 6)); nuvola(ax, V1 * 0.8, V2 * 0.8, VERDE, 0.6)


V.main()
