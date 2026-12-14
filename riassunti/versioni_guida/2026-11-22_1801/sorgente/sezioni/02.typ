#import "../stile.typ": *

= Dai vettori geometrici a rette e piani (capitolo 0)

== Che cos'è un vettore?

Un *vettore applicato* è una freccia con un punto di partenza e uno di arrivo. Un *vettore libero* conserva soltanto _direzione, verso e lunghezza_; lo puoi trasportare parallelamente senza cambiarlo. Il vettore nullo $0$ ha lunghezza zero.

In coordinate, $v = (v_1, v_2, v_3)^T$ significa uno spostamento di $v_1$ lungo il primo asse, $v_2$ lungo il secondo, $v_3$ lungo il terzo. Le operazioni fondamentali sono

$ mat(1; 2; -1) + mat(3; -2; 4) = mat(4; 0; 3), quad quad -2 mat(1; 2; -1) = mat(-2; -4; 2). $

Sommi componente per componente; moltiplicando per uno scalare dilati, contrai o inverti il verso.

== Rette: un punto e una direzione

In $RR^3$, dati un punto $P = (p_1, p_2, p_3)$ e un vettore non nullo $v = (a, b, c)$, i punti della retta sono

$ #cornice($ell : (x, y, z) = P + t v, quad t in RR$) quad <==> quad cases(x = p_1 + a t\,, y = p_2 + b t\,, z = p_3 + c t.) $

La lettera $t$ non è una coordinata aggiuntiva: è un *parametro* che scegli liberamente.

*Esempio.* La retta passante per $A = (1, 0, 2)$ e $B = (3, -1, 6)$ usa la direzione $B - A = (2, -1, 4)$:

$ (x, y, z) = (1, 0, 2) + t(2, -1, 4). $

Per $t = 0$ ritrovi $A$; per $t = 1$ ritrovi $B$; variando $t$, percorri tutta la retta.

== Piani: un punto e due direzioni indipendenti

Per descrivere un piano nello spazio, una sola direzione non basta. Servono due vettori $v, w$ che *non siano multipli*:

$ #cornice($pi : (x, y, z) = P + s v + t w, quad quad s, t in RR.$) $

Dati tre punti non allineati $A, B, C$, puoi scegliere $P = A$, $v = B - A$, $w = C - A$. La forma cartesiana è $a x + b y + c z = d$, con $(a, b, c) != (0, 0, 0)$.

#riquadro("semplici")[
  Una retta ha *una* direzione libera, quindi *un* parametro. Un piano ha *due* direzioni indipendenti, quindi *due* parametri. Più avanti chiameremo questo numero _dimensione_.
]

== Cartesiane e parametriche: due lingue per lo stesso oggetto

Una retta può essere descritta come una traiettoria con parametro, oppure come punti che soddisfano equazioni. Per esempio

$ cases(x = 1 + 2t\,, y = 2 - 5t\,, z = 1 + t) quad ==> quad t = z - 1 quad ==> quad cases(x - 2z = -1\,, y + 5z = 7.) $

*Messaggio da ricordare:* parametrica = _come costruisco i punti_; cartesiana = _quali vincoli devono rispettare_. Le rappresentazioni non sono uniche. Questa introduzione geometrica anticipa la sezione 2.5, senza entrare nella teoria dei sottospazi affini.
