"""Applicazioni lineari (§15 della guida, cap. 3 delle note): nucleo, immagine, nullità + rango,
iniettiva/suriettiva, matrice rappresentativa in basi B e C, cambio di base P⁻¹AP.
Stesso schema di calcoli.py: risultato esatto, passaggi, scena per il grafico."""
from __future__ import annotations

import sympy as sp

from . import calcoli as C
from .autovalori import intero
from .calcoli import F, M, T, L, Risultato, tupla
from .calcoli import _apice as apice
from .stile import GRIGIO, OCRA, ROSSO, TESTO2, VERDE, VIOLA


def _span(vettori) -> str:
    if not vettori:
        return r"\{0\}"
    return r"\mathrm{Span}\left(" + r",\ ".join(tupla(v) for v in vettori) + r"\right)"


def nucleo_immagine(A: C.Oggetto) -> Risultato:
    Am, nome = A.valori, A.nome
    m, n = Am.shape
    r = Risultato(f"nucleo e immagine di {nome}")
    r.testo(f"f(x) = {nome}x va da R{apice(n)} a R{apice(m)}. Due domande diverse: "
            f"il nucleo risolve {nome}x = 0, l'immagine si legge dalle colonne.", TESTO2)
    r.titolo_sezione("1. Gauss su A")
    r.riga(F(f"{nome} = "), M(Am))
    S, piv = C.riduci(Am, r)
    rg = len(piv)
    colonne_piv = [c for _, c in piv]
    r.riga(F(rf"\mathrm{{rg}}({nome}) = {rg}"), T(f"   (pivot nelle colonne {', '.join(str(c + 1) for c in colonne_piv) or '—'})"),
           colore=OCRA)

    r.titolo_sezione(f"2. Nucleo: {nome}x = 0")
    ker = [intero(v) for v in Am.nullspace(simplify=True)]
    liberi = [j for j in range(n) if j not in colonne_piv]
    if ker:
        r.testo(f"Le incognite senza pivot ({', '.join(f'x{j + 1}' for j in liberi)}) sono libere: "
                "una alla volta valgono 1 e le altre 0.")
    r.riga(F(rf"\ker f = {_span(ker)}"), colore=ROSSO)
    r.riga(F(rf"\dim \ker f = n - \mathrm{{rg}} = {n} - {rg} = {n - rg}"), colore=ROSSO, stile="piccolo")

    r.titolo_sezione("3. Immagine: le colonne con pivot, prese da A")
    im = [Am[:, c] for c in colonne_piv]
    r.riga(F(rf"\mathrm{{Im}}\, f = {_span(im)}"), colore=VERDE)
    r.riga(F(rf"\dim \mathrm{{Im}}\, f = \mathrm{{rg}} = {rg}"), colore=VERDE, stile="piccolo")
    r.riga(T("Errore tipico: prendere le colonne dalla forma a scala ✗ (generano un altro spazio)."),
           colore=GRIGIO, stile="piccolo")

    r.titolo_sezione("4. Nullità + rango")
    r.riga(F(rf"\dim\ker f + \dim \mathrm{{Im}}\, f = {n - rg} + {rg} = {n} = \dim \mathbb{{R}}^{{{n}}}"),
           colore=OCRA)
    iniettiva, suriettiva = rg == n, rg == m
    r.riga(T("Iniettiva ⟺ ker f = {0} ⟺ rg = n: "), T("sì" if iniettiva else "no"),
           colore=VERDE if iniettiva else ROSSO)
    r.riga(T("Suriettiva ⟺ Im f = R" + apice(m) + " ⟺ rg = m: "), T("sì" if suriettiva else "no"),
           colore=VERDE if suriettiva else ROSSO)
    if iniettiva and suriettiva:
        r.testo("Quindi è biettiva (isomorfismo): la matrice è invertibile.", VERDE)
    if n > m:
        r.testo(f"n = {n} > m = {m}: non può essere iniettiva (il nucleo ha almeno dimensione {n - m}).", TESTO2,
                "piccolo")
    elif n < m:
        r.testo(f"n = {n} < m = {m}: non può essere suriettiva (l'immagine ha dimensione al massimo {n}).", TESTO2,
                "piccolo")
    C.nota_parametri(r, Am)
    r.valore = {"rango": rg, "ker": ker, "im": im}
    An = C.numerico(Am)
    if An is not None and m in (2, 3):
        r.scena = {"tipo": "nucleo", "A": An, "ker": [C.numerico(v) for v in ker], "im": [C.numerico(v) for v in im],
                   "quadrata": m == n, "nomi": (nome,)}
    return r


def coordinate(PC: sp.Matrix, w: sp.Matrix):
    return PC.LUsolve(w).applyfunc(sp.simplify)


def matrice_basi(A: C.Oggetto, PB: C.Oggetto, PC: C.Oggetto) -> Risultato:
    Am, B, Cm = A.valori, PB.valori, PC.valori
    m, n = Am.shape
    r = Risultato(f"matrice di {A.nome} nelle basi {PB.nome}, {PC.nome}")
    r.testo(f"Le colonne di {PB.nome} sono la base B del dominio, quelle di {PC.nome} la base C del codominio.",
            TESTO2)
    dB, dC = sp.simplify(B.det()), sp.simplify(Cm.det())
    r.riga(F(rf"\det {PB.nome} = {L(dB)},\quad \det {PC.nome} = {L(dC)}"), colore=OCRA, stile="piccolo")
    if dB == 0 or dC == 0:
        r.testo("Una delle due non ha colonne indipendenti: non è una base.", ROSSO)
        return r
    r.riga(F(r"M_{C \leftarrow B}(f) = \left([f(b_1)]_C\ |\ \cdots\ |\ [f(b_n)]_C\right)"), colore=OCRA)
    colonne = []
    for j in range(n):
        b = B[:, j]
        fb = (Am * b).applyfunc(sp.simplify)
        c = coordinate(Cm, fb)
        colonne.append(c)
        r.titolo_sezione(f"Colonna {j + 1}")
        r.riga(F(rf"f(b_{{{j + 1}}}) = {A.nome}"), M(b), F("="), M(fb))
        r.riga(T("Coordinate in C: risolvo "), F(f"{PC.nome}\\,x = f(b_{{{j + 1}}})"), T(" → "), M(c), colore=VIOLA)
    Mx = sp.Matrix.hstack(*colonne)
    r.titolo_sezione("Risultato")
    r.riga(F(r"M_{C \leftarrow B}(f) = "), M(Mx), colore=VERDE)
    r.riga(T("Controllo con la formula: "), F(rf"{PC.nome}^{{-1}}\,{A.nome}\,{PB.nome} = "),
           M((Cm.inv() * Am * B).applyfunc(sp.simplify)), colore=VIOLA, stile="piccolo")
    r.riga(T("Errore tipico: mettere le coordinate di f(bᵢ) in base canonica ✗ invece che in base C."),
           colore=GRIGIO, stile="piccolo")
    r.valore = Mx
    return r


def cambio_base(A: C.Oggetto, P: C.Oggetto) -> Risultato:
    Am, Pm = A.valori, P.valori
    r = Risultato(f"{A.nome} nella base {P.nome}")
    r.testo(f"Stesso endomorfismo, nuova base B: le colonne di {P.nome}.", TESTO2)
    d = sp.simplify(Pm.det())
    r.riga(F(rf"\det {P.nome} = {L(d)}"), colore=OCRA)
    if d == 0:
        r.testo(f"det = 0: le colonne di {P.nome} non sono una base.", ROSSO)
        return r
    Pinv = Pm.inv().applyfunc(sp.simplify)
    AB = (Pinv * Am * Pm).applyfunc(sp.simplify)
    r.riga(F(rf"A_B = {P.nome}^{{-1}}\,{A.nome}\,{P.nome}"), colore=OCRA)
    r.riga(F(rf"{P.nome}^{{-1}} = "), M(Pinv))
    r.riga(F(rf"{A.nome}{P.nome} = "), M((Am * Pm).applyfunc(sp.simplify)), stile="piccolo")
    r.riga(F("A_B = "), M(AB), colore=VERDE)
    r.titolo_sezione("Matrici simili: cosa non cambia")
    t = sp.Symbol("t")
    for nome_inv, f in (("det", lambda X: X.det()), ("tr", lambda X: X.trace()), ("rg", lambda X: X.rank()),
                        ("p(t)", lambda X: (t * sp.eye(X.rows) - X).det())):
        a, b = sp.expand(sp.simplify(f(Am))), sp.expand(sp.simplify(f(AB)))
        r.riga(F(rf"\mathrm{{{nome_inv.replace('(t)', '')}}}{'(t)' if '(t)' in nome_inv else ''}:\ {L(a)}"
                 rf"\ \ \mathrm{{e}}\ \ {L(b)}"), T("  uguali" if sp.simplify(a - b) == 0 else "  ✗"),
               colore=VERDE if sp.simplify(a - b) == 0 else ROSSO, stile="piccolo")
    if AB.is_diagonal():
        r.testo("A_B è diagonale: le colonne di P sono autovettori (§16).", OCRA)
    r.riga(T("Errore tipico: P A P⁻¹ ✗ (l'ordine conta)."), colore=GRIGIO, stile="piccolo")
    r.valore = AB
    An, Pn = C.numerico(Am), C.numerico(Pm)
    if An is not None and Pn is not None and Am.rows in (2, 3):
        r.scena = {"tipo": "cambio_base", "A": An, "P": Pn, "nomi": (A.nome, P.nome)}
    return r
