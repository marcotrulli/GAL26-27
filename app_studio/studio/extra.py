"""Operazioni aggiunte dopo la prima versione: complemento ortogonale, matrice di proiezione, decomposizione
spettrale, matrici ortogonali, riflessioni e rotazioni, Cauchy-Schwarz, appartenenza a uno span, completamento
a una base, sistemi con parametro, retta-piano, piano-piano, polinomio caratteristico.
Stesso schema di calcoli.py: risultato esatto e passaggi (nessuna scena: sono operazioni senza disegno)."""
from __future__ import annotations

from itertools import combinations

import sympy as sp

from . import calcoli as C
from .autovalori import autospazio, intero, polinomio, radici
from .calcoli import F, L, M, T, Risultato, par, tupla
from .euclidei import _gs, _normalizza, colonna, ps
from .stile import GRIGIO, OCRA, ROSSO, TESTO2, VERDE, VIOLA


def _base_colonne(Am: sp.Matrix) -> sp.Matrix | None:
    """Colonne pivot di Am come matrice (base dello span), oppure None se lo span è {0}."""
    cs = Am.columnspace()
    return sp.Matrix.hstack(*cs) if cs else None


def _proiettore(B: sp.Matrix) -> sp.Matrix:
    """Matrice di proiezione ortogonale sullo span delle colonne (indipendenti) di B."""
    return (B * (B.T * B).inv() * B.T).applyfunc(sp.simplify)


def _errore(r: Risultato, msg: str) -> Risultato:
    r.titolo_sezione("Operazione non possibile", ROSSO)
    r.testo(msg, ROSSO)
    return r


# ------------------------------------------------------------------ cap. 5

def complemento_ortogonale(A: C.Oggetto) -> Risultato:
    Am = A.valori
    n = Am.rows
    r = Risultato(f"complemento ortogonale di Span({A.nome})")
    r.testo(f"W = Span delle colonne di {A.nome}. W⊥ contiene i vettori ortogonali a ogni generatore di W.",
            TESTO2)
    r.riga(F(r"W^\perp = \{x : \langle x, c\rangle = 0\ \forall c \in W\} = \ker(A^T)"), colore=OCRA)
    r.riga(T(f"{A.nome}ᵀ ="), M(Am.T))
    base = [intero(v) for v in Am.T.nullspace()]
    rk = Am.rank()
    r.titolo_sezione(f"Risolvo {A.nome}ᵀ x = 0")
    if base:
        r.riga(F(r"W^\perp = \mathrm{Span}\left(" + r",\ ".join(tupla(b) for b in base) + r"\right)"),
               colore=VERDE)
        ctl = [rf"\langle {tupla(b)}, c_{{{j + 1}}}\rangle = {L(ps(b, Am[:, j]))}"
               for b in base[:1] for j in range(Am.cols)]
        r.riga(T("Controllo sul primo vettore: "), F(r",\ ".join(ctl)), colore=VIOLA, stile="piccolo")
    else:
        r.testo("W⊥ = {0}: W è tutto lo spazio.", VERDE)
    r.riga(F(rf"\dim W = {rk},\quad \dim W^\perp = {len(base)},\quad {rk} + {len(base)} = {n}"), colore=OCRA)
    r.valore = base
    return r


def matrice_proiezione(A: C.Oggetto) -> Risultato:
    Am = A.valori
    n = Am.rows
    r = Risultato(f"matrice di proiezione su Span({A.nome})")
    B = _base_colonne(Am)
    if B is None:
        return _errore(r, f"{A.nome} è la matrice nulla: W = {{0}}.")
    k = B.cols
    r.testo(f"W = Span delle colonne di {A.nome}. Si usano {k} colonne indipendenti (le colonne pivot).", TESTO2)
    r.riga(F(r"P = B\,(B^T B)^{-1} B^T"), colore=OCRA)
    r.riga(T("B ="), M(B))
    G = (B.T * B).applyfunc(sp.simplify)
    r.riga(T("BᵀB ="), M(G), T(",  (BᵀB)⁻¹ ="), M(G.inv().applyfunc(sp.simplify)))
    P = _proiettore(B)
    r.riga(T("P ="), M(P), colore=VERDE)
    simm = P == P.T
    idem = (P * P).applyfunc(sp.simplify) == P
    r.titolo_sezione("Controlli")
    r.riga(T("Pᵀ = P: "), T("sì" if simm else "no"), colore=VERDE if simm else ROSSO)
    r.riga(T("P² = P: "), T("sì" if idem else "no"), colore=VERDE if idem else ROSSO)
    r.riga(F(rf"\mathrm{{tr}}(P) = {L(P.trace())} = \mathrm{{rg}}(P) = {P.rank()}"), colore=OCRA)
    r.riga(T("La proiezione su W⊥ è I − P ="), M((sp.eye(n) - P).applyfunc(sp.simplify)), colore=VIOLA)
    r.valore = P
    return r


def decomposizione_spettrale(A: C.Oggetto) -> Risultato:
    Am, nome = A.valori, A.nome
    n = Am.rows
    r = Risultato(f"decomposizione spettrale di {nome}")
    if Am != Am.T:
        return _errore(r, f"{nome}ᵀ ≠ {nome}: la decomposizione spettrale vale per matrici simmetriche.")
    r.riga(F(r"A = \lambda_1 P_1 + \dots + \lambda_k P_k,\qquad P_i = \mathrm{proiezione\ su\ } V_{\lambda_i}"),
           colore=OCRA)
    p, pf = polinomio(Am)
    r.riga(F(rf"p(t) = {L(pf)}"), colore=VERDE)
    rad = radici(p)
    proiettori, tot = [], sp.zeros(n, n)
    for lam, _ in rad.items():
        _, base = autospazio(Am, lam)
        ortog = [intero(c) for c in _gs(base)]
        Q = sp.Matrix.hstack(*[_normalizza(c) for c in ortog])
        P = (Q * Q.T).applyfunc(sp.simplify)
        proiettori.append((lam, P))
        tot += lam * P
        r.titolo_sezione(f"λ = {L(lam)}")
        r.riga(T("Base ortonormale di V:"), *[F(colonna(_normalizza(c))) for c in ortog], colore=VERDE)
        r.riga(T(f"P ="), M(P), colore=VIOLA)
    tot = tot.applyfunc(sp.simplify)
    r.titolo_sezione("Controlli")
    r.riga(T("Σ λᵢ Pᵢ ="), M(tot), T("= A: "), T("sì" if tot == Am else "no"),
           colore=VERDE if tot == Am else ROSSO)
    somma = sum((P for _, P in proiettori), sp.zeros(n, n)).applyfunc(sp.simplify)
    r.riga(T("Σ Pᵢ = I: "), T("sì" if somma == sp.eye(n) else "no"), colore=VERDE)
    prodotti = all((Pa * Pb).applyfunc(sp.simplify) == sp.zeros(n, n)
                   for i, (_, Pa) in enumerate(proiettori) for _, Pb in proiettori[i + 1:])
    r.riga(T("Pᵢ Pⱼ = 0 per i ≠ j: "), T("sì" if prodotti else "no"), colore=VERDE)
    r.valore = proiettori
    return r


def matrice_ortogonale(Q: C.Oggetto) -> Risultato:
    Qm, nome = Q.valori, Q.nome
    n = Qm.rows
    r = Risultato(f"{nome} è ortogonale?")
    r.riga(F(r"Q\ \mathrm{ortogonale}\ \iff\ Q^T Q = I\ \iff\ \mathrm{colonne\ ortonormali}"), colore=OCRA)
    G = (Qm.T * Qm).applyfunc(sp.simplify)
    r.riga(T(f"{nome}ᵀ{nome} ="), M(G))
    ok = G == sp.eye(n)
    d = sp.simplify(Qm.det())
    if not ok:
        r.testo(f"{nome}ᵀ{nome} ≠ I: non è ortogonale.", ROSSO)
        for j in range(n):
            if G[j, j] != 1:
                r.testo(f"La colonna {j + 1} ha norma² = {G[j, j]}, non 1.", ROSSO, "piccolo")
        for i in range(n):
            for j in range(i + 1, n):
                if G[i, j] != 0:
                    r.testo(f"Le colonne {i + 1} e {j + 1} hanno prodotto scalare {G[i, j]}, non 0.", ROSSO,
                            "piccolo")
        r.valore = False
        return r
    r.testo("QᵀQ = I: è ortogonale, quindi conserva norme, angoli e prodotti scalari.", VERDE)
    r.riga(F(rf"\det Q = {L(d)}"), colore=OCRA)
    if d == 1:
        r.testo("det = 1: è una rotazione (conserva l'orientazione).", VERDE)
        if n == 2:
            r.riga(F(rf"\cos\theta = {L(Qm[0, 0])},\quad \sin\theta = {L(Qm[1, 0])}\ \Rightarrow\ "
                     rf"\theta = {L(sp.atan2(Qm[1, 0], Qm[0, 0]))}"), colore=VERDE)
        elif n == 3:
            c = sp.simplify((Qm.trace() - 1) / 2)
            r.riga(F(rf"\cos\theta = \frac{{\mathrm{{tr}}\,Q - 1}}{{2}} = {L(c)},\quad "
                     rf"\theta = {L(sp.acos(c))}"), colore=VERDE)
            r.riga(T("Asse di rotazione: autovettore di λ = 1: "), F(r",\ ".join(
                tupla(intero(v)) for v in (Qm - sp.eye(3)).nullspace())), colore=VIOLA)
    else:
        r.testo("det = −1: inverte l'orientazione (riflessione, o riflessione composta con una rotazione).",
                VERDE)
        if n == 2:
            r.riga(T("In ℝ² è una riflessione rispetto alla retta degli autovettori di λ = 1: "),
                   F(r",\ ".join(tupla(intero(v)) for v in (Qm - sp.eye(2)).nullspace())), colore=VIOLA)
    r.valore = True
    return r


def riflessione(v: C.Oggetto, W: C.Oggetto) -> Risultato:
    x, Wm = v.valori, W.valori
    n = Wm.rows
    r = Risultato(f"riflessione di {v.nome} rispetto a W")
    B = _base_colonne(Wm)
    if B is None:
        return _errore(r, f"{W.nome} è la matrice nulla.")
    r.testo(f"W = Span delle colonne di {W.nome}. La riflessione cambia segno alla componente su W⊥.", TESTO2)
    r.riga(F(r"S = 2P - I,\qquad P = B(B^TB)^{-1}B^T"), colore=OCRA)
    P = _proiettore(B)
    S = (2 * P - sp.eye(n)).applyfunc(sp.simplify)
    r.riga(T("P ="), M(P), T(",  S ="), M(S), colore=VERDE)
    y = (S * x).applyfunc(sp.simplify)
    r.riga(F(rf"S\,{v.nome} = {colonna(y)}"), colore=VERDE)
    r.riga(F(rf"\pi_W({v.nome}) = {colonna((P * x).applyfunc(sp.simplify))}"), colore=VIOLA)
    r.riga(F(rf"\|S{v.nome}\|^2 = {L(ps(y, y))} = \|{v.nome}\|^2 = {L(ps(x, x))}"), colore=OCRA, stile="piccolo")
    r.riga(T("S² = I e Sᵀ = S: "), T("sì" if (S * S).applyfunc(sp.simplify) == sp.eye(n) and S == S.T else "no"),
           colore=VERDE, stile="piccolo")
    r.valore = y
    return r


def rotazione(P: C.Oggetto, d: C.Oggetto, v: C.Oggetto, theta) -> Risultato:
    p, dv, x = P.valori, d.valori, v.valori
    r = Risultato(f"rotazione di {v.nome} attorno all'asse per {P.nome} con direzione {d.nome}")
    nd = sp.sqrt(ps(dv, dv))
    if nd == 0:
        return _errore(r, "La direzione dell'asse non può essere 0.")
    u = (dv / nd).applyfunc(sp.radsimp)
    r.riga(F(r"R = \cos\theta\, I + \sin\theta\, [u]_\times + (1-\cos\theta)\, u u^T"), colore=OCRA)
    r.riga(F(rf"u = d/\|d\| = {colonna(u)},\qquad \theta = {L(theta)}"))
    K = sp.Matrix([[0, -u[2], u[1]], [u[2], 0, -u[0]], [-u[1], u[0], 0]])
    R = (sp.cos(theta) * sp.eye(3) + sp.sin(theta) * K + (1 - sp.cos(theta)) * u * u.T).applyfunc(sp.simplify)
    r.riga(T("R ="), M(R), colore=VERDE)
    y = (p + R * (x - p)).applyfunc(sp.simplify)
    r.riga(F(rf"{v.nome}' = {P.nome} + R({v.nome} - {P.nome}) = {colonna(y)}"), colore=VERDE)
    r.riga(T("Controllo: RᵀR = I: "), T("sì" if (R.T * R).applyfunc(sp.simplify) == sp.eye(3) else "no"),
           T(",  det R = "), F(L(sp.simplify(R.det()))), colore=VIOLA, stile="piccolo")
    r.riga(T("Il punto P e i punti dell'asse restano fermi."), colore=GRIGIO, stile="piccolo")
    r.valore = y
    return r


def cauchy_schwarz(u: C.Oggetto, v: C.Oggetto) -> Risultato:
    a, b = u.valori, v.valori
    r = Risultato(f"Cauchy-Schwarz e triangolare per {u.nome}, {v.nome}")
    ab, na, nb = ps(a, b), sp.sqrt(ps(a, a)), sp.sqrt(ps(b, b))
    r.riga(F(r"|\langle u, v\rangle| \le \|u\|\,\|v\|"), colore=OCRA)
    r.riga(F(rf"|{L(ab)}| = {L(sp.Abs(ab))},\qquad \|u\|\,\|v\| = {L(sp.simplify(na * nb))}"), colore=VERDE)
    s = a + b
    ns = sp.sqrt(ps(s, s))
    r.riga(F(r"\|u + v\| \le \|u\| + \|v\|"), colore=OCRA)
    r.riga(F(rf"\|u + v\| = {L(ns)},\qquad \|u\| + \|v\| = {L(sp.simplify(na + nb))}"), colore=VERDE)
    if not (a.free_symbols or b.free_symbols):
        cs = sp.N(sp.Abs(ab)) <= sp.N(na * nb) + 1e-12
        tr = sp.N(ns) <= sp.N(na + nb) + 1e-12
        r.riga(T("Cauchy-Schwarz: "), T("verificata" if cs else "VIOLATA"), T(";  triangolare: "),
               T("verificata" if tr else "VIOLATA"), colore=VERDE if cs and tr else ROSSO)
        if sp.simplify(sp.Abs(ab) - na * nb) == 0:
            r.testo("Vale l'uguaglianza: u e v sono paralleli (dipendenti).", VIOLA, "piccolo")
    return r


# ------------------------------------------------------------------ cap. 2

def appartenenza_span(v: C.Oggetto, A: C.Oggetto) -> Risultato:
    Am, x = A.valori, v.valori
    n, k = Am.shape
    r = Risultato(f"{v.nome} appartiene a Span({A.nome})?")
    r.testo(f"{v.nome} ∈ Span se il sistema {A.nome}·c = {v.nome} ha soluzione (Rouché-Capelli).", TESTO2)
    aum = Am.row_join(x)
    r.riga(M(aum, k))
    S, piv = C.riduci(aum, r, barra=k)
    rA = sum(1 for _, c in piv if c < k)
    rAb = len(piv)
    r.riga(F(rf"\mathrm{{rg}}({A.nome}) = {rA},\qquad \mathrm{{rg}}({A.nome}\,|\,{v.nome}) = {rAb}"), colore=OCRA)
    if rA < rAb:
        r.testo(f"I ranghi sono diversi: {v.nome} NON appartiene allo span.", ROSSO)
        r.valore = False
        return r
    cs = sp.symbols(f"c1:{k + 1}")
    sol = list(sp.linsolve((Am, x), *cs))[0]
    liberi = sorted(set().union(*(sp.sympify(e).free_symbols for e in sol)) & set(cs), key=str)
    nomi = sp.symbols("t s u w")[:len(liberi)]
    sol = [sp.sympify(e).subs(dict(zip(liberi, nomi))) for e in sol]
    r.riga(T(f"{v.nome} appartiene allo span. Coefficienti: "), F(rf"\left({', '.join(L(c) for c in cs)}\right) = "
                                                                  + tupla(sol)), colore=VERDE)
    if liberi:
        r.testo("Le colonne sono dipendenti: i coefficienti non sono unici (parametri liberi).", TESTO2, "piccolo")
    r.valore = True
    return r


def completamento_base(A: C.Oggetto) -> Risultato:
    Am = A.valori
    n = Am.rows
    r = Risultato(f"completamento a una base di R^{n} partendo da {A.nome}")
    B = _base_colonne(Am)
    if B is None:
        return _errore(r, f"{A.nome} è la matrice nulla: non ci sono vettori indipendenti da cui partire.")
    if B.cols < Am.cols:
        r.testo(f"Le colonne di {A.nome} sono dipendenti: si parte dalle {B.cols} colonne pivot.", OCRA)
    r.testo("Lemma di aggiunta: si aggiunge un vettore della base canonica solo se aumenta il rango.", TESTO2)
    base = [B[:, j] for j in range(B.cols)]
    aggiunti = []
    for i in range(n):
        if len(base) == n:
            break
        e = sp.eye(n)[:, i]
        nuovo = sp.Matrix.hstack(*base, e)
        sale = nuovo.rank() == len(base) + 1
        r.riga(F(rf"e_{{{i + 1}}} = {colonna(e)}:\ \mathrm{{rg}} = {nuovo.rank()}"),
               T("  aggiunto" if sale else "  scartato (dipende dai precedenti)"),
               colore=VERDE if sale else GRIGIO, stile="piccolo")
        if sale:
            base.append(e)
            aggiunti.append(i + 1)
    Bf = sp.Matrix.hstack(*base)
    r.titolo_sezione("Base di Rⁿ")
    r.riga(T("Base ="), M(Bf), T(f"  aggiunti: e{', e'.join(str(i) for i in aggiunti)}" if aggiunti else
                                 "  già una base"), colore=VERDE)
    r.riga(F(rf"\det = {L(Bf.det())} \neq 0"), colore=OCRA)
    r.valore = Bf
    return r


def sistema_parametro(A: C.Oggetto, b: C.Oggetto) -> Risultato:
    Am, bv = A.valori, b.valori
    m, n = Am.shape
    r = Risultato(f"discussione di {A.nome}x = {b.nome} al variare del parametro")
    par_ = sorted(C.parametri(Am, bv), key=str)
    if len(par_) != 1:
        return _errore(r, "Serve esattamente un parametro (per esempio a) nelle caselle di A e b."
                          if not par_ else "Questa operazione gestisce un solo parametro per volta.")
    a = par_[0]
    Ab = Am.row_join(bv)

    def rango_generico(X):
        for k in range(min(X.shape), 0, -1):
            for ri in combinations(range(X.rows), k):
                for ci in combinations(range(X.cols), k):
                    if sp.simplify(X.extract(list(ri), list(ci)).det()) != 0:
                        return k
        return 0

    def radici_minori(X, k):
        out = set()
        for ri in combinations(range(X.rows), k):
            for ci in combinations(range(X.cols), k):
                d = sp.simplify(X.extract(list(ri), list(ci)).det())
                if d != 0 and d.has(a):
                    out |= {x for x in sp.solve(d, a) if x.is_real}
        return out

    gA, gAb = rango_generico(Am), rango_generico(Ab)
    r.riga(F(rf"\mathrm{{rg}}(A) = {gA},\ \mathrm{{rg}}(A|b) = {gAb}\ \mathrm{{per\ a\ generico}}"), colore=OCRA)
    candidati = radici_minori(Am, gA) | radici_minori(Ab, gAb)
    speciali = []
    for val in sorted(candidati, key=lambda x: float(sp.N(x))):
        ra, rb = Am.subs(a, val).rank(), Ab.subs(a, val).rank()
        if (ra, rb) != (gA, gAb):
            speciali.append((val, ra, rb))

    def esito(ra, rb):
        if ra < rb:
            return "impossibile (nessuna soluzione)", ROSSO
        if ra == n:
            return "una sola soluzione", VERDE
        return f"infinite soluzioni (∞^{n - ra})", OCRA

    r.titolo_sezione("Casi")
    testo, col = esito(gA, gAb)
    esclusi = ", ".join(f"{L(v)}" for v, _, _ in speciali)
    cond = f"{a} ≠ {esclusi}" if speciali else f"ogni {a}"
    r.riga(F(rf"{a} \neq {esclusi}" if speciali else rf"\forall\, {a}"),
           T(f":  rg(A) = {gA}, rg(A|b) = {gAb}  →  {testo}"), colore=col)
    for val, ra, rb in speciali:
        testo, col = esito(ra, rb)
        r.riga(F(rf"{a} = {L(val)}"), T(f":  rg(A) = {ra}, rg(A|b) = {rb}  →  {testo}"), colore=col)
    if not speciali:
        r.testo("Nessun valore speciale: il comportamento è lo stesso per ogni valore del parametro.", TESTO2,
                "piccolo")
    r.testo("I valori speciali sono le radici dei minori che fanno scendere il rango, poi controllati uno a uno.",
            GRIGIO, "piccolo")
    r.valore = [(v, ra, rb) for v, ra, rb in speciali]
    return r


# ------------------------------------------------------------------ cap. 0 e 5.5: rette e piani in R³

def retta_piano(P: C.Oggetto, d: C.Oggetto, Q: C.Oggetto, N: C.Oggetto) -> Risultato:
    p, dv, q, nv = P.valori, d.valori, Q.valori, N.valori
    r = Risultato("posizione di una retta e un piano")
    if all(x == 0 for x in dv) or all(x == 0 for x in nv):
        return _errore(r, "La direzione della retta e la normale del piano non possono essere 0.")
    t = sp.Symbol("t")
    r.riga(F(rf"r:\ {tupla(p)} + t\,{tupla(dv)}"), colore=OCRA)
    r.riga(F(rf"\pi:\ \langle {tupla(nv)}, X - {tupla(q)}\rangle = 0"), colore=OCRA)
    nd = ps(nv, dv)
    w = ps(nv, q - p)
    r.riga(F(rf"\langle N, d\rangle = {L(nd)}"))
    if nd != 0:
        t0 = sp.simplify(w / nd)
        X = (p + t0 * dv).applyfunc(sp.simplify)
        r.riga(F(rf"t = \frac{{\langle N, Q-P\rangle}}{{\langle N, d\rangle}} = {L(t0)}"), stile="piccolo")
        r.riga(T("Retta e piano incidenti nel punto "), F(tupla(X)), colore=VERDE)
        sen = sp.simplify(sp.Abs(nd) / (sp.sqrt(ps(nv, nv)) * sp.sqrt(ps(dv, dv))))
        r.riga(F(rf"\sin\varphi = \frac{{|\langle N, d\rangle|}}{{\|N\|\,\|d\|}} = {L(sen)}"), colore=VIOLA,
               stile="piccolo")
        r.valore = ("incidenti", X)
    elif w == 0:
        r.testo("d ⟂ N e P sta nel piano: la retta è contenuta nel piano.", VERDE)
        r.valore = ("contenuta", 0)
    else:
        dist = sp.simplify(sp.Abs(w) / sp.sqrt(ps(nv, nv)))
        r.testo("d ⟂ N e P non sta nel piano: retta parallela al piano, senza punti in comune.", ROSSO)
        r.riga(F(rf"d(r, \pi) = \frac{{|\langle N, Q-P\rangle|}}{{\|N\|}} = {L(dist)}"), colore=VERDE)
        r.valore = ("parallela", dist)
    return r


def due_piani(Q1: C.Oggetto, N1: C.Oggetto, Q2: C.Oggetto, N2: C.Oggetto) -> Risultato:
    q1, n1, q2, n2 = Q1.valori, N1.valori, Q2.valori, N2.valori
    r = Risultato("posizione di due piani")
    if all(x == 0 for x in n1) or all(x == 0 for x in n2):
        return _errore(r, "Le normali non possono essere 0.")
    xs = sp.symbols("x y z")
    c1, c2 = ps(n1, q1), ps(n2, q2)
    e1 = sum(a * x for a, x in zip(n1, xs))
    e2 = sum(a * x for a, x in zip(n2, xs))
    r.riga(F(rf"\pi_1:\ {L(e1)} = {L(c1)}"), colore=OCRA)
    r.riga(F(rf"\pi_2:\ {L(e2)} = {L(c2)}"), colore=OCRA)
    d = n1.cross(n2).applyfunc(sp.simplify)
    if all(x == 0 for x in d):
        r.testo("Le normali sono proporzionali: piani paralleli.", VERDE)
        w = ps(n1, q2 - q1)
        if w == 0:
            r.testo("Il secondo piano contiene Q₁: i piani coincidono.", VERDE)
            r.valore = ("coincidenti", 0)
        else:
            dist = sp.simplify(sp.Abs(w) / sp.sqrt(ps(n1, n1)))
            r.riga(F(rf"d(\pi_1, \pi_2) = \frac{{|\langle N_1, Q_2-Q_1\rangle|}}{{\|N_1\|}} = {L(dist)}"),
                   colore=VERDE)
            r.valore = ("paralleli", dist)
        return r
    r.testo("Le normali non sono proporzionali: i piani si intersecano in una retta.", VERDE)
    r.riga(F(rf"d = N_1 \times N_2 = {colonna(d)}"), colore=VIOLA)
    sol = list(sp.linsolve((sp.Matrix.vstack(n1.T, n2.T), sp.Matrix([c1, c2])), *xs))[0]
    liberi = sorted(set().union(*(sp.sympify(e).free_symbols for e in sol)) & set(xs), key=str)
    punto = sp.Matrix([sp.sympify(e).subs({s: 0 for s in liberi}) for e in sol]).applyfunc(sp.simplify)
    r.riga(F(rf"r:\ {tupla(punto)} + t\,{tupla(d)}"), colore=VERDE)
    cos = sp.simplify(sp.Abs(ps(n1, n2)) / (sp.sqrt(ps(n1, n1)) * sp.sqrt(ps(n2, n2))))
    r.riga(F(rf"\cos\alpha = \frac{{|\langle N_1, N_2\rangle|}}{{\|N_1\|\,\|N_2\|}} = {L(cos)}"), colore=OCRA,
           stile="piccolo")
    r.valore = ("retta", punto, d)
    return r


# ------------------------------------------------------------------ cap. 4

def polinomio_caratteristico(A: C.Oggetto) -> Risultato:
    Am, nome = A.valori, A.nome
    n = Am.rows
    r = Risultato(f"polinomio caratteristico di {nome}")
    t = sp.Symbol("t")
    r.riga(F(r"p(t) = \det(tI - A) = t^n - \mathrm{tr}(A)\,t^{n-1} + \dots + (-1)^n \det A"), colore=OCRA)
    p, pf = polinomio(Am)
    tr, d = sp.simplify(Am.trace()), sp.simplify(Am.det())
    r.riga(F(rf"\mathrm{{tr}}\,{nome} = {L(tr)},\qquad \det {nome} = {L(d)}"), colore=VIOLA)
    r.riga(F(rf"p(t) = {L(p)} = {L(pf)}"), colore=VERDE)
    rad = radici(p)
    if rad and sum(rad.values()) == n and not Am.free_symbols:
        elenco = [lam for lam, m in rad.items() for _ in range(m)]
        r.riga(F(rf"\sum \lambda_i = {L(sp.simplify(sum(elenco)))} = \mathrm{{tr}},\qquad "
                 rf"\prod \lambda_i = {L(sp.simplify(sp.prod(elenco)))} = \det"), colore=OCRA, stile="piccolo")
    coeff = sp.Poly(p, t).all_coeffs()[::-1]
    pA = sp.zeros(n, n)
    for k, c in enumerate(coeff):
        pA += c * Am ** k
    pA = pA.applyfunc(sp.simplify)
    r.riga(T("Cayley-Hamilton: p(A) ="), M(pA), colore=VERDE if pA == sp.zeros(n, n) else ROSSO)
    r.valore = p
    return r
