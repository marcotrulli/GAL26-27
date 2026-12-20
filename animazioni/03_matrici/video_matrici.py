"""Video «Matrici» con voce per GAL. Copre il §03 della guida (cap. 1.1 delle note):
tabella, trasposta, prodotto righe per colonne, matrice come trasformazione, AB ≠ BA, AB = 0.
Uso (da questa cartella):  ../.venv-voce/bin/python video_matrici.py  ->  matrici.mp4
Anteprime: ../.venv-voce/bin/python video_matrici.py anteprima prodotto:0.5"""
import os
import sys

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), ".."))
from libreria import *  # noqa: E402,F403

V = Video("matrici", "GAL • Matrici (§03 della guida, cap. 1.1 delle note)")

A_ES = np.array([[1, 2, 0], [-1, 3, 4]])
PA = np.array([[1, 2, -1], [0, 3, 1]]); PB = np.array([[2, 0], [1, -2], [3, 4]])
PC = PA @ PB
assert (PC == np.array([[1, -8], [6, -2]])).all() and A_ES[1, 2] == 4
SH = np.array([[1.0, 1], [0, 1]]); RO = np.array([[0.0, -1], [1, 0]])        # taglio e rotazione di 90°
assert np.allclose(SH @ RO, [[1, -1], [1, 0]]) and np.allclose(RO @ SH, [[0, -1], [1, 1]])
assert np.allclose((SH @ RO).T, RO.T @ SH.T)
LF = 1.5 * np.array([[0, 0], [1.4, 0], [1.4, 0.4], [0.4, 0.4], [0.4, 1.4], [0, 1.4]])   # una «L» per vedere l'orientazione


@V.scena("titolo", "", voce="Matrici: il linguaggio dei calcoli. Una matrice è una tabella di numeri, ma anche una trasformazione del piano.",
         speciale=speciale_titolo("GAL • §03 della guida", "Matrici", "Una tabella di numeri\ne una trasformazione del piano."))
def titolo(ax, t, D):
    u = prog(t, D, 0.25, 0.8)
    M = lerp(np.eye(2), [[2, 1], [0, 1]], u)
    piano(ax, (-3, 4, -2, 4), M=M if u > 0 else None)
    for v, c in ((M[:, 0], E1), (M[:, 1], E2)):
        freccia(ax, (0, 0), v, c)
    poligono(ax, [[0, 0], M[:, 0], M[:, 0] + M[:, 1], M[:, 1]], VERDE, 0.2)


@V.scena("tabella", "Una tabella di numeri",
         voce="Questa matrice ha due righe e tre colonne. Si scrive M due per tre. L'elemento a due tre, seconda riga e terza colonna, vale quattro. La trasposta scambia righe e colonne. La somma si fa solo tra matrici della stessa dimensione, entrata per entrata.",
         righe=[("2 righe, 3 colonne: M₂ₓ₃(ℝ)", {}), ("a₂,₃ = 4: seconda riga, terza colonna", {"colore": OCRA, "a": 0.30}),
                ("Trasposta Aᵀ: righe ↔ colonne", {"colore": VERDE, "a": 0.50}),
                ("Somma: stessa dimensione,\nentrata per entrata", {"a": 0.68, "passo": 0.16})])
def tabella(ax, t, D):
    lavagna(ax)
    a = fade(t, 0.3)
    scritta(ax, 2.7, 8.6, "A", 30, BLU, a, peso="bold", family="DejaVu Serif")
    col = {(1, 2): OCRA} if t > 0.30 * D else {}
    matrice(ax, 3.2, 6.6, A_ES, size=26, dx=1.4, dy=1.1, colori=col, alpha=a)
    if t > 0.30 * D:
        scritta(ax, 3.2 + 1.4, 5.0, "a₂,₃", 18, OCRA, fade(t, 0.30 * D), peso="bold")
    b = fade(t, 0.5 * D)
    scritta(ax, 2.7, 3.5, r"$A^{T}$", 30, VERDE, b, peso="bold")
    matrice(ax, 3.2, 1.8, A_ES.T.tolist(), size=24, dx=1.4, dy=0.85, colori={(i, j): VERDE for i in range(3) for j in range(2)}, alpha=b)
    c = fade(t, 0.68 * D)
    matrice(ax, 7.7, 6.6, [[1, 0, 2], [0, 1, 1]], size=22, dx=1.1, dy=0.9, alpha=c)
    scritta(ax, 7.7, 5.5, "+", 22, INK, c)
    matrice(ax, 7.7, 4.4, [[2, 1, 0], [1, 1, 3]], size=22, dx=1.1, dy=0.9, alpha=c)
    scritta(ax, 7.7, 3.3, "=", 22, INK, fade(t, 0.80 * D))
    matrice(ax, 7.7, 2.2, [[3, 1, 2], [1, 2, 4]], size=22, dx=1.1, dy=0.9, alpha=fade(t, 0.80 * D), colore=ROSSO)


@V.scena("prodotto", "Righe per colonne",
         voce="Il prodotto di una matrice m per p per una p per n è una matrice m per n. Si prende una riga di A e una colonna di B, si moltiplicano le componenti e si sommano. Primo elemento: uno per due, più due per uno, meno uno per tre, uguale uno. Poi meno otto, sei e meno due.",
         righe=[("(m×p)·(p×n) → (m×n)", {"colore": VERDE, "peso": "bold"}), ("riga di A per colonna di B:\nmoltiplica e somma", {"passo": 0.16}),
                ("1·2 + 2·1 − 1·3 = 1", {"colore": OCRA, "a": 0.42}),
                ("AB ≠ BA in generale,\ne uno dei due può non esistere", {"colore": ROSSO, "a": 0.72, "passo": 0.16})])
def prodotto(ax, t, D):
    lavagna(ax)
    cA = matrice(ax, 2.2, 4.6, PA.tolist(), size=21, dx=1.0, dy=0.85)
    cB = matrice(ax, 6.4, 7.5, PB.tolist(), size=21, dx=1.0, dy=0.85)
    celle = [(0, 0), (0, 1), (1, 0), (1, 1)]
    q = 4 * prog(t, D, 0.30, 0.86)
    k = min(int(q), 3)
    fatte = {c: INK for c in celle[:k + (1 if q - int(q) > 0.6 or q >= 4 else 0)]}
    mostra = {c: (VERDE if i == k else INK) for i, c in enumerate(celle) if c in fatte}
    cC = matrice(ax, 6.4, 4.6, [[num(PC[i, j]) if (i, j) in fatte else "·" for j in range(2)] for i in range(2)],
                 size=21, dx=1.5, dy=0.85, colori=mostra)
    if t > 0.30 * D and q < 4:
        i, j = celle[k]
        rettangolo(ax, 0.6, cA[i, 0, 1] - 0.4, 3.2, 0.8, E1, 0.22)
        rettangolo(ax, cB[0, j, 0] - 0.5, 6.25, 1.0, 2.5, E2, 0.22)
        somma = " + ".join(f"({PA[i, p]})·({PB[p, j]})".replace("-", "−") for p in range(3))
        scritta(ax, 5.0, 2.4, somma + f" = {num(PC[i, j])}", 15, VERDE, 1, peso="bold")
    scritta(ax, 2.2, 6.1, "A", 22, E1, 1, peso="bold"); scritta(ax, 6.4, 9.5, "B", 22, E2, 1, peso="bold")
    scritta(ax, 8.6, 4.6, "= AB", 22, VERDE, 1, peso="bold")


@V.scena("trasformazione", "Una matrice muove il piano",
         voce="Una matrice due per due trasforma il piano. Le sue colonne sono dove vanno e uno ed e due. Qui la prima colonna è due, zero, la seconda è uno, uno. Il quadrato di lato uno diventa un parallelogramma, e la griglia si deforma restando una griglia.",
         righe=[("Colonne di A = immagini di e₁, e₂", {}), ("A = (2 1; 0 1):\nA e₁ = (2, 0),  A e₂ = (1, 1)", {"colore": VERDE, "passo": 0.16}),
                ("Il quadrato diventa\nun parallelogramma", {"passo": 0.16}), ("Identità: I v = v, non cambia nulla", {"colore": MUTED})])
def trasformazione(ax, t, D):
    A = np.array([[2.0, 1], [0, 1]])
    M = lerp(np.eye(2), A, prog(t, D, 0.25, 0.7))
    piano(ax, (-2, 5, -2, 4), M=M)
    poligono(ax, [[0, 0], M[:, 0], M[:, 0] + M[:, 1], M[:, 1]], VERDE, 0.22)
    freccia(ax, (0, 0), M[:, 0], E1); freccia(ax, (0, 0), M[:, 1], E2)
    etichetta(ax, M[:, 0], "A e₁", E1, size=15); etichetta(ax, M[:, 1], "A e₂", E2, size=15, dy=0.2)


def passo2(ax, t, D, M1, M2, nome, colore, a0, a1):
    """Disegna L trasformata: prima con M1 poi con M2 (u da a0 a a1)."""
    u1, u2 = prog(t, D, a0, (a0 + a1) / 2), prog(t, D, (a0 + a1) / 2, a1)
    M = lerp(np.eye(2), M1, u1)
    if u2 > 0:
        M = lerp(M1, M2 @ M1, u2)
    return M


@V.scena("composizione", "AB ≠ BA",
         voce="Il prodotto è la composizione: prima si applica B, poi A. Prendiamo un taglio e una rotazione di novanta gradi. Con il taglio dopo la rotazione la L finisce in un posto. Con la rotazione dopo il taglio, in un altro. Quindi A B e B A sono diverse.",
         righe=[("A = taglio (1 1; 0 1)\nB = rotazione 90° (0 −1; 1 0)", {"passo": 0.16}),
                ("AB: prima B, poi A", {"colore": E1, "a": 0.30}), ("BA: prima A, poi B", {"colore": E2, "a": 0.62}),
                ("AB = (1 −1; 1 0)\nBA = (0 −1; 1 1)", {"colore": ROSSO, "a": 0.82, "passo": 0.16})])
def composizione(ax, t, D):
    piano(ax, (-3.5, 3.5, -3, 3.5))
    poligono(ax, LF, GRIGIO, 0.25, ls="--")
    if t < 0.58 * D:
        M = passo2(ax, t, D, RO, SH, "AB", E1, 0.12, 0.52)
        P = LF @ M.T
        poligono(ax, P, E1, 0.35)
        etichetta(ax, P[2], "AB", E1, size=17, alpha=1)
    else:
        M = passo2(ax, t, D, SH, RO, "BA", E2, 0.58, 0.86)
        P = LF @ M.T
        poligono(ax, LF @ (SH @ RO).T, E1, 0.18)
        etichetta(ax, (LF @ (SH @ RO).T)[2], "AB", E1, size=15)
        poligono(ax, P, E2, 0.35)
        etichetta(ax, P[2], "BA", E2, size=17)


@V.scena("nullo", "AB = 0 senza zeri",
         voce="Attenzione: A B uguale zero non significa che A o B siano zero. Qui B schiaccia il piano sull'asse verticale, e A schiaccia quell'asse sull'origine. Tutto finisce in zero, ma nessuna delle due matrici è nulla. Per lo stesso motivo non si può semplificare.",
         righe=[("A = (1 0; 0 0),  B = (0 0; 0 1)", {}), ("B: il piano → asse y", {"colore": E2, "a": 0.30}),
                ("A: l'asse y → origine", {"colore": E1, "a": 0.52}), ("AB = 0, ma A ≠ 0 e B ≠ 0 ✗", {"colore": ROSSO, "peso": "bold", "a": 0.72})])
def nullo(ax, t, D):
    Bm = np.array([[0.0, 0], [0, 1]]); Am = np.array([[1.0, 0], [0, 0]])
    M = lerp(np.eye(2), Bm, prog(t, D, 0.2, 0.45))
    M = lerp(M, Am @ Bm, prog(t, D, 0.5, 0.72))
    piano(ax, (-3.5, 3.5, -3, 3), M=M, alpha=0.4)
    sq = np.array([[-1.5, -1.5], [1.5, -1.5], [1.5, 1.5], [-1.5, 1.5]])
    poligono(ax, sq @ M.T, VERDE, 0.2)
    punto(ax, (0, 0), ROSSO, alpha=prog(t, D, 0.7, 0.8), ms=14)


@V.scena("regole", "Regole da ricordare",
         voce="Tre regole. La trasposta di A B è B trasposta per A trasposta, con l'ordine invertito. Il prodotto è associativo ma non commutativo, quindi A più B al quadrato non è A quadro più due A B più B quadro. E l'identità lascia tutto invariato.",
         righe=[("(AB)ᵀ = BᵀAᵀ  (ordine invertito)", {"colore": VERDE}), ("(AB)C = A(BC),  A(B+C) = AB + AC", {}),
                ("(A+B)² = A² + AB + BA + B²\nnon A² + 2AB + B² ✗", {"colore": ROSSO, "passo": 0.16}), ("A·I = A,  I·A = A", {"colore": MUTED})])
def regole(ax, t, D):
    lavagna(ax)
    P = SH @ RO
    scritta(ax, 5, 9.0, "(AB)ᵀ = BᵀAᵀ", 24, VERDE, fade(t, 0.15 * D), peso="bold")
    matrice(ax, 1.8, 6.8, P.T.astype(int).tolist(), size=20, dx=1.0, dy=0.9, alpha=fade(t, 0.3 * D))
    scritta(ax, 3.55, 6.8, "=", 24, INK, fade(t, 0.4 * D))
    matrice(ax, 5.3, 6.8, RO.T.astype(int).tolist(), size=20, dx=1.0, dy=0.9, alpha=fade(t, 0.45 * D))
    matrice(ax, 8.0, 6.8, SH.T.astype(int).tolist(), size=20, dx=1.0, dy=0.9, alpha=fade(t, 0.55 * D))
    scritta(ax, 5, 4.2, "(A+B)² ≠ A² + 2AB + B²", 20, ROSSO, fade(t, 0.65 * D), peso="bold")
    scritta(ax, 5, 3.2, "AB ≠ BA", 20, ROSSO, fade(t, 0.7 * D))
    scritta(ax, 5, 1.6, "A·I = I·A = A", 20, MUTED, fade(t, 0.85 * D))


@V.scena("riepilogo", "Da ricordare",
         voce="Da ricordare. Una matrice è una tabella e una trasformazione. Il prodotto è righe per colonne, con dimensioni m per p per p per n. Le colonne sono le immagini della base. A B non è uguale a B A. E A B uguale zero non implica che una delle due sia nulla.",
         righe=[("• Matrice = tabella = trasformazione.", {}), ("• Prodotto righe per colonne: (m×p)(p×n).", {}),
                ("• Colonne di A = immagini di e₁, e₂.", {}), ("• AB ≠ BA in generale.", {}),
                ("• AB = 0 non implica A = 0 o B = 0.", {}), ("• (AB)ᵀ = BᵀAᵀ: ordine invertito.", {})])
def riepilogo(ax, t, D):
    piano(ax, (-3.5, 3.5, -3, 3.5), M=SH @ RO, alpha=0.3)
    poligono(ax, LF @ (SH @ RO).T, E1, 0.3)


V.main()
