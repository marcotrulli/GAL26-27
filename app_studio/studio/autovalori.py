"""Autovalori, autovettori e diagonalizzazione (§16 della guida, cap. 4 delle note).
Stesso schema di calcoli.py: risultato esatto, passaggi sulla lavagna, scena per il grafico.
Con un parametro (per esempio a) trova i valori speciali e li studia uno per uno."""
from __future__ import annotations

from itertools import combinations

import sympy as sp

from . import calcoli as C
from .calcoli import F, M, T, L, Risultato, par, tupla
from .stile import GRIGIO, OCRA, ROSSO, TESTO2, VERDE, VIOLA

t = sp.Symbol("t")


# ------------------------------------------------------------------ conti senza passaggi

def intero(v: sp.Matrix) -> sp.Matrix:
    """Riscala un vettore di base per avere interi piccoli (togliendo i denominatori)."""
    v = sp.Matrix(v).applyfunc(sp.simplify)
    den = [sp.fraction(sp.together(x))[1] for x in v]
    if all(d.is_Integer for d in den):
        m = sp.ilcm(*[int(d) for d in den]) if den else 1
        v = v * m
        g = sp.gcd(list(v)) if all(x.is_Integer for x in v) else 1
        if g not in (0, 1):
            v = v / g
    primo = next((x for x in v if x != 0), 1)
    if primo.is_number and primo.is_real and primo < 0:
        v = -v
    return v.applyfunc(sp.simplify)


def polinomio(A: sp.Matrix):
    n = A.rows
    p = sp.expand((t * sp.eye(n) - A).det())
    return p, sp.factor(p)


def radici(p) -> dict:
    """{autovalore: molteplicità algebrica}; con radici non esprimibili usa i valori approssimati."""
    r = sp.roots(sp.Poly(p, t))
    if sum(r.values()) < sp.degree(p, t):
        r = {sp.nsimplify(x): 1 for x in sp.Poly(p, t).nroots()}
    return {k: r[k] for k in sorted(r, key=_ordine)}


def autospazio(A: sp.Matrix, lam):
    """(λI − A, base dell'autospazio). Se sympy non riconosce lo zero (radici con radicali annidati)
    prende la base da A.eigenvects()."""
    Ml = (lam * sp.eye(A.rows) - A).applyfunc(sp.simplify)
    base = Ml.nullspace(simplify=True)
    if not base:
        for mu, _, vs in A.eigenvects(simplify=True):
            if sp.simplify(mu - lam) == 0 or abs(complex(sp.N(mu - lam))) < 1e-10:
                base = vs
                break
    return Ml, [intero(v) for v in base]


def semplice(lam) -> bool:
    """λ abbastanza semplice da mostrare il Gauss su λI − A (interi, frazioni, una radice quadrata)."""
    return lam.is_rational is True or sp.count_ops(lam) <= 3 or not lam.is_number


def e_reale(x):
    """True o False; None se dipende da un parametro (per esempio λ = a)."""
    if x.is_number:
        return bool(abs(sp.im(sp.N(x))) < 1e-12)
    return x.is_real


def _ordine(x):
    """Prima i reali in ordine crescente, poi i complessi, poi quelli con parametri."""
    if x.is_number:
        z = complex(sp.N(x))
        return (0 if abs(z.imag) < 1e-12 else 1, z.real, z.imag, "")
    return (2, 0, 0, str(x))


def studio_rapido(A: sp.Matrix) -> dict:
    """Esito senza passaggi: autovalori, m_a, m_g, diagonalizzabile su R e su C."""
    p, _ = polinomio(A)
    r = radici(p)
    dati = []
    for lam, ma in r.items():
        _, base = autospazio(A, lam)
        dati.append((lam, ma, len(base), base))
    regolari = all(mg == ma for _, ma, mg, _ in dati)
    reali = all(e_reale(lam) is True for lam, *_ in dati)
    return {"dati": dati, "su_C": regolari, "su_R": regolari and reali, "reali": reali}


# ------------------------------------------------------------------ passaggi

def _passaggi_polinomio(r: Risultato, A: sp.Matrix, nome: str):
    n = A.rows
    r.titolo_sezione("1. Polinomio caratteristico")
    r.riga(F(rf"p_{{{nome}}}(t) = \det(tI - {nome}) = \det"), M((t * sp.eye(n) - A).applyfunc(sp.simplify)),
           colore=OCRA)
    p, pf = polinomio(A)
    if n == 2:
        tr, d = sp.simplify(A.trace()), sp.simplify(A.det())
        r.riga(F(rf"= t^2 - \mathrm{{tr}}({nome})\,t + \det {nome} = t^2 - {par(tr)}\,t + {par(d)}"),
               stile="piccolo")
    r.riga(F(rf"p_{{{nome}}}(t) = {L(p)}"), colore=VERDE)
    if pf != p:
        r.riga(F(rf"= {L(pf)}"), colore=VERDE)
    return p, radici(p)


def _passaggi_autospazi(r: Risultato, A: sp.Matrix, nome: str, rad: dict):
    r.titolo_sezione("2. Autovalori e molteplicità algebrica")
    for k, (lam, ma) in enumerate(rad.items()):
        campo = "  (non reale)" if e_reale(lam) is False else ""
        r.riga(F(rf"\lambda_{{{k + 1}}} = {L(lam)}"), T(f"   m_a = {ma}{campo}"),
               colore=ROSSO if e_reale(lam) is False else VERDE)
    r.titolo_sezione("3. Autospazi: un Gauss per ogni λ")
    dati = []
    for k, (lam, ma) in enumerate(rad.items()):
        Ml, base = autospazio(A, lam)
        if semplice(lam):
            r.riga(F(rf"\lambda = {L(lam)}:\quad {par(lam)}\,I - {nome} = "), M(Ml), colore=OCRA)
            C.riduci(Ml, r)
        else:
            r.riga(F(rf"\lambda = {L(lam)}"), T(": radice con radicali, salto i passaggi di Gauss."), colore=OCRA)
        mg = len(base)
        r.riga(F(rf"V_{{{L(lam)}}} = \ker({par(lam)}I - {nome}) = \mathrm{{Span}}\left("
                 + r",\ ".join(tupla(v) for v in base) + r"\right)"), colore=VERDE)
        esito = "regolare" if mg == ma else "NON regolare"
        r.riga(F(rf"m_g({L(lam)}) = n - \mathrm{{rg}} = {A.rows} - {A.rows - mg} = {mg}"),
               T(f"   (m_a = {ma}: {esito})"), colore=VERDE if mg == ma else ROSSO, stile="piccolo")
        dati.append((lam, ma, mg, base))
    return dati


def _controllo_ordine(r):
    r.riga(T("Regola: "), F(r"1 \leq m_g(\lambda) \leq m_a(\lambda)"),
           T(". Gli autovalori semplici sono sempre regolari."), colore=TESTO2, stile="piccolo")


def _parametri(A):
    return sorted(A.free_symbols, key=str)


def _valori_speciali(A: sp.Matrix, rad: dict, a) -> list:
    """Valori di a in cui due autovalori coincidono o il rango di (λI − A) scende."""
    speciali = set()
    lst = list(rad)
    for x, y in combinations(lst, 2):
        for s in sp.solve(sp.Eq(x, y), a):
            speciali.add(s)
    for lam in lst:
        Ml = (lam * sp.eye(A.rows) - A).applyfunc(sp.simplify)
        rg = Ml.rank(simplify=True)
        if rg == 0:
            continue
        minori = [sp.simplify(Ml.extract(list(i), list(j)).det())
                  for i in combinations(range(A.rows), rg) for j in combinations(range(A.cols), rg)]
        minori = [m for m in minori if m != 0]
        if minori and all(m.has(a) for m in minori):
            sol = sp.solve(minori, a, dict=True)
            for d in sol:
                if a in d:
                    speciali.add(d[a])
    return sorted([s for s in speciali if s.is_number and e_reale(s)], key=lambda s: float(sp.re(sp.N(s))))


def _studio_parametro(r: Risultato, A: sp.Matrix, nome: str, rad: dict, dati: list):
    a = _parametri(A)[0]
    r.titolo_sezione(f"4. Studio del parametro {a}")
    speciali = _valori_speciali(A, rad, a)
    if not speciali:
        r.testo(f"Nessun valore di {a} fa coincidere gli autovalori o scendere un rango.", TESTO2)
    else:
        r.riga(T("Valori da studiare a parte (prima di dividere!): "),
               F(rf"{L(a)} \in \{{{', '.join(L(s) for s in speciali)}\}}"), colore=ROSSO)
    generico = all(mg == ma for _, ma, mg, _ in dati) and all(e_reale(l) is not False for l, *_ in dati)
    altri = f"Per {a} ∉ {{{', '.join(str(s) for s in speciali)}}}" if speciali else f"Per ogni {a}"
    if generico:
        r.testo(f"{altri}: tutti gli autovalori sono regolari, quindi la matrice è diagonalizzabile"
                + (" (se gli autovalori sono reali)." if not all(l.is_real for l, *_ in dati) else "."), VERDE)
    else:
        r.testo(f"{altri}: c'è un autovalore non regolare, quindi la matrice non è diagonalizzabile.", ROSSO)
    for s in speciali:
        As = A.subs(a, s).applyfunc(sp.simplify)
        e = studio_rapido(As)
        pezzi = ", ".join(f"λ = {sp.simplify(l)} (m_a {ma}, m_g {mg})" for l, ma, mg, _ in e["dati"])
        r.riga(F(rf"{L(a)} = {L(s)}:\ "), M(As), T(f"  {pezzi}"), stile="piccolo",
               colore=VERDE if e["su_R"] else ROSSO)
        r.testo("→ diagonalizzabile su ℝ" if e["su_R"] else (
            "→ non diagonalizzabile su ℝ (lo è su ℂ)" if e["su_C"] else "→ non diagonalizzabile"),
            VERDE if e["su_R"] else ROSSO, "piccolo")
    dg = [s for s in speciali if studio_rapido(A.subs(a, s))["su_R"]]
    r.titolo_sezione("Risposta")
    if generico:
        no = [s for s in speciali if s not in dg]
        r.riga(T(f"{nome} diagonalizzabile su ℝ ⟺ "), F(rf"{L(a)} \notin \{{{', '.join(L(s) for s in no)}\}}"
                                                       if no else r"\mathrm{sempre}"), colore=VERDE)
    else:
        r.riga(T(f"{nome} diagonalizzabile su ℝ ⟺ "), F(rf"{L(a)} \in \{{{', '.join(L(s) for s in dg)}\}}"
                                                       if dg else r"\mathrm{mai}"), colore=VERDE)


def _scena(A: sp.Matrix, dati, diag: bool):
    An = C.numerico(A)
    if An is None or A.rows not in (2, 3):
        return None
    vettori = []
    for lam, ma, mg, base in dati:
        if e_reale(lam) is not True:
            continue
        for v in base:
            vn = C.numerico(v)
            if vn is not None:
                vettori.append((float(sp.N(lam)), vn))
    complessi = any(e_reale(lam) is False for lam, *_ in dati)
    return {"tipo": "autovalori", "A": An, "autovettori": vettori, "diag": diag, "complessi": complessi,
            "nomi": ("A",)}


# ------------------------------------------------------------------ operazioni

def autovalori(A: C.Oggetto) -> Risultato:
    Am, nome = A.valori, A.nome
    r = Risultato(f"autovalori di {nome}")
    r.testo(r"Cerco λ e v ≠ 0 con Av = λv, cioè (λI − A)v = 0 con soluzione non nulla: det(λI − A) = 0.", TESTO2)
    p, rad = _passaggi_polinomio(r, Am, nome)
    dati = _passaggi_autospazi(r, Am, nome, rad)
    _controllo_ordine(r)
    r.valore = {lam: (ma, mg) for lam, ma, mg, _ in dati}
    if _parametri(Am):
        _studio_parametro(r, Am, nome, rad, dati)
    sc = _scena(Am, dati, diag=False)
    if sc:
        sc["nomi"] = (nome,)
    r.scena = sc
    return r


def diagonalizza(A: C.Oggetto) -> Risultato:
    Am, nome = A.valori, A.nome
    n = Am.rows
    r = Risultato(f"diagonalizzazione di {nome}")
    r.testo("Procedura d'esame: polinomio, autovalori, autospazi, confronto m_g e m_a, poi P e D.", TESTO2)
    p, rad = _passaggi_polinomio(r, Am, nome)
    dati = _passaggi_autospazi(r, Am, nome, rad)
    _controllo_ordine(r)
    if _parametri(Am):
        _studio_parametro(r, Am, nome, rad, dati)
        return r
    regolari = all(mg == ma for _, ma, mg, _ in dati)
    reali = all(e_reale(l) is True for l, *_ in dati)
    r.titolo_sezione("4. Criterio")
    somma_mg = " + ".join(str(mg) for _, _, mg, _ in dati)
    r.riga(F(rf"\sum m_g = {somma_mg} = {sum(mg for _, _, mg, _ in dati)}"), T(f"   (serve {n})"),
           colore=OCRA)
    if not reali:
        r.testo("Il polinomio non si fattorizza in fattori reali: non è diagonalizzabile su ℝ.", ROSSO)
        if regolari:
            r.testo("Su ℂ invece tutti gli autovalori sono regolari: è diagonalizzabile su ℂ.", VERDE)
        r.valore = False
    elif not regolari:
        cattivi = [l for l, ma, mg, _ in dati if mg < ma]
        r.riga(T("Autovalore non regolare: "), F(r",\ ".join(L(l) for l in cattivi)),
               T(" ha m_g < m_a. Non è diagonalizzabile."), colore=ROSSO)
        r.testo("Le radici reali da sole non bastano: servono n autovettori indipendenti.", TESTO2, "piccolo")
        r.valore = False
    else:
        r.testo(f"Tutti gli autovalori sono reali e regolari: {nome} è diagonalizzabile.", VERDE)
        colonne, diag = [], []
        for lam, ma, mg, base in dati:
            for v in base:
                colonne.append(v)
                diag.append(lam)
        P = sp.Matrix.hstack(*colonne)
        D = sp.diag(*diag)
        r.titolo_sezione("5. P e D")
        r.riga(F("P = "), M(P), F(r"\qquad D = "), M(D), colore=VERDE)
        r.testo("Colonne di P: gli autovettori. Diagonale di D: gli autovalori, nello stesso ordine.", TESTO2,
                "piccolo")
        AP, PD = (Am * P).applyfunc(sp.simplify), (P * D).applyfunc(sp.simplify)
        r.riga(T("Controllo, più rapido dell'inversa: "), F(rf"{nome}P = "), M(AP), F("= PD ="), M(PD),
               colore=VIOLA)
        r.riga(F(rf"\det P = {L(P.det())} \neq 0 \ \Rightarrow\ P^{{-1}}{nome}P = D"), colore=VIOLA)
        if Am == Am.T:
            r.testo("A è simmetrica: gli autovettori di autovalori diversi sono ortogonali "
                    "(teorema spettrale, §17).", OCRA, "piccolo")
        r.riga(T("Errore tipico: scambiare l'ordine in D, per esempio "),
               F(r"D = \mathrm{diag}(" + ", ".join(L(x) for x in reversed(diag)) + ")"),
               T(" con questa P ✗"), colore=GRIGIO, stile="piccolo")
        r.valore = (P, D)
    sc = _scena(Am, dati, diag=bool(reali and regolari))
    if sc:
        sc["nomi"] = (nome,)
    r.scena = sc
    return r
