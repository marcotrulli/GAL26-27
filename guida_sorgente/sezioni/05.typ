#import "../stile.typ": *

= Determinante: calcolarlo e interpretarlo (1.3)

== Perché esiste il determinante?

Il determinante $det(A)$ è un *numero* associato a una *matrice quadrata*. Il suo impiego cruciale in GAL è capire se una matrice quadrata ha rango massimo:

#align(center, cornice($det(A) != 0 <==> "rg"(A) = n <==> A "invertibile."$))

#riquadro("semplici")[
  Se $det A = 0$, le colonne della matrice non forniscono $n$ direzioni indipendenti: almeno una è ricostruibile dalle altre. Se $det A != 0$, nessuna colonna è ridondante. Questa è la ragione per cui il determinante ricompare quando studieremo basi e indipendenza.
]

== Determinanti di ordine due e tre

Per una matrice $2 times 2$:

#align(center, cornice($ det mat(a, b; c, d) = a d - b c. $))

*Esempio.* $det mat(2, 1; 3, 4) = 2 dot 4 - 1 dot 3 = 5 != 0$. La matrice è invertibile.

Per una matrice $3 times 3$ o superiore, le note usano lo *sviluppo di Laplace* lungo una riga o una colonna. Se scegli la riga $i$:

#align(center, cornice($ det(A) = sum_(j=1)^n (-1)^(i+j) a_(i j) det(A_(i j)) $))

dove $A_(i j)$ è la matrice ottenuta _cancellando la riga $i$ e la colonna $j$_. I segni sono a scacchiera:

$ mat(+, -, +, -; -, +, -, +; +, -, +, -; -, +, -, +). $

*Esempio.* Scegli una riga con molti zeri:

$ det mat(2, 0, 1; 1, 3, 0; 4, 0, 2) = 3 det mat(2, 1; 4, 2) = 3(4 - 4) = cornice(0). $

La prima e la terza riga sono proporzionali: il risultato $0$ è coerente con la dipendenza lineare.

== MEG per il determinante: il metodo che preferisci negli esercizi

In una matrice quadrata, se Gauss porta a una matrice triangolare superiore $U$,

$ det U = product_(i=1)^n u_(i i). $

*Ma attenzione:* per ricavare $det A$ devi ricordare come le operazioni di riga hanno modificato il determinante.

#teorema[
  #table(
    columns: (1fr, 1fr),
    stroke: none,
    table.hline(),
    [*Operazione su* $A$], [*Effetto sul determinante*],
    table.hline(stroke: 0.5pt),
    [$R_i <-> R_j$], [il segno cambia: $det B = -det A$],
    [$R_i <- c R_i$], [moltiplica per $c$: $det B = c det A$],
    [$R_i <- R_i + c R_j$], [non cambia: $det B = det A$],
    table.hline(),
  )
]

#riquadro("metodo")[
  Se usi *solo* operazioni $R_i <- R_i + c R_j$, il determinante non cambia: puoi moltiplicare direttamente i numeri della diagonale finale. Se scambi due righe, ricordati un $-1$. Se moltiplichi una riga per $c$, devi compensare dividendo il risultato finale per $c$.
]

*Esempio.* Calcoliamo con Gauss, senza perdere fattori:

$ A = mat(1, 2, 1; 2, 1, 0; 1, 1, 2) stretch(arrow.r)^(R_2 <- R_2 - 2R_1)_(R_3 <- R_3 - R_1) mat(1, 2, 1; 0, -3, -2; 0, -1, 1) stretch(arrow.r)^(R_3 <- R_3 - 1/3 R_2) mat(1, 2, 1; 0, -3, -2; 0, 0, 5/3). $

Abbiamo fatto solo aggiunte di multipli di riga, quindi

$ det(A) = 1 dot (-3) dot 5/3 = cornice(-5). $

*Controllo con Laplace sulla prima riga:* $1 dot 2 - 2 dot 4 + 1 dot 1 = -5$. I risultati coincidono.

#riquadro("esame")[
  Trasformare una matrice in forma a scala *non significa* che il suo determinante rimanga sempre identico. Il rango è preservato da tutte e tre le operazioni elementari; il determinante invece segue le tre regole della tabella. Quindi _rango e determinante si comportano in modo diverso sotto Gauss._
]

== Interpretazione geometrica e proprietà

In $RR^2$, se $v, w$ sono le colonne di una matrice $2 times 2$, il valore $|det(v | w)|$ è l'*area* del parallelogramma generato dai due vettori. In $RR^3$, $|det A|$ è il *volume* del parallelepipedo generato dalle tre colonne. Il segno dipende dall'orientazione.

Se $det A = 0$, l'area o il volume sono zero: i vettori non "aprono" tutte le direzioni necessarie. Per esempio, due vettori proporzionali danno un parallelogramma schiacciato su una retta.

Per $A, B$ quadrate dello stesso ordine e per $lambda in KK$:

$ det(A B) = det A det B, wide det(A^T) = det A, $
$ det(lambda A) = lambda^n det A, wide det(A^(-1)) = 1/(det A) quad (A "invertibile"). $

*Perché compare $lambda^n$?* Perché moltiplicare tutta la matrice per $lambda$ significa moltiplicare _ognuna delle $n$ righe_ per $lambda$.

#titoletto[Dimostrazione della formula per il determinante inverso]

Se $A$ è invertibile, $A A^(-1) = I_n$. Applicando la formula di Binet:

$ 1 = det(I_n) = det(A A^(-1)) = det A med det(A^(-1)). $

Poiché $det A != 0$, dividiamo e otteniamo la formula.

== Il teorema degli orlati (1.3.3): che cosa vuole dire?

Una *sottomatrice quadrata* si ottiene scegliendo lo stesso numero di righe e colonne di $A$. Il suo determinante è un _minore_. Il teorema degli orlati caratterizza il rango attraverso un minore non nullo di ordine $r$ e tutti i suoi _orlati_ di ordine $r + 1$ nulli. Un orlato si ottiene aggiungendo una riga e una colonna alla sottomatrice scelta.

#riquadro("semplici")[
  Interpretazione: hai trovato un blocco $r times r$ con $r$ direzioni indipendenti; se qualunque tentativo di allargarlo con una riga e una colonna dà determinante zero, non riesci a ottenere rango superiore.

  Nell'uso quotidiano di questi esercizi, *Gauss rimane spesso il metodo più rapido* per il rango.
]

*Conseguenza immediata:* se trovi un qualunque minore $k times k$ con determinante diverso da zero, allora $"rg"(A) >= k$. Viceversa un minore nullo, da solo, _non_ basta a dire che il rango è piccolo: potrebbero esserci altri minori non nulli.

== Matrici con un parametro: criterio veloce con il determinante

Per $A_lambda = mat(1, lambda; 2, 4)$ hai

$ det A_lambda = 4 - 2 lambda = 2(2 - lambda). $

Se $lambda != 2$, $det A_lambda != 0$: rango 2, matrice invertibile. Se $lambda = 2$, la seconda riga è il doppio della prima: rango 1, non invertibile.

*Consiglio:* quando la matrice è quadrata e vuoi _solo_ sapere se è invertibile, spesso $det A != 0$ è più veloce. Quando devi trovare soluzioni, basi, rango e parametri, il MEG produce più informazioni e di norma conviene.
