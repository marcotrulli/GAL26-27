#import "../stile.typ": *

= La mappa del corso: cosa stai davvero studiando

GAL non è una raccolta di formule separate. Studia un'unica domanda da tanti punti di vista: _quali vettori posso ottenere combinandone altri, e quanti gradi di libertà rimangono?_

#align(center, grid(
  columns: 3,
  column-gutter: 4pt,
  row-gutter: 6pt,
  align: center + horizon,
  nodo([MATRICE $A$], [colonne = vettori]), sym.arrow.r, nodo([GAUSS], [pivot, rango, sistemi]),
  sym.arrow.b, [], sym.arrow.b,
  nodo([SPAN / BASE], [cosa generano?], colore: rgb("#fdf6ea")), sym.arrow.r, nodo([DIMENSIONE], [quante direzioni?], colore: rgb("#fdf6ea")),
))

#riquadro("semplici")[
  Immagina di avere tre frecce nel piano. Ne puoi aver disegnate tre, ma il piano ha solo due direzioni indipendenti. Una freccia sarà quindi _di troppo_. GAL ti insegna a riconoscere quelle inutili, tenere solo le necessarie e descrivere con precisione tutti i vettori raggiungibili.
]

*Le sei domande da saper risolvere:*

+ Un sistema ha zero, una o infinite soluzioni? $arrow.long$ Gauss e Rouché-Capelli.
+ Una matrice è invertibile? $arrow.long$ rango massimo o determinante non nullo.
+ Alcuni vettori sono indipendenti? $arrow.long$ risolvere una combinazione uguale a zero.
+ Qual è una base e la dimensione di uno spazio? $arrow.long$ colonne pivot della matrice _iniziale_.
+ Come passo da equazioni a uno span e viceversa? $arrow.long$ Gauss o appartenenza allo span.
+ Che cosa hanno in comune due sottospazi, e quanto è grande la loro somma? $arrow.long$ intersezione, somma, Grassmann.

#teorema[
  *Notazione che incontrerai sempre* #h(0.6em) $KK$ è un campo, di solito $RR$ oppure $CC$. $KK^n$ è l'insieme dei vettori a $n$ componenti; $M_(m times n)(KK)$ è l'insieme delle matrici con $m$ righe e $n$ colonne. Nella dispensa i vettori sono spesso scritti come colonne. $dim W$ significa dimensione di $W$, $"rg"(A)$ rango di $A$.
]
