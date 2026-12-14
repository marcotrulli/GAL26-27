#import "../stile.typ": *

= Intersezione, somma e Grassmann (2.6–2.6.1)

== Intersezione: quali vettori hanno in comune?

L'*intersezione* $U inter W$ contiene i vettori che appartengono _sia_ a $U$ _sia_ a $W$. È sempre un sottospazio.

#riquadro("metodo")[
  Se entrambi gli spazi sono dati in forma cartesiana, per trovare $U inter W$ basta *mettere insieme tutte le equazioni* e risolvere il sistema unico. Se uno dei due è in forma parametrica, scrivi il suo vettore generico e imponi che soddisfi le equazioni dell'altro.
]

#titoletto[Esempio tratto dalle note, con verifica dei segni]

Siano
$ U = {(x, y, z)^T : -y + 3z = 0}, quad quad W = {(x, y, z)^T : x + 2y - z = 0}. $
Per essere nell'intersezione devi soddisfare contemporaneamente
$ cases(x + 2y - z = 0",", -y + 3z = 0.) $
*1.* La seconda equazione dice $y = 3z$. *2.* Scegli $z = t$. *3.* Nella prima: $x + 6t - t = 0$, quindi $x = -5t$. Il risultato è

#align(center, cornice($U inter W = "Span"(mat(-5; 3; 1)).$))

#riquadro("esame")[
  *Refuso nelle note originali, p. 41 (pagina 44 del PDF).* L'esempio riporta il vettore $(-5, -3, 1)^T$, ma dalle equazioni scritte deriva #cornice($(-5, 3, 1)^T$). Verifica diretta con $y = 3, z = 1$: $-y + 3z = -3 + 3 = 0$ e $x + 2y - z = -5 + 6 - 1 = 0$. Con $y = -3$ le equazioni non sono soddisfatte. *Controllare sostituendo il vettore è un'abitudine preziosa.*
]

== L'unione generalmente non è un sottospazio

L'unione $U union W$ significa _stare in almeno uno dei due._ Non è detto che sia chiusa per somma. Prendi in $RR^2$ i due assi:
$ U = "Span"((1, 0)^T), quad quad W = "Span"((0, 1)^T). $
I vettori $(1, 0)$ e $(0, 1)$ appartengono a $U union W$; la loro somma $(1, 1)$, invece, non appartiene né a $U$ né a $W$. Quindi l'unione non è un sottospazio.

== Somma di sottospazi: che cosa significa U + W?

La *somma* di due sottospazi non consiste nel sommare _soltanto_ due specifici generatori. Consiste nel raccogliere _tutti_ i vettori $u + w$, con $u in U$ e $w in W$:

#align(center, cornice($U + W = {u + w : u in U, space w in W}.$))

Se $U = "Span"(v_1, dots, v_p)$ e $W = "Span"(w_1, dots, w_q)$, allora

#align(center, cornice($U + W = "Span"(v_1, dots, v_p, w_1, dots, w_q).$))

#riquadro("semplici")[
  Per ottenere $U + W$, *metti insieme i generatori* dei due spazi. Se uno spazio ha due generatori e l'altro tre, inizi con cinque vettori (poi magari ne scarti alcuni, perché sono dipendenti). *Non* sostituire questi vettori con le somme a coppie $v_1 + w_1$, $v_2 + w_2$: potresti perdere direzioni.
]

#titoletto[Esempio che chiarisce l'errore più comune]

In $RR^3$, siano $U = "Span"((1, 0, 0)^T)$ e $W = "Span"((0, 1, 0)^T)$. Allora
$ U + W = "Span"(mat(1; 0; 0), mat(0; 1; 0)) = {mat(s; t; 0) : s, t in RR}. $
È un piano, quindi ha dimensione 2. Se facessi soltanto
$ "Span"(mat(1; 0; 0) + mat(0; 1; 0)) = "Span"(mat(1; 1; 0)), $
otterresti *una retta*, non il piano: avresti perso una direzione. Ecco il motivo per cui il metodo corretto è _unire gli insiemi di generatori_, non sommare i vettori fra loro.

== Come trovare una base della somma

#riquadro("metodo")[
  + Trova una base $cal(B)_U$ di $U$ e una base $cal(B)_W$ di $W$.
  + Metti *tutti* questi vettori come colonne di $A$.
  + Esegui il MEG e segna gli indici delle colonne pivot.
  + Torna alle colonne _originali_: quelle indicate formano una base di $U + W$.
  Il numero di pivot è $dim(U + W)$.
]

*Esempio.* Sia $U = "Span"(e_1, e_2)$ e $W = "Span"(e_2, e_3)$ in $RR^3$. I generatori riuniti sono $e_1, e_2, e_2, e_3$. Elimini il doppione $e_2$:
$ U + W = "Span"(e_1, e_2, e_3) = RR^3, quad quad dim(U + W) = 3. $
Nonostante tu avessi $2 + 2 = 4$ vettori prima dello scarto, la dimensione è 3, perché una direzione era in comune.

== Somma diretta: nessuna direzione condivisa

La somma $U + W$ è *diretta* se l'unico vettore in comune è lo zero:

#align(center, cornice($U plus.o W quad <==> quad U inter W = {0}.$))

In tal caso ogni $v in U + W$ si scrive _in modo unico_ come $v = u + w$.

*Perché la decomposizione è unica?* Se $u_1 + w_1 = u_2 + w_2$, allora $u_1 - u_2 = w_2 - w_1$. La parte sinistra sta in $U$, la destra in $W$, dunque questo vettore sta in $U inter W$. Se l'intersezione è ${0}$, deve essere zero: $u_1 = u_2$, $w_1 = w_2$.

== Formula di Grassmann: il pezzo finale del tuo programma

#teorema[
  *Teorema di Grassmann (2.26).* Per due sottospazi $U, W subset.eq V$ di dimensione finita:

  #align(center, cornice($dim U + dim W = dim(U inter W) + dim(U + W).$))

  Equivalentemente,

  #align(center, cornice($dim(U + W) = dim U + dim W - dim(U inter W).$))
]

#riquadro("semplici")[
  Quando sommi le dimensioni di $U$ e $W$, conti *due volte* le direzioni che hanno in comune. Perciò devi sottrarre $dim(U inter W)$. È analogo al principio con cui conti gli elementi di due insiemi evitando i doppioni, ma qui stai contando le _direzioni indipendenti_.
]

#titoletto[Dimostrazione di Grassmann, passo dopo passo]

*1.* Indichiamo $p = dim U$, $q = dim W$, $r = dim(U inter W)$. Prendi una base dell'intersezione:
$ (b_1, dots, b_r). $
*2.* Completa questa base a una base di $U$ e a una base di $W$:
$ cal(B)_U = (b_1, dots, b_r, c_(r+1), dots, c_p), $
$ cal(B)_W = (b_1, dots, b_r, d_(r+1), dots, d_q). $
*3.* Considera la famiglia ottenuta tenendo _una sola copia_ dei vettori comuni:
$ cal(F) = (b_1, dots, b_r, c_(r+1), dots, c_p, d_(r+1), dots, d_q). $
Vogliamo dimostrare che $cal(F)$ è una base di $U + W$.

*4. Genera* $U + W$*.* Ogni $v in U + W$ è $u + w$. Il vettore $u$ è combinazione dei $b_i, c_i$; il vettore $w$ è combinazione dei $b_i, d_i$. Sommando le due combinazioni, $v$ è combinazione dei vettori in $cal(F)$.

*5. È linearmente indipendente.* Supponi
$ sum_(i=1)^r alpha_i b_i + sum_(i=r+1)^p gamma_i c_i + sum_(i=r+1)^q delta_i d_i = 0. $
Chiama $u = sum alpha_i b_i + sum gamma_i c_i in U$. L'uguaglianza mostra che $u = -sum delta_i d_i in W$, dunque $u in U inter W$. Essendo nell'intersezione, $u = sum beta_i b_i$. Allora
$ sum_(i=1)^r beta_i b_i + sum_(i=r+1)^q delta_i d_i = 0. $
La base di $W$ è LI: tutti i $beta_i$ e $delta_i$ sono zero. Quindi $u = 0$; per la LI della base di $U$, anche tutti gli $alpha_i$ e $gamma_i$ sono zero. Perciò $cal(F)$ è LI.

*6. Conta i vettori di questa base:*
$ dim(U + W) = r + (p - r) + (q - r) = p + q - r. $
Spostando $r$ dall'altra parte ottieni la formula.

== Conseguenza: criterio per la somma diretta

Da Grassmann ricavi

#align(center, cornice($U plus.o W <==> dim(U inter W) = 0 <==> dim(U + W) = dim U + dim W.$))

Se una base di $U$ unita a una base di $W$ è LI, allora la somma è diretta; se i vettori riuniti sono LD, le due basi hanno delle direzioni in comune.

== Esercizio completo: basi, intersezione, somma, Grassmann

Lavoriamo in $RR^3$, con
$ U = {(x, y, z)^T : x + 2y - z = 0}, quad W = "Span"(mat(1; 0; 1), mat(0; 1; 1)). $
*A. Base e dimensione di* $U$*.* Dall'equazione $x = -2y + z$:
$ U = "Span"(mat(-2; 1; 0), mat(1; 0; 1)), quad dim U = 2. $
*B. Base e dimensione di* $W$*.* I due generatori sono LI: non sono multipli. Quindi costituiscono una base e $dim W = 2$.

*C. Intersezione.* Un vettore generico di $W$ è
$ s mat(1; 0; 1) + t mat(0; 1; 1) = mat(s; t; s + t). $
Imponi l'equazione di $U$:
$ s + 2t - (s + t) = 0 <==> t = 0. $
Quindi i vettori in comune sono $s(1, 0, 1)^T$:

#align(center, cornice($U inter W = "Span"((1, 0, 1)^T), quad quad dim(U inter W) = 1.$))

*D. Somma e dimensione.* Per Grassmann
$ dim(U + W) = 2 + 2 - 1 = 3. $
Poiché $U + W subset.eq RR^3$ e ha dimensione 3, è tutto $RR^3$. Una base possibile è
$ cal(B)_(U+W) = (mat(-2; 1; 0), mat(1; 0; 1), mat(0; 1; 1)). $
*E. È diretta?* No, perché $dim(U inter W) = 1 != 0$. Il vettore $(1, 0, 1)^T$ appartiene a entrambi.

== Quando usare Grassmann prima di fare Gauss

Spesso l'esercizio fornisce tre delle quattro dimensioni della formula. Per esempio, se
$ dim U = 3, quad dim W = 2, quad dim(U + W) = 4, $
allora senza nessuna matrice trovi
$ dim(U inter W) = 3 + 2 - 4 = #cornice($1$). $
Puoi usare la formula anche in senso inverso. *Non* basta, però, sapere la dimensione per dare una _base concreta_ dell'intersezione: in quel caso devi ancora risolvere le equazioni o usare Gauss.
