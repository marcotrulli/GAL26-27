"""Test dei calcoli: confronta i risultati con sympy/numpy calcolati in modo indipendente.
Uso: .venv/bin/python -m pytest test_calcoli.py"""
import numpy as np
import pytest
import sympy as sp

from studio import calcoli as C


def vet(nome, *x):
    return C.Oggetto(nome, "vettore", sp.Matrix([C.leggi_casella(str(t)) for t in x]))


def mat(nome, righe):
    return C.Oggetto(nome, "matrice", sp.Matrix([[C.leggi_casella(str(t)) for t in r] for r in righe]))


def test_caselle():
    assert C.leggi_casella("1/3") == sp.Rational(1, 3)
    assert C.leggi_casella("0,5") == sp.Rational(1, 2)
    assert C.leggi_casella("sqrt(2)") == sp.sqrt(2)
    assert C.leggi_casella("√2") == sp.sqrt(2)
    assert C.leggi_casella("2a") == 2 * sp.Symbol("a")
    assert C.leggi_casella("a^2") == sp.Symbol("a") ** 2
    assert C.leggi_casella("") == 0
    with pytest.raises(ValueError):
        C.leggi_casella("2+")


def test_vettori():
    u, v = vet("u", 2, 1), vet("v", 1, 3)          # esempio del §17: <u, v> = 5, angolo 45°
    assert C.somma(u, v).valore == sp.Matrix([3, 4])
    assert C.scalare(u, v).valore == 5
    assert C.norma(u).valore == sp.sqrt(5)
    assert C.angolo(u, v).valore == sp.pi / 4
    p = C.proiezione(vet("v", 2, 0), vet("b", 1, 1)).valore
    assert p == sp.Matrix([1, 1])
    assert C.combinazione(u, v, sp.Integer(2), sp.Integer(-1)).valore == sp.Matrix([3, -1])
    assert C.multiplo(u, sp.Rational(1, 2)).valore == sp.Matrix([1, sp.Rational(1, 2)])


def test_vettoriale():
    u, v = vet("u", 1, 0, 0), vet("v", 0, 1, 0)
    assert C.vettoriale(u, v).valore == sp.Matrix([0, 0, 1])
    a, b = vet("a", 1, 2, 3), vet("b", 4, 5, 6)
    assert list(C.vettoriale(a, b).valore) == list(np.cross([1, 2, 3], [4, 5, 6]))


def test_matrici():
    A, B = mat("A", [[2, 1], [0, 3]]), mat("B", [[1, 1], [0, 1]])
    assert C.prodotto_mm(A, B).valore == sp.Matrix([[2, 3], [0, 3]])
    assert C.prodotto_mv(A, vet("v", 1, 1)).valore == sp.Matrix([3, 3])
    assert C.determinante(A).valore == 6
    assert C.inversa(A).valore == sp.Matrix([[2, 1], [0, 3]]).inv()
    assert C.trasposta(B).valore == sp.Matrix([[1, 0], [1, 1]])


def test_determinante_grande():
    righe = [[1, 2, 0, 1], [0, 1, 3, 0], [2, 0, 1, 1], [1, 1, 0, 2]]
    assert C.determinante(mat("A", righe)).valore == sp.Matrix(righe).det()
    assert C.determinante(mat("A", [[1, 2, 3], [4, 5, 6], [7, 8, 9]])).valore == 0


def test_determinante_parametro():
    r = C.determinante(mat("A", [["a", 1], [1, "a"]]))
    assert sp.expand(r.valore) == sp.Symbol("a") ** 2 - 1


def test_gauss_e_inversa_3x3():
    righe = [[1, 2, 0], [0, 1, 1], [2, 0, 1]]
    assert C.gauss(mat("A", righe)).valore == 3
    assert C.gauss(mat("A", [[1, 2, 3], [2, 4, 6], [1, 0, 1]])).valore == 2
    assert C.inversa(mat("A", righe)).valore == sp.Matrix(righe).inv()


def test_sistemi():
    A = mat("A", [[1, 1], [1, -1]])
    r = C.sistema(A, vet("b", 3, 1))
    assert r.scena["esito"] == "unica" and np.allclose(r.scena["x"], [2, 1])
    assert C.sistema(mat("A", [[1, 1], [2, 2]]), vet("b", 1, 3)).scena["esito"] == "nessuna"
    assert C.sistema(mat("A", [[1, 1], [2, 2]]), vet("b", 1, 2)).scena["esito"] == "infinite"


def test_controlli_dimensioni():
    op = next(o for o in C.OPERAZIONI if o.funzione is C.prodotto_mm)
    r = C.esegui(op, [mat("A", [[1, 2]]), mat("B", [[1, 2]])], [])
    assert r.valore is None and "non esiste" in r.righe[-1].pezzi[0][1]


def test_tutte_le_formule_si_disegnano():
    """Ogni formula prodotta deve essere leggibile dal mathtext di matplotlib."""
    from matplotlib.mathtext import MathTextParser
    parser = MathTextParser("path")
    u, v, w = vet("u", 2, 1), vet("v", 1, 3), vet("w", 1, "a", 2)
    A, B = mat("A", [[2, 1], [0, 3]]), mat("B", [["a", 1], [1, 2]])
    S3 = mat("S", [[1, 2, 0], [0, "a", 1], [2, 0, 1]])
    risultati = [C.somma(u, v), C.scalare(u, v), C.norma(w), C.angolo(u, v), C.proiezione(u, v),
                 C.vettoriale(w, vet("z", 1, 0, 1)), C.combinazione(u, v, sp.Integer(2), sp.Rational(1, 2)),
                 C.multiplo(u, sp.Integer(-3)), C.prodotto_mm(A, B), C.prodotto_mv(A, u),
                 C.determinante(S3), C.inversa(B), C.gauss(S3), C.sistema(A, u), C.trasposta(B),
                 C.descrivi(A), C.descrivi(w), C.scalare(w, vet("y", 1, 1, 1))]
    for r in risultati:
        for riga in r.righe:
            for pezzo in riga.pezzi:
                if pezzo[0] == "f":
                    parser.parse(f"${pezzo[1]}$", 100)
                elif pezzo[0] == "M":
                    for x in pezzo[1]:
                        parser.parse(f"${C.L(x)}$", 100)


def test_scene_si_disegnano():
    """Ogni scena prodotta dai calcoli si disegna (2D e 3D) senza errori, a ogni istante dell'animazione."""
    import matplotlib
    matplotlib.use("Agg")
    from matplotlib.backends.backend_agg import FigureCanvasAgg
    from matplotlib.figure import Figure
    from studio import grafica as G
    u2, v2, w3, z3 = vet("u", 2, 1), vet("v", 1, 3), vet("w", 1, 2, 2), vet("z", 0, 1, -1)
    A2, B2 = mat("A", [[2, -1], [1, 3]]), mat("B", [[1, 2], [0, 1]])
    S3 = mat("S", [[1, 2, 0], [0, 1, 1], [2, 0, 1]])
    R23 = mat("R", [[1, 0, 1], [0, 1, 1]])
    risultati = [C.somma(u2, v2), C.somma(w3, z3), C.multiplo(w3, sp.Integer(-2)),
                 C.combinazione(w3, z3, sp.Integer(2), sp.Integer(1)), C.scalare(w3, z3), C.norma(u2),
                 C.norma(w3), C.angolo(w3, z3), C.proiezione(w3, z3), C.vettoriale(w3, z3),
                 C.prodotto_mv(A2, u2), C.prodotto_mv(S3, w3), C.prodotto_mv(R23, w3), C.prodotto_mm(A2, B2),
                 C.prodotto_mm(S3, S3), C.determinante(A2), C.determinante(S3), C.inversa(S3), C.inversa(A2),
                 C.sistema(A2, u2), C.sistema(S3, w3), C.sistema(mat("D", [[1, 1, 1], [2, 2, 2]]), u2),
                 C.descrivi(u2), C.descrivi(w3), C.descrivi(S3), C.descrivi(R23), C.trasposta(R23),
                 C.somma_matrici(A2, B2)]
    for r in risultati:
        assert r.scena is not None, r.titolo
        d3 = G._dim(r.scena) == 3
        for u in (0.0, 0.3, 0.6, 1.0):
            fig = Figure()
            ax = fig.add_subplot(projection="3d" if d3 else None)
            R, testo = G.SCENE[r.scena["tipo"]](ax, r.scena, u, d3)
            assert R > 0 and testo
            FigureCanvasAgg(fig).draw()


# ---------------------------------------------------------------- §16

def test_diagonalizzazione_esempio_guida():
    P, D = C.diagonalizza(mat("A", [[2, 1], [0, 3]])).valore      # §16: P = (1 1; 0 1), D = diag(2, 3)
    assert P == sp.Matrix([[1, 1], [0, 1]]) and D == sp.diag(2, 3)


def test_autovalori_molteplicita():
    v = C.autovalori(mat("J", [[1, 1], [0, 1]])).valore
    assert v == {1: (2, 1)}                                         # m_a = 2, m_g = 1
    v = C.autovalori(mat("S", [[2, 0, 0], [0, 2, 0], [1, 0, 3]])).valore
    assert v == {2: (2, 2), 3: (1, 1)}


@pytest.mark.parametrize("righe, atteso", [
    ([[1, 1], [0, 1]], False),            # taglio: m_g < m_a
    ([[0, -1], [1, 0]], False),           # rotazione: radici non reali
    ([[0, 2], [1, 0]], True),             # radici ±√2, reali e distinte
    ([[1, 2], [2, 1]], True),             # simmetrica
    ([[1, 1, 0], [0, 1, 0], [0, 0, 2]], False),
])
def test_diagonalizzabile(righe, atteso):
    r = C.diagonalizza(mat("A", righe))
    assert (r.valore is not False) == atteso
    if atteso:
        P, D = r.valore
        A = sp.Matrix(righe)
        assert sp.simplify(A * P - P * D) == sp.zeros(*A.shape)


def test_parametro_risposta():
    def risposta(righe):
        r = C.diagonalizza(mat("A", righe))
        return [p[1] for p in r.righe[-1].pezzi if p[0] == "f"][0]
    assert risposta([[2, "a"], [0, 2]]) == r"a \in \{0\}"            # esempio del §16
    assert risposta([["a", 1], [0, 1]]) == r"a \notin \{1\}"
    assert risposta([[1, "a"], ["a", 1]]) == r"\mathrm{sempre}"


def test_scene_autovalori():
    from matplotlib.backends.backend_agg import FigureCanvasAgg
    from matplotlib.figure import Figure
    from studio import grafica as G
    for righe in ([[2, 1], [0, 3]], [[1, 1], [0, 1]], [[0, -1], [1, 0]], [[2, 0, 0], [0, 2, 0], [1, 0, 3]],
                  [[1, 1, 0], [0, 1, 0], [0, 0, 2]]):
        for f in (C.autovalori, C.diagonalizza):
            r = f(mat("A", righe))
            d3 = G._dim(r.scena) == 3
            for u in (0.0, 0.5, 1.0):
                fig = Figure()
                ax = fig.add_subplot(projection="3d" if d3 else None)
                G.SCENE[r.scena["tipo"]](ax, r.scena, u, d3)
                FigureCanvasAgg(fig).draw()


def test_formule_autovalori_leggibili():
    from matplotlib.mathtext import MathTextParser
    parser = MathTextParser("path")
    for righe in ([[2, 1], [0, 3]], [[2, "a"], [0, 2]], [[0, 2], [1, 0]], [[0, -1], [1, 0]],
                  [[1, "a", 0], [0, 1, 0], [0, 0, 2]]):
        for f in (C.autovalori, C.diagonalizza):
            for riga in f(mat("A", righe)).righe:
                for pezzo in riga.pezzi:
                    if pezzo[0] == "f":
                        parser.parse(f"${pezzo[1]}$", 100)
                    elif pezzo[0] == "M":
                        for x in pezzo[1]:
                            parser.parse(f"${C.L(x)}$", 100)


# ---------------------------------------------------------------- §15

def test_nucleo_immagine():
    v = C.nucleo_immagine(mat("R", [[1, 2, 3], [2, 4, 6]])).valore
    assert v["rango"] == 1 and len(v["ker"]) == 2 and len(v["im"]) == 1
    A = sp.Matrix([[1, 2, 3], [2, 4, 6]])
    assert all(A * k == sp.zeros(2, 1) for k in v["ker"])
    assert v["im"][0] == sp.Matrix([1, 2])                       # colonna con pivot, presa da A
    v = C.nucleo_immagine(mat("A", [[1, 1], [2, 2]])).valore      # rango 1 del §15
    assert v["ker"] == [sp.Matrix([1, -1])]
    assert C.nucleo_immagine(mat("A", [[2, -1], [1, 3]])).valore["ker"] == []


def test_matrice_basi_esempio_guida():
    r = C.matrice_basi(mat("F", [[2, 1], [0, 1]]), mat("Pb", [[1, 1], [1, -1]]), mat("Pc", [[1, 1], [0, 1]]))
    assert r.valore == sp.Matrix([[2, 2], [1, -1]])               # §15: M_{C<-B}(f) = (2 2; 1 -1)


def test_cambio_base():
    r = C.cambio_base(mat("A", [[2, 1], [0, 3]]), mat("P", [[1, 1], [0, 1]]))
    assert r.valore == sp.diag(2, 3)                               # con gli autovettori diventa diagonale


def test_scene_applicazioni():
    from matplotlib.backends.backend_agg import FigureCanvasAgg
    from matplotlib.figure import Figure
    from studio import grafica as G
    risultati = [C.nucleo_immagine(mat("A", [[1, 1], [2, 2]])), C.nucleo_immagine(mat("R", [[1, 2, 3], [2, 4, 6]])),
                 C.nucleo_immagine(mat("S", [[1, 2, 3], [2, 4, 6], [1, 0, 1]])),
                 C.nucleo_immagine(mat("S", [[1, 2, 3], [2, 4, 6], [3, 6, 9]])),
                 C.nucleo_immagine(mat("T", [[1, 0], [0, 1], [1, 1]])),
                 C.cambio_base(mat("A", [[2, 1], [0, 3]]), mat("P", [[1, 1], [0, 1]]))]
    for r in risultati:
        assert r.scena is not None, r.titolo
        d3 = G._dim(r.scena) == 3
        for u in (0.0, 0.5, 1.0):
            fig = Figure()
            ax = fig.add_subplot(projection="3d" if d3 else None)
            G.SCENE[r.scena["tipo"]](ax, r.scena, u, d3)
            FigureCanvasAgg(fig).draw()


def test_formule_applicazioni_leggibili():
    from matplotlib.mathtext import MathTextParser
    parser = MathTextParser("path")
    rs = [C.nucleo_immagine(mat("R", [[1, 2, 3], [2, 4, "a"]])),
          C.matrice_basi(mat("F", [[2, 1], [0, 1]]), mat("Pb", [[1, 1], [1, -1]]), mat("Pc", [[1, 1], [0, 1]])),
          C.cambio_base(mat("A", [[2, 1], [0, 3]]), mat("P", [[1, 1], [0, 1]]))]
    for r in rs:
        for riga in r.righe:
            for pezzo in riga.pezzi:
                if pezzo[0] == "f":
                    parser.parse(f"${pezzo[1]}$", 100)


# ---------------------------------------------------------------- §17

def test_gram_schmidt_esempio_guida():
    cs, ds = C.gram_schmidt(mat("B", [[1, 1], [1, 0], [0, 1]])).valore
    assert cs[1] == sp.Matrix([sp.Rational(1, 2), -sp.Rational(1, 2), 1])
    assert sp.simplify(ds[1] - sp.Matrix([1, -1, 2]) / sp.sqrt(6)) == sp.zeros(3, 1)


def test_proiezione_su_w():
    assert C.proiezione_w(vet("v", 2, 0), mat("W", [[1], [1]])).valore == sp.Matrix([1, 1])
    p = C.proiezione_w(vet("v", 1, 2, 3), mat("W", [[1, 1], [1, 0], [0, 1]])).valore
    W = sp.Matrix([[1, 1], [1, 0], [0, 1]])
    assert W.T * (sp.Matrix([1, 2, 3]) - p) == sp.zeros(2, 1)      # il resto è ortogonale a W


def test_spettrale_esempi_guida():
    for righe in ([[2, -1, -1], [-1, 2, -1], [-1, -1, 2]], [[1, 3, 0], [3, 1, 0], [0, 0, -2]], [[1, 2], [2, 1]]):
        A = sp.Matrix(righe)
        Q, D = C.spettrale(mat("A", righe)).valore
        assert sp.simplify(Q.T * Q - sp.eye(A.rows)) == sp.zeros(A.rows, A.rows)
        assert sp.simplify(Q.T * A * Q - D) == sp.zeros(A.rows, A.rows)
    Q, D = C.spettrale(mat("A", [[2, -1, -1], [-1, 2, -1], [-1, -1, 2]])).valore
    assert Q[2, 2] == -2 / sp.sqrt(6)                               # refuso delle note: il segno è meno


@pytest.mark.parametrize("righe, atteso", [
    ([[1, 2], [2, 1]], "in"), ([[2, 1], [1, 1]], "dp"), ([[1, 1, 0], [1, 2, 0], [0, 0, 3]], "dp"),
    ([[2, 0], [0, 0]], "sp"), ([[-1, 0], [0, -3]], "dn"), ([[1, 0], [0, -4]], "in"),
])
def test_forme_quadratiche(righe, atteso):
    assert C.forma_quadratica(mat("A", righe)).valore == atteso


def test_forma_con_parametro_mai_definita():
    r = C.forma_quadratica(mat("A", [[1, "k", 1], ["k", -1, 2], [1, 2, 0]]))
    testi = [p[1] for q in r.righe for p in q.pezzi]
    assert "definita positiva: mai." in testi and "definita negativa: mai." in testi


def test_forma_da_polinomio():
    A, cls = C.forma_da_polinomio(C.leggi_casella("x^2 + 4xy + y^2")).valore
    assert A == sp.Matrix([[1, 2], [2, 1]]) and cls == "in"
    A, cls = C.forma_da_polinomio(C.leggi_casella("2x^2 + 2xy + y^2")).valore
    assert A == sp.Matrix([[2, 1], [1, 1]]) and cls == "dp"


def test_scene_e_formule_euclidei():
    from matplotlib.backends.backend_agg import FigureCanvasAgg
    from matplotlib.figure import Figure
    from matplotlib.mathtext import MathTextParser
    from studio import grafica as G
    parser = MathTextParser("path")
    rs = [C.gram_schmidt(mat("B", [[1, 1], [1, 0], [0, 1]])), C.gram_schmidt(mat("B", [[1, 1], [1, 0]])),
          C.proiezione_w(vet("v", 1, 2, 3), mat("W", [[1, 1], [1, 0], [0, 1]])),
          C.proiezione_w(vet("v", 2, 0), mat("W", [[1], [1]])),
          C.spettrale(mat("A", [[2, -1, -1], [-1, 2, -1], [-1, -1, 2]])), C.forma_quadratica(mat("A", [[1, 2], [2, 1]])),
          C.forma_quadratica(mat("A", [[2, 0], [0, 0]])), C.forma_quadratica(mat("A", [[2, 1], [1, 1]])),
          C.prodotto_gram(vet("v", 1, 0), mat("G", [[1, 1], [1, 2]]), vet("w", 0, 1)),
          C.forma_da_polinomio(C.leggi_casella("4xy + z^2")),
          C.forma_quadratica(mat("A", [[1, "k", 1], ["k", -1, 2], [1, 2, 0]]))]
    for r in rs:
        for riga in r.righe:
            for pezzo in riga.pezzi:
                if pezzo[0] == "f":
                    parser.parse(f"${pezzo[1]}$", 100)
        if r.scena:
            d3 = G._dim(r.scena) == 3
            for u in (0.0, 0.5, 1.0):
                fig = Figure()
                ax = fig.add_subplot(projection="3d" if d3 else None)
                G.SCENE[r.scena["tipo"]](ax, r.scena, u, d3)
                FigureCanvasAgg(fig).draw()


# ---------------------------------------------------------------- §19

@pytest.mark.parametrize("q, n, atteso", [
    ("3x^2 + 2xy + 3y^2 + 2x + 6y + 1", 2, "ellisse"),          # esempio svolto del §19
    ("x^2 + 2y^2 - 3", 2, "ellisse"), ("xy - 1", 2, "iperbole"), ("x^2 - 2y", 2, "parabola"),
    ("x^2 - 1", 2, "rette parallele (D)"), ("x^2 + 2xy + y^2 - 2x - 2y + 1", 2, "retta doppia (D)"),
    ("x^2 - y^2", 2, "rette incidenti (D)"), ("x^2 + y^2 + 1", 2, "ellisse immaginaria (vuota)"),
    ("x^2 + y^2 - 4", 2, "ellisse (circonferenza)"),
    ("x^2 + y^2 + z^2 - 1", 3, "ellissoide (sfera)"), ("x^2 + 2y^2 + 3z^2 - 1", 3, "ellissoide"),
    ("x^2 + y^2 - z^2 - 1", 3, "iperboloide a una falda (iperbolico)"),
    ("x^2 + y^2 - z^2 + 1", 3, "iperboloide a due falde (ellittico)"), ("x^2 + y^2 - z^2", 3, "cono (D)"),
    ("x^2 + y^2 + 2z", 3, "paraboloide ellittico"), ("x^2 - y^2 + 2z", 3, "paraboloide iperbolico"),
    ("x^2 + 2y", 3, "cilindro parabolico (D)"), ("x^2 + y^2 - 1", 3, "cilindro ellittico (D)"),
    ("x^2 - y^2 - 1", 3, "cilindro iperbolico (D)"), ("x^2 - 1", 3, "piani paralleli (D)"),
    ("x^2 - y^2", 3, "piani incidenti (D)"),
    ("(x+y)^2 + 2z^2 - 6(x+y+z) + 11", 3, "cilindro ellittico (D)"),     # §19, infiniti centri
    ("x^2 + 2xy + y^2 - 2z^2 - 2x + 4y + 6z + 1", 3, "paraboloide iperbolico"),  # §19, senza centro
])
def test_quadriche(q, n, atteso):
    f = C.conica if n == 2 else C.quadrica3
    assert f(C.leggi_casella(q)).valore == atteso


def test_quadriche_valori_della_guida():
    def formule(r):
        return [p[1] for riga in r.righe for p in riga.pezzi if p[0] == "f"]
    r = C.conica(C.leggi_casella("3x^2 + 2xy + 3y^2 + 2x + 6y + 1"))
    assert r"v_0 = \left(0,\ -1\right)" in formule(r) and "c' = b^T v_0 + c = -2" in formule(r)
    r = C.quadrica3(C.leggi_casella("(x+y)^2 + 2z^2 - 6(x+y+z) + 11"))
    assert any("frac{5}{2}" in f for f in formule(r))                   # c' = −5/2 (refuso delle note)
    r = C.quadrica3(C.leggi_casella("x^2 + 2xy + y^2 - 2z^2 - 2x + 4y + 6z + 1"))
    assert any(r"3 \sqrt{2}\,z_{3}" in f for f in formule(r))            # forma metrica del §19
    assert any(r"\frac{5}{8}" in f and r"\frac{9}{8}" in f for f in formule(r))   # vertice (5/8, −9/8, 3/2)


def test_quadrica_da_matrice():
    r = C.quadrica_da_matrice(mat("A'", [[1, 0, 0], [0, 2, 0], [0, 0, -3]]))
    assert r.valore == "ellisse"


# ---------------------------------------------------------------- rette, piani, sottospazi

def test_rette_e_piani():
    assert C.distanza_punto_piano(vet("X", 1, 1, 1), vet("P", 0, 0, 0), vet("n", 0, 0, 1)).valore == 1
    assert C.distanza_punto_retta(vet("X", 0, 1), vet("P", 0, 0), vet("d", 1, 1)).valore == sp.sqrt(2) / 2
    assert C.due_rette(vet("a", 0, 0, 0), vet("b", 1, 0, 0), vet("c", 0, 1, 1), vet("e", 0, 1, 0)).valore == ("sghembe", 1)
    assert C.due_rette(vet("a", 0, 0), vet("b", 1, 0), vet("c", 0, 1), vet("e", 2, 0)).valore == ("parallele", 1)
    assert C.due_rette(vet("a", 0, 0, 0), vet("b", 1, 0, 0), vet("c", 0, 1, 0), vet("e", 0, 1, 0)).valore[0] == "incidenti"


def test_sottospazi():
    assert C.indipendenza(mat("A", [[1, 2, 3], [2, 4, 6], [1, 0, 1]])).valore == 2
    x, y, z = sp.symbols("x y z")
    assert C.cartesiane(mat("A", [[1, 0], [0, 1], [1, 1]])).valore == [x + y - z]
    assert C.coordinate(vet("v", 2, 5), mat("B", [[1, 1], [0, 1]])).valore == sp.Matrix([-3, 5])   # §15
    assert C.grassmann(mat("U", [[1, 0], [0, 1], [0, 0]]), mat("W", [[1, 0], [0, 0], [0, 1]])).valore == (3, 1)


def test_scene_e_formule_nuove():
    from matplotlib.backends.backend_agg import FigureCanvasAgg
    from matplotlib.figure import Figure
    from matplotlib.mathtext import MathTextParser
    from studio import grafica as G
    parser = MathTextParser("path")
    rs = [C.conica(C.leggi_casella(q)) for q in ("3x^2 + 2xy + 3y^2 + 2x + 6y + 1", "xy - 1", "x^2 - 2y", "x^2 - y^2")]
    rs += [C.quadrica3(C.leggi_casella(q)) for q in ("x^2 + y^2 - z^2 - 1", "x^2 + y^2 - z^2 + 1", "x^2 + y^2 - z^2",
                                                     "x^2 + y^2 + 2z", "x^2 + 2y", "x^2 - y^2 - 1", "x^2 - 1",
                                                     "x^2 + 2xy + y^2 - 2z^2 - 2x + 4y + 6z + 1")]
    rs += [C.retta(vet("P", 1, 0, 0), vet("d", 1, 1, 1)), C.piano_tre_punti(vet("P", 1, 0, 0), vet("Q", 0, 1, 0), vet("R", 0, 0, 1)),
           C.distanza_punto_piano(vet("X", 1, 1, 1), vet("P", 0, 0, 0), vet("n", 0, 0, 1)),
           C.distanza_punto_retta(vet("X", 0, 1), vet("P", 0, 0), vet("d", 1, 1)),
           C.due_rette(vet("a", 0, 0, 0), vet("b", 1, 0, 0), vet("c", 0, 1, 1), vet("e", 0, 1, 0)),
           C.indipendenza(mat("A", [[1, 2, 3], [2, 4, 6], [1, 0, 1]])), C.cartesiane(mat("A", [[1, 0], [0, 1], [1, 1]])),
           C.coordinate(vet("v", 2, 5), mat("B", [[1, 1], [0, 1]])),
           C.grassmann(mat("U", [[1, 0], [0, 1], [0, 0]]), mat("W", [[1, 0], [0, 0], [0, 1]]))]
    for r in rs:
        for riga in r.righe:
            for pezzo in riga.pezzi:
                if pezzo[0] == "f":
                    parser.parse(f"${pezzo[1]}$", 100)
        if r.scena:
            d3 = G._dim(r.scena) == 3
            for u in (0.0, 0.5, 1.0):
                fig = Figure()
                ax = fig.add_subplot(projection="3d" if d3 else None)
                G.SCENE[r.scena["tipo"]](ax, r.scena, u, d3)
                FigureCanvasAgg(fig).draw()


# ---------------------------------------------------------------- operazioni aggiunte (extra.py)

def _op(nome):
    return next(o for o in C.OPERAZIONI if o.nome == nome)


def test_ordine_operazioni():
    nomi = [o.nome for o in C.OPERAZIONI]
    assert len(nomi) == len(set(nomi))
    assert nomi[:4] == ["u + v", "k · u", "α·u + β·v", "A + B"]
    assert C.OPERAZIONI[-1].gruppo.startswith("Coniche")


def test_complemento_e_proiettore():
    Bs = mat("Bs", [[1, 1], [1, 0], [0, 1]])
    base = C.esegui(_op("complemento ortogonale W⊥"), [Bs], []).valore
    assert len(base) == 1 and all((Bs.valori.T * b) == sp.zeros(2, 1) for b in base)
    P = C.esegui(_op("matrice di proiezione P"), [Bs], []).valore
    assert P == P.T and P * P == P and P.trace() == 2 and P * Bs.valori == Bs.valori


def test_decomposizione_spettrale():
    Sy = mat("Sy", [[2, -1, -1], [-1, 2, -1], [-1, -1, 2]])
    pr = C.esegui(_op("decomposizione spettrale Σ λᵢPᵢ"), [Sy], []).valore
    assert sum((lam * P for lam, P in pr), sp.zeros(3, 3)) == Sy.valori
    assert sum((P for _, P in pr), sp.zeros(3, 3)) == sp.eye(3)


def test_ortogonale_riflessione_rotazione():
    rot = mat("Q", [[0, -1], [1, 0]])
    assert C.esegui(_op("matrice ortogonale? (QᵀQ = I)"), [rot], []).valore is True
    assert C.esegui(_op("matrice ortogonale? (QᵀQ = I)"), [mat("Q", [[1, 1], [0, 1]])], []).valore is False
    Bs = mat("Bs", [[1, 1], [1, 0], [0, 1]])
    w = vet("w", 1, 2, 2)
    y = C.esegui(_op("riflessione di v rispetto a W"), [w, Bs], []).valore
    assert (y.T * y)[0] == 9
    y = C.esegui(_op("rotazione attorno a un asse in R³"),
                 [vet("P", 0, 0, 0), vet("d", 0, 0, 1), vet("v", 1, 0, 0)], [sp.pi / 2]).valore
    assert y == sp.Matrix([0, 1, 0])


def test_span_e_completamento():
    A = mat("A", [[1, 0], [0, 1], [0, 1]])
    assert C.esegui(_op("v appartiene a Span(A)?"), [vet("v", 1, 2, 2), A], []).valore is True
    assert C.esegui(_op("v appartiene a Span(A)?"), [vet("v", 0, 1, 0), A], []).valore is False
    Bf = C.esegui(_op("completamento a una base di Rⁿ"), [A], []).valore
    assert Bf.shape == (3, 3) and Bf.det() != 0 and Bf[:, :2] == A.valori


def test_sistema_con_parametro():
    a = sp.Symbol("a")
    A = C.Oggetto("A", "matrice", sp.Matrix([[1, 1], [1, a]]))
    b = vet("b", 1, 2)
    assert C.esegui(_op("sistema con parametro (Rouché)"), [A, b], []).valore == [(1, 1, 2)]


def test_retta_piano_due_piani_polinomio():
    r = C.esegui(_op("retta e piano in R³"), [vet("P", 0, 0, 0), vet("d", 1, 1, 1), vet("Q", 0, 0, 1),
                                               vet("N", 0, 0, 1)], []).valore
    assert r[0] == "incidenti" and r[1] == sp.Matrix([1, 1, 1])
    r = C.esegui(_op("retta e piano in R³"), [vet("P", 0, 0, 3), vet("d", 1, 0, 0), vet("Q", 0, 0, 1),
                                               vet("N", 0, 0, 1)], []).valore
    assert r == ("parallela", 2)
    r = C.esegui(_op("due piani in R³"), [vet("a", 0, 0, 0), vet("N", 1, 0, 0), vet("b", 0, 0, 0),
                                           vet("M", 0, 1, 0)], []).valore
    assert r[0] == "retta" and r[2] == sp.Matrix([0, 0, 1])
    Sy = mat("Sy", [[2, -1, -1], [-1, 2, -1], [-1, -1, 2]])
    p = C.esegui(_op("polinomio caratteristico e traccia"), [Sy], []).valore
    assert sp.expand(p - (sp.Symbol("t") ** 3 - 6 * sp.Symbol("t") ** 2 + 9 * sp.Symbol("t"))) == 0
