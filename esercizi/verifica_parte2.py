"""Verifica con sympy di tutti i conti degli esercizi guidati 81-129. Uso: python esercizi/verifica_parte2.py"""
from sympy import *

t, k, x, y, z = symbols("t k x y z")
ok = []


def chk(nome, cond):
    ok.append((nome, bool(cond)))
    if not cond:
        print("ERRORE:", nome)


def cp(A):  # polinomio caratteristico come nelle note: det(tI - A)
    return factor((t * eye(A.rows) - A).det())


# 81 posizione retta-piano
r = lambda s: Matrix([1, 0, 2]) + s * Matrix([2, 1, -1])
s_ = symbols("s")
P = r(s_)
chk("81 contenuta", simplify(P[0] - P[1] + P[2] - 3) == 0)
sol = solve(P[0] + P[1] + P[2] - 1, s_)
chk("81 incidente", sol == [-1] and r(-1) == Matrix([-1, -1, 3]))
chk("81 parallela", simplify(P[0] - P[1] + P[2]) == 3)

# 82 / 112 rette sghembe
u = symbols("u")
d1, d2 = Matrix([2, 1, -1]), Matrix([1, 0, 1])
eqs = list(Matrix([1, 0, 2]) + s_ * d1 - (Matrix([0, 1, 0]) + u * d2))
chk("82 nessuna intersezione", solve(eqs, [s_, u]) == [] or solve(eqs, [s_, u]) == {})
n = d1.cross(d2)
print("82 n =", n.T)
chk("82 n", n == Matrix([1, -3, -1]))
dist = abs((Matrix([0, 1, 0]) - Matrix([1, 0, 2])).dot(n)) / n.norm()
print("112 dist =", dist)
chk("112 dist", simplify(dist - 2 / sqrt(11)) == 0)

# 83 sistema non omogeneo
A = Matrix([[1, 1, -1], [2, 1, 1]]); b = Matrix([2, 3])
print("83 ker", A.nullspace()[0].T, "sol", linsolve((A, b), x, y, z))
chk("83 p", A * Matrix([1, 1, 0]) == b)
chk("83 ker", A * Matrix([-2, 3, 1]) == zeros(2, 1))

# 85
A = Matrix([[1, 1, 0], [0, 1, 1], [1, 2, 1]])
chk("85 rango", A.rank() == 2)
chk("85 ker", A * Matrix([1, -1, 1]) == zeros(3, 1))

# 86
A = Matrix([[1, 0, k], [0, 1, 1], [k, 1, 2]])
print("86 det", factor(A.det()))
chk("86 det", expand(A.det() - (1 - k**2)) == 0)
for kv in (1, -1):
    N = A.subs(k, kv).nullspace()
    print("86 k=", kv, "ker", [v.T for v in N], "rango", A.subs(k, kv).rank())

# 87
B = Matrix([[1, 1], [1, -1]]); W = Matrix([[3, 1], [1, -1]])
A87 = W * B.inv()
print("87 A", A87)
chk("87", A87 == Matrix([[2, 1], [0, 1]]))

# 89
A = Matrix([[1, 1, 0], [0, 1, -1]])
B = Matrix([[1, 1, 1], [0, 1, 1], [0, 0, 1]]); C = Matrix([[1, 0], [1, 1]])
M = C.inv() * A * B
print("89 M_CB", M)

# 90
A = Matrix([[4, -2], [1, 1]]); P = Matrix([[2, 1], [1, 1]])
chk("90", P.inv() * A * P == diag(3, 2))

# 93
A = Matrix([[1, 2], [3, 2]])
print("93", cp(A))
chk("93 v4", A * Matrix([2, 3]) == 4 * Matrix([2, 3]))
chk("93 v-1", A * Matrix([1, -1]) == -Matrix([1, -1]))

# 94
A = Matrix([[4, 0, 1], [2, 3, 2], [1, 0, 4]])
print("94", cp(A))
P = Matrix([[0, 1, 1], [1, 0, 2], [0, -1, 1]])
chk("94", P.inv() * A * P == diag(3, 3, 5))

# 95
A = Matrix([[2, 1, 1], [1, 2, 1], [0, 0, 3]])
print("95", cp(A), "rg(A-3I)", (A - 3 * eye(3)).rank(), "rg(A-I)", (A - eye(3)).rank())
chk("95", (A - 3 * eye(3)).rank() == 2)
print("95 autovett 3", (A - 3 * eye(3)).nullspace()[0].T, "autovett 1", (A - eye(3)).nullspace()[0].T)

# 96
A = Matrix([[1, 1, 0], [0, k, 0], [0, 0, 2]])
print("96", cp(A))
chk("96 k=1", (A.subs(k, 1) - eye(3)).rank() == 2)
chk("96 k=2", (A.subs(k, 2) - 2 * eye(3)).rank() == 1)

# 98
A = Matrix([[1, 2], [2, 1]])
nn = symbols("n", integer=True, positive=True)
F = Rational(1, 2) * Matrix([[3**nn + (-1)**nn, 3**nn - (-1)**nn], [3**nn - (-1)**nn, 3**nn + (-1)**nn]])
chk("98 n=3", F.subs(nn, 3) == A**3)
chk("98 n=5", F.subs(nn, 5) == A**5)
print("98 A^3", A**3)

# 99
D, E = Matrix([[1, 1], [0, 3]]), Matrix([[3, 0], [2, 1]])
chk("99", D.is_diagonalizable() and E.is_diagonalizable() and cp(D) == cp(E))
chk("99b", (Matrix([[2, 1], [0, 2]]) - 2 * eye(2)).rank() == 1)

# 100
P = Matrix([[1, 1], [1, 2]]); A = P * diag(2, -1) * P.inv()
print("100 A", A)
chk("100", A * Matrix([1, 1]) == 2 * Matrix([1, 1]) and A * Matrix([1, 2]) == -Matrix([1, 2]))

# 101 trasposta su M2 nella base canonica E11,E12,E21,E22
T = Matrix([[1, 0, 0, 0], [0, 0, 1, 0], [0, 1, 0, 0], [0, 0, 0, 1]])
print("101", cp(T))
chk("101", T.is_diagonalizable())

# 92 f(X)=X+X^T
F92 = eye(4) + T
chk("92 rango", F92.rank() == 3)
print("92 ker", [v.T for v in F92.nullspace()])

# 91 derivata
Dm = Matrix([[0, 1, 0], [0, 0, 2], [0, 0, 0]])
print("91", cp(Dm), "rango", Dm.rank())

# 102 compagna
C = Matrix([[0, 0, 6], [1, 0, -11], [0, 1, 6]])
print("102", expand(cp(C)), cp(C))
chk("102", expand(cp(C)) == t**3 - 6 * t**2 + 11 * t - 6)
chk("102 v1", C * Matrix([6, -5, 1]) == Matrix([6, -5, 1]))
for lam in (1, 2, 3):
    print("102 autovett", lam, (C - lam * eye(3)).nullspace()[0].T)

# 103
A = Matrix([[1, 1], [1, k]])
print("103 det", A.det())

# 104
v, w = Matrix([1, 1, 0]), Matrix([1, 0, 1])
chk("104", v.dot(w) / (v.norm() * w.norm()) == Rational(1, 2) and (v - w).norm() == sqrt(2))

# 105 Gram-Schmidt
vs = [Matrix([1, 1, 0, 0]), Matrix([1, 0, 1, 0]), Matrix([0, 1, 1, 1])]
us = []
for vv in vs:
    ww = vv - sum(((vv.dot(q)) / q.dot(q) * q for q in us), zeros(4, 1))
    us.append(ww)
print("105 ortogonali", [q.T for q in us], [q.dot(q) for q in us])
G = GramSchmidt(vs, True)
print("105 ortonormali", [g.T for g in G])

# 106
R = Matrix([[1, 1, 1, 1], [1, 0, 0, -1]])
print("106 base W", [v.T for v in R.nullspace()])

# 107-108-114
v = Matrix([1, 2, 3]); n = Matrix([1, 1, 1])
pn = v.dot(n) / n.dot(n) * n
chk("107", pn == Matrix([2, 2, 2]) and v - pn == Matrix([-1, 0, 1]))
Pw = eye(3) - n * n.T / 3
chk("108", Pw * v == Matrix([-1, 0, 1]) and Pw**2 == Pw and Pw.T == Pw)
print("108 P", Pw)
S = eye(3) - 2 * n * n.T / 3
chk("114", S * v == Matrix([-3, -2, -1]) and S.T * S == eye(3) and S.det() == -1)
print("114 S", S)

# 109 GS non standard
G = Matrix([[2, 1], [1, 1]])
ip = lambda a, c: (a.T * G * c)[0]
e1, e2 = Matrix([1, 0]), Matrix([0, 1])
u1 = e1; u2 = e2 - ip(e2, u1) / ip(u1, u1) * u1
print("109 u2", u2.T, "norme^2", ip(u1, u1), ip(u2, u2), "ortog", ip(u1, u2))

# 110
c = Matrix([1, 2, 0]).cross(Matrix([0, 1, 3]))
print("110", c.T, c.norm())
chk("110", c == Matrix([6, -3, 1]))

# 111
chk("111a", Rational(abs(1 + 4 + 6 - 1), 3) == Rational(10, 3))
P0, d = Matrix([1, 1, 1]), Matrix([1, 2, 2])
H = P0.dot(d) / d.dot(d) * d
print("111 piede", H.T, "dist", (P0 - H).norm())
chk("111b", (P0 - H).norm() == sqrt(2) / 3)

# 113
Q = Matrix([[1, 2, 2], [2, 1, -2], [2, -2, 1]]) / 3
print("113 QtQ", Q.T * Q == eye(3), "det", Q.det(), cp(Q))
print("113 autosp 1", [v.T for v in (Q - eye(3)).nullspace()], "autosp -1", [v.T for v in (Q + eye(3)).nullspace()])

# 115-117
A = Matrix([[3, 1], [1, 3]])
chk("115", A * Matrix([1, 1]) == 4 * Matrix([1, 1]) and A * Matrix([1, -1]) == 2 * Matrix([1, -1]))
A = ones(3, 3) + eye(3)
print("116", cp(A))
q1 = Matrix([1, -1, 0]) / sqrt(2); q2 = Matrix([1, 1, -2]) / sqrt(6); q3 = Matrix([1, 1, 1]) / sqrt(3)
P = Matrix.hstack(q1, q2, q3)
chk("116", simplify(P.T * P) == eye(3) and simplify(P.T * A * P) == diag(1, 1, 4))
P4 = ones(3, 3) / 3; P1 = eye(3) - P4
chk("117", 4 * P4 + P1 == A and P4 * P1 == zeros(3, 3))

# 118
A = ones(3, 3) - eye(3)
print("118", cp(A))

# 119
A = Matrix([[2, 1, 0], [1, 2, 1], [0, 1, 2]])
print("119", expand(cp(A)), A.eigenvals())

# 120
A = Matrix([[1, 1, 0], [1, k, 1], [0, 1, 1]])
print("120 minori", A[:1, :1].det(), A[:2, :2].det(), expand(A.det()))
print("120 k=2 autovalori", A.subs(k, 2).eigenvals(), "k=0", A.subs(k, 0).eigenvals())

# 121
A = Matrix([[5, 2], [2, 2]])
print("121", cp(A))
chk("121", A * Matrix([2, 1]) == 6 * Matrix([2, 1]) and A * Matrix([1, -2]) == Matrix([1, -2]))

# 122 conica 5x^2+4xy+2y^2-10x-4y-1=0
X = Matrix([x, y])
q = 5 * x**2 + 4 * x * y + 2 * y**2 - 10 * x - 4 * y - 1
A = Matrix([[5, 2], [2, 2]]); b = Matrix([-5, -2]); c0 = -1
chk("122 eq", expand((X.T * A * X)[0] + 2 * (b.T * X)[0] + c0 - q) == 0)
v0 = A.solve(-b)
print("122 centro", v0.T, "q(v0)", q.subs({x: v0[0], y: v0[1]}))
Acomp = Matrix([[c0, *b], [b[0], *A.row(0)], [b[1], *A.row(1)]])
print("122 det completa", Acomp.det())

# 123
q = x**2 + 4 * x * y + 4 * y**2 - 6 * x + 2
A = Matrix([[1, 2], [2, 4]]); b = Matrix([-3, 0]); c0 = 2
chk("123 eq", expand((X.T * A * X)[0] + 2 * (b.T * X)[0] + c0 - q) == 0)
print("123 centri", linsolve((A, -b), x, y))
Acomp = Matrix([[c0, *b], [b[0], *A.row(0)], [b[1], *A.row(1)]])
print("123 det completa", Acomp.det())

# 124
Y = Matrix([x, y, z])
q = x**2 + y**2 - z**2 + 2 * x - 4 * y + 2
v0 = {x: -1, y: 2, z: 0}
print("124 q(v0)", q.subs(v0))
chk("124 centro", all(diff(q, s).subs(v0) == 0 for s in (x, y, z)))
chk("124 traslata", expand(q.subs({x: x - 1, y: y + 2}) - (x**2 + y**2 - z**2 - 3)) == 0)

# 125
q = x**2 + 2 * y**2 - 4 * y
chk("125", expand(q - (x**2 + 2 * (y - 1)**2 - 2)) == 0)

print(f"\n{sum(o for _, o in ok)}/{len(ok)} controlli superati")
