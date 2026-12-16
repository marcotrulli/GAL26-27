"""Spazi euclidei (§17 della guida, cap. 5 delle note): Gram-Schmidt, proiezione su un sottospazio,
prodotto scalare con matrice di Gram, teorema spettrale, forme quadratiche (segnatura con Cartesio e
minori di nord-ovest). Stesso schema di calcoli.py: risultato esatto, passaggi, scena."""
from __future__ import annotations

import sympy as sp

from . import calcoli as C
from .autovalori import autospazio, e_reale, intero, polinomio, radici
from .calcoli import F, M, T, L, Risultato, par, tupla
from .stile import GRIGIO, OCRA, ROSSO, TESTO2, VERDE, VIOLA


def ps(a, b):
    return sp.simplify((a.T * b)[0])


def colonna(v) -> str:
    """Vettore colonna come mathtext (per i vettori dentro le formule)."""
    return tupla(v) + "^T"


def _gs(vettori):
    """Gram-Schmidt senza passaggi: lista dei c_j (ortogonali, non normalizzati; scarta i nulli)."""
    cs = []
    for b in vettori:
        c = b - sum((ps(b, ck) / ps(ck, ck) * ck for ck in cs), sp.zeros(b.rows, 1))
        c = c.applyfunc(sp.simplify)
        if any(x != 0 for x in c):
            cs.append(c)
    return cs


def _normalizza(c):
    return (c / sp.sqrt(ps(c, c))).applyfunc(sp.radsimp)


# ------------------------------------------------------------------ Gram-Schmidt

def gram_schmidt(B: C.Oggetto) -> Risultato:
    Bm = B.valori
    n, k = Bm.shape
    r = Risultato(f"Gram-Schmidt sulle colonne di {B.nome}")
    r.testo("Ogni nuovo vettore perde le sue proiezioni sulle direzioni già costruite.", TESTO2)
    r.riga(F(r"c_1 = b_1,\qquad c_j = b_j - \sum_{i<j} \frac{\langle b_j, c_i\rangle}{\|c_i\|^2}\,c_i"), colore=OCRA)
    cs, nomi = [], []
    for j in range(k):
        b = Bm[:, j]
        r.titolo_sezione(f"Passo {j + 1}")
        if not cs:
            c = b
            r.riga(F(rf"c_{{{j + 1}}} = b_{{{j + 1}}} = {colonna(c)}"), colore=VERDE)
        else:
            termini, coeff = [], []
            for i, ci in enumerate(cs):
                num, den = ps(b, ci), ps(ci, ci)
                coeff.append(sp.simplify(num / den))
                termini.append(rf"\frac{{{L(num)}}}{{{L(den)}}}\,c_{{{nomi[i]}}}")
            r.riga(F(rf"c_{{{j + 1}}} = b_{{{j + 1}}} - " + " - ".join(termini)), stile="piccolo")
            c = (b - sum((a * ci for a, ci in zip(coeff, cs)), sp.zeros(n, 1))).applyfunc(sp.simplify)
            r.riga(F(rf"c_{{{j + 1}}} = {colonna(b)} - " + " - ".join(
                f"{par(a)}\\,{colonna(ci)}" for a, ci in zip(coeff, cs)) + rf" = {colonna(c)}"), colore=VERDE)
            controlli = r",\ ".join(rf"\langle c_{{{j + 1}}}, c_{{{nomi[i]}}}\rangle = {L(ps(c, ci))}"
                                    for i, ci in enumerate(cs))
            r.riga(T("Controllo: "), F(controlli), colore=VIOLA, stile="piccolo")
        if all(x == 0 for x in c):
            r.testo(f"c{j + 1} = 0: b{j + 1} dipende dai precedenti, lo scarto.", ROSSO)
            continue
        cs.append(c)
        nomi.append(str(j + 1))
    r.titolo_sezione("Normalizzo: d = c / ‖c‖")
    ds = []
    for nome, c in zip(nomi, cs):
        nc = sp.sqrt(ps(c, c))
        d = _normalizza(c)
        ds.append(d)
        r.riga(F(rf"\|c_{{{nome}}}\| = {L(nc)},\qquad d_{{{nome}}} = {colonna(d)}"), colore=VERDE)
    r.testo(f"Base ortonormale di {len(ds)} vettori: stesso span delle colonne di {B.nome}.", TESTO2, "piccolo")
    r.valore = (cs, ds)
    Bn = C.numerico(Bm)
    if Bn is not None and n in (2, 3):
        r.scena = {"tipo": "gram_schmidt", "b": [C.numerico(Bm[:, j]) for j in range(k)],
                   "c": [C.numerico(c) for c in cs], "d": [C.numerico(d) for d in ds]}
    return r


# ------------------------------------------------------------------ proiezione su W

def proiezione_w(v: C.Oggetto, W: C.Oggetto) -> Risultato:
    x, Wm = v.valori, W.valori
    n, k = Wm.shape
    r = Risultato(f"proiezione di {v.nome} su W")
    r.testo(f"W = Span delle colonne di {W.nome}. Serve una base ortogonale di W.", TESTO2)
    gen = [Wm[:, j] for j in range(k)]
    cs = _gs(gen)
    ortogonali = all(ps(gen[i], gen[j]) == 0 for i in range(k) for j in range(i + 1, k))
    if ortogonali and len(cs) == k:
        r.testo("Le colonne sono già ortogonali: niente Gram-Schmidt.", VERDE)
    else:
        r.testo("Le colonne non sono ortogonali: Gram-Schmidt.", OCRA)
    r.riga(T("Base ortogonale:"), *[F(f"c_{{{i + 1}}} = {colonna(c)}" + ("," if i < len(cs) - 1 else ""))
                                     for i, c in enumerate(cs)], colore=VERDE)
    r.titolo_sezione("Formula")
    r.riga(F(r"\pi_W(v) = \sum_i \frac{\langle v, c_i\rangle}{\|c_i\|^2}\,c_i"), colore=OCRA)
    p = sp.zeros(n, 1)
    for i, c in enumerate(cs):
        a, b = ps(x, c), ps(c, c)
        p += a / b * c
        r.riga(F(rf"\frac{{\langle {v.nome}, c_{{{i + 1}}}\rangle}}{{\|c_{{{i + 1}}}\|^2}} = \frac{{{L(a)}}}{{{L(b)}}}"),
               stile="piccolo")
    p = p.applyfunc(sp.simplify)
    w = (x - p).applyfunc(sp.simplify)
    r.riga(F(rf"\pi_W({v.nome}) = {colonna(p)}"), colore=VERDE)
    r.titolo_sezione("Resto e distanza")
    r.riga(F(rf"{v.nome} - \pi_W({v.nome}) = {colonna(w)}"), colore=ROSSO)
    r.riga(T("Controllo: è ortogonale a W: "),
           F(r",\ ".join(rf"\langle {tupla(w)}, c_{{{i + 1}}}\rangle = {L(ps(w, c))}" for i, c in enumerate(cs))),
           colore=VIOLA, stile="piccolo")
    r.riga(F(rf"d({v.nome}, W) = \|{v.nome} - \pi_W({v.nome})\| = {L(sp.sqrt(ps(w, w)))}"), colore=ROSSO)
    r.riga(T("Errore tipico: usare la formula con generatori non ortogonali ✗."), colore=GRIGIO, stile="piccolo")
    r.valore = p
    xn = C.numerico(x)
    if xn is not None and C.numerico(Wm) is not None and n in (2, 3):
        r.scena = {"tipo": "proiezione_w", "v": xn, "p": C.numerico(p), "c": [C.numerico(c) for c in cs],
                   "nomi": (v.nome,)}
    return r


# ------------------------------------------------------------------ prodotto con matrice di Gram

def minori_no(A):
    return [sp.simplify(A[:s, :s].det()) for s in range(1, A.rows + 1)]


def prodotto_gram(v: C.Oggetto, G: C.Oggetto, w: C.Oggetto) -> Risultato:
    x, Gm, y = v.valori, G.valori, w.valori
    r = Risultato(f"⟨{v.nome}, {w.nome}⟩ con G")
    r.riga(F(rf"\langle {v.nome}, {w.nome}\rangle_G = {v.nome}^T\,G\,{w.nome}"), colore=OCRA)
    Gy = (Gm * y).applyfunc(sp.simplify)
    val = sp.simplify((x.T * Gy)[0])
    r.riga(F(rf"G\,{w.nome} = "), M(Gy), stile="piccolo")
    r.riga(F(rf"{v.nome}^T (G\,{w.nome}) = " + " + ".join(f"{par(a)}\\cdot {par(b)}" for a, b in zip(x, Gy))
             + f" = {L(val)}"), colore=VERDE)
    r.titolo_sezione("È un prodotto scalare?")
    sim = Gm == Gm.T
    r.testo("G è simmetrica." if sim else "G non è simmetrica: non è un prodotto scalare.", VERDE if sim else ROSSO)
    mn = minori_no(Gm)
    r.riga(T("Minori di nord-ovest: "), F(r",\ ".join(L(m) for m in mn)), colore=OCRA)
    defpos = sim and all(m.is_number and m > 0 for m in mn)
    r.testo("Tutti positivi: definita positiva, quindi è un prodotto scalare." if defpos else
            "Non tutti positivi: non è definita positiva.", VERDE if defpos else ROSSO)
    if defpos:
        nv, nw = sp.sqrt(ps(x, Gm * x)), sp.sqrt(ps(y, Gm * y))
        r.riga(F(rf"\|{v.nome}\|_G = {L(nv)},\quad \|{w.nome}\|_G = {L(nw)},\quad "
                 rf"\cos\theta = {L(sp.simplify(val / (nv * nw)))}"), colore=VIOLA)
    r.valore = val
    return r


# ------------------------------------------------------------------ teorema spettrale

def spettrale(A: C.Oggetto) -> Risultato:
    Am, nome = A.valori, A.nome
    n = Am.rows
    r = Risultato(f"teorema spettrale per {nome}")
    if Am != Am.T:
        r.titolo_sezione("Serve una matrice simmetrica", ROSSO)
        r.testo(f"{nome}ᵀ ≠ {nome}: il teorema spettrale non si applica (usa la diagonalizzazione del §16).", ROSSO)
        return r
    r.testo(f"{nome} = {nome}ᵀ: esiste una base ortonormale di autovettori, PᵀAP = D con P ortogonale.", TESTO2)
    p, pf = polinomio(Am)
    r.titolo_sezione("1. Autovalori")
    r.riga(F(rf"p_{{{nome}}}(t) = {L(p)} = {L(pf)}"), colore=VERDE)
    rad = radici(p)
    colonne, diag = [], []
    r.titolo_sezione("2. Autospazi e basi ortonormali")
    for lam, ma in rad.items():
        _, base = autospazio(Am, lam)
        r.riga(F(rf"V_{{{L(lam)}}} = \mathrm{{Span}}\left(" + r",\ ".join(tupla(b) for b in base) + r"\right)"),
               T(f"   m_a = {ma}"), colore=OCRA)
        if len(base) > 1:
            gia = all(ps(base[i], base[j]) == 0 for i in range(len(base)) for j in range(i + 1, len(base)))
            if gia:
                r.testo("I generatori sono già ortogonali.", TESTO2, "piccolo")
            else:
                base = [intero(c) for c in _gs(base)]
                r.riga(T("Non ortogonali: Gram-Schmidt dentro l'autospazio → "),
                       F(r",\ ".join(tupla(b) for b in base)), colore=VIOLA, stile="piccolo")
        for b in base:
            d = _normalizza(b)
            colonne.append(d)
            diag.append(lam)
            r.riga(F(rf"q = \frac{{{tupla(b)}}}{{{L(sp.sqrt(ps(b, b)))}}} = {colonna(d)}"), stile="piccolo")
    r.testo("Autovettori di autovalori diversi sono già ortogonali tra loro.", TESTO2, "piccolo")
    Q = sp.Matrix.hstack(*colonne)
    D = sp.diag(*diag)
    r.titolo_sezione("3. Q e D")
    r.riga(F("Q = "), M(Q), F(r"\quad D = "), M(D), colore=VERDE)
    r.riga(T("Controlli: "), F(r"Q^T Q = "), M((Q.T * Q).applyfunc(sp.simplify)), F(r",\ Q^T A Q = "),
           M((Q.T * Am * Q).applyfunc(sp.simplify)), colore=VIOLA, stile="piccolo")
    r.riga(T("Errore tipico: dimenticare di normalizzare, allora QᵀQ ≠ I ✗."), colore=GRIGIO, stile="piccolo")
    r.valore = (Q, D)
    An = C.numerico(Am)
    if An is not None and n in (2, 3) and all(e_reale(l) for l in diag):
        r.scena = {"tipo": "autovalori", "A": An, "autovettori": [(float(sp.N(l)), C.numerico(q))
                                                                  for l, q in zip(diag, colonne)],
                   "diag": True, "complessi": False, "nomi": (nome,)}
    return r


# ------------------------------------------------------------------ forme quadratiche

SEGNO = {"dp": "definita positiva", "dn": "definita negativa", "sp": "semi-definita positiva",
         "sn": "semi-definita negativa", "in": "indefinita", "nulla": "nulla"}


def _da_segnatura(rr, s, t, n):
    if rr == n:
        return "dp"
    if s == n:
        return "dn"
    if t == n:
        return "nulla"
    if s == 0:
        return "sp"
    if rr == 0:
        return "sn"
    return "in"


def _variazioni(coeff):
    segni = [c for c in coeff if c != 0]
    return sum(1 for a, b in zip(segni, segni[1:]) if (a > 0) != (b > 0))


def _polinomio_q(A, var):
    x = sp.Matrix(var)
    return sp.expand((x.T * A * x)[0])


def _classifica(r: Risultato, A: sp.Matrix, nome: str):
    n = A.rows
    var = sp.symbols("x y z")[:n] if n <= 3 else sp.symbols(f"x1:{n + 1}")
    r.riga(F(rf"q(v) = v^T {nome}\, v = {L(_polinomio_q(A, var))}"), colore=VERDE)
    par_ = sorted(A.free_symbols, key=str)
    mn = minori_no(A)
    if par_:
        k = par_[0]
        r.titolo_sezione("Minori di nord-ovest (c'è un parametro)")
        for s, m in enumerate(mn, 1):
            r.riga(F(rf"\det(A_{{{s}}}) = {L(sp.factor(m))}"), stile="piccolo")
        pos = sp.reduce_inequalities([m > 0 for m in mn], k)
        neg = sp.reduce_inequalities([(-1) ** s * m > 0 for s, m in enumerate(mn, 1)], k)
        for testo, cond in (("definita positiva", pos), ("definita negativa", neg)):
            if cond is sp.false or cond == sp.false:
                r.testo(f"{testo}: mai.", ROSSO)
            else:
                r.riga(T(f"{testo} ⟺ "), F(L(cond)), colore=VERDE)
        r.testo("Per gli altri valori: semi-definita o indefinita (studia i casi a parte con Cartesio).", TESTO2,
                "piccolo")
        return None
    t = sp.Symbol("t")
    p = sp.expand((t * sp.eye(n) - A).det())
    coeff = sp.Poly(p, t).all_coeffs()
    d = next(i for i, c in enumerate(reversed(coeff)) if c != 0)
    V = _variazioni(coeff)
    rr, s, tt = V, n - d - V, d
    r.titolo_sezione("Segnatura con Cartesio")
    r.riga(F(rf"p_{{{nome}}}(t) = {L(p)}"), colore=OCRA)
    r.riga(T("Coefficienti: "), F(r"\left(" + r",\ ".join(L(c) for c in coeff) + r"\right)"),
           T(f" → variazioni di segno V = {V}, potenza di t raccolta d = {d}"), stile="piccolo")
    r.riga(F(rf"(r, s, t) = (V,\ n-d-V,\ d) = ({rr}, {s}, {tt})"), colore=VERDE)
    rg = A.rank()
    r.riga(T("Controllo: "), F(rf"r + s = {rr + s} = \mathrm{{rg}}({nome}) = {rg}"),
           colore=VIOLA if rr + s == rg else ROSSO, stile="piccolo")
    if n == 2:
        r.riga(T("In R² basta: "), F(rf"\det = {L(A.det())},\ \mathrm{{tr}} = {L(A.trace())}"), colore=TESTO2,
               stile="piccolo")
    r.titolo_sezione("Minori di nord-ovest")
    r.riga(F(r",\ ".join(rf"\det(A_{{{k}}}) = {L(m)}" for k, m in enumerate(mn, 1))), colore=OCRA, stile="piccolo")
    cls = _da_segnatura(rr, s, tt, n)
    r.titolo_sezione("Risposta")
    r.riga(T(f"q è {SEGNO[cls]}" + (" (è un prodotto scalare)." if cls == "dp" else ".")),
           colore=VERDE if cls == "dp" else (ROSSO if cls == "in" else OCRA))
    if cls == "in":
        e = [sp.Matrix([1 if i == j else 0 for i in range(n)]) for j in range(n)]
        val = [(j, ps(e[j], A * e[j])) for j in range(n)]
        pos_, neg_ = [j for j, v in val if v > 0], [j for j, v in val if v < 0]
        if pos_ and neg_:
            r.riga(T("Esempio: "), F(rf"q(e_{{{pos_[0] + 1}}}) = {L(val[pos_[0]][1])} > 0,\ "
                                     rf"q(e_{{{neg_[0] + 1}}}) = {L(val[neg_[0]][1])} < 0"), colore=TESTO2,
                   stile="piccolo")
    return cls


def forma_quadratica(A: C.Oggetto) -> Risultato:
    Am, nome = A.valori, A.nome
    r = Risultato(f"forma quadratica di {nome}")
    if Am != Am.T:
        r.titolo_sezione("Serve una matrice simmetrica", ROSSO)
        r.testo("La matrice di una forma quadratica è simmetrica: il termine misto si divide a metà.", ROSSO)
        return r
    cls = _classifica(r, Am, nome)
    r.valore = cls
    An = C.numerico(Am)
    if An is not None and Am.rows == 2:
        r.scena = {"tipo": "forma", "A": An}
    return r


def forma_da_polinomio(q) -> Risultato:
    r = Risultato("forma quadratica")
    q = sp.expand(q)
    var = [v for v in sp.symbols("x y z") if v in q.free_symbols]
    altri = q.free_symbols - set(sp.symbols("x y z"))
    if not var or altri or any(sum(m) != 2 for m in sp.Poly(q, *var).monoms()):
        r.titolo_sezione("Serve un polinomio omogeneo di grado 2", ROSSO)
        r.testo("Per esempio: x^2 + 4xy + y^2 (variabili x, y, z).", ROSSO)
        return r
    if sp.Symbol("z") in q.free_symbols:
        var = list(sp.symbols("x y z"))
    else:
        var = list(sp.symbols("x y"))
    n = len(var)
    A = sp.zeros(n, n)
    for i in range(n):
        A[i, i] = q.coeff(var[i], 2)
        for j in range(i + 1, n):
            c = q.coeff(var[i], 1).coeff(var[j], 1)
            A[i, j] = A[j, i] = sp.Rational(1, 2) * c
    r.titolo_sezione("Dal polinomio alla matrice")
    r.riga(F(rf"q = {L(q)}"), colore=OCRA)
    r.testo("Sulla diagonale i coefficienti dei quadrati; fuori diagonale metà del termine misto.", TESTO2,
            "piccolo")
    r.riga(F("A = "), M(A), colore=VERDE)
    r.riga(T("Errore tipico: mettere tutto il coefficiente del termine misto fuori diagonale ✗."), colore=GRIGIO,
           stile="piccolo")
    cls = _classifica(r, A, "A")
    r.valore = (A, cls)
    An = C.numerico(A)
    if An is not None and n == 2:
        r.scena = {"tipo": "forma", "A": An}
    return r
