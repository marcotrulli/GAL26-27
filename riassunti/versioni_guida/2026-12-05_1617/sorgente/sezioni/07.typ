#import "../stile.typ": *

= Combinazioni lineari, span e indipendenza (2.3)

== Combinazione lineare: l'idea più importante del corso

Dati $v_1, dots, v_k$ in uno spazio vettoriale, una *combinazione lineare* è qualunque vettore scritto come
$ lambda_1 v_1 + dots.c + lambda_k v_k, quad quad lambda_1, dots, lambda_k in KK. $
I numeri $lambda_i$ possono essere positivi, negativi o nulli: sono le tue manopole per decidere _quanto_ prendere da ciascun vettore.

Lo *span* raccoglie _tutte_ le combinazioni possibili:

#align(center, cornice($"Span"(v_1, dots, v_k) = {lambda_1 v_1 + dots.c + lambda_k v_k : lambda_i in KK}.$))

#riquadro("semplici")[
  I vettori $v_1, dots, v_k$ sono gli *ingredienti*. Una combinazione lineare è una singola ricetta; lo span è l'insieme di *tutte le ricette possibili*. Generare uno spazio significa avere abbastanza ingredienti per costruire _ogni_ suo vettore.
]

*Esempio.* In $RR^3$, prendi $v = (1, 0, 0)^T$ e $w = (0, 1, 0)^T$. Allora
$ "Span"(v, w) = {mat(s; t; 0) : s, t in RR} = {(x, y, z)^T : z = 0}. $
Puoi raggiungere ogni punto del piano $z = 0$, ma nessun vettore con terza coordinata diversa da zero. In questo caso lo span è un piano passante per l'origine.

== Perché uno span è automaticamente un sottospazio?

*Dimostrazione (Proposizione 2.4).* Denota $S = "Span"(v_1, dots, v_k)$.

- $0 = 0 v_1 + dots.c + 0 v_k$, quindi $0 in S$.
- Se $u = sum a_i v_i$ e $w = sum b_i v_i$, allora $u + w = sum (a_i + b_i) v_i in S$.
- Se $u = sum a_i v_i$, allora $lambda u = sum (lambda a_i) v_i in S$.

Hai verificato esattamente _S1_, _S2_, _S3_. #perche[quando un insieme è già presentato come span, *non occorre ricontrollare* ogni volta le condizioni di sottospazio.]

== Appartenenza allo span: come usare Gauss

Domanda tipica: $b$ appartiene a $"Span"(v_1, v_2)$? Traduci:

#align(center, cornice($b in "Span"(v_1, v_2) <==> exists lambda, mu "tali che" lambda v_1 + mu v_2 = b.$))

Metti i vettori _nelle colonne_ della matrice $A = (v_1 | v_2)$, costruisci $(A | b)$ e risolvi il sistema.

*Esempio.* Siano $v_1 = (1, 1, 0)^T$, $v_2 = (1, 0, 1)^T$ e $b = (2, 1, 1)^T$. Cerchiamo $a, c$:
$ a mat(1; 1; 0) + c mat(1; 0; 1) = mat(2; 1; 1) <==> cases(a + c = 2",", a = 1",", c = 1.) $
Esiste la combinazione $b = v_1 + v_2$, quindi $b in "Span"(v_1, v_2)$. Invece $(0, 1, 1)^T in.not "Span"(v_1, v_2)$, perché obbligherebbe $a = c = 1$ ma $a + c != 0$.

*Collegamento da sapere:* $A x = b$ è compatibile $<==>$ $b$ appartiene allo span delle *colonne di* $A$. È lo stesso problema espresso con parole diverse.

== Generatori: quando lo span è tutto lo spazio

I vettori $v_1, dots, v_k$ *generano* $V$ quando $"Span"(v_1, dots, v_k) = V$. Per generare $RR^3$, devi poter costruire _qualunque_ terna $(x, y, z)$.

Se $v_i in RR^m$ e $A = (v_1 | dots.c | v_k)$, allora

#align(center, cornice($"Span"(v_1, dots, v_k) = RR^m <==> "rg"(A) = m.$))

#riquadro("esame")[
  Per generare $RR^3$ servono almeno *tre* vettori. Ma tre vettori _non garantiscono_ di generarlo: se uno è multiplo o combinazione degli altri, le direzioni indipendenti restano meno di tre.
]

== Indipendenza e dipendenza lineare

La domanda è: _c'è un vettore che non aggiunge alcuna informazione?_

I vettori $v_1, dots, v_k$ sono *linearmente indipendenti* (LI) se l'unico modo per ottenere lo zero è usare _tutti coefficienti nulli_:

#align(center, cornice($lambda_1 v_1 + dots.c + lambda_k v_k = 0 quad ==> quad lambda_1 = dots.c = lambda_k = 0.$))

Sono *linearmente dipendenti* (LD) se esiste almeno una combinazione uguale a zero con _qualche coefficiente non nullo_.

#riquadro("metodo")[
  *Test LI/LD con il MEG:*
  + Metti i $k$ vettori $v_1, dots, v_k$ come *colonne* di $A$.
  + Risolvi $A lambda = 0$, $lambda = (lambda_1, dots, lambda_k)^T$.
  + Se l'unica soluzione è $lambda = 0$, sono *LI*. Se c'è una soluzione non nulla, sono *LD*.
  In formule: $v_1, dots, v_k "LI" <==> "rg"(A) = k$.
]

*Esempio.* $v_1 = (1, 0, 1)^T$, $v_2 = (0, 1, 1)^T$, $v_3 = (1, 1, 2)^T$. Chiaramente $v_3 = v_1 + v_2$, dunque
$ 1 v_1 + 1 v_2 - 1 v_3 = 0 quad "con coefficienti non tutti nulli." $
I tre vettori sono #cornice[LD]. Togliendo $v_3$, lo span _non cambia_:
$ "Span"(v_1, v_2, v_3) = "Span"(v_1, v_2). $

== Lemma di scarto e di aggiunta (2.7)

#teorema[
  *Lemma di scarto:* dei vettori sono LD se e solo se _almeno uno_ è combinazione lineare degli altri. Quello ridondante si può scartare senza modificare lo span. \
  *Lemma di aggiunta:* se $v_1, dots, v_k$ sono LI, aggiungere $w$ mantiene l'indipendenza _se e solo se_ $w in.not "Span"(v_1, dots, v_k)$.
]

*Dimostrazione del lemma di scarto.* Se $sum_i lambda_i v_i = 0$ con un coefficiente $lambda_j != 0$, isolando $v_j$ otteniamo
$ v_j = - sum_(i != j) lambda_i / lambda_j v_i. $
Quindi $v_j$ è combinazione degli altri. Viceversa, se $v_j = sum_(i != j) a_i v_i$, allora $v_j - sum_(i != j) a_i v_i = 0$ è una combinazione non banale, perché il coefficiente di $v_j$ è $1 != 0$.

#perche[questo lemma è la giustificazione teorica per eliminare colonne ridondanti quando cerchi una base di uno span.]

== Il lemma di Steinitz (2.8)

Se $V$ è generato da $m$ vettori, qualunque famiglia LI di vettori in $V$ contiene *al massimo* $m$ vettori:

#align(center, cornice($k <= m, quad quad k = "n. LI", quad m = "n. generatori".$))

L'idea della dimostrazione nelle note è uno _scambio_: inizi da $m$ generatori e sostituisci uno alla volta i generatori con vettori LI, senza perdere lo span. Non puoi sostituirne più di $m$, altrimenti avresti un vettore LI che è combinazione dei precedenti: contraddizione.

*Conseguenza in $RR^3$:* quattro vettori sono sicuramente LD; due vettori potrebbero essere LI ma non possono generare tutto $RR^3$. Il conteggio spesso ti permette di concludere senza conti.
