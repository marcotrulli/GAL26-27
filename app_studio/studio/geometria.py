"""Rette e piani (§02, §14) e sottospazi (§07–§10): equazioni, posizioni reciproche, distanze,
indipendenza, equazioni cartesiane, coordinate, somma e intersezione con Grassmann.
Stesso schema di calcoli.py. La scena «geometria» disegna una lista di elementi uno dopo l'altro."""
from __future__ import annotations

import sympy as sp

from . import calcoli as C
from .autovalori import intero
from .calcoli import F, M, T, L, Risultato, par, tupla
from .euclidei import ps
from .stile import E1, E2, E3, GRIGIO, OCRA, ROSSO, TESTO2, VERDE, VIOLA

XYZ = sp.symbols("x y z")


def _num(*mats):
    return all(C.numerico(m) is not None for m in mats)


def _el(k, **dati):
    """Elemento della scena: k = punto, retta, piano, freccia, segmento."""
    out = {"k": k}
    for nome, v in dati.items():
        out[nome] = C.numerico(v) if isinstance(v, sp.MatrixBase) else v
    return out


def _scena(n, elementi):
    return {"tipo": "geometria", "n": n, "elementi": elementi}


def _cartesiane(P, d_list, var):
    """Equazioni cartesiane del sottospazio affine P + Span(d_list): normali = ker di (d_list)ᵀ."""
    n = len(var)
    if d_list:
        D = sp.Matrix.hstack(*d_list)
        normali = [intero(v) for v in D.T.nullspace(simplify=True)]
    else:
        normali = [sp.Matrix([1 if i == j else 0 for i in range(n)]) for j in range(n)]
    x = sp.Matrix(var)
    return [(sp.expand((nn.T * x)[0]), sp.simplify((nn.T * P)[0]), nn) for nn in normali]


# ------------------------------------------------------------------ rette e piani

def retta(P: C.Oggetto, d: C.Oggetto) -> Risultato:
    p, v = P.valori, d.valori
    n = p.rows
    r = Risultato(f"retta per {P.nome} con direzione {d.nome}")
    if all(x == 0 for x in v):
        r.titolo_sezione("Direzione nulla", ROSSO)
        r.testo("Il vettore direzione non può essere 0.", ROSSO)
        return r
    var = XYZ[:n] if n <= 3 else sp.symbols(f"x1:{n + 1}")
    tt = sp.Symbol("t")
    r.titolo_sezione("Forma parametrica")
    r.riga(F(rf"r:\ {tupla(sp.Matrix(var))} = {tupla(p)} + t\,{tupla(v)},\quad t \in \mathbb{{R}}"), colore=VERDE)
    r.riga(F(r",\ ".join(rf"{L(var[i])} = {L(p[i] + tt * v[i])}" for i in range(n))), stile="piccolo")
    r.titolo_sezione("Forma cartesiana")
    eq = _cartesiane(p, [v], var)
    r.testo(f"Servono n − 1 = {n - 1} equazioni: i loro coefficienti sono vettori ortogonali a {d.nome}.", TESTO2,
            "piccolo")
    for sx, dx, nn in eq:
        r.riga(F(rf"{L(sx)} = {L(dx)}"), colore=VERDE)
    r.riga(T("Controllo: "), F(r",\ ".join(rf"\langle {tupla(nn)}, {d.nome}\rangle = {L(ps(nn, v))}" for _, _, nn in eq)),
           colore=VIOLA, stile="piccolo")
    r.riga(T("Errore tipico: in R³ una sola equazione ax + by + cz = d è un piano, non una retta ✗."),
           colore=GRIGIO, stile="piccolo")
    if n in (2, 3) and _num(p, v):
        r.scena = _scena(n, [_el("punto", p=p, nome=P.nome, col=VIOLA), _el("freccia", a=p, b=p + v, nome=d.nome,
                                                                             col=E1),
                             _el("retta", p=p, d=v, nome="r", col=VERDE)])
    return r


def piano_tre_punti(P: C.Oggetto, Q: C.Oggetto, R_: C.Oggetto) -> Risultato:
    p, q, s = P.valori, Q.valori, R_.valori
    r = Risultato("piano per tre punti")
    u, v = (q - p).applyfunc(sp.simplify), (s - p).applyfunc(sp.simplify)
    r.titolo_sezione("Due direzioni del piano")
    r.riga(F(rf"u = {Q.nome} - {P.nome} = {tupla(u)},\qquad v = {R_.nome} - {P.nome} = {tupla(v)}"))
    nn = u.cross(v).applyfunc(sp.simplify)
    r.riga(F(rf"n = u \times v = {tupla(nn)}"), colore=OCRA)
    if all(x == 0 for x in nn):
        r.testo("n = 0: i tre punti sono allineati, non individuano un solo piano.", ROSSO)
        return r
    nn = intero(nn)
    dd = sp.simplify((nn.T * p)[0])
    x = sp.Matrix(XYZ)
    r.titolo_sezione("Equazione")
    r.riga(F(rf"\pi:\ {L(sp.expand((nn.T * x)[0]))} = {L(dd)}"), colore=VERDE)
    r.riga(F(rf"\pi:\ {tupla(sp.Matrix(XYZ))} = {P.nome} + s\,u + t\,v"), stile="piccolo")
    r.riga(T("Controllo: i tre punti la soddisfano: "),
           F(r",\ ".join(L((nn.T * pt)[0]) for pt in (p, q, s))), colore=VIOLA, stile="piccolo")
    if _num(p, q, s):
        r.scena = _scena(3, [_el("punto", p=p, nome=P.nome, col=VIOLA), _el("punto", p=q, nome=Q.nome, col=VIOLA),
                             _el("punto", p=s, nome=R_.nome, col=VIOLA), _el("piano", p=p, u=u, v=v, col=VERDE),
                             _el("freccia", a=p, b=p + nn / sp.sqrt(ps(nn, nn)) * 2, nome="n", col=OCRA)])
    return r


def distanza_punto_piano(X0: C.Oggetto, P: C.Oggetto, N: C.Oggetto) -> Risultato:
    x0, p, nn = X0.valori, P.valori, N.valori
    r = Risultato("distanza punto-piano")
    if all(x == 0 for x in nn):
        r.testo("Il vettore normale non può essere 0.", ROSSO)
        return r
    x = sp.Matrix(XYZ[:p.rows])
    r.riga(F(rf"\pi:\ \langle n, x - {P.nome}\rangle = 0 \ \Leftrightarrow\ "
             rf"{L(sp.expand((nn.T * x)[0]))} = {L((nn.T * p)[0])}"), colore=OCRA)
    num = sp.simplify((nn.T * (x0 - p))[0])
    nr = sp.sqrt(ps(nn, nn))
    dist = sp.simplify(sp.Abs(num) / nr)
    r.riga(F(rf"d({X0.nome}, \pi) = \frac{{|\langle n, {X0.nome} - {P.nome}\rangle|}}{{\|n\|}} = "
             rf"\frac{{|{L(num)}|}}{{{L(nr)}}} = {L(dist)}"), colore=VERDE)
    piede = (x0 - num / nr ** 2 * nn).applyfunc(sp.simplify)
    r.riga(T("Punto del piano più vicino: "), F(rf"H = {X0.nome} - \frac{{{L(num)}}}{{{L(nr ** 2)}}}\,n = {tupla(piede)}"),
           colore=VIOLA, stile="piccolo")
    r.riga(T("Errore tipico: dimenticare il modulo o la divisione per ‖n‖ ✗."), colore=GRIGIO, stile="piccolo")
    r.valore = dist
    if p.rows == 3 and _num(x0, p, nn):
        base = sp.Matrix.hstack(nn).T.nullspace()
        r.scena = _scena(3, [_el("piano", p=p, u=base[0], v=base[1], col=VERDE),
                             _el("punto", p=x0, nome=X0.nome, col=VIOLA),
                             _el("segmento", a=x0, b=piede, col=ROSSO, nome=f"d = {sp.N(dist, 3)}"),
                             _el("punto", p=piede, nome="H", col=ROSSO)])
    return r


def distanza_punto_retta(X0: C.Oggetto, P: C.Oggetto, D: C.Oggetto) -> Risultato:
    x0, p, d = X0.valori, P.valori, D.valori
    r = Risultato("distanza punto-retta")
    if all(x == 0 for x in d):
        r.testo("La direzione non può essere 0.", ROSSO)
        return r
    w = (x0 - p).applyfunc(sp.simplify)
    k = sp.simplify(ps(w, d) / ps(d, d))
    H = (p + k * d).applyfunc(sp.simplify)
    resto = (x0 - H).applyfunc(sp.simplify)
    dist = sp.sqrt(ps(resto, resto))
    r.riga(F(rf"w = {X0.nome} - {P.nome} = {tupla(w)}"))
    r.riga(F(rf"H = {P.nome} + \frac{{\langle w, d\rangle}}{{\|d\|^2}}\,d = {P.nome} + {par(k)}\,{tupla(d)} = {tupla(H)}"),
           colore=OCRA)
    r.riga(F(rf"d({X0.nome}, r) = \|{X0.nome} - H\| = \|{tupla(resto)}\| = {L(dist)}"), colore=VERDE)
    r.riga(T("Controllo: "), F(rf"\langle {X0.nome} - H, d\rangle = {L(ps(resto, d))}"), colore=VIOLA, stile="piccolo")
    r.valore = sp.simplify(dist)
    if p.rows in (2, 3) and _num(x0, p, d):
        r.scena = _scena(p.rows, [_el("retta", p=p, d=d, col=VERDE, nome="r"), _el("punto", p=x0, nome=X0.nome, col=VIOLA),
                                  _el("segmento", a=x0, b=H, col=ROSSO, nome=f"d = {sp.N(dist, 3)}"),
                                  _el("punto", p=H, nome="H", col=ROSSO)])
    return r


def due_rette(P1: C.Oggetto, D1: C.Oggetto, P2: C.Oggetto, D2: C.Oggetto) -> Risultato:
    p1, d1, p2, d2 = P1.valori, D1.valori, P2.valori, D2.valori
    n = p1.rows
    r = Risultato("posizione di due rette")
    if all(x == 0 for x in d1) or all(x == 0 for x in d2):
        r.testo("Le direzioni non possono essere 0.", ROSSO)
        return r
    s_, t_ = sp.symbols("s t")
    r.riga(F(rf"r_1:\ {tupla(p1)} + s\,{tupla(d1)},"), F(rf"r_2:\ {tupla(p2)} + t\,{tupla(d2)}"), colore=OCRA)
    paralleli = sp.Matrix.hstack(d1, d2).rank() == 1
    w = (p2 - p1).applyfunc(sp.simplify)
    elementi = [_el("retta", p=p1, d=d1, col=E1, nome="r₁"), _el("retta", p=p2, d=d2, col=E2, nome="r₂")]
    if paralleli:
        coinc = sp.Matrix.hstack(d1, w).rank() <= 1
        r.testo("Le direzioni sono proporzionali: rette parallele" + (" e coincidenti." if coinc else " distinte."),
                VERDE)
        if not coinc:
            k = ps(w, d1) / ps(d1, d1)
            resto = (w - k * d1).applyfunc(sp.simplify)
            dist = sp.sqrt(ps(resto, resto))
            r.riga(F(rf"d(r_1, r_2) = \|w - \pi_{{d_1}}(w)\| = {L(dist)}"), colore=VERDE)
            r.valore = ("parallele", sp.simplify(dist))
        else:
            r.valore = ("coincidenti", 0)
    else:
        r.titolo_sezione("Cerco un punto comune")
        eqs = list(p1 + s_ * d1 - p2 - t_ * d2)
        for e in eqs:
            r.riga(F(rf"{L(sp.expand(e))} = 0"), stile="piccolo")
        sol = sp.solve(eqs, [s_, t_], dict=True)
        if sol:
            Q = (p1 + sol[0][s_] * d1).applyfunc(sp.simplify)
            r.riga(T("Incidenti nel punto "), F(tupla(Q)), colore=VERDE)
            elementi.append(_el("punto", p=Q, nome="P", col=VIOLA))
            r.valore = ("incidenti", Q)
        else:
            r.testo("Il sistema è impossibile e le direzioni non sono parallele: rette sghembe.", ROSSO)
            nn = d1.cross(d2).applyfunc(sp.simplify)
            dist = sp.simplify(sp.Abs(ps(w, nn)) / sp.sqrt(ps(nn, nn)))
            r.riga(F(rf"d(r_1, r_2) = \frac{{|\langle P_2 - P_1,\ d_1 \times d_2\rangle|}}{{\|d_1 \times d_2\|}} = {L(dist)}"),
                   colore=VERDE)
            r.valore = ("sghembe", dist)
    if n in (2, 3) and _num(p1, d1, p2, d2):
        r.scena = _scena(n, elementi)
    return r


# ------------------------------------------------------------------ sottospazi

def indipendenza(A: C.Oggetto) -> Risultato:
    Am = A.valori
    m, k = Am.shape
    r = Risultato(f"colonne di {A.nome}")
    r.testo(f"Le {k} colonne di {A.nome} sono vettori di R{C._apice(m)}. Sono indipendenti se rg = {k}.", TESTO2)
    R_, piv = Am.rref()
    rg = len(piv)
    S, _ = C.riduci(Am, r)
    r.riga(F(rf"\mathrm{{rg}}({A.nome}) = {rg}"), colore=OCRA)
    if rg == k:
        r.testo("Rango uguale al numero di colonne: sono linearmente indipendenti.", VERDE)
    else:
        r.testo(f"Rango {rg} < {k}: sono dipendenti.", ROSSO)
        r.titolo_sezione("Relazioni (dalla forma a scala ridotta)")
        r.riga(F(r"\mathrm{rref} = "), M(R_), stile="piccolo")
        for j in range(k):
            if j in piv:
                continue
            comb = " + ".join(f"{par(R_[i, j])}\\,a_{{{piv[i] + 1}}}" for i in range(rg) if R_[i, j] != 0) or "0"
            r.riga(F(rf"a_{{{j + 1}}} = {comb}"), colore=ROSSO)
    base = [Am[:, j] for j in piv]
    r.riga(T("Base di Span(colonne): "), F(r",\ ".join(tupla(b) for b in base) or "\\emptyset"),
           T(f"   dim = {rg}"), colore=VERDE)
    r.valore = rg
    if m in (2, 3) and _num(Am):
        r.scena = _scena(m, [_el("freccia", a=sp.zeros(m, 1), b=Am[:, j], col=[E1, E2, E3, VIOLA, OCRA][j % 5],
                                 nome=f"a{j + 1}") for j in range(k)] + _span(sp.zeros(m, 1), base, VERDE, m))
    return r


def _span(p, base, col, n):
    if len(base) == 1:
        return [_el("retta", p=p, d=base[0], col=col, nome="")]
    if len(base) == 2 and n == 3:
        return [_el("piano", p=p, u=base[0], v=base[1], col=col)]
    return []


def cartesiane(A: C.Oggetto) -> Risultato:
    Am = A.valori
    m, k = Am.shape
    var = XYZ[:m] if m <= 3 else sp.symbols(f"x1:{m + 1}")
    r = Risultato(f"equazioni di Span(colonne di {A.nome})")
    rg = Am.rank()
    r.testo(f"W = Span delle colonne, dim W = {rg}: servono {m} − {rg} = {m - rg} equazioni.", TESTO2)
    r.riga(T("I coefficienti di ogni equazione sono un vettore y con "), F(rf"y^T {A.nome} = 0"),
           T(", cioè y ∈ ker Aᵀ."), stile="piccolo")
    r.riga(F(rf"{A.nome}^T = "), M(Am.T))
    C.riduci(Am.T, r)
    eqs = _cartesiane(sp.zeros(m, 1), [Am[:, j] for j in range(k)], var)
    if not eqs:
        r.testo(f"W = R{C._apice(m)}: nessuna equazione.", VERDE)
    for sx, dx, _ in eqs:
        r.riga(F(rf"{L(sx)} = 0"), colore=VERDE)
    r.riga(T("Controllo: ogni colonna soddisfa le equazioni."), colore=VIOLA, stile="piccolo")
    r.valore = [e for e, _, _ in eqs]
    return r


def coordinate(v: C.Oggetto, B: C.Oggetto) -> Risultato:
    x, Bm = v.valori, B.valori
    n = Bm.rows
    r = Risultato(f"coordinate di {v.nome} nella base {B.nome}")
    if Bm.shape != (n, n) or Bm.det() == 0:
        r.titolo_sezione("Le colonne non sono una base", ROSSO)
        r.testo(f"Serve una matrice quadrata con det ≠ 0 (det {B.nome} = {Bm.det() if Bm.shape == (n, n) else '—'}).",
                ROSSO)
        return r
    r.testo(f"Cerco α con {v.nome} = α₁b₁ + … + αₙbₙ, cioè {B.nome} α = {v.nome}.", TESTO2)
    aum = Bm.row_join(x)
    r.riga(M(aum, n))
    C.riduci(aum, r, barra=n, jordan=True, fino_a=n)
    a = Bm.LUsolve(x).applyfunc(sp.simplify)
    r.riga(F(rf"[{v.nome}]_B = {tupla(a)}"), colore=VERDE)
    r.riga(T("Controllo: "), F(" + ".join(f"{par(a[j])}\\,{tupla(Bm[:, j])}" for j in range(n)) + f" = {tupla(Bm * a)}"),
           colore=VIOLA, stile="piccolo")
    r.valore = a
    if n in (2, 3) and _num(Bm, x):
        el = []
        pt = sp.zeros(n, 1)
        for j in range(n):
            el.append(_el("freccia", a=sp.zeros(n, 1), b=Bm[:, j], col=[E1, E2, E3][j], nome=f"b{j + 1}"))
        for j in range(n):
            el.append(_el("freccia", a=pt, b=pt + a[j] * Bm[:, j], col=[E1, E2, E3][j], nome="", tr=True))
            pt = pt + a[j] * Bm[:, j]
        el.append(_el("freccia", a=sp.zeros(n, 1), b=x, col=VIOLA, nome=v.nome))
        r.scena = _scena(n, el)
    return r


def grassmann(U: C.Oggetto, W: C.Oggetto) -> Risultato:
    Um, Wm = U.valori, W.valori
    n = Um.rows
    r = Risultato("somma e intersezione")
    dU, dW = Um.rank(), Wm.rank()
    r.riga(F(rf"\dim U = \mathrm{{rg}}({U.nome}) = {dU},\qquad \dim W = \mathrm{{rg}}({W.nome}) = {dW}"), colore=OCRA)
    r.titolo_sezione("Somma: U + W = Span di tutte le colonne")
    UW = Um.row_join(Wm)
    r.riga(F(rf"({U.nome}\,|\,{W.nome}) = "), M(UW, Um.cols))
    _, piv = C.riduci(UW, r, barra=Um.cols)
    dS = len(piv)
    base_s = [UW[:, c] for _, c in piv]
    r.riga(F(rf"\dim(U+W) = {dS}"), T(",  base: "), F(r",\ ".join(tupla(b) for b in base_s)), colore=VERDE)
    r.titolo_sezione("Grassmann")
    dI = dU + dW - dS
    r.riga(F(r"\dim(U \cap W) = \dim U + \dim W - \dim(U+W)"), F(rf"= {dU} + {dW} - {dS} = {dI}"), colore=OCRA)
    r.titolo_sezione("Intersezione: Uα = Wβ")
    ker = sp.Matrix.hstack(Um, -Wm).nullspace(simplify=True)
    inter = []
    for kk in ker:
        vec = (Um * kk[:Um.cols, :]).applyfunc(sp.simplify)
        if any(x != 0 for x in vec) and sp.Matrix.hstack(*(inter + [vec])).rank() > len(inter):
            inter.append(intero(vec))
    r.riga(F(r"U \cap W = " + (r"\mathrm{Span}\left(" + r",\ ".join(tupla(b) for b in inter) + r"\right)"
                               if inter else r"\{0\}")), colore=VERDE)
    if len(inter) != dI:
        r.testo("Attenzione: la base trovata non torna con Grassmann (colonne dipendenti?).", ROSSO)
    r.testo("Somma diretta U ⊕ W." if dI == 0 else "La somma non è diretta.", VERDE if dI == 0 else TESTO2, "piccolo")
    r.valore = (dS, dI)
    if n == 3 and _num(Um, Wm):
        bu = [Um[:, c] for c in Um.rref()[1]]
        bw = [Wm[:, c] for c in Wm.rref()[1]]
        r.scena = _scena(3, _span(sp.zeros(3, 1), bu, E1, 3) + _span(sp.zeros(3, 1), bw, E2, 3) +
                         [_el("retta", p=sp.zeros(3, 1), d=b, col=ROSSO, nome="U∩W", lw=3.4) for b in inter[:1]
                          if len(inter) == 1])
    return r
