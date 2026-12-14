#import "../stile.typ": *

= Spazi vettoriali e sottospazi (2.1–2.2)

== Perché un vettore può essere anche un polinomio?

Uno *spazio vettoriale* $V$ su $KK$ è un insieme in cui puoi sommare due elementi e moltiplicarli per numeri di $KK$, e valgono le otto proprietà elencate nelle note: associatività e commutatività della somma, zero, opposto, compatibilità del prodotto per scalare, prodotto per 1, e le due distributività.

#riquadro("semplici")[
  Il termine "vettore" non significa sempre freccia nello spazio. Significa semplicemente _oggetto su cui hanno senso le due operazioni_, rispettando le regole. Per questo puoi studiare allo stesso modo frecce, matrici e polinomi.
]

Esempi delle note:

- $RR^2$, $RR^3$, e in generale $KK^n$;
- l'insieme $M_(m times n)(KK)$ di tutte le matrici $m times n$;
- i polinomi di grado al più $d$, scritti $KK[t]_(<= d)$;
- l'insieme delle soluzioni di un *sistema omogeneo* $A x = 0$;
- lo spazio delle funzioni continue reali, che le note presentano come esempio generale.

Per i polinomi, pensa a $1 + 2t + 3t^2$ come al vettore di coefficienti $(1, 2, 3)^T$. La somma dei polinomi equivale alla somma dei loro coefficienti.

== Che cos'è un sottospazio?

Un insieme $W subset.eq V$ è un *sottospazio vettoriale* quando contiene lo zero ed è _chiuso_ per somma e prodotto per scalare. Formalmente:

#align(center, cornice($ &0 in W; \ &u, v in W ==> u + v in W; \ &u in W, med lambda in KK ==> lambda u in W. $))

Queste sono esattamente le condizioni $S 1, S 2, S 3$ della sezione 2.2.

#riquadro("metodo")[
  Per dimostrare che $W$ è un sottospazio, *non* basta mostrare che $W$ contiene lo zero. Verifica tutte e tre le condizioni. Per dimostrare che *non* è un sottospazio, è sufficiente trovare _una_ condizione che fallisce.
]

== Esempi commentati: sì o no?

*Esempio A.* $W = {(x, y, z) in RR^3 : x + 2y - z = 0}$. È un sottospazio: $0$ soddisfa l'equazione; se $x + 2y - z = 0$ per $u$ e per $v$, vale anche per $u + v$ perché i membri si sommano; vale per $lambda u$ perché il membro è moltiplicato per $lambda$. Sono proprio $S 1, S 2, S 3$.

*Esempio B.* $T = {(x, y, z) in RR^3 : x + 2y - z = 1}$. Non è un sottospazio, perché $(0, 0, 0) in.not T$. Questo caso è *escluso* dallo studio dei sottospazi vettoriali e sarà trattato più avanti come esempio di oggetto affine, che in questa dispensa non sviluppiamo.

*Esempio C.* $P = {(x, y) in RR^2 : x >= 0, y >= 0}$. Contiene lo zero, ma $(-1, 0) = (-1)(1, 0) in.not P$. Non è chiuso per prodotto per scalare.

*Esempio D.* $KK[t]_(<= 2) = {a + b t + c t^2 : a, b, c in KK}$. È sottospazio dello spazio di tutti i polinomi: somma e prodotti per scalare non fanno superare il grado 2.

== Rette e piani che passano dall'origine

Nei sottospazi vettoriali di $RR^2$ ci sono soltanto: ${0}$, le rette passanti per l'origine e $RR^2$. In $RR^3$ si aggiungono i piani passanti per l'origine. Una retta che _non_ passa per $0$ non è un sottospazio vettoriale, perché non contiene lo zero.

== Perché le soluzioni di un sistema omogeneo sono un sottospazio?

Prendi $u, v$ che risolvono $A x = 0$: $A u = 0$ e $A v = 0$. Allora

$ A(u + v) = A u + A v = 0, wide A(lambda u) = lambda A u = 0, $

e $A 0 = 0$. Abbiamo verificato $S 1, S 2, S 3$. Questa piccola dimostrazione è importante perché mostra che gli _insiemi di soluzioni_ non sono oggetti isolati: entrano nella teoria degli spazi vettoriali.
