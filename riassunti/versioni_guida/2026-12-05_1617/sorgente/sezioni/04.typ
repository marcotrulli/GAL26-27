#import "../stile.typ": *

= Sistemi lineari e metodo di Gauss (1.2)

== Da un sistema alla matrice completa

Un sistema $A x = b$ è un gruppo di equazioni da soddisfare *tutte insieme*. La matrice $A$ contiene i coefficienti delle incognite; $b$ contiene i termini noti.

$ cases(x + 2y - z = 3",", 2x + 5y + z = 8) quad <==> quad mat(1, 2, -1; 2, 5, 1) mat(x; y; z) = mat(3; 8) quad <==> quad (A | b) = mat(1, 2, -1, 3; 2, 5, 1, 8; augment: #3). $

La barra verticale serve a separare coefficienti e termini noti. *Non* è una colonna di incognite.

Le possibilità sono tre: nessuna soluzione, una soluzione o infinite soluzioni (se $KK$ è infinito, come $RR$). Il metodo per capirlo in modo sistematico è Gauss.

== Tre operazioni lecite sulle righe

Puoi sempre, senza cambiare le soluzioni di un sistema:

+ scambiare due righe, $R_i <-> R_j$;
+ moltiplicare una riga per un numero *diverso da zero*, $R_i <- c R_i$;
+ sommare a una riga un multiplo di un'altra, $R_i <- R_i + c R_j$, con $i != j$.

Il *metodo di eliminazione di Gauss (MEG)* serve a ottenere una matrice _a scala_: i primi numeri non nulli delle righe successive, chiamati *pivot*, si trovano sempre più a destra; le eventuali righe nulle stanno in fondo.

#riquadro("semplici")[
  Le operazioni sulle righe sono trasformazioni delle _equazioni_, non modifiche ai vettori originari. Gauss cambia l'aspetto del sistema, ma conserva esattamente le sue soluzioni. Ecco perché lo userai in quasi tutti i problemi del corso.
]

== Esempio completo di MEG: tutti i passaggi

Risolviamo
$ cases(x + y + z = 4",", 2x + 3y + z = 7",", x + 2y + 3z = 9.) $
*1.* Scrivi la matrice completa. *2.* Usa il primo pivot 1 per fare zeri sotto:
$ mat(1, 1, 1, 4; 2, 3, 1, 7; 1, 2, 3, 9; augment: #3) stretch(arrow.r)^(R_2 <- R_2 - 2R_1)_(R_3 <- R_3 - R_1) mat(1, 1, 1, 4; 0, 1, -1, -1; 0, 1, 2, 5; augment: #3). $
*3.* Pulisci la seconda colonna usando il pivot della seconda riga:
$ stretch(arrow.r)^(R_3 <- R_3 - R_2) mat(1, 1, 1, 4; 0, 1, -1, -1; 0, 0, 3, 6; augment: #3). $
Ora è *a scala*. *4.* Risali dal basso (sostituzione all'indietro):
$ 3z = 6 => z = 2, quad quad y - z = -1 => y = 1, quad quad x + y + z = 4 => x = 1. $
Quindi $"Sol"(A | b) = {(1, 1, 2)^T}$. Ci sono tre pivot e tre incognite: nessuna variabile libera.

#riquadro("metodo")[
  *Come scegliere una riga pivot.* Cerca se possibile un 1 o un $-1$ per evitare frazioni. Non serve rendere subito ogni pivot uguale a uno: con il MEG ti basta fare zeri _sotto_. Gauss-Jordan, invece, continua e fa zeri anche _sopra_ ogni pivot, ottenendo la forma a scala ridotta.
]

== Pivot, rango e variabili libere

Il *rango* $"rg"(A)$ è il numero di pivot dopo la riduzione a scala; coincide con il numero di righe non nulle della matrice a scala. Vale sempre

#align(center, cornice($0 <= "rg"(A) <= min{m, n} quad "per" A in M_(m times n)(KK).$))

Le *colonne pivot* individuano le variabili _dipendenti_, quelle senza pivot le _libere_. Se il sistema ha $n$ incognite ed è compatibile, il numero di parametri liberi è $n - "rg"(A)$.

*Esempio.* Una matrice a scala è
$ mat(1, 2, 0, -1, 3; 0, 0, 1, 4, 2; 0, 0, 0, 0, 0; augment: #4). $
Le colonne pivot di $A$ sono la *prima e la terza*. Dunque $x_2 = s$ e $x_4 = t$ sono libere. Le equazioni sono
$ x_1 + 2x_2 - x_4 = 3, quad quad x_3 + 4x_4 = 2. $
Quindi
$ mat(x_1; x_2; x_3; x_4) = mat(3 - 2s + t; s; 2 - 4t; t) = mat(3; 0; 2; 0) + s mat(-2; 1; 0; 0) + t mat(1; 0; -4; 1). $
La prima colonna è la parte fissa; i coefficienti di $s$ e $t$ forniscono le due direzioni. Ogni parametro compare *una sola volta* nelle componenti libere.

== Rouché-Capelli: la regola che decide tutto

#teorema[
  *Teorema di Rouché-Capelli (1.11).* Per $A x = b$, con $n$ incognite:

  #align(center, cornice($A x = b "è risolubile" <==> "rg"(A) = "rg"(A | b).$))

  Quando i ranghi coincidono e sono uguali a $r$, le soluzioni dipendono da $n - r$ parametri. In particolare:

  $ "rg"(A) < "rg"(A | b) & quad => quad && "nessuna soluzione;" \
    "rg"(A) = "rg"(A | b) = n & quad => quad && "soluzione unica;" \
    "rg"(A) = "rg"(A | b) = r < n & quad => quad && "infinitamente molte soluzioni su" RR. $
]

*Esempio.* Due sistemi possono differire solo nell'ultimo numero, ma avere esiti opposti:
$ mat(1, 1, 2; 2, 2, 4; augment: #2) stretch(arrow.r)^(R_2 - 2R_1) mat(1, 1, 2; 0, 0, 0; augment: #2) quad => quad (x, y) = (2 - t, t), med t in RR; $
$ mat(1, 1, 2; 2, 2, 5; augment: #2) stretch(arrow.r)^(R_2 - 2R_1) mat(1, 1, 2; 0, 0, 1; augment: #2) quad => quad 0 = 1 quad "impossibile." $
Nel secondo caso compare un pivot _soltanto nella colonna dei termini noti_, quindi il rango della matrice completa è più grande.

#titoletto[Dimostrazione ragionata del teorema]

Riduci $(A | b)$ a scala usando Gauss: le soluzioni non cambiano. Se compare una riga $(0, dots, 0 | c)$ con $c != 0$, è presente una contraddizione $0 = c$; inoltre quella riga aumenta il rango della matrice completa rispetto ad $A$. Se non compare, ogni riga non nulla dà un'equazione con una variabile pivot, che puoi esprimere tramite le variabili libere. Ci sono $r$ pivot e dunque $n - r$ scelte arbitrarie. È esattamente il criterio del teorema.

== Sistemi omogenei e teorema di struttura

Un sistema *omogeneo* ha la forma $A x = 0$. *È sempre risolubile*, perché $x = 0$ funziona sempre: questa è la _soluzione banale._ Se $"rg"(A) < n$, ha anche soluzioni non nulle.

#teorema[
  *Teorema di struttura (1.13).* Se $A x = b$ è compatibile e $x_P$ è una soluzione particolare, allora

  #align(center, cornice($"Sol"(A | b) = x_P + "Sol"(A | 0).$))

  In altre parole: *soluzione generale = una soluzione particolare + tutte le soluzioni dell'omogeneo associato*.
]

*Dimostrazione.* Se $A h = 0$ e $A x_P = b$, allora $A(x_P + h) = A x_P + A h = b + 0 = b$. Viceversa, se $A x = b$, allora $A(x - x_P) = A x - A x_P = b - b = 0$. Quindi ogni soluzione si ottiene aggiungendo a $x_P$ una soluzione omogenea, e soltanto così.

#perche[è il motivo per cui le soluzioni con parametri si scrivono come $x_P + s v_1 + t v_2 + dots.c$. Più avanti riconoscerai la parte con i parametri come uno _span_.]

== Sistemi con parametri: come ragionare senza perdersi

Considera $lambda in RR$:
$ cases(x + y = 1",", 2x + lambda y = 2.) quad ==> quad mat(1, 1, 1; 0, lambda - 2, 0; augment: #2). $
*Caso 1:* $lambda != 2$. Il secondo pivot è $lambda - 2 != 0$. Quindi $y = 0$, $x = 1$. Soluzione unica.

*Caso 2:* $lambda = 2$. La seconda riga è nulla: $x + y = 1$, quindi $x = 1 - t$, $y = t$. Infinitamente molte soluzioni.

#riquadro("esame")[
  Se stai per *dividere per un'espressione con un parametro*, per esempio $lambda - 2$, separa prima i casi $lambda = 2$ e $lambda != 2$. Se dividi senza controllare, potresti cancellare proprio il caso speciale che l'esercizio vuole farti trovare.
]

== Matrice inversa (1.2.4)

Una matrice quadrata $A$ è *invertibile* se esiste una matrice $A^(-1)$ tale che
$ A A^(-1) = A^(-1) A = I_n. $
*Quando esiste?* Esattamente quando $"rg"(A) = n$. Inoltre, se $A$ è invertibile, $A x = b$ ha sempre la soluzione unica $x = A^(-1) b$.

#riquadro("metodo")[
  *Calcolare l'inversa con Gauss-Jordan:* costruisci la matrice $(A | I_n)$. Applica le operazioni elementari di riga su tutta la matrice. Se a sinistra ottieni $I_n$, a destra ottieni $A^(-1)$:
  $ (A | I_n) stretch(arrow.r)^"Gauss-Jordan" (I_n | A^(-1)). $
  Se non riesci a trasformare la parte sinistra in $I_n$, $A$ non è invertibile.
]

*Esempio.* Per $A = mat(1, 2; 3, 4)$:
$ mat(1, 2, 1, 0; 3, 4, 0, 1; augment: #2) stretch(arrow.r)^(R_2 <- R_2 - 3R_1) mat(1, 2, 1, 0; 0, -2, -3, 1; augment: #2) $
$ stretch(arrow.r)^(R_2 <- -1/2 R_2) mat(1, 2, 1, 0; 0, 1, 3/2, -1/2; augment: #2) stretch(arrow.r)^(R_1 <- R_1 - 2R_2) mat(1, 0, -2, 1; 0, 1, 3/2, -1/2; augment: #2). $
Pertanto $A^(-1) = mat(-2, 1; 3/2, -1/2)$. Puoi verificare moltiplicando $A A^(-1) = I_2$.

*Regole delle inverse:*
$ cornice((A B)^(-1) = B^(-1) A^(-1)), quad cornice((A^T)^(-1) = (A^(-1))^T), $
per matrici quadrate invertibili. Come con la trasposta del prodotto, l'ordine nella prima formula si inverte.

#titoletto[Perché invertibile significa rango massimo?]

Se $A$ è invertibile, $A x = b$ implica $x = A^(-1) b$, dunque la soluzione è unica e $"rg"(A) = n$ per Rouché-Capelli. Se $"rg"(A) = n$, ogni $A x = e_i$ ha una soluzione unica. Mettendo queste $n$ soluzioni come colonne di una matrice $B$, ottieni $A B = I_n$. Per matrici quadrate, questo comporta anche $B A = I_n$, e quindi $B = A^(-1)$. La costruzione è precisamente ciò che fa Gauss-Jordan su $(A | I_n)$.
