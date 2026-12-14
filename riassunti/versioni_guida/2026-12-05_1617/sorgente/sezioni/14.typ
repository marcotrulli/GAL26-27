#import "../stile.typ": *

= Sottospazi affini: rette e piani che si spostano (2.7)

== Che cosa cambia rispetto ai sottospazi vettoriali?

Nella prima parte hai studiato insiemi come $W = "Span"(v_1, v_2)$, che contengono sempre il vettore nullo. Una retta che _non_ passa per l'origine, invece, non può essere un sottospazio vettoriale. Puoi comunque descriverla aggiungendo uno spostamento fisso a un sottospazio.

#riquadro("formula")[
  Un *sottospazio affine* di $V$ è un insieme della forma
  $ #cornice($S = P + W = {P + w : w in W}$), quad quad W <= V. $
  $P$ è un punto di $S$. $W$ è la *giacitura*, cioè l'insieme delle direzioni lungo cui ti puoi muovere rimanendo in $S$. Si definisce $dim S := dim W$.
]

#riquadro("semplici")[
  Immagina una retta disegnata su un foglio. La sua giacitura è una retta parallela che passa per l'origine: dice _in quale direzione_ si estende la retta originale. Il punto $P$ dice _dove si trova._ La stessa distinzione vale per i piani.
]

Ecco il dizionario da ricordare: un punto è un affine di dimensione $0$, una retta ha dimensione $1$, un piano dimensione $2$, un iperpiano di $V$ ha dimensione $dim V - 1$.

#riquadro("esempio")[
  Consideriamo in $RR^3$ il punto $P = (1, 2, -1)^T$ e il vettore $v = (2, -1, 3)^T$. La retta affine è
  $ S = P + "Span"(v) = {mat(delim: "(", 1; 2; -1) + t mat(delim: "(", 2; -1; 3) : t in RR}. $
  *Procedimento 1.* Sviluppo la somma di colonne:
  $ mat(delim: "(", x; y; z) = mat(delim: "(", 1 + 2t; 2 - t; -1 + 3t), quad quad t in RR. $
  *Procedimento 2.* Leggo un punto e la direzione: $P in S$, $S_0 = "Span"((2, -1, 3)^T)$, quindi $dim S = 1$. \
  *Procedimento 3.* Controllo se passa per l'origine. Dovrei avere $1 + 2t = 0$ e $2 - t = 0$, che richiedono rispettivamente $t = -1/2$ e $t = 2$: impossibile. Dunque $0 in.not S$ e $S$ non è un sottospazio vettoriale.
]

== Perché i sistemi non omogenei descrivono sottospazi affini

Ricorda il teorema di struttura della prima parte: se $A x = b$ ha una soluzione particolare $x_P$, allora tutte le soluzioni sono
$ #cornice($"Sol"(A | b) = x_P + ker(A).$) $
Qui $x_P$ è il punto fissato, $ker(A)$ la giacitura. La dimensione è
$ #cornice($dim "Sol"(A | b) = n - "rg"(A)$) $
_solo quando il sistema è compatibile_, ossia quando $"rg"(A) = "rg"(A | b)$. In $RR^3$: due equazioni indipendenti compatibili definiscono una retta; una equazione non banale definisce un piano; tre equazioni indipendenti compatibili un punto.

#riquadro("dimostrazione")[
  *Perché differenze di punti sono direzioni.* Se $P, Q in S = x_0 + W$, esistono $u, w in W$ tali che $P = x_0 + u$ e $Q = x_0 + w$. Quindi
  $ P - Q = (x_0 + u) - (x_0 + w) = u - w in W. $
  Questo è utilissimo: per ottenere una direzione partendo da due punti dell'affine, _sottrai le loro coordinate._ Viceversa, fissati $P in S$ e una base $w_1, dots, w_r$ di $W$, ogni punto di $S$ è $P + sum_i t_i w_i$.
]

== Da punti a rette e piani: la procedura universale

*Retta per due punti distinti* $P, Q$*:*
$ #cornice($r = P + t(Q - P), quad quad t in RR.$) $
*Piano per tre punti non allineati* $P, Q, R$*:*
$ #cornice($pi = P + s(Q - P) + t(R - P), quad quad s, t in RR.$) $
I vettori $Q - P$ e $R - P$ devono essere linearmente indipendenti. Altrimenti i tre punti sono allineati e non individuano un unico piano.

#riquadro("esempio")[
  Siano $P = (1, 0, 2)^T$, $Q = (2, 0, 2)^T$, $R = (1, 1, 1)^T$. Trovare il piano per questi punti. \
  *Procedimento 1.* Calcolo le direzioni:
  $ Q - P = mat(delim: "(", 1; 0; 0), quad quad R - P = mat(delim: "(", 0; 1; -1). $
  *Procedimento 2.* Scrivo il piano in forma parametrica:
  $ mat(delim: "(", x; y; z) = mat(delim: "(", 1; 0; 2) + s mat(delim: "(", 1; 0; 0) + t mat(delim: "(", 0; 1; -1) = mat(delim: "(", 1 + s; t; 2 - t). $
  *Procedimento 3.* Elimino i parametri. Da $y = t$ e $z = 2 - t$ ottengo #cornice($y + z = 2$); $x$ rimane libero. \
  *Controllo:* Sostituendo $P, Q, R$ nell'equazione cartesiana, in tutti i casi $y + z = 2$.
]

== Come stabilire se due affini si incontrano

Due affini $S_1 = P_1 + U$ e $S_2 = P_2 + W$ hanno un punto comune precisamente quando puoi trovare $u in U$ e $w in W$ con
$ P_1 + u = P_2 + w quad <==> quad #cornice($P_2 - P_1 in U + W$). $
*Metodo:* Metti i vettori di base di $U$ e di $W$ in una matrice e cerca di risolvere il sistema con termine noto $P_2 - P_1$ (i segni sui vettori di $W$ non contano, essendo liberi i coefficienti).

#riquadro("formula")[
  Se $M = (u_1 | dots.c | u_p | w_1 | dots.c | w_q)$, allora
  $ S_1 inter S_2 != emptyset <==> "rg"(M) = "rg"(M | P_2 - P_1). $
  Se il sistema è compatibile, usa i parametri trovati per ottenere il punto di intersezione. Se non lo è, gli affini sono disgiunti.
]

== Rette nello spazio: coincidenti, parallele, incidenti, sghembe

In $RR^3$ scrivi $r_1 = P + t v$ e $r_2 = Q + s w$ con $v, w != 0$. Costruisci le matrici
$ M = (v | w), quad quad tilde(M) = (v | w | Q - P). $

#align(center)[
  #table(
    columns: 3,
    align: left,
    stroke: none,
    table.hline(),
    [$"rg" M$], [$"rg" tilde(M)$], [Posizione],
    table.hline(stroke: 0.5pt),
    [1], [1], [coincidenti],
    [1], [2], [parallele distinte],
    [2], [2], [incidenti in un punto],
    [2], [3], [sghembe],
    table.hline(),
  )
]

#riquadro("semplici")[
  Prima controlli le *direzioni*: se sono multiple, le rette hanno la stessa giacitura. Solo dopo controlli se passano per un punto comune. Le rette sghembe sono la particolarità dello spazio $RR^3$: non si incontrano, ma non sono nemmeno parallele.
]

#riquadro("esempio")[
  *Due rette incidenti.* Siano
  $ r_1 = mat(delim: "(", 1; 0; 0) + t mat(delim: "(", 1; 1; 0), quad quad r_2 = mat(delim: "(", 0; 1; 0) + s mat(delim: "(", 1; -1; 0). $
  *Procedimento 1.* Impongo l'uguaglianza:
  $ mat(delim: "(", 1 + t; t; 0) = mat(delim: "(", s; 1 - s; 0) <==> cases(1 + t = s\,, t = 1 - s.) $
  *Procedimento 2.* Sostituisco $s = 1 + t$: $t = 1 - (1 + t) = -t$, dunque $2t = 0$, $t = 0$ e $s = 1$. \
  *Procedimento 3.* Sostituisco in una delle rette: il punto comune è #cornice($(1, 0, 0)^T$). \
  *Confronto.* $r_1 = (t, 0, 0)^T$, $r_2 = (0, s, 1)^T$ sono invece sghembe: qualunque punto di $r_1$ ha $z = 0$, mentre su $r_2$ vale $z = 1$; inoltre le direzioni $e_1, e_2$ sono indipendenti.
]

== Retta-piano e piano-piano: schemi veloci

Se $r = P + t v$ e $pi = {x in RR^3 : n^T x = d}$, sostituisci il punto parametrico:
$ n^T (P + t v) = d <==> t(n^T v) = d - n^T P. $
Ci sono tre possibilità: se $n^T v != 0$, una intersezione; se $n^T v = 0$ e $n^T P = d$, retta contenuta nel piano; se $n^T v = 0$ e $n^T P != d$, retta parallela esterna.

#riquadro("esempio")[
  Consideriamo $pi : x + 2y - z = 3$.
  - $r_1 = (1, 1, 0)^T + t(1, 0, 1)^T$: $1 + t + 2 - t = 3$ per ogni $t$. Quindi $r_1 subset pi$.
  - $r_2 = (0, 0, 0)^T + t(1, 0, 1)^T$: $t - t = 0 != 3$. Quindi $r_2 inter pi = emptyset$ e $r_2$ è parallela a $pi$.
  - $r_3 = (0, 0, 0)^T + t(1, 0, 0)^T$: l'equazione diventa $t = 3$. L'intersezione è $(3, 0, 0)^T$.
]

Per *due piani* $n_1^T x = d_1$, $n_2^T x = d_2$ in $RR^3$: se i normali sono proporzionali, i piani sono paralleli oppure coincidono (confronta i termini noti). Se i normali sono indipendenti, i piani si incontrano in una retta.

Un *fascio di piani passanti per la retta* determinata dalle equazioni $F(x, y, z) = 0$, $G(x, y, z) = 0$ è descritto da
$ lambda F(x, y, z) + mu G(x, y, z) = 0, quad quad (lambda, mu) != (0, 0). $

#riquadro("errore")[
  Non tutte le coppie di affini di dimensione più alta si classificano con le sole parole "paralleli, incidenti, sghembi". Le note stesse mostrano casi in $RR^4$ che non rientrano semplicemente in queste categorie. Per questo, quando non lavori in $RR^3$, ragiona sempre con *giaciture, rango e intersezione*, non con un disegno.
]
