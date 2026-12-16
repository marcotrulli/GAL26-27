"""Coniche e quadriche (§19 della guida, cap. 6 delle note): matrici A, b, c e A', centro, c',
asse e vertice, forma canonica metrica e affine, nome dalla tabella, simmetrie e rotazione.
Procedura della guida (6.2.3). Stesso schema di calcoli.py: risultato esatto, passaggi, scena."""
from __future__ import annotations

import sympy as sp

from . import calcoli as C
from .autovalori import autospazio, intero, polinomio, radici
from .calcoli import F, M, T, L, Risultato, par, tupla
from .euclidei import _gs, _normalizza, ps
from .stile import GRIGIO, OCRA, ROSSO, TESTO2, VERDE, VIOLA

X = sp.symbols("x y z")


def _segno(x):
    x = sp.simplify(x)
    return 0 if x == 0 else (1 if float(sp.N(x)) > 0 else -1)


# ------------------------------------------------------------------ dati della quadrica

def da_polinomio(q, n=None):
    """q(x, y[, z]) -> (A, b, c, variabili) con A simmetrica, b metà dei coefficienti lineari.
    n = 2 (conica) o 3 (quadrica di R³); None: 3 solo se compare z."""
    q = sp.expand(q)
    if n is None:
        n = 3 if X[2] in q.free_symbols else 2
    if n == 2 and X[2] in q.free_symbols:
        raise ValueError("una conica usa solo x e y: per z scegli «quadrica in R³»")
    estranei = q.free_symbols - set(X[:n])
    if estranei:
        raise ValueError("variabili ammesse: " + ", ".join(str(v) for v in X[:n]))
    var = X[:n]
    A, b = sp.zeros(n, n), sp.zeros(n, 1)
    resto = q
    for i in range(n):
        A[i, i] = q.coeff(var[i], 2)
        for j in range(i + 1, n):
            A[i, j] = A[j, i] = q.coeff(var[i], 1).coeff(var[j], 1) / 2
    lineare = q.subs({v: 0 for v in var})
    for i in range(n):
        altri = {v: 0 for k, v in enumerate(var) if k != i}
        b[i] = sp.expand(q.subs(altri)).coeff(var[i], 1) / 2
    c = lineare
    x = sp.Matrix(var)
    if sp.expand((x.T * A * x)[0] + 2 * (b.T * x)[0] + c - resto) != 0:
        raise ValueError("serve un polinomio di grado al massimo 2 in x, y (e z)")
    return A, b, c, var


def nome(n, lam, centro, cp):
    """Nome dalla tabella della guida. lam: autovalori non nulli; cp: c' (a centro) o None."""
    pos = sum(1 for l in lam if _segno(l) > 0)
    neg = len(lam) - pos
    p = len(lam)
    if not centro:
        if n == 2:
            return "parabola"
        if p == 2:
            return "paraboloide ellittico" if pos in (0, 2) else "paraboloide iperbolico"
        return "cilindro parabolico (D)"
    s = _segno(cp)
    stesso = pos == p or neg == p            # tutti gli autovalori dello stesso segno
    if n == 2:
        if p == 2:
            if s == 0:
                return "punto (D)" if stesso else "rette incidenti (D)"
            if stesso:
                return "ellisse" if (pos == 2) == (s < 0) else "ellisse immaginaria (vuota)"
            return "iperbole"
        if s == 0:
            return "retta doppia (D)"
        return "rette parallele (D)" if (pos == 1) == (s < 0) else "rette parallele immaginarie (vuota, D)"
    if p == 3:
        if s == 0:
            return "punto (D)" if stesso else "cono (D)"
        if stesso:
            return "ellissoide" if (pos == 3) == (s < 0) else "ellissoide immaginario (vuoto)"
        # un solo segno diverso: conta quanti hanno il segno di −c'
        concordi = pos if s < 0 else neg     # autovalori con segno opposto a c'
        return "iperboloide a una falda (iperbolico)" if concordi == 2 else "iperboloide a due falde (ellittico)"
    if p == 2:
        if s == 0:
            return "retta doppia (D)" if stesso else "piani incidenti (D)"
        if stesso:
            return "cilindro ellittico (D)" if (pos == 2) == (s < 0) else "cilindro immaginario (vuoto, D)"
        return "cilindro iperbolico (D)"
    if s == 0:
        return "piano doppio (D)"
    return "piani paralleli (D)" if (pos == 1) == (s < 0) else "piani paralleli immaginari (vuoto, D)"


def _termine(k, corpo, primo):
    """«+ 3 z_1^2», «- z_2^2», ... con il coefficiente 1 sottinteso."""
    k = sp.simplify(k)
    neg = k.is_number and bool(k < 0)
    mod = -k if neg else k
    coeff = "" if (mod == 1 and corpo) else (par(mod) if not mod.is_number else L(mod))
    testo = f"{coeff}\\,{corpo}" if coeff and corpo else (coeff or corpo)
    if primo:
        return ("-" if neg else "") + testo
    return (" - " if neg else " + ") + testo


def _forma_testo(coeff, var, termine):
    """coeff: lista (coefficiente, nome variabile, potenza); termine: costante o None -> «... = 0»."""
    s = ""
    for k, v, e in coeff:
        if sp.simplify(k) == 0:
            continue
        s += _termine(k, v + ("^2" if e == 2 else ""), not s)
    if termine is not None and sp.simplify(termine) != 0:
        s += _termine(termine, "", not s)
    return (s or "0") + " = 0"


# ------------------------------------------------------------------ classificazione con passaggi

def classifica(A: sp.Matrix, b: sp.Matrix, c, r: Risultato, var):
    n = A.rows
    Ap = A.row_join(b).col_join(b.T.row_join(sp.Matrix([[c]])))
    r.titolo_sezione("1. Matrici A, b, c e A'")
    r.riga(F("A = "), M(A), F(r",\quad b = "), M(b), F(rf",\quad c = {L(c)}"), colore=OCRA)
    r.riga(T("Fuori diagonale e in b va la metà dei coefficienti."), colore=TESTO2, stile="piccolo")
    dAp = sp.simplify(Ap.det())
    r.riga(F("A' = "), M(Ap, n), F(rf"\qquad \det A' = {L(dAp)}"))
    r.testo("det A' = 0: quadrica degenere (D)." if dAp == 0 else "det A' ≠ 0: non degenere.",
            ROSSO if dAp == 0 else VERDE, "piccolo")

    r.titolo_sezione("2. Equazione dei centri  A x = −b")
    aum = A.row_join(-b)
    r.riga(M(aum, n))
    S, piv = C.riduci(aum, r, barra=n)
    rA = sum(1 for _, k in piv if k < n)
    centro = rA == len(piv)
    sol = None
    if centro:
        sol = list(sp.linsolve((A, -b), *var))[0]
        liberi = sorted(set().union(*(sp.sympify(x).free_symbols for x in sol)) & set(var), key=str)
        v0 = sp.Matrix([sp.sympify(x).subs({l: 0 for l in liberi}) for x in sol])
        if liberi:
            tt = sp.Symbol("t")
            gen = [sp.sympify(x).subs({liberi[0]: tt}) for x in sol]
            r.riga(T("Infiniti centri: "), F(tupla(gen) + r",\ t \in \mathbb{R}"), T(" → scelgo "),
                   F(rf"v_0 = {tupla(v0)}"), colore=VERDE)
        else:
            r.riga(T("Un solo centro: "), F(rf"v_0 = {tupla(v0)}"), colore=VERDE)
        cp = sp.simplify((b.T * v0)[0] + c)
        r.riga(F(rf"c' = b^T v_0 + c = {L(cp)}"), colore=OCRA)
        r.riga(T("Controllo: "), F(rf"q(v_0) = {L(sp.simplify((v0.T * A * v0)[0] + 2 * (b.T * v0)[0] + c))}"),
               colore=VIOLA, stile="piccolo")
    else:
        r.testo("Il sistema è impossibile (rg A < rg(A | −b)): la quadrica è senza centro.", ROSSO)

    r.titolo_sezione("3. Autovalori di A")
    p, pf = polinomio(A)
    r.riga(F(rf"p_A(t) = {L(pf)}"), colore=OCRA)
    rad = radici(p)
    lam = []
    for l, ma in rad.items():
        if l != 0:
            lam += [l] * ma
    r.riga(T("Autovalori non nulli: "), F(r",\ ".join(L(l) for l in lam)), colore=VERDE)

    # basi ortonormali di autovettori (servono per simmetrie e disegno)
    autovettori = []
    for l, ma in rad.items():
        _, base = autospazio(A, l)
        ort = _gs(base) if len(base) > 1 else base
        for v in ort:
            autovettori.append((l, _normalizza(v)))

    if centro:
        r.titolo_sezione("4. Forma canonica (a centro)")
        zs = [f"z_{{{i + 1}}}" for i in range(len(lam))]
        metrica = _forma_testo([(l, zz, 2) for l, zz in zip(lam, zs)], var, cp)
        r.riga(T("Metrica: "), F(metrica), colore=VERDE)
        sc = _segno(cp)
        if sc != 0:
            r.riga(T("Divisa per c': "), F(_forma_testo([(sp.simplify(l / cp), zz, 2) for l, zz in zip(lam, zs)],
                                                       var, 1)), colore=TESTO2, stile="piccolo")
        ws = [f"w_{{{i + 1}}}" for i in range(len(lam))]
        segni = sorted([_segno(l) for l in lam], reverse=True)
        affine = _forma_testo([(s_, w, 2) for s_, w in zip(segni, ws)], var, sc if sc != 0 else None)
        r.riga(T("Affine (ogni coefficiente → il suo segno): "), F(affine), colore=VERDE)
        bp = None
    else:
        r.titolo_sezione("4. Senza centro: b' = proiezione di b su ker A")
        ker = [v for l, v in autovettori if l == 0]
        bp = sum((ps(b, k) * k for k in ker), sp.zeros(n, 1)).applyfunc(sp.simplify)
        nb = sp.sqrt(ps(bp, bp))
        r.riga(F(rf"\ker A = \mathrm{{Span}}\left(" + r",\ ".join(tupla(intero(k)) for k in ker) + r"\right)"),
               colore=OCRA, stile="piccolo")
        r.riga(F(rf"b' = \pi_{{\ker A}}(b) = {tupla(bp)},\quad \|b'\| = {L(nb)}"), colore=OCRA)
        zs = [f"z_{{{i + 1}}}" for i in range(len(lam) + 1)]
        metrica = _forma_testo([(l, zz, 2) for l, zz in zip(lam, zs)] + [(2 * nb, zs[-1], 1)], var, None)
        r.riga(T("Metrica: "), F(metrica), colore=VERDE)
        segni = sorted([_segno(l) for l in lam], reverse=True)
        ws = [f"w_{{{i + 1}}}" for i in range(len(lam) + 1)]
        affine = _forma_testo([(s_, w, 2) for s_, w in zip(segni, ws)] + [(2, ws[-1], 1)], var, None)
        r.riga(T("Affine: "), F(affine), colore=VERDE)
        r.riga(T("Errore tipico: proiettare b su un solo vettore del nucleo quando dim ker A ≥ 2 ✗."),
               colore=GRIGIO, stile="piccolo")
        # asse e vertice
        r.titolo_sezione("5. Asse  A²x = −Ab  e vertice")
        A2, Ab = (A * A).applyfunc(sp.simplify), (A * b).applyfunc(sp.simplify)
        asse = list(sp.linsolve((A2, -Ab), *var))[0]
        liberi = sorted(set().union(*(sp.sympify(x).free_symbols for x in asse)) & set(var), key=str)
        tt = sp.Symbol("t")
        asse_t = sp.Matrix([sp.sympify(x).subs({liberi[0]: tt} if liberi else {}) for x in asse])
        if len(liberi) > 1:
            asse_t = asse_t.subs({l: 0 for l in liberi[1:]})
        r.riga(F(rf"\mathcal{{A}} = \left\{{{tupla(asse_t)}\ :\ t \in \mathbb{{R}}\right\}}"), colore=OCRA)
        eq_t = sp.expand((asse_t.T * A * asse_t)[0] + 2 * (b.T * asse_t)[0] + c)
        sol_t = sp.solve(sp.Eq(eq_t, 0), tt)
        r.riga(F(rf"q(\mathrm{{asse}}(t)) = {L(eq_t)} = 0"), T(" → " + (f"t = {sol_t[0]}" if sol_t else "nessuna")),
               stile="piccolo")
        if sol_t:
            v0 = asse_t.subs(tt, sol_t[0]).applyfunc(sp.simplify)
            r.riga(T("Vertice: "), F(rf"v_0 = {tupla(v0)}"), colore=VERDE)
        else:
            v0 = asse_t.subs(tt, 0)
        cp = None

    tipo = nome(n, lam, centro, cp)
    if tipo in ("ellisse", "ellissoide") and len(set(lam)) == 1:
        tipo += " (circonferenza)" if n == 2 else " (sfera)"
    r.titolo_sezione("Risultato")
    r.riga(T(f"Tipo: {tipo}."),
           colore=VERDE if "(D)" not in tipo and "vuot" not in tipo else ROSSO)
    # simmetrie e rotazione
    if n == 3 or centro:
        rip = [l for l, ma in rad.items() if l != 0 and ma >= 2]
        if n == 3 and rip:
            altri = [v for l, v in autovettori if l != rip[0]]
            r.riga(T("Due autovalori uguali: quadrica di rotazione, asse "),
                   F(rf"v_0 + \mathrm{{Span}}({tupla(intero(altri[0]))})" if altri else "v_0"), colore=OCRA,
                   stile="piccolo")
    if centro:
        r.testo("Simmetrie: rispetto al centro, alle rette v₀ + vⱼℝ e agli iperpiani per v₀ ortogonali agli "
                "autovettori vⱼ.", TESTO2, "piccolo")
    else:
        r.testo("Simmetrie: rispetto agli iperpiani per il vertice ortogonali agli autovettori di autovalore "
                "non nullo (contengono l'asse).", TESTO2, "piccolo")
    return {"tipo": tipo, "centro": centro, "v0": v0, "cp": cp, "lam": lam, "bp": bp,
            "autovettori": autovettori}


def _scena(A, b, c, info):
    n = A.rows
    An, bn = C.numerico(A), C.numerico(b)
    if An is None or bn is None or not sp.sympify(c).is_number:
        return None
    v0 = C.numerico(info["v0"])
    # base ortonormale nell'ordine della forma canonica: autovalori non nulli, poi b'/‖b'‖, poi il resto
    non_nulli = [(float(sp.N(l)), C.numerico(v)) for l, v in info["autovettori"] if l != 0]
    nulli = [C.numerico(v) for l, v in info["autovettori"] if l == 0]
    if info["bp"] is not None:
        bpn = C.numerico(info["bp"])
        e = bpn / (sum(bpn ** 2) ** 0.5)
        resto = [v - (v @ e) * e for v in nulli]
        resto = [v for v in resto if (v @ v) > 1e-9][:n - len(non_nulli) - 1]
        colonne = [v for _, v in non_nulli] + [e] + resto
        lin = float(2 * sp.N(sp.sqrt(ps(info["bp"], info["bp"]))))
    else:
        colonne = [v for _, v in non_nulli] + nulli
        lin = 0.0
    import numpy as np
    P = np.column_stack(colonne[:n])
    return {"tipo": "quadrica", "A": An, "b": bn, "c": float(sp.N(c)), "v0": v0, "P": P,
            "lam": [l for l, _ in non_nulli], "cp": None if info["cp"] is None else float(sp.N(info["cp"])),
            "lin": lin, "nome": info["tipo"], "n": n}


def conica(q) -> Risultato:
    return quadrica_da_polinomio(q, 2)


def quadrica3(q) -> Risultato:
    return quadrica_da_polinomio(q, 3)


def quadrica_da_polinomio(q, n=None) -> Risultato:
    r = Risultato("quadrica")
    try:
        A, b, c, var = da_polinomio(q, n)
    except (ValueError, sp.PolynomialError) as err:
        r.titolo_sezione("Equazione non valida", ROSSO)
        r.testo(f"{err}. Esempio: 3x^2 + 2xy + 3y^2 + 2x + 6y + 1.", ROSSO)
        return r
    if A == sp.zeros(*A.shape):
        r.titolo_sezione("Manca la parte di grado 2", ROSSO)
        r.testo("Con A = 0 l'equazione è lineare: è una retta o un piano, non una quadrica.", ROSSO)
        return r
    r.riga(F(rf"q = {L(sp.expand(q))} = 0"), colore=OCRA)
    r.testo("Conica in R²" if A.rows == 2 else "Quadrica in R³", TESTO2, "piccolo")
    info = classifica(A, b, c, r, var)
    r.valore = info["tipo"]
    if not A.free_symbols and not b.free_symbols:
        r.scena = _scena(A, b, c, info)
    return r


def quadrica_da_matrice(Ap: C.Oggetto) -> Risultato:
    Am = Ap.valori
    r = Risultato("quadrica")
    n = Am.rows - 1
    if Am != Am.T or n not in (2, 3):
        r.titolo_sezione("Serve la matrice completa A'", ROSSO)
        r.testo("A' è simmetrica, 3×3 per una conica o 4×4 per una quadrica di R³.", ROSSO)
        return r
    A, b, c = Am[:n, :n], Am[:n, n], Am[n, n]
    var = X[:n]
    x = sp.Matrix(var)
    q = sp.expand((x.T * A * x)[0] + 2 * (b.T * x)[0] + c)
    r.riga(F(rf"q = {L(q)} = 0"), colore=OCRA)
    info = classifica(A, b, c, r, var)
    r.valore = info["tipo"]
    if not Am.free_symbols:
        r.scena = _scena(A, b, c, info)
    return r
