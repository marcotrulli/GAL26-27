"""Video «Equazioni cartesiane e parametriche» con voce per GAL. Copre il §09 della guida (cap. 2.5 delle note).
Uso (da questa cartella):  ../.venv-voce/bin/python video_cartesiane_parametriche.py  ->  cartesiane_parametriche.mp4
Anteprime: ../.venv-voce/bin/python video_cartesiane_parametriche.py anteprima piano:0.5"""
import os
import sys

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), ".."))
from libreria import *  # noqa: E402,F403

V = Video("cartesiane_parametriche", "GAL • Equazioni cartesiane e parametriche (§09 della guida, cap. 2.5 delle note)")
N = np.array([1.0, 2, -1])                         # x + 2y − z = 0
P1, P2 = np.array([-2.0, 1, 0]), np.array([1.0, 0, 1])
assert N @ P1 == 0 and N @ P2 == 0
N2 = np.array([0.0, -1, 3])                        # −y + 3z = 0 (dal §10, per la retta come intersezione)
RETTA = np.cross(N, N2)                            # direzione (5, -3, -1) ∝ (−5, 3, 1)
assert np.allclose(np.cross(RETTA, [-5, 3, 1]), 0)
W4a, W4b = np.array([2, -2, 1, 0]), np.array([1, 0, -1, 1])
for w in (W4a, W4b):
    assert w[0] - 2 * w[2] - 3 * w[3] == 0 and w[1] + 2 * w[2] + 2 * w[3] == 0


@V.scena("titolo", "", voce="Equazioni cartesiane e parametriche. Due modi di descrivere lo stesso sottospazio.",
         speciale=speciale_titolo("GAL • §09 della guida", "Cartesiane\ne parametriche", "I vincoli che soddisfa\no le direzioni che genera."), d3=True, rot=30)
def titolo(ax, t, D):
    piano3(ax, N, VERDE, 0, alpha=0.2 * fade(t, 0.4), s=2.6)
    freccia3(ax, (0, 0, 0), P1, E1, alpha=fade(t, 1.0)); freccia3(ax, (0, 0, 0), P2, E2, alpha=fade(t, 1.4))


@V.scena("due", "Due descrizioni, un piano", d3=True, rot=45, azim=35, elev=26,
         voce="Un sottospazio si descrive in due modi. In forma cartesiana, con i vincoli che i vettori devono rispettare: qui x più due y meno z uguale a zero. In forma parametrica, come span di alcune direzioni: meno due, uno, zero e uno, zero, uno. Se la dimensione è r in uno spazio di dimensione n, servono r parametri oppure n meno r equazioni.",
         righe=[("Cartesiana: vincoli", {"colore": ROSSO, "peso": "bold"}), ("x + 2y − z = 0", {"colore": ROSSO}), ("Parametrica: span", {"colore": VERDE, "peso": "bold", "a": 0.4}),
                ("W = Span((−2,1,0), (1,0,1))", {"colore": VERDE, "a": 0.5}), ("r parametri  oppure  n − r equazioni:\nr + (n − r) = n", {"colore": OCRA, "peso": "bold", "passo": 0.16, "a": 0.75})])
def due(ax, t, D):
    piano3(ax, N, VERDE, 0, alpha=0.2, s=2.8)
    a = prog(t, D, 0.35, 0.55)
    freccia3(ax, (0, 0, 0), P1, E1, alpha=a); freccia3(ax, (0, 0, 0), P2, E2, alpha=a)
    s_, t_ = 0.5 + 0.5 * np.sin(2 * np.pi * t / D * 1.5), 0.5 + 0.5 * np.cos(2 * np.pi * t / D * 1.5)
    pt = (2 * s_ - 1) * P1 + (2 * t_ - 1) * P2
    punto3(ax, pt, VIOLA, alpha=prog(t, D, 0.5, 0.6), ms=12)


@V.scena("c2p", "Cartesiane → parametriche", d3=True, rot=40, azim=38, elev=24,
         voce="Da cartesiana a parametrica: si isola una variabile. Da x più due y meno z uguale a zero ricavo x uguale meno due y più z. Pongo y uguale s e z uguale t. Il vettore generico è s per meno due, uno, zero, più t per uno, zero, uno. Verifica: entrambi i vettori soddisfano l'equazione. Dimensione due.",
         righe=[("x = −2y + z", {"colore": OCRA}), ("y = s,  z = t", {"colore": OCRA}), ("(x,y,z) = s(−2,1,0) + t(1,0,1)", {"colore": VERDE, "peso": "bold", "a": 0.35}),
                ("Verifica: −2 + 2·1 − 0 = 0 ✓\n1 + 0 − 1 = 0 ✓", {"colore": MUTED, "passo": 0.16, "a": 0.6}), ("dim W = 2", {"colore": BLU, "peso": "bold", "a": 0.8})])
def c2p(ax, t, D):
    piano3(ax, N, VERDE, 0, alpha=0.2, s=2.8)
    a = prog(t, D, 0.2, 0.4)
    freccia3(ax, (0, 0, 0), P1 * a, E1); freccia3(ax, (0, 0, 0), P2 * prog(t, D, 0.3, 0.5), E2)
    b = prog(t, D, 0.55, 0.8)
    if b > 0:
        s_, t_ = 1.0, 1.0
        pt = s_ * P1 + t_ * P2
        segmento3(ax, P1, pt, E2, alpha=b); segmento3(ax, P2, pt, E1, alpha=b)
        punto3(ax, pt, VIOLA, alpha=b, ms=11); etichetta3(ax, pt, "s=t=1", VIOLA, alpha=b)


@V.scena("p2c", "Parametriche → cartesiane",
         voce="Da parametrica a cartesiana, in quattro dimensioni. Prendo la combinazione generica: x uno è due s più t, x due è meno due s, x tre è s meno t, x quattro è t. Da x due ricavo s, da x quattro ricavo t, e sostituisco. Restano due equazioni: x uno meno due x tre meno tre x quattro uguale zero, e x due più due x tre più due x quattro uguale zero. Due equazioni, quattro meno due.",
         righe=[("W = Span((2,−2,1,0), (1,0,−1,1))", {"colore": VERDE}), ("(x₁,x₂,x₃,x₄) = (2s+t, −2s, s−t, t)", {"colore": OCRA}),
                ("s = −x₂/2,   t = x₄", {"colore": OCRA, "a": 0.4}), ("x₁ − 2x₃ − 3x₄ = 0\nx₂ + 2x₃ + 2x₄ = 0", {"colore": ROSSO, "peso": "bold", "passo": 0.16, "a": 0.6}),
                ("dim W = 2 = 4 − 2 equazioni ✓", {"colore": BLU, "a": 0.82})])
def p2c(ax, t, D):
    lavagna(ax)
    scritta(ax, 5, 9.2, "ℝ⁴: non si disegna, si calcola", 16, MUTED, 1)
    matrice(ax, 2.3, 6.8, [[2], [-2], [1], [0]], size=20, dy=0.75, colori={(i, 0): E1 for i in range(4)}, alpha=fade(t, 0.1 * D))
    scritta(ax, 2.3, 8.7, "w₁", 18, E1, fade(t, 0.1 * D), peso="bold")
    matrice(ax, 4.7, 6.8, [[1], [0], [-1], [1]], size=20, dy=0.75, colori={(i, 0): E2 for i in range(4)}, alpha=fade(t, 0.15 * D))
    scritta(ax, 4.7, 8.7, "w₂", 18, E2, fade(t, 0.15 * D), peso="bold")
    scritta(ax, 7.4, 6.8, "(2s+t,\n −2s,\n s−t,\n t)", 18, OCRA, fade(t, 0.3 * D), ha="left")
    a = fade(t, 0.55 * D)
    scritta(ax, 5, 3.4, "x₁ − 2x₃ − 3x₄ = 0", 20, ROSSO, a, peso="bold")
    scritta(ax, 5, 2.3, "x₂ + 2x₃ + 2x₄ = 0", 20, ROSSO, a, peso="bold")
    scritta(ax, 5, 1.0, "controllo: w₁, w₂ soddisfano entrambe ✓", 14, VERDE, fade(t, 0.8 * D))


@V.scena("retta", "Retta = intersezione di piani", d3=True, rot=40, azim=30, elev=26,
         voce="In R tre una retta ha un parametro e quindi due equazioni cartesiane indipendenti: è l'intersezione di due piani. Qui x più due y meno z uguale a zero, e meno y più tre z uguale a zero, si incontrano nella retta generata da meno cinque, tre, uno. Un piano ha due parametri e una sola equazione.",
         righe=[("Retta in ℝ³:  1 parametro, 2 equazioni", {"colore": ROSSO, "peso": "bold"}), ("Piano in ℝ³:  2 parametri, 1 equazione", {"colore": VERDE, "peso": "bold"}),
                ("x + 2y − z = 0\n−y + 3z = 0", {"colore": OCRA, "passo": 0.16, "a": 0.5}), ("→ Span(−5, 3, 1)", {"colore": ROSSO, "peso": "bold", "a": 0.7})])
def retta_scena(ax, t, D):
    piano3(ax, N, VERDE, 0, alpha=0.2, s=2.8)
    piano3(ax, N2, OCRA, 0, alpha=0.2 * prog(t, D, 0.3, 0.5), s=2.8)
    a = prog(t, D, 0.55, 0.75)
    retta3(ax, (0, 0, 0), RETTA, ROSSO, alpha=a, lw=4, L=3.4)
    freccia3(ax, (0, 0, 0), np.array([-5, 3, 1]) / 2.0, ROSSO, alpha=a, lw=4)


@V.scena("confronto", "Due span uguali?",
         voce="Come si confrontano due span? O ogni generatore dell'uno è combinazione di quelli dell'altro, e viceversa. Oppure uno è contenuto nell'altro e hanno la stessa dimensione. Esempio: uno, zero e zero, uno generano R due. Anche uno, uno e uno, meno uno hanno rango due, quindi generano lo stesso piano.",
         righe=[("Span(v₁,v₂) = Span(w₁,w₂) se:", {"colore": BLU, "peso": "bold"}), ("• ogni vᵢ è comb. dei wⱼ, e viceversa", {}), ("• oppure ⊆ e stessa dimensione", {}),
                ("(1,0),(0,1) e (1,1),(1,−1):\nrango 2 → entrambi = ℝ²", {"colore": VERDE, "peso": "bold", "passo": 0.16, "a": 0.6})])
def confronto(ax, t, D):
    piano(ax, (-3, 3, -3, 3))
    a = prog(t, D, 0.1, 0.3)
    freccia(ax, (0, 0), (1, 0), E1, alpha=a); freccia(ax, (0, 0), (0, 1), E2, alpha=a)
    b = prog(t, D, 0.4, 0.6)
    freccia(ax, (0, 0), (1, 1), VIOLA, alpha=b); freccia(ax, (0, 0), (1, -1), OCRA, alpha=b)
    for i in np.arange(-2.5, 2.6, 0.5):
        for j in np.arange(-2.5, 2.6, 0.5):
            ax.plot(i, j, "o", color=VERDE, ms=4, alpha=0.5 * prog(t, D, 0.6, 0.8), zorder=1)


@V.scena("errore", "Attenzione all'esame",
         voce="L'appartenenza allo span si controlla con il vettore intero, non con una sola coordinata. Quando ricavi i parametri, sostituiscili in tutte le equazioni rimaste e controlla che non ci siano contraddizioni. Un controllo finale utile: la dimensione del sottospazio più il numero di equazioni indipendenti deve fare n.",
         righe=[("x ∈ W: controlla il vettore intero,\nnon una sola coordinata", {"colore": ROSSO, "peso": "bold", "passo": 0.16}),
                ("Sostituisci i parametri in TUTTE\nle equazioni rimaste", {"colore": ROSSO, "passo": 0.16}), ("Controllo: dim W + n° equazioni = n", {"colore": OCRA, "peso": "bold"})])
def errore(ax, t, D):
    lavagna(ax)
    scritta(ax, 5, 8, "r + (n − r) = n", 30, OCRA, fade(t, 0.3 * D), peso="bold")
    scritta(ax, 5, 6, "parametri + equazioni = dimensione dello spazio", 15, MUTED, fade(t, 0.4 * D))
    for i, (r, c) in enumerate([(2, "piano in ℝ³: 2 + 1 = 3"), (1, "retta in ℝ³: 1 + 2 = 3"), (2, "esempio in ℝ⁴: 2 + 2 = 4")]):
        scritta(ax, 5, 4.2 - 1.2 * i, c, 18, VERDE, fade(t, (0.55 + 0.12 * i) * D))


@V.scena("riepilogo", "Da ricordare", d3=True, rot=30,
         voce="Da ricordare. Cartesiana vuol dire vincoli, parametrica vuol dire span. Da cartesiana a parametrica: Gauss e un parametro per ogni variabile libera. Da parametrica a cartesiana: elimina i parametri, oppure impone il rango. E parametri più equazioni fa sempre la dimensione dello spazio.",
         righe=[("• Cartesiana = vincoli. Parametrica = span.", {}), ("• C → P: Gauss, parametro per ogni variabile libera.", {}),
                ("• P → C: elimina i parametri\n   oppure rg(A|x) = rg(A).", {"passo": 0.16}), ("• r + (n − r) = n.", {})])
def riepilogo(ax, t, D):
    piano3(ax, N, VERDE, 0, alpha=0.2, s=2.8); freccia3(ax, (0, 0, 0), P1, E1); freccia3(ax, (0, 0, 0), P2, E2)


V.main()
