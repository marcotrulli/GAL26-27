"""Video «Spazi vettoriali e sottospazi» con voce per GAL. Copre il §06 della guida (cap. 2.1–2.2 delle note).
Uso (da questa cartella):  ../.venv-voce/bin/python video_sottospazi.py  ->  sottospazi.mp4
Anteprime: ../.venv-voce/bin/python video_sottospazi.py anteprima definizione:0.5"""
import os
import sys

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), ".."))
from libreria import *  # noqa: E402,F403

V = Video("sottospazi", "GAL • Spazi vettoriali e sottospazi (§06 della guida, cap. 2.1–2.2 delle note)")
NA = np.array([1.0, 2, -1])           # piano x + 2y − z = 0 (esempio A)
assert NA @ np.array([-2, 1, 0]) == 0 and NA @ np.array([1, 0, 1]) == 0


@V.scena("titolo", "", voce="Spazi vettoriali e sottospazi. Quando un insieme di vettori è davvero uno spazio?",
         speciale=speciale_titolo("GAL • §06 della guida", "Spazi vettoriali\ne sottospazi", "Un sottospazio contiene lo zero\ned è chiuso per somma e scalari."))
def titolo(ax, t, D):
    piano(ax, (-4, 4, -3, 3.5))
    retta(ax, (0, 0), (2, 1), VERDE, alpha=fade(t, 0.5))
    freccia(ax, (0, 0), (2, 1), E1, alpha=fade(t, 1.0)); punto(ax, (0, 0), ROSSO, alpha=fade(t, 0.6))


@V.scena("vettori", "Vettore non vuol dire freccia",
         voce="Un vettore non è sempre una freccia. È un oggetto su cui hanno senso la somma e il prodotto per un numero, nel rispetto di otto regole. Quindi sono spazi vettoriali anche le matrici, i polinomi, come uno più due t più tre t quadro, che corrisponde a uno, due, tre, e le soluzioni di un sistema omogeneo.",
         righe=[("Spazio vettoriale V su 𝕂: somma e prodotto\nper scalari, con 8 proprietà", {"passo": 0.16}), ("ℝ², ℝ³, 𝕂ⁿ", {"colore": E1}),
                ("Matrici Mₘₓₙ(𝕂)", {"colore": E2}), ("Polinomi 𝕂[t]≤d:  1 + 2t + 3t² ↔ (1, 2, 3)", {"colore": VERDE}),
                ("Soluzioni di Ax = 0", {"colore": VIOLA})])
def vettori(ax, t, D):
    lavagna(ax)
    carte = [("ℝ³", "(1, 2, 3)", E1), ("M₂ₓ₂", None, E2), ("𝕂[t]≤₂", "1 + 2t + 3t²", VERDE), ("Ax = 0", "x ∈ ker A", VIOLA)]
    for i, (nome, es, c) in enumerate(carte):
        x, y = 0.8 + (i % 2) * 4.6, 5.4 - (i // 2) * 4.4
        a = fade(t, (0.12 + 0.17 * i) * D)
        rettangolo(ax, x, y, 4.1, 3.6, c, 0.10 * a)
        scritta(ax, x + 2.05, y + 3.0, nome, 20, c, a, peso="bold")
        if es:
            scritta(ax, x + 2.05, y + 1.5, es, 17, INK, a)
        else:
            matrice(ax, x + 2.05, y + 1.5, [[1, 2], [3, 4]], size=19, dx=0.9, dy=0.8, alpha=a)
    scritta(ax, 5, 0.5, "stesse regole per tutti", 17, MUTED, fade(t, 0.78 * D))


@V.scena("definizione", "Che cos'è un sottospazio",
         voce="Un sottoinsieme W è un sottospazio se contiene lo zero ed è chiuso per somma e per prodotto per scalari. Qui W è una retta per l'origine. La somma di due suoi vettori resta sulla retta. Un multiplo, anche negativo, resta sulla retta. Per escludere un insieme basta che una sola condizione fallisca.",
         righe=[("S1:  0 ∈ W", {"colore": ROSSO, "peso": "bold"}), ("S2:  u, v ∈ W  ⇒  u + v ∈ W", {"colore": E1, "peso": "bold"}),
                ("S3:  u ∈ W, λ ∈ 𝕂  ⇒  λu ∈ W", {"colore": E2, "peso": "bold"}),
                ("Per un sì servono tutte e tre.\nPer un no ne basta una che fallisce.", {"colore": MUTED, "passo": 0.16})])
def definizione(ax, t, D):
    piano(ax, (-4, 4, -3.2, 3.2))
    d = np.array([2.0, 1.0]); d1 = d / np.linalg.norm(d)
    retta(ax, (0, 0), d, VERDE, lw=4)
    etichetta(ax, (-3.7, -1.55), "W", VERDE, size=18)
    punto(ax, (0, 0), ROSSO, alpha=prog(t, D, 0.08, 0.16), ms=13)
    u, v = 0.9 * d, 0.6 * d
    a = prog(t, D, 0.30, 0.42)
    freccia(ax, (0, 0), u, E1, alpha=a); etichetta(ax, u, "u", E1, alpha=a, dy=-0.5)
    b = prog(t, D, 0.42, 0.52)
    freccia(ax, (0, 0), v * 0.6, E2, alpha=b); etichetta(ax, v * 0.6, "v", E2, alpha=b, dy=0.25)
    c = prog(t, D, 0.55, 0.66)
    freccia(ax, (0, 0), u + 0.6 * v, VIOLA, alpha=c); etichetta(ax, u + 0.6 * v, "u + v", VIOLA, alpha=c, dy=0.3)
    e = prog(t, D, 0.72, 0.9)
    freccia(ax, (0, 0), -1.4 * e * d, OCRA, alpha=e); etichetta(ax, -1.4 * d, "−1,4·u", OCRA, alpha=e, dy=0.25)


@V.scena("esempiAB", "Sì o no? Piani in R³", d3=True, rot=25, azim=35, elev=28,
         voce="Esempio A: x più due y meno z uguale a zero. Passa per l'origine, ed è chiuso per somma e prodotto: è un sottospazio. Esempio B: x più due y meno z uguale a uno. È lo stesso piano spostato, e non contiene lo zero: non è un sottospazio.",
         righe=[("A: x + 2y − z = 0", {"colore": VERDE, "peso": "bold"}), ("0 ∈ A ✓  chiuso per somma e scalari ✓\n→ sottospazio", {"colore": VERDE, "passo": 0.16}),
                ("B: x + 2y − z = 1", {"colore": ROSSO, "peso": "bold", "a": 0.45}), ("(0, 0, 0) ∉ B ✗\n→ non è un sottospazio", {"colore": ROSSO, "passo": 0.16, "a": 0.55})])
def esempiAB(ax, t, D):
    piano3(ax, NA, VERDE, 0, alpha=0.20 + 0.0, s=2.8)
    punto3(ax, (0, 0, 0), VERDE if t < 0.45 * D else ROSSO, ms=11)
    a = prog(t, D, 0.4, 0.55)
    piano3(ax, NA, ROSSO, 1.0, alpha=0.22 * a, s=2.8)
    if a > 0:
        etichetta3(ax, (0.4, 0.2, 0.5), "B", ROSSO, alpha=a)
    etichetta3(ax, (-1.6, 1.4, -0.2), "A", VERDE, alpha=1)
    for p, c in (((-2, 1, 0), E1), ((1, 0, 1), E2)):
        freccia3(ax, (0, 0, 0), p, c, alpha=1 - a)


@V.scena("esempiCD", "Sì o no? Quadrante e rette",
         voce="Esempio C: il primo quadrante. Contiene lo zero e le somme, ma il vettore uno, zero moltiplicato per meno uno esce dal quadrante: non è chiuso per scalari. Anche una retta che non passa per l'origine non è un sottospazio. Invece i polinomi di grado al più due lo sono.",
         righe=[("C: x ≥ 0, y ≥ 0", {"colore": ROSSO, "peso": "bold"}), ("(−1)·(1, 0) = (−1, 0) ∉ C ✗", {"colore": ROSSO}),
                ("Retta y = x + 1: 0 ∉ retta ✗", {"colore": ROSSO, "a": 0.45}),
                ("D: polinomi di grado ≤ 2:\nsomma e scalari non alzano il grado ✓", {"colore": VERDE, "passo": 0.16, "a": 0.7})])
def esempiCD(ax, t, D):
    piano(ax, (-4, 4, -3.2, 3.2))
    poligono(ax, [[0, 0], [5, 0], [5, 5], [0, 5]], E2, 0.15 * fade(t, 0.1 * D))
    freccia(ax, (0, 0), (2, 0), E1, alpha=fade(t, 0.15 * D)); etichetta(ax, (2, 0), "(1, 0)", E1, alpha=fade(t, 0.15 * D), dy=0.2, dx=-1.0)
    u = prog(t, D, 0.28, 0.42)
    freccia(ax, (0, 0), (-2 * u, 0), ROSSO, alpha=u)
    etichetta(ax, (-2, 0), "(−1)·(1, 0)", ROSSO, alpha=u, dy=0.3, dx=-0.4)
    b = fade(t, 0.45 * D)
    retta(ax, (0, 1), (1, 1), OCRA, alpha=b, lw=3)
    punto(ax, (0, 0), ROSSO, alpha=b, ms=11)
    etichetta(ax, (-3.6, -2.6), "y = x + 1: manca 0", OCRA, alpha=b, size=14)


@V.scena("dimensioni", "Cosa sono i sottospazi", d3=True, rot=50, azim=-55, elev=22,
         voce="In R due i sottospazi sono solo tre tipi: il solo zero, le rette per l'origine, e tutto il piano. In R tre si aggiungono i piani per l'origine. Una retta che non passa per lo zero non è mai un sottospazio.",
         righe=[("ℝ²:  {0},  rette per 0,  ℝ²", {}), ("ℝ³: anche i piani per 0", {"colore": VERDE}),
                ("dim 0 · dim 1 · dim 2 · dim 3", {"colore": OCRA, "a": 0.6}), ("Retta fuori da 0: non è sottospazio", {"colore": ROSSO, "a": 0.75})])
def dimensioni(ax, t, D):
    punto3(ax, (0, 0, 0), ROSSO, ms=13)
    a = prog(t, D, 0.2, 0.35)
    retta3(ax, (0, 0, 0), (1, 1, 0.5), E1, alpha=a, lw=4)
    b = prog(t, D, 0.4, 0.55)
    piano3(ax, (0, 0, 1), VERDE, 0, alpha=0.2 * b)
    c = prog(t, D, 0.75, 0.9)
    retta3(ax, (0.5, 0.5, 1.5), (1, -1, 0), ROSSO, alpha=c, lw=3, ls="--")


@V.scena("omogeneo", "Soluzioni di Ax = 0",
         voce="Le soluzioni di un sistema omogeneo sono sempre un sottospazio. Se A u e A v sono zero, anche A di u più v è zero, e A di lambda u è zero. Lo zero è soluzione. Sono le tre condizioni, verificate in un colpo solo.",
         righe=[("Au = 0, Av = 0", {"colore": E1, "peso": "bold"}), ("A(u + v) = Au + Av = 0", {"colore": VIOLA}),
                ("A(λu) = λAu = 0", {"colore": OCRA}), ("A0 = 0", {"colore": ROSSO}), ("→ le soluzioni sono un sottospazio", {"colore": VERDE, "peso": "bold", "a": 0.8})])
def omogeneo(ax, t, D):
    piano(ax, (-4, 4, -3.2, 3.2))
    d = np.array([-2.0, 1.0])
    retta(ax, (0, 0), d, VERDE, lw=4)
    etichetta(ax, (1.8, -0.9), "ker A", VERDE, size=16, dy=-0.7, dx=-0.3)
    freccia(ax, (0, 0), 0.9 * d, E1, alpha=prog(t, D, 0.15, 0.25)); freccia(ax, (0, 0), -0.4 * d, E2, alpha=prog(t, D, 0.3, 0.4))
    freccia(ax, (0, 0), 0.5 * d, VIOLA, alpha=prog(t, D, 0.42, 0.52), lw=4)
    freccia(ax, (0, 0), 1.4 * d, OCRA, alpha=prog(t, D, 0.6, 0.7), lw=2)
    punto(ax, (0, 0), ROSSO, ms=12)


@V.scena("quiz", "Verifica: sottospazio?",
         voce="Ricapitoliamo i quattro esempi. A: piano per l'origine, sì. B: piano spostato, no, manca lo zero. C: il quadrante, no, non è chiuso per scalari. D: i polinomi di grado al più due, sì. Errore tipico: controllare solo che ci sia lo zero. Non basta.",
         righe=[("A  x + 2y − z = 0   ✓", {"colore": VERDE}), ("B  x + 2y − z = 1   ✗", {"colore": ROSSO}), ("C  x ≥ 0, y ≥ 0   ✗", {"colore": ROSSO}),
                ("D  𝕂[t]≤₂   ✓", {"colore": VERDE}), ("Errore tipico: «contiene 0, quindi sì» ✗", {"colore": ROSSO, "peso": "bold", "a": 0.78})])
def quiz(ax, t, D):
    lavagna(ax)
    dati = [("A", "piano per 0", True), ("B", "piano spostato", False), ("C", "quadrante", False), ("D", "polinomi di grado ≤ 2", True)]
    for i, (n, d, ok) in enumerate(dati):
        a = fade(t, (0.12 + 0.17 * i) * D)
        y = 8 - 2.0 * i
        c = VERDE if ok else ROSSO
        rettangolo(ax, 0.8, y - 0.7, 8.4, 1.4, c, 0.10 * a)
        scritta(ax, 1.6, y, n, 22, c, a, peso="bold"); scritta(ax, 2.5, y, d, 17, INK, a, ha="left")
        scritta(ax, 8.3, y, "✓" if ok else "✗", 28, c, a, peso="bold")


@V.scena("riepilogo", "Da ricordare",
         voce="Da ricordare. Un vettore è qualsiasi oggetto che si può sommare e scalare. Un sottospazio contiene lo zero ed è chiuso per somma e prodotto per scalari. Per dire no basta un controesempio. Le soluzioni di Ax uguale zero sono sempre un sottospazio.",
         righe=[("• Vettore = oggetto con somma e scalari.", {}), ("• Sottospazio: 0 ∈ W, chiuso per + e λ·.", {}),
                ("• Un controesempio basta per dire no.", {}), ("• Rette e piani per 0: sì. Spostati: no.", {}), ("• ker A è sempre un sottospazio.", {})])
def riepilogo(ax, t, D):
    piano(ax, (-4, 4, -3.2, 3.2)); retta(ax, (0, 0), (2, 1), VERDE, lw=4); punto(ax, (0, 0), ROSSO, ms=12)


V.main()
