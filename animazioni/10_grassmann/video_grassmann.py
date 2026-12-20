"""Video «Intersezione, somma e Grassmann» con voce per GAL. Copre il §10 della guida (cap. 2.6 delle note).
Uso (da questa cartella):  ../.venv-voce/bin/python video_grassmann.py  ->  grassmann.mp4
Anteprime: ../.venv-voce/bin/python video_grassmann.py anteprima formula:0.5"""
import os
import sys

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), ".."))
from libreria import *  # noqa: E402,F403

V = Video("grassmann", "GAL • Intersezione, somma e Grassmann (§10 della guida, cap. 2.6 delle note)")
NU, NW = np.array([0.0, -1, 3]), np.array([1.0, 2, -1])        # U: −y + 3z = 0,  W: x + 2y − z = 0
INT = np.array([-5.0, 3, 1])
assert NU @ INT == 0 and NW @ INT == 0
NU2 = np.array([1.0, 2, -1])                                    # esercizio completo: U: x + 2y − z = 0
W1, W2 = np.array([1.0, 0, 1]), np.array([0.0, 1, 1])
NWS = np.cross(W1, W2)                                          # W = Span(W1, W2): x + y − z = 0
assert NU2 @ np.array([1.0, 0, 1]) == 0 and abs(NWS @ W1) + abs(NWS @ W2) == 0
assert 2 + 2 - 1 == 3 and 3 + 2 - 4 == 1


@V.scena("titolo", "", voce="Intersezione, somma e formula di Grassmann. Quanto è grande la parte in comune, e quanto è grande tutto ciò che si ottiene sommando.",
         speciale=speciale_titolo("GAL • §10 della guida", "Intersezione,\nsomma, Grassmann", "dim U + dim W =\ndim(U ∩ W) + dim(U + W)"), d3=True, rot=30)
def titolo(ax, t, D):
    piano3(ax, NU, E1, 0, alpha=0.2 * fade(t, 0.3), s=2.6); piano3(ax, NW, E2, 0, alpha=0.2 * fade(t, 0.9), s=2.6)
    retta3(ax, (0, 0, 0), INT, ROSSO, alpha=fade(t, 1.6), lw=4, L=3.4)


@V.scena("intersezione", "Intersezione", d3=True, rot=45, azim=30, elev=26,
         voce="L'intersezione contiene i vettori che stanno in entrambi gli spazi, ed è sempre un sottospazio. Con due equazioni cartesiane basta metterle insieme. Qui meno y più tre z uguale a zero dà y uguale tre z. Poi x più sei z meno z uguale a zero dà x uguale meno cinque z. L'intersezione è la retta generata da meno cinque, tre, uno.",
         righe=[("U: −y + 3z = 0,  W: x + 2y − z = 0", {"colore": BLU}), ("Metti insieme le equazioni", {"colore": OCRA, "peso": "bold"}), ("y = 3z,  x = −5z", {"colore": OCRA, "a": 0.4}),
                ("U ∩ W = Span(−5, 3, 1)", {"colore": ROSSO, "peso": "bold", "size": 19, "a": 0.55}), ("Verifica: −3 + 3 = 0,  −5 + 6 − 1 = 0 ✓", {"colore": MUTED, "a": 0.75}),
                ("(il segno di y nelle note: refuso)", {"colore": MUTED, "size": 13, "a": 0.85})])
def intersezione(ax, t, D):
    piano3(ax, NU, E1, 0, alpha=0.2, s=2.8); piano3(ax, NW, E2, 0, alpha=0.2, s=2.8)
    etichetta3(ax, (-0.8, 2.2, 0.8), "U", E1, size=17); etichetta3(ax, (1.6, -1.2, 1.2), "W", E2, size=17)
    a = prog(t, D, 0.4, 0.6)
    retta3(ax, (0, 0, 0), INT, ROSSO, alpha=a, lw=4.5, L=3.4)
    freccia3(ax, (0, 0, 0), INT / 2.2, ROSSO, alpha=a, lw=4)


@V.scena("unione", "L'unione non è un sottospazio",
         voce="Attenzione: l'unione di due sottospazi in generale non è un sottospazio. Prendi i due assi. Uno, zero sta nell'asse x, zero, uno sta nell'asse y. La loro somma, uno, uno, non sta in nessuno dei due. Per questo si introduce la somma di sottospazi.",
         righe=[("U = asse x,  W = asse y", {"colore": BLU}), ("(1,0) ∈ U,  (0,1) ∈ W", {}), ("(1,0) + (0,1) = (1,1) ∉ U ∪ W", {"colore": ROSSO, "peso": "bold"}),
                ("U ∪ W non è chiusa per somma ✗", {"colore": ROSSO}), ("Serve la somma U + W", {"colore": VERDE, "peso": "bold", "a": 0.8})])
def unione(ax, t, D):
    piano(ax, (-3.5, 3.5, -3, 3))
    retta(ax, (0, 0), (1, 0), E1, lw=4); retta(ax, (0, 0), (0, 1), E2, lw=4)
    a = prog(t, D, 0.25, 0.4)
    freccia(ax, (0, 0), (1.8, 0), E1, alpha=a); freccia(ax, (0, 0), (0, 1.8), E2, alpha=prog(t, D, 0.38, 0.52))
    b = prog(t, D, 0.55, 0.72)
    freccia(ax, (0, 0), (1.8, 1.8), ROSSO, alpha=b, lw=4); punto(ax, (1.8, 1.8), ROSSO, alpha=b, ms=12)
    etichetta(ax, (1.8, 1.8), "(1,1) ✗", ROSSO, alpha=b)


@V.scena("somma", "Somma: unisci i generatori", d3=True, rot=40, azim=-45, elev=24,
         voce="La somma U più W raccoglie tutti i vettori u più w. Per trovarla si uniscono i generatori dei due spazi. Con U generato da e uno e W da e due, la somma è il piano z uguale a zero, di dimensione due. L'errore comune è sommare i vettori a coppie: e uno più e due genera solo una retta, e si perde una direzione.",
         righe=[("U + W = {u + w : u ∈ U, w ∈ W}", {"colore": BLU}), ("= Span(generatori di U e di W)", {"colore": VERDE, "peso": "bold"}),
                ("U = Span(e₁), W = Span(e₂):", {}), ("U + W = piano z = 0,  dim 2", {"colore": VERDE, "peso": "bold"}),
                ("Errore: Span(e₁ + e₂) è solo una retta ✗", {"colore": ROSSO, "peso": "bold", "a": 0.72})])
def somma(ax, t, D):
    retta3(ax, (0, 0, 0), (1, 0, 0), E1, lw=4, L=3.2); retta3(ax, (0, 0, 0), (0, 1, 0), E2, lw=4, L=3.2)
    a = prog(t, D, 0.3, 0.55)
    piano3(ax, (0, 0, 1), VERDE, 0, alpha=0.2 * a, s=2.6)
    b = prog(t, D, 0.72, 0.9)
    retta3(ax, (0, 0, 0), (1, 1, 0), ROSSO, alpha=b, lw=4, ls="--", L=3.4)


@V.scena("grassmann_es", "Intersezione di due piani", d3=True, rot=40, azim=20, elev=24,
         voce="Con U generato da e uno ed e due, e W generato da e due ed e tre, i generatori riuniti sono quattro, ma e due è ripetuto. Lo span è tutto R tre, dimensione tre. Due più due meno uno fa tre: la direzione comune, e due, è stata contata due volte.",
         righe=[("U = Span(e₁, e₂),  W = Span(e₂, e₃)", {}), ("generatori: e₁, e₂, e₂, e₃ → scarto il doppione", {"colore": OCRA}),
                ("U + W = ℝ³,  dim = 3", {"colore": VERDE, "peso": "bold"}), ("U ∩ W = Span(e₂),  dim = 1", {"colore": ROSSO, "peso": "bold", "a": 0.55}),
                ("2 + 2 = 1 + 3", {"colore": BLU, "peso": "bold", "size": 22, "a": 0.78})])
def grassmann_es(ax, t, D):
    piano3(ax, (0, 0, 1), E1, 0, alpha=0.2, s=2.6)
    piano3(ax, (1, 0, 0), E2, 0, alpha=0.2, s=2.6)
    a = prog(t, D, 0.5, 0.7)
    retta3(ax, (0, 0, 0), (0, 1, 0), ROSSO, alpha=a, lw=5, L=3.2)
    etichetta3(ax, (0, 2.4, 0), "U ∩ W", ROSSO, alpha=a)
    etichetta3(ax, (1.8, 1.8, 0), "U", E1); etichetta3(ax, (0, -1.8, 1.8), "W", E2)


@V.scena("formula", "Formula di Grassmann",
         voce="Il teorema di Grassmann: dim U più dim W uguale dim dell'intersezione più dim della somma. Sommando le dimensioni di U e di W si contano due volte le direzioni in comune, quindi si sottrae l'intersezione. Dimostrazione: si prende una base dell'intersezione, la si completa a basi di U e di W, e si tiene una sola copia dei vettori comuni.",
         righe=[("dim U + dim W = dim(U ∩ W) + dim(U + W)", {"colore": BLU, "peso": "bold", "size": 14.5}), ("Le direzioni comuni si contano due volte", {"colore": OCRA}),
                ("Base di U∩W: b₁…bᵣ\ncompleta a base di U e di W", {"colore": VERDE, "passo": 0.16, "a": 0.45}), ("tieni una sola copia dei bᵢ:\nbase di U + W", {"colore": VERDE, "passo": 0.16, "a": 0.6}),
                ("r + (p − r) + (q − r) = p + q − r", {"colore": BLU, "peso": "bold", "a": 0.8})])
def formula(ax, t, D):
    lavagna(ax)
    p_, q_, r_ = 2, 2, 1
    u = 0.9
    for i, (lab, vals, y) in enumerate([("dim U + dim W", [(p_, E1), (q_, E2)], 7.2), ("dim(U∩W) + dim(U+W)", [(r_, ROSSO), (p_ + q_ - r_, VERDE)], 4.4)]):
        a = fade(t, (0.15 + 0.3 * i) * D)
        scritta(ax, 5, y + 1.3, lab, 16, MUTED, a)
        x = 1.2
        for n, c in vals:
            w = n * 1.9
            rettangolo(ax, x, y - 0.6, w - 0.1, 1.2, c, 0.35 * a)
            scritta(ax, x + w / 2, y, str(n), 20, c, a, peso="bold")
            x += w
    scritta(ax, 5.4, 2.0, "2 + 2 = 4 = 1 + 3", 24, BLU, fade(t, 0.55 * D), peso="bold")
    scritta(ax, 5.4, 0.9, "direzione comune contata due volte", 14, OCRA, fade(t, 0.65 * D))


@V.scena("diretta", "Somma diretta",
         voce="La somma è diretta se l'intersezione è soltanto zero. Allora ogni vettore si scrive in un solo modo come u più w. Qui il vettore tre, due è tre volte e uno più due volte e due, e non c'è altra scomposizione. Da Grassmann: la somma è diretta se e solo se la dimensione della somma è la somma delle dimensioni.",
         righe=[("U ⊕ W  ⇔  U ∩ W = {0}", {"colore": VERDE, "peso": "bold", "size": 19}), ("Ogni v = u + w in modo unico", {"colore": OCRA}), ("(3, 2) = 3e₁ + 2e₂", {"colore": VIOLA, "peso": "bold"}),
                ("Per Grassmann:\ndiretta ⇔ dim(U+W) = dim U + dim W", {"colore": BLU, "passo": 0.16, "a": 0.7})])
def diretta(ax, t, D):
    piano(ax, (-1, 5, -1, 4))
    retta(ax, (0, 0), (1, 0), E1, lw=3, alpha=0.6); retta(ax, (0, 0), (0, 1), E2, lw=3, alpha=0.6)
    v = np.array([3.0, 2])
    a = prog(t, D, 0.3, 0.5)
    freccia(ax, (0, 0), (3 * a, 0), E1, lw=4, alpha=a); etichetta(ax, (3, 0), "u = 3e₁", E1, alpha=a, dy=-0.5, dx=-1.0)
    b = prog(t, D, 0.5, 0.7)
    freccia(ax, (3, 0), (3, 2 * b), E2, lw=4, alpha=b, ls="--"); etichetta(ax, (3, 1.1), "w = 2e₂", E2, alpha=b, dx=0.2)
    c = prog(t, D, 0.7, 0.85)
    freccia(ax, (0, 0), v, VIOLA, lw=4, alpha=c); punto(ax, v, VIOLA, alpha=c); etichetta(ax, v, "v", VIOLA, alpha=c)


@V.scena("esercizio", "Esercizio completo", d3=True, rot=40, azim=45, elev=26,
         voce="Esercizio. U è il piano x più due y meno z uguale a zero, e W è generato da uno, zero, uno e zero, uno, uno. Un vettore generico di W è s, t, s più t. Sostituendo nell'equazione di U resta t uguale zero: l'intersezione è la retta generata da uno, zero, uno. Per Grassmann la somma ha dimensione due più due meno uno, cioè tre: è tutto R tre. Non è diretta.",
         righe=[("U: x + 2y − z = 0,  W = Span((1,0,1),(0,1,1))", {"colore": BLU, "size": 14.5}), ("W generico: (s, t, s+t)", {"colore": OCRA}), ("s + 2t − (s + t) = t = 0", {"colore": OCRA, "peso": "bold"}),
                ("U ∩ W = Span(1, 0, 1)", {"colore": ROSSO, "peso": "bold", "a": 0.5}), ("dim(U+W) = 2 + 2 − 1 = 3 → ℝ³", {"colore": VERDE, "peso": "bold", "a": 0.65}),
                ("dim(U∩W) = 1 ≠ 0: non è diretta", {"colore": ROSSO, "a": 0.82})])
def esercizio(ax, t, D):
    piano3(ax, NU2, E1, 0, alpha=0.2, s=2.8)
    piano3_span(ax, W1, W2, E2, alpha=0.2, s=1.6)
    freccia3(ax, (0, 0, 0), W1, E2); freccia3(ax, (0, 0, 0), W2, E2)
    a = prog(t, D, 0.45, 0.65)
    retta3(ax, (0, 0, 0), W1, ROSSO, alpha=a, lw=4.5, L=3.2)
    etichetta3(ax, (-1.2, 2.0, 0.9), "U", E1, size=17); etichetta3(ax, (1.6, 1.4, 2.8), "W", E2, size=17)


@V.scena("riepilogo", "Da ricordare",
         voce="Da ricordare. L'intersezione si trova mettendo insieme le equazioni. La somma si ottiene unendo i generatori, e si scartano i dipendenti con i pivot. Grassmann lega le quattro dimensioni: se ne conosci tre, trovi la quarta. Per esempio tre più due meno quattro fa uno. Ma per una base concreta devi ancora fare Gauss.",
         righe=[("• ∩: metti insieme le equazioni.", {}), ("• +: unisci i generatori, scarta i dipendenti.", {}), ("• Grassmann: dim U + dim W =\n  dim(U ∩ W) + dim(U + W).", {"passo": 0.16}),
                ("• 3 + 2 − 4 = 1: senza matrici.", {}), ("• Diretta ⇔ U ∩ W = {0}.", {}), ("• Una base concreta richiede Gauss.", {})], d3=True, rot=30)
def riepilogo(ax, t, D):
    piano3(ax, NU, E1, 0, alpha=0.2, s=2.6); piano3(ax, NW, E2, 0, alpha=0.2, s=2.6)
    retta3(ax, (0, 0, 0), INT, ROSSO, lw=4, L=3.4)


V.main()
