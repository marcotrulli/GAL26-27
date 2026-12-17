"""Calcoli esatti con sympy. Ogni operazione restituisce un Risultato con:
- righe: i passaggi da mostrare sulla lavagna (testo, formule, matrici);
- scena: la descrizione del disegno animato (solo numeri, solo in R² e R³), oppure None.
Questo modulo non importa Qt né matplotlib: si può testare da solo."""
from __future__ import annotations

import re
from dataclasses import dataclass, field

import numpy as np
import sympy as sp
from sympy.parsing.sympy_parser import (convert_xor, implicit_multiplication_application, parse_expr,
                                        standard_transformations)

from .stile import BLU, GRIGIO, OCRA, ROSSO, TESTO, TESTO2, VERDE, VIOLA

# ---------------------------------------------------------------- oggetti

NOME_VALIDO = re.compile(r"^[A-Za-z][A-Za-z0-9_]{0,5}$")
_TRASF = standard_transformations + (implicit_multiplication_application, convert_xor)
_LOCALI = {"sqrt": sp.sqrt, "pi": sp.pi, "e": sp.E, "i": sp.I, "I": sp.I}


def leggi_casella(testo: str) -> sp.Expr:
    """'2', '-1/3', '0,5', 'sqrt(2)', '2a', 'a^2' -> espressione sympy esatta. Solleva ValueError."""
    s = testo.strip().replace(",", ".")
    s = re.sub(r"√\s*(\d+|[A-Za-z]\w*)", r"sqrt(\1)", s).replace("√", "sqrt")
    if not s:
        return sp.Integer(0)
    try:
        x = parse_expr(s, local_dict=dict(_LOCALI), transformations=_TRASF, evaluate=True)
    except Exception as err:   # noqa: BLE001  (sympy solleva errori di tipo diverso)
        raise ValueError(f"«{testo}» non è un numero valido") from err
    if not isinstance(x, sp.Expr):
        raise ValueError(f"«{testo}» non è un numero valido")
    return sp.nsimplify(x, rational=True) if x.has(sp.Float) else x


@dataclass
class Oggetto:
    nome: str
    tipo: str               # "vettore" oppure "matrice"
    valori: sp.Matrix       # vettore: colonna n×1

    @property
    def dim(self) -> str:
        r, c = self.valori.shape
        return f"n_v = {r}" if self.tipo == "vettore" else f"{r}×{c}"


# ---------------------------------------------------------------- lavagna

@dataclass
class Riga:
    """Una riga della lavagna: lista di pezzi ("t", testo) | ("f", latex) | ("M", Matrix, barra)."""
    pezzi: list
    colore: str = TESTO
    stile: str = "normale"      # "titolo", "sezione", "normale", "piccolo"


@dataclass
class Risultato:
    titolo: str
    righe: list = field(default_factory=list)
    scena: dict | None = None
    valore: object = None

    def titolo_sezione(self, s, colore=BLU):
        self.righe.append(Riga([("t", s)], colore, "sezione"))

    def testo(self, s, colore=TESTO, stile="normale"):
        self.righe.append(Riga([("t", s)], colore, stile))

    def riga(self, *pezzi, colore=TESTO, stile="normale"):
        self.righe.append(Riga(list(pezzi), colore, stile))


def T(s):
    return ("t", s)


def F(s):
    return ("f", s)


def M(m, barra=None):
    return ("M", m, barra)


def L(x) -> str:
    """LaTeX compatibile con il mathtext di matplotlib."""
    s = sp.latex(sp.simplify(x) if isinstance(x, sp.Basic) else x, inv_trig_style="full")
    s = s.replace(r"\operatorname{", r"\mathrm{").replace(r"\text{", r"\mathrm{")
    return s


def tupla(v) -> str:
    return r"\left(" + r",\ ".join(L(x) for x in v) + r"\right)"


def par(x) -> str:
    """Mette le parentesi se x è negativo o è una somma."""
    x = sp.simplify(x)
    s = L(x)
    if isinstance(x, sp.Add) or (x.is_number and x.is_real and x.is_negative) or s.startswith("-"):
        return r"\left(" + s + r"\right)"
    return s


def base(x) -> str:
    """Base di una potenza: parentesi se non è un intero non negativo o un simbolo."""
    x = sp.simplify(x)
    if (x.is_Integer and x >= 0) or x.is_Symbol:
        return L(x)
    return r"\left(" + L(x) + r"\right)"


def numerico(m) -> np.ndarray | None:
    """Matrice/vettore sympy -> numpy float, oppure None se contiene parametri o complessi."""
    m = sp.Matrix(m)
    if m.free_symbols:
        return None
    try:
        a = np.array(m.evalf(), dtype=complex)
    except (TypeError, ValueError):
        return None
    if np.abs(a.imag).max(initial=0) > 1e-12:
        return None
    a = a.real.astype(float)
    return a[:, 0] if a.shape[1] == 1 else a


def parametri(*mats) -> set:
    s = set()
    for m in mats:
        s |= sp.Matrix(m).free_symbols
    return s


def nota_parametri(r: Risultato, *mats):
    p = parametri(*mats)
    if p:
        nomi = ", ".join(sorted(str(x) for x in p))
        r.testo(f"Ci sono parametri ({nomi}): il disegno compare solo con numeri.", TESTO2, "piccolo")


def nel_piano(n) -> bool:
    return n in (2, 3)


# ---------------------------------------------------------------- vettori

def somma(u: Oggetto, v: Oggetto) -> Risultato:
    a, b = u.valori, v.valori
    s = sp.simplify(a + b)
    r = Risultato(f"{u.nome} + {v.nome}", valore=s)
    r.titolo_sezione("Somma di vettori")
    r.testo("Si sommano le componenti nella stessa posizione.")
    passi = r",\ ".join(f"{L(x)} + {par(y)}" for x, y in zip(a, b))
    r.riga(F(rf"{u.nome} + {v.nome} = \left({passi}\right) = {tupla(s)}"), colore=VERDE)
    r.testo("Geometricamente: si attacca la coda di v alla punta di u (regola del parallelogramma).", TESTO2,
            "piccolo")
    nota_parametri(r, a, b)
    if nel_piano(a.rows) and numerico(s) is not None:
        r.scena = {"tipo": "somma", "u": numerico(a), "v": numerico(b), "r": numerico(s),
                   "nomi": (u.nome, v.nome)}
    return r


def combinazione(u: Oggetto, v: Oggetto, alfa, beta) -> Risultato:
    a, b = u.valori, v.valori
    s = sp.simplify(alfa * a + beta * b)
    r = Risultato(f"{alfa}·{u.nome} + {beta}·{v.nome}", valore=s)
    r.titolo_sezione("Combinazione lineare")
    r.testo("Prima si moltiplica ogni vettore per il suo coefficiente, poi si somma.")
    r.riga(F(rf"{par(alfa)}\,{u.nome} = {tupla(sp.simplify(alfa * a))}"), colore=VIOLA)
    r.riga(F(rf"{par(beta)}\,{v.nome} = {tupla(sp.simplify(beta * b))}"), colore=VIOLA)
    r.riga(F(rf"{par(alfa)}\,{u.nome} + {par(beta)}\,{v.nome} = {tupla(s)}"), colore=VERDE)
    nota_parametri(r, a, b, sp.Matrix([alfa, beta]))
    if nel_piano(a.rows) and numerico(s) is not None and not parametri(sp.Matrix([alfa, beta])):
        r.scena = {"tipo": "combinazione", "u": numerico(a), "v": numerico(b), "a": float(alfa), "b": float(beta),
                   "r": numerico(s), "nomi": (u.nome, v.nome)}
    return r


def multiplo(u: Oggetto, k) -> Risultato:
    a = u.valori
    s = sp.simplify(k * a)
    r = Risultato(f"{k}·{u.nome}", valore=s)
    r.titolo_sezione("Multiplo di un vettore")
    r.testo("Ogni componente si moltiplica per lo scalare.")
    passi = r",\ ".join(f"{par(k)} \\cdot {par(x)}" for x in a)
    r.riga(F(rf"{par(k)}\,{u.nome} = \left({passi}\right) = {tupla(s)}"), colore=VERDE)
    if k.is_number and k.is_real:
        if k < 0:
            r.testo("Lo scalare è negativo: il vettore cambia verso.", TESTO2, "piccolo")
        elif k == 0:
            r.testo("Lo scalare è 0: si ottiene il vettore nullo.", TESTO2, "piccolo")
    nota_parametri(r, a, sp.Matrix([k]))
    if nel_piano(a.rows) and numerico(s) is not None and not parametri(sp.Matrix([k])):
        r.scena = {"tipo": "multiplo", "u": numerico(a), "k": float(k), "r": numerico(s), "nomi": (u.nome,)}
    return r


def scalare(u: Oggetto, v: Oggetto) -> Risultato:
    a, b = u.valori, v.valori
    val = sp.simplify((a.T * b)[0])
    r = Risultato(f"⟨{u.nome}, {v.nome}⟩", valore=val)
    r.titolo_sezione("Prodotto scalare standard")
    r.testo("Si moltiplicano le componenti nella stessa posizione e si somma tutto.")
    termini = " + ".join(f"{par(x)} \\cdot {par(y)}" for x, y in zip(a, b))
    r.riga(F(rf"\langle {u.nome}, {v.nome}\rangle = {termini}"), colore=VERDE)
    prodotti = " + ".join(par(sp.simplify(x * y)) for x, y in zip(a, b))
    r.riga(F(rf"= {prodotti} = {L(val)}"), colore=VERDE)
    if val.is_number:
        if val > 0:
            r.testo("Positivo: l'angolo tra i due vettori è acuto.", VERDE)
        elif val == 0:
            r.testo("Zero: i due vettori sono ortogonali.", OCRA)
        else:
            r.testo("Negativo: l'angolo tra i due vettori è ottuso.", ROSSO)
    elif val.free_symbols:
        sol = sp.solve(sp.Eq(val, 0), list(val.free_symbols))
        if sol:
            r.testo(f"Sono ortogonali quando ⟨{u.nome}, {v.nome}⟩ = 0:", OCRA)
            r.riga(F(rf"{L(val)} = 0 \ \Rightarrow\ {L(sol)}"), colore=OCRA)
    nota_parametri(r, a, b)
    if nel_piano(a.rows) and numerico(a) is not None and numerico(b) is not None:
        r.scena = {"tipo": "scalare", "u": numerico(a), "v": numerico(b), "val": float(val), "nomi": (u.nome, v.nome)}
    return r


def norma(u: Oggetto) -> Risultato:
    a = u.valori
    q = sp.simplify((a.T * a)[0])
    n = sp.sqrt(q)
    r = Risultato(f"‖{u.nome}‖", valore=sp.simplify(n))
    r.titolo_sezione("Norma (lunghezza)")
    r.testo("È la radice del prodotto scalare del vettore con sé stesso (Pitagora).")
    quad = " + ".join(f"{base(x)}^2" for x in a)
    r.riga(F(rf"\|{u.nome}\| = \sqrt{{\langle {u.nome},{u.nome}\rangle}} = \sqrt{{{quad}}} = \sqrt{{{L(q)}}} = {L(n)}"),
           colore=VERDE)
    if q != 0 and q.is_number:
        vers = sp.simplify(a / n)
        r.testo("Versore (stessa direzione, lunghezza 1):", TESTO2)
        r.riga(F(rf"\frac{{{u.nome}}}{{\|{u.nome}\|}} = {tupla(vers)}"), colore=VIOLA)
    nota_parametri(r, a)
    if nel_piano(a.rows) and numerico(a) is not None:
        r.scena = {"tipo": "norma", "u": numerico(a), "val": float(n), "nomi": (u.nome,)}
    return r


def angolo(u: Oggetto, v: Oggetto) -> Risultato:
    a, b = u.valori, v.valori
    pv = sp.simplify((a.T * b)[0])
    na, nb = sp.sqrt(sp.simplify((a.T * a)[0])), sp.sqrt(sp.simplify((b.T * b)[0]))
    r = Risultato(f"angolo({u.nome}, {v.nome})")
    r.titolo_sezione("Angolo tra due vettori")
    if na == 0 or nb == 0:
        r.testo("Uno dei due vettori è nullo: l'angolo non è definito.", ROSSO)
        return r
    c = sp.simplify(pv / (na * nb))
    r.riga(F(r"\cos\theta = \frac{\langle u, v\rangle}{\|u\|\,\|v\|}"), colore=OCRA)
    r.riga(F(rf"\langle {u.nome},{v.nome}\rangle = {L(pv)},\quad \|{u.nome}\| = {L(na)},\quad \|{v.nome}\| = {L(nb)}"))
    r.riga(F(rf"\cos\theta = \frac{{{L(pv)}}}{{{L(na)} \cdot {L(nb)}}} = {L(c)}"), colore=VERDE)
    th = sp.simplify(sp.acos(c))
    r.valore = th
    if c.is_number:
        gradi = float(sp.N(th * 180 / sp.pi))
        r.riga(F(rf"\theta = {L(th)}"), T(f"  ≈ {gradi:.2f}°".replace(".", ",")), colore=VERDE)
    nota_parametri(r, a, b)
    if nel_piano(a.rows) and numerico(a) is not None and numerico(b) is not None:
        r.scena = {"tipo": "angolo", "u": numerico(a), "v": numerico(b), "nomi": (u.nome, v.nome)}
    return r


def proiezione(u: Oggetto, v: Oggetto) -> Risultato:
    a, b = u.valori, v.valori
    nb2 = sp.simplify((b.T * b)[0])
    r = Risultato(f"proiezione di {u.nome} su {v.nome}")
    r.titolo_sezione(f"Proiezione ortogonale di {u.nome} sulla retta di {v.nome}")
    if nb2 == 0:
        r.testo(f"{v.nome} è nullo: non individua una retta.", ROSSO)
        return r
    pv = sp.simplify((a.T * b)[0])
    k = sp.simplify(pv / nb2)
    p = sp.simplify(k * b)
    w = sp.simplify(a - p)
    r.valore = p
    r.riga(F(rf"\pi_{{{v.nome}}}({u.nome}) = \frac{{\langle {u.nome},{v.nome}\rangle}}{{\|{v.nome}\|^2}}\,{v.nome}"),
           colore=OCRA)
    r.riga(F(rf"= \frac{{{L(pv)}}}{{{L(nb2)}}}\,{tupla(b)} = {tupla(p)}"), colore=VERDE)
    r.testo("Il resto è ortogonale alla retta:")
    r.riga(F(rf"{u.nome} - \pi_{{{v.nome}}}({u.nome}) = {tupla(w)},\qquad "
             rf"\langle {tupla(w)}, {v.nome}\rangle = {L(sp.simplify((w.T * b)[0]))}"), colore=VIOLA)
    r.riga(F(rf"d({u.nome}, \mathrm{{Span}}({v.nome})) = \|{tupla(w)}\| = {L(sp.sqrt(sp.simplify((w.T * w)[0])))}"))
    r.riga(T("Errore tipico: dimenticare di dividere per "), F(rf"\|{v.nome}\|^2 = {L(nb2)}"),
           colore=ROSSO, stile="piccolo")
    nota_parametri(r, a, b)
    if nel_piano(a.rows) and numerico(a) is not None and numerico(b) is not None:
        r.scena = {"tipo": "proiezione", "u": numerico(a), "v": numerico(b), "p": numerico(p),
                   "nomi": (u.nome, v.nome)}
    return r


def vettoriale(u: Oggetto, v: Oggetto) -> Risultato:
    a, b = u.valori, v.valori
    c = sp.simplify(a.cross(b))
    r = Risultato(f"{u.nome} × {v.nome}", valore=c)
    r.titolo_sezione("Prodotto vettoriale (solo in R³)")
    r.testo("Si sviluppa il determinante formale lungo la prima riga:")
    r.riga(F(rf"{u.nome}\times {v.nome} = \left({L(a[1])}\cdot {par(b[2])} - {par(a[2])}\cdot {par(b[1])},\ "
             rf"{L(a[2])}\cdot {par(b[0])} - {par(a[0])}\cdot {par(b[2])},\ "
             rf"{L(a[0])}\cdot {par(b[1])} - {par(a[1])}\cdot {par(b[0])}\right)"))
    r.riga(F(rf"= {tupla(c)}"), colore=VERDE)
    r.testo("Controllo: il risultato è ortogonale a entrambi.")
    r.riga(F(rf"\langle {u.nome}\times {v.nome}, {u.nome}\rangle = {L((c.T * a)[0])},\quad "
             rf"\langle {u.nome}\times {v.nome}, {v.nome}\rangle = {L((c.T * b)[0])}"), colore=VIOLA)
    area = sp.sqrt(sp.simplify((c.T * c)[0]))
    r.riga(T("La norma è l'area del parallelogramma: "), F(rf"\|{u.nome}\times {v.nome}\| = {L(area)}"), colore=OCRA)
    if c == sp.zeros(3, 1):
        r.testo("Risultato nullo: i due vettori sono paralleli.", ROSSO)
    nota_parametri(r, a, b)
    if numerico(a) is not None and numerico(b) is not None:
        r.scena = {"tipo": "vettoriale", "u": numerico(a), "v": numerico(b), "r": numerico(c),
                   "nomi": (u.nome, v.nome)}
    return r


# ---------------------------------------------------------------- matrici

def _scena_colonne_di(r: Risultato, Mx, nome):
    """Disegna le colonne del risultato quando è una matrice numerica con 2 o 3 righe."""
    Mn = numerico(Mx)
    if Mn is not None and Mn.ndim == 2 and nel_piano(Mx.rows):
        r.scena = {"tipo": "matrice", "A": Mn, "nomi": (nome,)}


def somma_matrici(A: Oggetto, B: Oggetto) -> Risultato:
    s = sp.simplify(A.valori + B.valori)
    r = Risultato(f"{A.nome} + {B.nome}", valore=s)
    r.titolo_sezione("Somma di matrici")
    r.testo("Stesse dimensioni; si sommano gli elementi nella stessa posizione.")
    r.riga(F(f"{A.nome} + {B.nome} = "), M(A.valori), F("+"), M(B.valori), F("="), M(s), colore=VERDE)
    _scena_colonne_di(r, s, f"{A.nome}+{B.nome}")
    return r


def multiplo_matrice(A: Oggetto, k) -> Risultato:
    s = sp.simplify(k * A.valori)
    r = Risultato(f"{k}·{A.nome}", valore=s)
    r.titolo_sezione("Multiplo di una matrice")
    r.testo("Ogni elemento si moltiplica per lo scalare.")
    r.riga(F(rf"{par(k)}\,{A.nome} = {par(k)}\cdot"), M(A.valori), F("="), M(s), colore=VERDE)
    _scena_colonne_di(r, s, f"{k}{A.nome}")
    return r


def trasposta(A: Oggetto) -> Risultato:
    t = A.valori.T
    m, n = A.valori.shape
    r = Risultato(f"{A.nome}ᵀ", valore=t)
    r.titolo_sezione("Trasposta")
    r.testo(f"Le righe diventano colonne: da {m}×{n} a {n}×{m}.")
    r.riga(F(f"{A.nome} = "), M(A.valori), F(rf"\qquad {A.nome}^T = "), M(t), colore=VERDE)
    if m == n:
        if sp.simplify(t - A.valori) == sp.zeros(m, n):
            r.testo(f"{A.nome}ᵀ = {A.nome}: la matrice è simmetrica.", OCRA)
        elif sp.simplify(t + A.valori) == sp.zeros(m, n):
            r.testo(f"{A.nome}ᵀ = −{A.nome}: la matrice è antisimmetrica.", OCRA)
    r.testo("Regola utile: (AB)ᵀ = BᵀAᵀ, con l'ordine invertito.", TESTO2, "piccolo")
    _scena_colonne_di(r, t, f"{A.nome}ᵀ")
    return r


def prodotto_mv(A: Oggetto, v: Oggetto) -> Risultato:
    Am, x = A.valori, v.valori
    m, n = Am.shape
    s = sp.simplify(Am * x)
    r = Risultato(f"{A.nome}·{v.nome}", valore=s)
    r.titolo_sezione("Matrice per vettore")
    r.testo(f"{A.nome} è {m}×{n} e {v.nome} ha {n} componenti: il risultato ha {m} componenti.")
    r.testo("Lettura per colonne: è la combinazione delle colonne con i coefficienti di " + v.nome + ".", OCRA)
    pezzi = [F(f"{A.nome}{v.nome} = ")]
    for j in range(n):
        if j:
            pezzi.append(F("+"))
        pezzi += [F(par(x[j])), M(Am[:, j])]
    pezzi += [F("="), M(s)]
    r.riga(*pezzi, colore=VERDE)
    r.testo("Lettura per righe: ogni componente è riga · vettore.", OCRA)
    for i in range(min(m, 6)):
        termini = " + ".join(f"{par(Am[i, j])}\\cdot {par(x[j])}" for j in range(n))
        r.riga(F(rf"({A.nome}{v.nome})_{{{i + 1}}} = {termini} = {L(s[i])}"), stile="piccolo")
    nota_parametri(r, Am, x)
    An, xn = numerico(Am), numerico(x)
    if An is not None and xn is not None:
        if m == n and nel_piano(n):
            r.scena = {"tipo": "trasforma", "A": An, "v": xn, "nomi": (A.nome, v.nome)}
        elif nel_piano(m):
            r.scena = {"tipo": "colonne", "A": An, "v": xn, "nomi": (A.nome, v.nome)}
    return r


def prodotto_mm(A: Oggetto, B: Oggetto) -> Risultato:
    Am, Bm = A.valori, B.valori
    m, n = Am.shape
    p = Bm.shape[1]
    C = sp.simplify(Am * Bm)
    r = Risultato(f"{A.nome}·{B.nome}", valore=C)
    r.titolo_sezione("Prodotto riga per colonna")
    r.testo(f"({m}×{n}) · ({n}×{p}) = {m}×{p}. L'elemento (i, j) è la riga i di {A.nome} per la colonna j di {B.nome}.")
    mostrati = 0
    for i in range(m):
        for j in range(p):
            if mostrati == 9:
                r.testo("… gli altri elementi si calcolano allo stesso modo.", TESTO2, "piccolo")
                break
            termini = " + ".join(f"{par(Am[i, k])}\\cdot {par(Bm[k, j])}" for k in range(n))
            r.riga(F(rf"c_{{{i + 1}{j + 1}}} = {termini} = {L(C[i, j])}"), stile="piccolo")
            mostrati += 1
        else:
            continue
        break
    r.riga(F(f"{A.nome}{B.nome} = "), M(Am), M(Bm), F("="), M(C), colore=VERDE)
    if m == n == p:
        D = sp.simplify(Bm * Am)
        if sp.simplify(D - C) == sp.zeros(n, n):
            r.testo(f"Qui {B.nome}{A.nome} = {A.nome}{B.nome}: le due matrici commutano (caso raro).", OCRA)
        else:
            r.testo(f"Attenzione: {B.nome}{A.nome} è diversa, il prodotto non è commutativo.", ROSSO)
            r.riga(F(f"{B.nome}{A.nome} = "), M(D), colore=GRIGIO, stile="piccolo")
        An, Bn = numerico(Am), numerico(Bm)
        if An is not None and Bn is not None and nel_piano(n):
            r.scena = {"tipo": "composizione", "A": An, "B": Bn, "nomi": (A.nome, B.nome)}
    return r


def _miglior_linea(Am):
    """Riga o colonna con più zeri, per lo sviluppo di Laplace."""
    n = Am.rows
    best = ("riga", 0, -1)
    for i in range(n):
        z = sum(1 for j in range(n) if Am[i, j] == 0)
        if z > best[2]:
            best = ("riga", i, z)
    for j in range(n):
        z = sum(1 for i in range(n) if Am[i, j] == 0)
        if z > best[2]:
            best = ("colonna", j, z)
    return best[0], best[1]


def determinante(A: Oggetto) -> Risultato:
    Am = A.valori
    n = Am.rows
    d = sp.factor(sp.simplify(Am.det()))
    r = Risultato(f"det {A.nome}", valore=d)
    r.titolo_sezione(f"Determinante di una matrice {n}×{n}")
    if n == 1:
        r.riga(F(rf"\det {A.nome} = {L(Am[0, 0])}"), colore=VERDE)
    elif n == 2:
        a, b, c, e = Am
        r.riga(F(rf"\det {A.nome} = ad - bc = {par(a)}\cdot {par(e)} - {par(b)}\cdot {par(c)} = {L(d)}"), colore=VERDE)
    else:
        tipo, k = _miglior_linea(Am)
        r.testo(f"Sviluppo di Laplace lungo la {tipo} {k + 1} (quella con più zeri):", OCRA)
        termini, valori = [], []
        for t in range(n):
            i, j = (k, t) if tipo == "riga" else (t, k)
            a = Am[i, j]
            if a == 0:
                continue
            minore = Am.copy()
            minore.row_del(i)
            minore.col_del(j)
            segno = "+" if (i + j) % 2 == 0 else "-"
            dm = sp.simplify(minore.det())
            r.riga(F(rf"{segno}\,{par(a)}\cdot\det"), M(minore), F(rf"= {segno}\,{par(a)}\cdot {par(dm)}"),
                   stile="piccolo")
            termini.append(sp.simplify((1 if segno == "+" else -1) * a * dm))
        somma_t = " + ".join(par(x) for x in termini) if termini else "0"
        r.riga(F(rf"\det {A.nome} = {somma_t} = {L(d)}"), colore=VERDE)
    if d.is_number:
        if d != 0:
            r.testo(f"det ≠ 0: {A.nome} è invertibile e ha rango {n}.", VERDE)
            r.riga(F(rf"|\det {A.nome}| = {L(sp.Abs(d))}"),
                   T(" è il fattore di cui cambia " + ("l'area." if n == 2 else "il volume.")), colore=OCRA)
            if d < 0:
                r.testo("Il segno negativo dice che l'orientamento si rovescia.", TESTO2, "piccolo")
        else:
            r.testo(f"det = 0: {A.nome} non è invertibile, le colonne sono dipendenti.", ROSSO)
    elif d.free_symbols:
        sym = sorted(d.free_symbols, key=str)
        sol = sp.solve(sp.Eq(d, 0), sym[0]) if len(sym) == 1 else []
        if sol:
            valori = ", ".join(L(x) for x in sol)
            r.riga(F(rf"\det {A.nome} = 0 \Leftrightarrow {L(sym[0])} \in \{{{valori}\}}"), colore=ROSSO)
            r.testo("Per questi valori la matrice non è invertibile: vanno studiati a parte.", ROSSO, "piccolo")
    An = numerico(Am)
    if An is not None and nel_piano(n):
        r.scena = {"tipo": "determinante", "A": An, "det": float(d), "nomi": (A.nome,)}
    return r


# ---------------------------------------------------------------- Gauss

def _coeff_riga(k) -> str:
    """Testo di «− k·R_p» in una mossa di riga."""
    k = sp.simplify(k)
    if k.is_number and k.is_real and k < 0:
        segno, k = "+", -k
    else:
        segno = "-"
    if k == 1:
        return f"{segno} "
    if isinstance(k, sp.Add):
        return rf"{segno} \left({L(k)}\right)"
    return f"{segno} {L(k)}\\,"


def _scegli_pivot(Mx, r, c, righe):
    cand = [i for i in range(r, righe) if sp.simplify(Mx[i, c]) != 0]
    if not cand:
        return None, False
    numerici = [i for i in cand if Mx[i, c].is_number]
    if numerici:
        uno = [i for i in numerici if abs(Mx[i, c]) == 1]
        return (uno or numerici)[0], False
    return cand[0], True


def riduci(Mx: sp.Matrix, ris: Risultato, barra=None, jordan=False, fino_a=None):
    """Riduzione a scala (o a scala ridotta con jordan=True) registrando i passaggi.
    fino_a: le colonne dopo questo indice non diventano pivot (serve per [A | I])."""
    Mx = sp.Matrix(Mx)
    righe, colonne = Mx.shape
    limite = colonne if fino_a is None else fino_a
    r, pivots = 0, []
    for c in range(limite):
        if r == righe:
            break
        p, simbolico = _scegli_pivot(Mx, r, c, righe)
        if p is None:
            continue
        if simbolico:
            ris.riga(T("Il pivot contiene un parametro: suppongo "), F(rf"{L(Mx[p, c])} \neq 0"),
                     T(". Il caso = 0 va studiato a parte!"), colore=ROSSO, stile="piccolo")
        mosse = []
        if p != r:
            Mx.row_swap(p, r)
            mosse.append(rf"R_{{{r + 1}}} \leftrightarrow R_{{{p + 1}}}")
        piv = Mx[r, c]
        if jordan and piv != 1:
            Mx[r, :] = (Mx[r, :] / piv).applyfunc(sp.simplify)
            mosse.append(rf"R_{{{r + 1}}} \leftarrow R_{{{r + 1}}} / {par(piv)}")
            piv = sp.Integer(1)
        bersagli = [i for i in range(righe) if i != r] if jordan else range(r + 1, righe)
        for i in bersagli:
            if sp.simplify(Mx[i, c]) == 0:
                continue
            k = sp.simplify(Mx[i, c] / piv)
            Mx[i, :] = (Mx[i, :] - k * Mx[r, :]).applyfunc(sp.simplify)
            mosse.append(rf"R_{{{i + 1}}} \leftarrow R_{{{i + 1}}} {_coeff_riga(k)}R_{{{r + 1}}}")
        if mosse:
            ris.riga(F(r",\ \ ".join(mosse)), colore=OCRA, stile="piccolo")
            ris.riga(F(r"\rightarrow"), M(Mx.copy(), barra))
        pivots.append((r, c))
        r += 1
    return Mx, pivots


def gauss(A: Oggetto) -> Risultato:
    Am = A.valori
    r = Risultato(f"Gauss su {A.nome}")
    r.titolo_sezione("Riduzione a scala con Gauss")
    r.testo("Mosse lecite: scambiare due righe, sommare a una riga un multiplo di un'altra.")
    r.riga(F(f"{A.nome} = "), M(Am))
    S, piv = riduci(Am, r)
    rango = len(piv)
    r.valore = rango
    r.titolo_sezione("Risultato")
    r.riga(T("Forma a scala: "), M(S), colore=VERDE)
    if piv:
        r.testo("Pivot nelle colonne " + ", ".join(str(c + 1) for _, c in piv) + ".")
    r.riga(F(rf"\mathrm{{rg}}({A.nome}) = {rango}"), T("  (numero di pivot = righe non nulle)"), colore=VERDE)
    m, n = Am.shape
    r.testo(f"Colonne {', '.join(str(c + 1) for _, c in piv) or '—'}: una base dello spazio delle colonne "
            f"(Im) si prende dalla matrice originale. dim ker = {n} − {rango} = {n - rango}.", TESTO2, "piccolo")
    return r


def inversa(A: Oggetto) -> Risultato:
    Am = A.valori
    n = Am.rows
    d = sp.simplify(Am.det())
    r = Risultato(f"{A.nome}⁻¹")
    r.titolo_sezione("Inversa con Gauss-Jordan")
    r.riga(F(rf"\det {A.nome} = {L(d)}"), colore=OCRA)
    if d == 0:
        r.testo(f"det = 0: {A.nome} non è invertibile.", ROSSO)
        return r
    if d.free_symbols:
        r.riga(T(f"{A.nome} è invertibile solo dove "), F(rf"{L(d)} \neq 0"), colore=ROSSO, stile="piccolo")
    r.testo("Si riduce [A | I] fino ad avere I a sinistra: a destra resta A⁻¹.")
    aum = Am.row_join(sp.eye(n))
    r.riga(M(aum, n))
    R, _ = riduci(aum, r, barra=n, jordan=True, fino_a=n)
    inv = sp.simplify(R[:, n:])
    r.valore = inv
    r.riga(F(rf"{A.nome}^{{-1}} = "), M(inv), colore=VERDE)
    r.riga(T("Controllo: "), F(rf"{A.nome}\,{A.nome}^{{-1}} = "), M(sp.simplify(Am * inv)), colore=VIOLA)
    if n == 2:
        a, b, c, e = Am
        r.testo("Per le 2×2 c'è la scorciatoia:", TESTO2, "piccolo")
        r.riga(F(r"A^{-1} = \frac{1}{ad-bc}"), M(sp.Matrix([[e, -b], [-c, a]])), stile="piccolo")
    An, In = numerico(Am), numerico(inv)
    if An is not None and In is not None and nel_piano(n):
        r.scena = {"tipo": "inversa", "A": An, "Ainv": In, "nomi": (A.nome,)}
    return r


def sistema(A: Oggetto, b: Oggetto) -> Risultato:
    Am, bv = A.valori, b.valori
    m, n = Am.shape
    r = Risultato(f"{A.nome}x = {b.nome}")
    r.titolo_sezione(f"Sistema lineare: {m} equazioni, {n} incognite")
    xs = sp.symbols(f"x1:{n + 1}") if n > 3 else sp.symbols("x y z")[:n]
    for i in range(m):
        eq = sum(Am[i, j] * xs[j] for j in range(n))
        r.riga(F(rf"{L(eq)} = {L(bv[i])}"), stile="piccolo")
    aum = Am.row_join(bv)
    r.testo("Matrice completa [A | b] e riduzione:")
    r.riga(M(aum, n))
    S, piv = riduci(aum, r, barra=n)
    rA = sum(1 for _, c in piv if c < n)
    rAb = len(piv)
    r.titolo_sezione("Rouché-Capelli")
    r.riga(F(rf"\mathrm{{rg}}(A) = {rA},\qquad \mathrm{{rg}}(A\,|\,b) = {rAb}"), colore=OCRA)
    if rA < rAb:
        r.testo("I ranghi sono diversi: il sistema è impossibile (nessuna soluzione).", ROSSO)
        sol_tipo = "nessuna"
    elif rA == n:
        r.testo(f"rg = {n} = numero di incognite: una sola soluzione.", VERDE)
        sol_tipo = "unica"
    else:
        r.testo(f"rg = {rA} < {n}: infinite soluzioni con {n - rA} parametri liberi.", VERDE)
        sol_tipo = "infinite"
    if sol_tipo != "nessuna":
        sol = sp.linsolve((Am, bv), *xs)
        for s in sol:
            liberi = sorted(set().union(*(sp.sympify(x).free_symbols for x in s)) & set(xs), key=str)
            nomi_par = sp.symbols("t s u v w")[:len(liberi)]
            s = [sp.sympify(x).subs(dict(zip(liberi, nomi_par))) for x in s]
            r.riga(F(rf"\left({', '.join(L(x) for x in xs)}\right) = {tupla(s)}"), colore=VERDE)
            if liberi:
                r.testo("con " + ", ".join(str(p) for p in nomi_par) + " ∈ ℝ liberi.", TESTO2, "piccolo")
    nota_parametri(r, Am, bv)
    An, bn = numerico(Am), numerico(bv)
    if An is not None and bn is not None and n in (2, 3) and m <= 6:
        r.scena = {"tipo": "sistema", "A": An, "b": bn, "esito": sol_tipo}
        if sol_tipo == "unica":
            r.scena["x"] = numerico(sp.Matrix(list(sp.linsolve((Am, bv), *xs))[0]))
    return r


# ---------------------------------------------------------------- vista di un oggetto

def descrivi(o: Oggetto) -> Risultato:
    v = o.valori
    r = Risultato(o.nome)
    if o.tipo == "vettore":
        r.titolo_sezione(f"Vettore {o.nome} di R{_apice(v.rows)}")
        r.riga(F(f"{o.nome} = {tupla(v)}"), colore=VIOLA)
        r.testo(f"Ha {v.rows} componenti: è un elemento di R{_apice(v.rows)}.")
        if v.rows == 2:
            r.testo("Si disegna come freccia dall'origine al punto (x, y).", TESTO2, "piccolo")
        elif v.rows == 3:
            r.testo("Si disegna nello spazio: trascina il grafico per ruotarlo.", TESTO2, "piccolo")
        else:
            r.testo("Con più di 3 componenti non si disegna: restano i conti.", TESTO2, "piccolo")
        vn = numerico(v)
        if vn is not None and nel_piano(v.rows):
            r.scena = {"tipo": "vettore", "v": vn, "nomi": (o.nome,)}
    else:
        m, n = v.shape
        r.titolo_sezione(f"Matrice {o.nome} di tipo {m}×{n}")
        r.riga(F(f"{o.nome} = "), M(v), colore=VERDE)
        r.testo(f"{m} righe e {n} colonne. Come applicazione lineare va da R{_apice(n)} a R{_apice(m)}: "
                f"x ↦ {o.nome}x.")
        r.testo("Le colonne sono le immagini dei vettori della base canonica.", OCRA)
        if m == n:
            r.testo("È quadrata: ha senso parlare di determinante e inversa.", TESTO2, "piccolo")
        An = numerico(v)
        if An is not None and nel_piano(m):
            r.scena = {"tipo": "matrice", "A": An, "nomi": (o.nome,)}
    return r


def _apice(n):
    return str(n).translate(str.maketrans("0123456789", "⁰¹²³⁴⁵⁶⁷⁸⁹"))


# ---------------------------------------------------------------- elenco operazioni

@dataclass
class Operazione:
    nome: str
    gruppo: str
    operandi: tuple          # ("vettore", "vettore") ...
    funzione: object
    scalari: tuple = ()      # nomi dei coefficienti da chiedere (es. ("k",))
    controllo: object = None  # f(*oggetti) -> messaggio d'errore o None
    etichette: tuple = ()     # cosa scrivere davanti a ogni operando nella barra (facoltativo)


def _stessa_n(u, v):
    if u.valori.rows != v.valori.rows:
        return f"{u.nome} ha {u.valori.rows} componenti e {v.nome} ne ha {v.valori.rows}: servono uguali."
    return None


def _r3(u, v):
    e = _stessa_n(u, v)
    if e:
        return e
    return None if u.valori.rows == 3 else "Il prodotto vettoriale esiste solo in R³ (n_v = 3)."


def _quadrata(A):
    m, n = A.valori.shape
    return None if m == n else f"{A.nome} è {m}×{n}: serve una matrice quadrata."


def _stesse_dim(A, B):
    return None if A.valori.shape == B.valori.shape else (
        f"{A.nome} è {A.valori.rows}×{A.valori.cols} e {B.nome} è {B.valori.rows}×{B.valori.cols}: servono uguali.")


def _mv(A, v):
    n = A.valori.cols
    return None if v.valori.rows == n else (
        f"{A.nome} ha {n} colonne, quindi {v.nome} deve avere {n} componenti (ne ha {v.valori.rows}).")


def _mm(A, B):
    return None if A.valori.cols == B.valori.rows else (
        f"Colonne di {A.nome} ({A.valori.cols}) ≠ righe di {B.nome} ({B.valori.rows}): il prodotto non esiste.")


def _sist(A, b):
    m = A.valori.rows
    return None if b.valori.rows == m else f"{A.nome} ha {m} righe, quindi {b.nome} deve avere {m} componenti."


OPERAZIONI = [
    Operazione("u + v", "Vettori", ("vettore", "vettore"), somma, controllo=_stessa_n),
    Operazione("k · u", "Vettori", ("vettore",), multiplo, scalari=("k",)),
    Operazione("α·u + β·v", "Vettori", ("vettore", "vettore"), combinazione, scalari=("α", "β"),
               controllo=_stessa_n),
    Operazione("prodotto scalare ⟨u, v⟩", "Vettori", ("vettore", "vettore"), scalare, controllo=_stessa_n),
    Operazione("norma ‖u‖", "Vettori", ("vettore",), norma),
    Operazione("angolo tra u e v", "Vettori", ("vettore", "vettore"), angolo, controllo=_stessa_n),
    Operazione("proiezione di u su v", "Vettori", ("vettore", "vettore"), proiezione, controllo=_stessa_n),
    Operazione("prodotto vettoriale u × v", "Vettori", ("vettore", "vettore"), vettoriale, controllo=_r3),
    Operazione("A + B", "Matrici", ("matrice", "matrice"), somma_matrici, controllo=_stesse_dim),
    Operazione("k · A", "Matrici", ("matrice",), multiplo_matrice, scalari=("k",)),
    Operazione("trasposta Aᵀ", "Matrici", ("matrice",), trasposta),
    Operazione("matrice per vettore A·v", "Matrici", ("matrice", "vettore"), prodotto_mv, controllo=_mv),
    Operazione("prodotto A·B", "Matrici", ("matrice", "matrice"), prodotto_mm, controllo=_mm),
    Operazione("determinante", "Matrici", ("matrice",), determinante, controllo=_quadrata),
    Operazione("inversa A⁻¹", "Matrici", ("matrice",), inversa, controllo=_quadrata),
    Operazione("Gauss e rango", "Matrici", ("matrice",), gauss),
    Operazione("sistema A·x = b", "Matrici", ("matrice", "vettore"), sistema, controllo=_sist),
]

# §16: definite in autovalori.py, che usa le funzioni di questo modulo
from .autovalori import autovalori, diagonalizza  # noqa: E402

def _basi(A, PB, PC):
    m, n = A.valori.shape
    for P, k, cosa in ((PB, n, "dominio"), (PC, m, "codominio")):
        if P.valori.shape != (k, k):
            return f"{P.nome} deve essere {k}×{k}: le sue colonne sono una base del {cosa} (R{_apice(k)})."
    return None


def _cambio(A, P):
    e = _quadrata(A)
    if e:
        return e
    return None if P.valori.shape == A.valori.shape else f"{P.nome} deve avere le stesse dimensioni di {A.nome}."


from .applicazioni import cambio_base, matrice_basi, nucleo_immagine  # noqa: E402

OPERAZIONI += [
    Operazione("nucleo, immagine, rango", "Applicazioni lineari", ("matrice",), nucleo_immagine),
    Operazione("matrice nelle basi B, C", "Applicazioni lineari", ("matrice", "matrice", "matrice"), matrice_basi,
               controllo=_basi, etichette=("f con matrice", "base B (colonne)", "base C (colonne)")),
    Operazione("cambio di base P⁻¹AP", "Applicazioni lineari", ("matrice", "matrice"), cambio_base,
               controllo=_cambio, etichette=("su la matrice", "base (colonne di)")),
]

def _sim(A):
    e = _quadrata(A)
    if e:
        return e
    return None if A.valori == A.valori.T else f"{A.nome} non è simmetrica: serve A = Aᵀ."


def _gram(v, G, w):
    n = G.valori.rows
    if G.valori.shape != (n, n):
        return f"{G.nome} deve essere quadrata."
    if v.valori.rows != n or w.valori.rows != n:
        return f"{v.nome} e {w.nome} devono avere {n} componenti, come le righe di {G.nome}."
    return None


def _proj_w(v, W):
    return None if v.valori.rows == W.valori.rows else (
        f"{v.nome} ha {v.valori.rows} componenti, le colonne di {W.nome} ne hanno {W.valori.rows}.")


OPERAZIONI += [
    Operazione("autovalori e autospazi", "Autovalori", ("matrice",), autovalori, controllo=_quadrata),
    Operazione("diagonalizzazione (P, D)", "Autovalori", ("matrice",), diagonalizza, controllo=_quadrata),
]


# §17: definite in euclidei.py
from .euclidei import forma_da_polinomio, forma_quadratica, gram_schmidt, prodotto_gram, proiezione_w, \
    spettrale  # noqa: E402

OPERAZIONI += [
    Operazione("Gram-Schmidt sulle colonne", "Spazi euclidei", ("matrice",), gram_schmidt,
               etichette=("colonne di",)),
    Operazione("proiezione di v su W", "Spazi euclidei", ("vettore", "matrice"), proiezione_w, controllo=_proj_w,
               etichette=("proietta", "su W = Span delle colonne di")),
    Operazione("prodotto scalare con G", "Spazi euclidei", ("vettore", "matrice", "vettore"), prodotto_gram,
               controllo=_gram, etichette=("⟨", ", G =", ","), ),
    Operazione("teorema spettrale (Q ortogonale)", "Spazi euclidei", ("matrice",), spettrale, controllo=_sim),
    Operazione("forma quadratica da matrice", "Spazi euclidei", ("matrice",), forma_quadratica, controllo=_sim),
    Operazione("forma quadratica da polinomio", "Spazi euclidei", (), forma_da_polinomio, scalari=("q",)),
]


# §02, §14 e §07–§10: definite in geometria.py
from .geometria import (cartesiane, coordinate, distanza_punto_piano, distanza_punto_retta, due_rette,  # noqa: E402
                        grassmann, indipendenza, piano_tre_punti, retta)


def _stesse_n(*o):
    n = o[0].valori.rows
    for x in o[1:]:
        if x.valori.rows != n:
            return f"{o[0].nome} e {x.nome} devono avere lo stesso numero di componenti."
    return None


def _r3_tutti(*o):
    return _stesse_n(*o) or (None if o[0].valori.rows == 3 else "Serve R³ (n_v = 3).")


def _stesse_righe(U, W):
    return None if U.valori.rows == W.valori.rows else f"{U.nome} e {W.nome} devono avere lo stesso numero di righe."


OPERAZIONI += [
    Operazione("retta per P con direzione d", "Rette e piani", ("vettore", "vettore"), retta, controllo=_stesse_n,
               etichette=("punto P", "direzione d")),
    Operazione("piano per tre punti", "Rette e piani", ("vettore", "vettore", "vettore"), piano_tre_punti,
               controllo=_r3_tutti, etichette=("P", "Q", "R")),
    Operazione("distanza punto-piano", "Rette e piani", ("vettore", "vettore", "vettore"), distanza_punto_piano,
               controllo=_stesse_n, etichette=("punto", "piano per", "normale n")),
    Operazione("distanza punto-retta", "Rette e piani", ("vettore", "vettore", "vettore"), distanza_punto_retta,
               controllo=_stesse_n, etichette=("punto", "retta per", "direzione")),
    Operazione("posizione di due rette", "Rette e piani", ("vettore",) * 4, due_rette, controllo=_stesse_n,
               etichette=("r₁: P₁", "d₁", "r₂: P₂", "d₂")),
    Operazione("indipendenza e base delle colonne", "Sottospazi", ("matrice",), indipendenza,
               etichette=("colonne di",)),
    Operazione("equazioni cartesiane di Span", "Sottospazi", ("matrice",), cartesiane, etichette=("colonne di",)),
    Operazione("coordinate in una base", "Sottospazi", ("vettore", "matrice"), coordinate,
               controllo=lambda v, B: _mv(B, v),
               etichette=("vettore", "base (colonne di)")),
    Operazione("somma e intersezione (Grassmann)", "Sottospazi", ("matrice", "matrice"), grassmann,
               controllo=_stesse_righe, etichette=("U = colonne di", "W = colonne di")),
]

# §19: definite in quadriche.py
from .quadriche import conica, quadrica3, quadrica_da_matrice  # noqa: E402

OPERAZIONI += [
    Operazione("conica da equazione", "Coniche e quadriche", (), conica, scalari=("q(x,y)",)),
    Operazione("quadrica in R³ da equazione", "Coniche e quadriche", (), quadrica3, scalari=("q(x,y,z)",)),
    Operazione("quadrica dalla matrice completa A'", "Coniche e quadriche", ("matrice",), quadrica_da_matrice,
               etichette=("A' =",)),
]


# Operazioni aggiunte in extra.py
from .extra import (appartenenza_span, cauchy_schwarz, complemento_ortogonale, completamento_base,  # noqa: E402
                    decomposizione_spettrale, due_piani, matrice_ortogonale, matrice_proiezione,
                    polinomio_caratteristico, retta_piano, riflessione, rotazione, sistema_parametro)

OPERAZIONI += [
    Operazione("complemento ortogonale W⊥", "Extra", ("matrice",), complemento_ortogonale,
               etichette=("W = Span delle colonne di",)),
    Operazione("matrice di proiezione P", "Extra", ("matrice",), matrice_proiezione,
               etichette=("su W = Span delle colonne di",)),
    Operazione("decomposizione spettrale Σ λᵢPᵢ", "Extra", ("matrice",), decomposizione_spettrale, controllo=_sim),
    Operazione("matrice ortogonale? (QᵀQ = I)", "Extra", ("matrice",), matrice_ortogonale, controllo=_quadrata),
    Operazione("riflessione di v rispetto a W", "Extra", ("vettore", "matrice"), riflessione, controllo=_proj_w,
               etichette=("rifletti", "rispetto a W = Span delle colonne di")),
    Operazione("rotazione attorno a un asse in R³", "Extra", ("vettore", "vettore", "vettore"), rotazione,
               scalari=("θ",), controllo=_r3_tutti, etichette=("asse per P =", "direzione d =", "ruota v =")),
    Operazione("Cauchy-Schwarz e triangolare", "Extra", ("vettore", "vettore"), cauchy_schwarz,
               controllo=_stessa_n),
    Operazione("v appartiene a Span(A)?", "Extra", ("vettore", "matrice"), appartenenza_span, controllo=_proj_w,
               etichette=("v =", "Span delle colonne di")),
    Operazione("completamento a una base di Rⁿ", "Extra", ("matrice",), completamento_base,
               etichette=("parti dalle colonne di",)),
    Operazione("sistema con parametro (Rouché)", "Extra", ("matrice", "vettore"), sistema_parametro,
               controllo=_sist),
    Operazione("retta e piano in R³", "Extra", ("vettore", "vettore", "vettore", "vettore"), retta_piano,
               controllo=_r3_tutti, etichette=("retta per P =", "direzione d =", "piano per Q =", "normale N =")),
    Operazione("due piani in R³", "Extra", ("vettore", "vettore", "vettore", "vettore"), due_piani,
               controllo=_r3_tutti, etichette=("Q₁ =", "N₁ =", "Q₂ =", "N₂ =")),
    Operazione("polinomio caratteristico e traccia", "Extra", ("matrice",), polinomio_caratteristico,
               controllo=_quadrata),
]


# Ordine di studio: prima le operazioni di base, poi un gruppo per capitolo della guida.
# Ogni nuova operazione va aggiunta qui sotto, altrimenti l'app non parte.
ORDINE = [
    ("Basi: vettori e matrici", ["u + v", "k · u", "α·u + β·v", "A + B", "k · A", "trasposta Aᵀ",
                                 "matrice per vettore A·v", "prodotto A·B", "determinante",
                                 "Gauss e rango", "inversa A⁻¹"]),
    ("Sistemi lineari (cap. 1)", ["sistema A·x = b", "sistema con parametro (Rouché)"]),
    ("Rette e piani (cap. 0 e 2.7)", ["retta per P con direzione d", "piano per tre punti",
                                       "posizione di due rette", "retta e piano in R³", "due piani in R³"]),
    ("Sottospazi (cap. 2)", ["indipendenza e base delle colonne", "v appartiene a Span(A)?",
                              "completamento a una base di Rⁿ", "coordinate in una base",
                              "equazioni cartesiane di Span", "somma e intersezione (Grassmann)"]),
    ("Applicazioni lineari (cap. 3)", ["nucleo, immagine, rango", "matrice nelle basi B, C",
                                        "cambio di base P⁻¹AP"]),
    ("Autovalori (cap. 4)", ["polinomio caratteristico e traccia", "autovalori e autospazi",
                           "diagonalizzazione (P, D)"]),
    ("Spazi euclidei (cap. 5)", ["prodotto scalare ⟨u, v⟩", "norma ‖u‖", "angolo tra u e v",
                                  "proiezione di u su v", "prodotto vettoriale u × v",
                                  "prodotto scalare con G", "Gram-Schmidt sulle colonne",
                                  "complemento ortogonale W⊥", "matrice di proiezione P", "proiezione di v su W",
                                  "riflessione di v rispetto a W", "Cauchy-Schwarz e triangolare",
                                  "distanza punto-piano", "distanza punto-retta",
                                  "teorema spettrale (Q ortogonale)", "decomposizione spettrale Σ λᵢPᵢ",
                                  "matrice ortogonale? (QᵀQ = I)", "rotazione attorno a un asse in R³",
                                  "forma quadratica da matrice",
                                  "forma quadratica da polinomio"]),
    ("Coniche e quadriche (cap. 6)", ["conica da equazione", "quadrica in R³ da equazione",
                                       "quadrica dalla matrice completa A'"]),
]


def _ordina():
    per_nome = {op.nome: op for op in OPERAZIONI}
    nuove = []
    for gruppo, nomi in ORDINE:
        for nome in nomi:
            op = per_nome.pop(nome)
            op.gruppo = gruppo
            nuove.append(op)
    if per_nome:
        raise ValueError(f"Operazioni non presenti in ORDINE: {sorted(per_nome)}")
    OPERAZIONI[:] = nuove


_ordina()


def esegui(op: Operazione, oggetti: list, scalari: list) -> Risultato:
    """Controlla le dimensioni ed esegue. Gli errori diventano un Risultato con una riga rossa."""
    if op.controllo:
        err = op.controllo(*oggetti)
        if err:
            r = Risultato(op.nome)
            r.titolo_sezione("Operazione non possibile", ROSSO)
            r.testo(err, ROSSO)
            return r
    return op.funzione(*oggetti, *scalari)
