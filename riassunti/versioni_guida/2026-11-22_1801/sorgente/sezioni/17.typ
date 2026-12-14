#import "../stile.typ": *

= Spazi euclidei: prodotto scalare, ortogonalità e proiezioni (cap. 5)

== Forme bilineari: un prodotto tra due vettori che dà un numero

Nelle note, una *forma bilineare* è una funzione $b : V times V -> KK$ che è lineare rispetto a ciascun argomento, tenendo fermo l’altro. Per esempio, per ogni $u, v, w$ e ogni $lambda, mu in KK$:
$ b(lambda u + mu v, w) = lambda b(u, w) + mu b(v, w), \
b(w, lambda u + mu v) = lambda b(w, u) + mu b(w, v). $

#riquadro("semplici")[
  Una mappa lineare prende _un_ vettore e produce un vettore. Una forma bilineare prende _due_ vettori e produce uno scalare. Prodotto scalare, angoli e distanze nascono da questo secondo tipo di operazione.
]

Dopo aver scelto una base $cal(B) = (b_1, dots, b_n)$, qualsiasi forma bilineare ha una *matrice di Gram* $G = (g_(i j))$, con $g_(i j) = b(b_i, b_j)$, tale che

#riquadro("formula")[
  $ #cornice($b(v, w) = [v]_cal(B)^T thin G thin [w]_cal(B).$) $
  $G$ è simmetrica se e solo se la forma bilineare è simmetrica, cioè $b(v, w) = b(w, v)$.
]

#riquadro("esempio")[
  In $RR[t]_(<= 1)$ consideriamo $b(p, q) = p(0) q(0) + 3 p(1) q(1)$. Usando la base $cal(C) = (1, t)$:
  $ b(1, 1) = 1 + 3 = 4, quad b(1, t) = 0 + 3 = 3, \
  b(t, 1) = 0 + 3 = 3, quad b(t, t) = 0 + 3 = 3. $
  Pertanto
  $ #cornice($G_cal(C) = mat(4, 3; 3, 3).$) $
  Per $p = a + b t$ e $q = c + d t$, la formula matriciale dà
  $ b(p, q) = mat(a, b) mat(4, 3; 3, 3) mat(c; d) = 4 a c + 3 a d + 3 b c + 3 b d. $
  *Controllo:* Sviluppando direttamente $p(0) q(0) + 3 p(1) q(1) = a c + 3(a + b)(c + d)$ ottieni la stessa espressione.
]

== Attenzione: per le forme bilineari cambia la formula di cambio base

Se $P$ ha come colonne le coordinate della _nuova_ base $cal(C)$ rispetto alla _vecchia_ $cal(B)$, allora la matrice di Gram diventa

#riquadro("formula")[
  $ #cornice($G_cal(C) = P^T G_cal(B) P.$) $
  Questa relazione si chiama *congruenza* tra matrici. \
  *Da confrontare:* per un endomorfismo la formula era $A_cal(C) = P^(-1) A_cal(B) P$ (_similitudine_). La trasposta $P^T$ a sinistra _non_ è in generale un’inversa: sono due cambiamenti di base diversi perché gli oggetti da rappresentare sono diversi.
]

#riquadro("dimostrazione")[
  Se $x = [v]_cal(C)$, $y = [w]_cal(C)$, allora $[v]_cal(B) = P x$, $[w]_cal(B) = P y$. Quindi
  $ b(v, w) = (P x)^T G_cal(B) (P y) = x^T (P^T G_cal(B) P) y. $
  Per definizione di matrice di Gram nella nuova base, il termine in mezzo deve essere $G_cal(C)$.
]

== Quando una forma bilineare diventa prodotto scalare

Da questo punto le note lavorano su spazi vettoriali *reali*. Un *prodotto scalare* $⟨v, w⟩$ è una forma bilineare simmetrica e definita positiva:
$ #cornice($⟨v, v⟩ >= 0 quad forall v, wide ⟨v, v⟩ = 0 <==> v = 0.$) $
Un *spazio euclideo* è uno spazio vettoriale reale dotato di un prodotto scalare. Il prodotto standard su $RR^n$ è
$ #cornice($⟨v, w⟩ = v^T w = v_1 w_1 + dots.c + v_n w_n.$) $
In coordinate non ortonormali serve invece la matrice di Gram: $⟨v, w⟩ = x^T G y$.

#riquadro("esempio")[
  La forma bilineare di Gram $G = mat(1, 1; 1, 2)$ è un prodotto scalare. Infatti $G^T = G$ e, per $v = (x, y)^T$:
  $ v^T G v = x^2 + 2 x y + 2 y^2 = (x + y)^2 + y^2 >= 0. $
  L’uguaglianza richiede $x + y = 0$ e $y = 0$, cioè $v = 0$. \
  La forma con matrice $"diag"(1, -1)$, invece, _non_ è un prodotto scalare: valutata sul vettore $(0, 1)^T$ dà $-1$.
]

== Norma, distanza, angolo: tre formule nate dal prodotto scalare

#riquadro("formula")[
  In uno spazio euclideo:
  $ #cornice($norm(v) = sqrt(⟨v, v⟩)$), wide #cornice($d(v, w) = norm(v - w)$). $
  Se $v, w != 0$, l’angolo $theta in [0, pi]$ è definito da
  $ #cornice($cos theta = ⟨v, w⟩ / (norm(v) norm(w)).$) $
  Inoltre
  $ ⟨v, w⟩ = (norm(v + w)^2 - norm(v)^2 - norm(w)^2) / 2 quad "(polarizzazione)." $
]

#riquadro("dimostrazione")[
  *Formula di polarizzazione.* Sviluppa:
  $ norm(v + w)^2 &= ⟨v + w, v + w⟩ \
  &= ⟨v, v⟩ + ⟨v, w⟩ + ⟨w, v⟩ + ⟨w, w⟩ \
  &= norm(v)^2 + 2 ⟨v, w⟩ + norm(w)^2. $
  Isola $⟨v, w⟩$ e ottieni la formula. La stessa identità produce la formula di Carnot e, se $⟨v, w⟩ = 0$, il teorema di Pitagora.
]

#riquadro("esempio")[
  Nel prodotto standard di $RR^3$, prendi $v = (1, 2, 3)^T$ e $w = (0, 1, -1)^T$:
  $ ⟨v, w⟩ = 0 + 2 - 3 = -1, quad norm(v) = sqrt(14), quad norm(w) = sqrt(2). $
  Quindi $cos theta = -1 / sqrt(28)$ e l’angolo è ottuso, perché il prodotto scalare è negativo.
]

== Cauchy-Schwarz e triangolare: perché si usano

#riquadro("formula")[
  *Cauchy-Schwarz:*
  $ #cornice($abs(⟨v, w⟩) <= norm(v) norm(w).$) $
  L’uguaglianza vale se e solo se $v, w$ sono linearmente dipendenti. \
  *Disuguaglianza triangolare:*
  $ #cornice($norm(v + w) <= norm(v) + norm(w).$) $
  Questi risultati giustificano che il coseno dell’angolo sia compreso tra $-1$ e $1$ e che la norma misuri in modo coerente una lunghezza.
]

#riquadro("dimostrazione")[
  *Dimostrazione di Cauchy-Schwarz in tre mosse.* Se $w = 0$, è evidente. Altrimenti costruisci il vettore che si ottiene togliendo a $v$ la componente lungo $w$:
  $ u = v - ⟨v, w⟩ / norm(w)^2 w. $
  Poiché $norm(u)^2 >= 0$, espandendo il prodotto scalare:
  $ 0 <= norm(v)^2 - ⟨v, w⟩^2 / norm(w)^2. $
  Moltiplica per $norm(w)^2 > 0$ ed estrai la radice quadrata. L’uguaglianza richiede $u = 0$, cioè $v$ multiplo di $w$. La triangolare segue da $norm(v + w)^2 <= (norm(v) + norm(w))^2$.
]

== Ortogonalità: perpendicolari anche senza disegno

Due vettori sono *ortogonali* se $⟨v, w⟩ = 0$. Due sottospazi $U, W$ sono ortogonali se ogni vettore del primo è ortogonale a ogni vettore del secondo.

#riquadro("formula")[
  Una famiglia di vettori non nulli a due a due ortogonali è *linearmente indipendente*. \
  Una *base ortogonale* ha vettori a due a due ortogonali; una *base ortonormale* li ha anche di norma 1.
]

#riquadro("dimostrazione")[
  Se $v_1, dots, v_p$ sono non nulli e ortogonali e $sum_i lambda_i v_i = 0$, faccio il prodotto scalare con $v_j$:
  $ 0 = lr(⟨ sum_i lambda_i v_i, v_j ⟩) = sum_i lambda_i ⟨v_i, v_j⟩ = lambda_j norm(v_j)^2. $
  Poiché $norm(v_j)^2 > 0$, segue $lambda_j = 0$ per ogni $j$: sono indipendenti.
]

Se $cal(B) = (b_1, dots, b_p)$ è una base ortogonale di $W$ e $v in W$:
$ #cornice($v = sum_(i=1)^p ⟨v, b_i⟩ / norm(b_i)^2 b_i.$) $
I coefficienti sono detti *coefficienti di Fourier*; in una base ortonormale il denominatore è 1.

== Gram-Schmidt: trasformare una base qualsiasi in una ortonormale

Gram-Schmidt è un algoritmo, non una formula da memorizzare senza significato. Ogni volta prendi un nuovo vettore e ne _togli le proiezioni_ sulle direzioni ortogonali già costruite.

#riquadro("formula")[
  Data una base $b_1, dots, b_p$:
  $ #cornice($c_1 = b_1, wide c_j = b_j - sum_(k=1)^(j-1) ⟨b_j, c_k⟩ / norm(c_k)^2 c_k quad (j >= 2).$) $
  I vettori $c_j$ sono ortogonali; normalizzandoli ottieni $d_j = c_j \/ norm(c_j)$. Ad ogni passo, i primi $j$ vettori mantengono lo stesso span dei primi $j$ vettori originali.
]

#riquadro("esempio")[
  Ortonormalizza $b_1 = (1, 1, 0)^T$ e $b_2 = (1, 0, 1)^T$ nel prodotto standard. *Procedimento 1.* Scelgo $c_1 = b_1 = (1, 1, 0)^T$ e calcolo $norm(c_1)^2 = 2$. *Procedimento 2.* Calcolo il coefficiente della proiezione:
  $ ⟨b_2, c_1⟩ / norm(c_1)^2 = (1 dot 1 + 0 dot 1 + 1 dot 0) / 2 = 1 / 2. $
  *Procedimento 3.* Tolgo la proiezione:
  $ c_2 = b_2 - 1/2 c_1 &= mat(1; 0; 1) - 1 / 2 mat(1; 1; 0) \
  &= mat(1/2; -1/2; 1) = 1 / 2 mat(1; -1; 2). $
  *Procedimento 4.* Verifico l’ortogonalità:
  $ ⟨c_1, c_2⟩ = 1/2 - 1/2 + 0 = 0. $
  *Procedimento 5.* Normalizzo: $norm(c_1) = sqrt(2)$ e $norm(c_2) = sqrt(6) \/ 2$. La base ortonormale cercata è
  $ #cornice($d_1 = 1 / sqrt(2) mat(1; 1; 0), wide d_2 = 1 / sqrt(6) mat(1; -1; 2).$) $
  *Controllo:* $⟨d_1, d_2⟩ = 0$ e $norm(d_1) = norm(d_2) = 1$.
]

== Complemento ortogonale: tutte le direzioni perpendicolari

#riquadro("formula")[
  Se $W <= V$ è un sottospazio dello spazio euclideo $V$:
  $ #cornice($W^perp = {v in V : ⟨v, w⟩ = 0 thick forall w in W}.$) $
  $ #cornice($V = W ⊕ W^perp, wide dim W + dim W^perp = dim V.$) $
  Se $W = "Span"(w_1, dots, w_p)$, basta imporre $⟨v, w_i⟩ = 0$ per tutti i _generatori_.
]

#riquadro("esempio")[
  In $RR^3$ con prodotto standard, sia $W = "Span"((1, 1, 1)^T)$. Scrivo $v = (x, y, z)^T$ e impongo
  $ ⟨v, (1, 1, 1)^T⟩ = x + y + z = 0. $
  Pongo $y = s$, $z = t$ e ottengo $x = -s - t$, dunque
  $ #cornice($W^perp = "Span"(mat(-1; 1; 0), mat(-1; 0; 1)).$) $
  $dim W^perp = 2$, $dim W = 1$ e la somma è 3.
]

Per il prodotto standard, se $W = ker(A)$, allora $W^perp$ è lo spazio generato dalle _righe_ di $A$ (considerate come vettori colonna). Se $W = "Span"(w_1, dots, w_p)$, allora $W^perp$ si trova risolvendo il sistema che ha come righe $w_1^T, dots, w_p^T$.

== Proiezione ortogonale: il punto più vicino su un sottospazio

Hai un vettore $v$ e vuoi “farlo cadere” su un sottospazio $W$. Il risultato è il vettore $pi_W (v) in W$ tale che la differenza $v - pi_W (v)$ sia ortogonale a tutto $W$.

#riquadro("formula")[
  Se $b_1, dots, b_p$ sono una base *ortogonale* di $W$, la proiezione è
  $ #cornice($pi_W (v) = sum_(i=1)^p ⟨v, b_i⟩ / norm(b_i)^2 b_i.$) $
  Se i $b_i$ sono *ortonormali*, la formula si semplifica a $pi_W (v) = sum_i ⟨v, b_i⟩ b_i$.
]

#riquadro("semplici")[
  Scomponi $v = w + u$ con $w in W$, $u in W^perp$. La proiezione è proprio $w$; l’errore $u = v - w$ è perpendicolare a tutte le direzioni che potresti aggiungere dentro $W$. Per Pitagora non puoi trovare un altro punto di $W$ più vicino a $v$.
]

#riquadro("esempio")[
  Siano $W = "Span"((1, 1, 0)^T)$ e $v = (2, 0, 3)^T$. Trova la proiezione e la distanza di $v$ da $W$. \
  *Procedimento 1.* La base ha un solo vettore $b = (1, 1, 0)^T$; è già ortogonale. Calcolo
  $ ⟨v, b⟩ = 2, wide norm(b)^2 = 2. $
  *Procedimento 2.* Applico la formula:
  $ #cornice($pi_W (v) = 2 / 2 mat(1; 1; 0) = mat(1; 1; 0).$) $
  *Procedimento 3.* Calcolo il resto:
  $ v - pi_W (v) = mat(2; 0; 3) - mat(1; 1; 0) = mat(1; -1; 3). $
  *Procedimento 4.* Verifico che il resto è ortogonale a $b$:
  $ lr(⟨ mat(1; -1; 3), mat(1; 1; 0) ⟩) = 1 - 1 = 0. $
  Quindi il punto più vicino è $pi_W (v)$ e la distanza vale
  $ #cornice($d(v, W) = norm(v - pi_W (v)) = sqrt(1 + 1 + 9) = sqrt(11).$) $
]

== La dimostrazione geometrica del minimo di distanza

#riquadro("dimostrazione")[
  Prendo un qualsiasi $z in W$. Dato che $v - pi_W (v) in W^perp$ e $pi_W (v) - z in W$, questi due vettori sono ortogonali. Scrivo
  $ v - z = (v - pi_W (v)) + (pi_W (v) - z). $
  Per Pitagora:
  $ norm(v - z)^2 = norm(v - pi_W (v))^2 + norm(pi_W (v) - z)^2 >= norm(v - pi_W (v))^2. $
  L’uguaglianza vale se e solo se $z = pi_W (v)$. Quindi la proiezione è davvero il _punto più vicino_, non soltanto un punto perpendicolare comodo.
]


== Le matrici delle proiezioni ortogonali

Sia $cal(C)$ una base di $V$ e sia $G$ la matrice di Gram del suo prodotto scalare. Se $b_1, dots, b_p$ è una base *ortonormale* di $W$, le note danno

#riquadro("formula")[
  $ #cornice($M_cal(C) (pi_W) = sum_(i=1)^p [b_i]_cal(C) [b_i]_cal(C)^T G.$) $

  Se anche $cal(C)$ è ortonormale, allora $G = I$ e

  $ #cornice($M_cal(C) (pi_W) = sum_(i=1)^p [b_i]_cal(C) [b_i]_cal(C)^T.$) $

  Per un solo versore canonico $d in RR^n$, la matrice è semplicemente $d d^T$.
]

#riquadro("esempio")[
  Per $W = "Span"((1, 1, 0)^T)$ nel prodotto standard, il versore è $d = 1/sqrt(2) (1, 1, 0)^T$. Allora

  $ P_W = d d^T &= 1/2 mat(delim: "(", 1; 1; 0) mat(delim: "(", 1, 1, 0) \
    &= #cornice($1/2 mat(delim: "(", 1, 1, 0; 1, 1, 0; 0, 0, 0)$). $

  *Controllo 1.* $P_W^T = P_W$: la matrice è simmetrica. \
  *Controllo 2.* $P_W^2 = P_W$: applicare la proiezione due volte non cambia nulla. \
  *Controllo 3.* $P_W (2, 0, 3)^T = (1, 1, 0)^T$, come nel calcolo precedente.
]

*Altra identità importante:* $pi_(W^perp) = "id" - pi_W$, perciò in una stessa base $P_(W^perp) = I - P_W$.

== Prodotto vettoriale in $RR^3$ (complemento delle note)

Il *prodotto vettoriale* prende due vettori di $RR^3$ e ne produce uno ortogonale a entrambi, con orientazione data dalla regola della mano destra. In coordinate:

#riquadro("formula")[
  Se $v = (v_1, v_2, v_3)^T$ e $w = (w_1, w_2, w_3)^T$, allora

  $ #cornice($v times w = mat(delim: "(", v_2 w_3 - v_3 w_2; v_3 w_1 - v_1 w_3; v_1 w_2 - v_2 w_1).$) $

  La norma $norm(v times w)$ è l'area del parallelogramma generato da $v, w$; vale zero se e solo se i vettori sono linearmente dipendenti.
]

#riquadro("esempio")[
  Siano $v = (1, 2, 3)^T$ e $w = (4, 5, 6)^T$. Calcolo ogni coordinata:

  $ v times w &= mat(delim: "(", 2 dot 6 - 3 dot 5; 3 dot 4 - 1 dot 6; 1 dot 5 - 2 dot 4) \
    &= #cornice($mat(delim: "(", -3; 6; -3)$). $

  *Controllo:* $v^T (v times w) = -3 + 12 - 9 = 0$ e $w^T (v times w) = -12 + 30 - 18 = 0$: è ortogonale a entrambi.
]

== Distanza tra punti, rette e piani affini (5.5)

Le formule precedenti permettono di misurare anche la distanza da un insieme di punti, non soltanto da un sottospazio che passa per l'origine.

Se $S = P_0 + W$ e $Q$ è un punto qualsiasi, traslo il problema all'origine: devo trovare la parte ortogonale di $Q - P_0$ rispetto a $W$.

#riquadro("formula")[
  $ #cornice($d(Q, P_0 + W) = norm(pi_(W^perp) (Q - P_0)).$) $

  Se $S_1 = P_1 + W_1$ e $S_2 = P_2 + W_2$, vale

  $ #cornice($d(S_1, S_2) = norm(pi_((W_1 + W_2)^perp) (P_2 - P_1)).$) $

  Per l'iperpiano $a_1 x_1 + dots.c + a_n x_n = b$, con $a != 0$, la formula diventa

  $ #cornice($d(P, pi) = abs(a^T P - b)/norm(a).$) $
]

#riquadro("esempio")[
  Calcolo la distanza di $P = (1, 2, 3)^T$ dal piano $pi : x - 3y + z = 10$. *Procedimento 1.* Leggo il vettore normale $a = (1, -3, 1)^T$, il termine noto $b = 10$. \
  *Procedimento 2.* Calcolo il numeratore:

  $ abs(a^T P - b) = abs(1 - 6 + 3 - 10) = 12. $

  *Procedimento 3.* Calcolo $norm(a) = sqrt(1 + 9 + 1) = sqrt(11)$. \
  *Risultato:*

  $ #cornice($d(P, pi) = 12/sqrt(11).$) $
]

#riquadro("errore")[
  Nelle distanze tra due affini bisogna usare la _somma_ delle giaciture $W_1 + W_2$, non la loro intersezione. Inoltre il denominatore della distanza punto-piano è la _norma_ del vettore normale, non la norma al quadrato.
]

== Matrici ortogonali: il calcolo che conserva le lunghezze

Per una matrice quadrata reale $Q$, essere ortogonale significa che

#riquadro("formula")[
  $ #cornice($Q^T Q = I quad <==> quad Q^(-1) = Q^T.$) $

  Equivale a dire che le colonne di $Q$ formano una base _ortonormale_ di $RR^n$. Inoltre $det(Q) = plus.minus 1$.
]

#riquadro("dimostrazione")[
  Perché le colonne devono essere ortonormali? L'elemento $(i, j)$ di $Q^T Q$ è il prodotto scalare tra la colonna $i$ e la colonna $j$ di $Q$. Imporre $Q^T Q = I$ significa esattamente imporre che tale prodotto valga 1 quando $i = j$ e 0 quando $i != j$.
]

In $RR^2$ ci sono due famiglie fondamentali:

$ R_theta = mat(delim: "(", cos theta, -sin theta; sin theta, cos theta), quad S_theta = mat(delim: "(", cos theta, sin theta; sin theta, -cos theta). $

La prima è una *rotazione* ($det = 1$), la seconda una *riflessione* ($det = -1$). Per esempio $mat(delim: "(", 0, -1; 1, 0)$ ruota di $pi\/2$ in senso antiorario.

== Isometrie lineari e trasformazioni affini

Un'*isometria lineare* $f$ preserva il prodotto scalare:

$ #cornice($chevron.l f(v), f(w) chevron.r = chevron.l v, w chevron.r.$) $

Conseguentemente preserva norme, distanze e angoli ed è biettiva. Rispetto a una base _ortonormale_ è rappresentata da una matrice ortogonale $Q$. In una base generica con matrice di Gram $G$, il criterio giusto è invece

$ #cornice($Q^T G Q = G.$) $

Una *trasformazione affine* è della forma $T(v) = f(v) + p_0$ con $f$ isomorfismo lineare. Quando $f$ è un'isometria lineare, anche $T$ preserva le distanze: è una *isometria affine*. Le traslazioni non sono in generale mappe lineari, ma sono isometrie affini.

#riquadro("esempio")[
  Prendi $T : RR^2 -> RR^2$:

  $ T(v) = mat(delim: "(", 0, -1; 1, 0) v + mat(delim: "(", 2; -3). $

  La parte matriciale è una rotazione di $90 degree$ e quindi è ortogonale. La parte $p_0 = (2, -3)^T$ è una traslazione. Per due punti qualunque $v, w$:

  $ norm(T(v) - T(w)) = norm(Q(v - w)) = norm(v - w). $

  La trasformazione è un'isometria, ma _non è lineare_ perché $T(0) = (2, -3)^T != 0$.
]

== Riflessioni e rotazioni intorno a un asse affine

Se $S = P_0 + W$ è un sottospazio affine, la *riflessione* rispetto a $S$ lascia fissi i punti di $S$ e cambia verso alla componente perpendicolare alla sua giacitura:

$ #cornice($sigma_S (v) = v - 2 pi_(W^perp) (v - P_0).$) $

Se $S$ è un punto $P_0$ ($W = {0}$), la formula diventa $sigma_(P_0) (v) = 2 P_0 - v$. Le note considerano anche rotazioni attorno ad assi affini, costruite applicando una trasformazione ortogonale alla componente trasversa e lasciando fissa la direzione dell'asse.

#riquadro("esempio")[
  In $RR^3$ la riflessione rispetto al piano $x = 0$ è

  $ sigma(x, y, z) = (-x, y, z). $

  Il piano ha giacitura $W = "Span"(e_2, e_3)$; quindi $W^perp = "Span"(e_1)$ e $pi_(W^perp) (x, y, z) = (x, 0, 0)$. Applicando $v - 2 pi_(W^perp) (v)$ si ottiene proprio $(-x, y, z)$.
]

== Endomorfismi simmetrici e teorema spettrale (5.6.3)

Un endomorfismo $f : V -> V$ di uno spazio euclideo è *simmetrico* se

$ #cornice($chevron.l f(v), w chevron.r = chevron.l v, f(w) chevron.r quad forall v, w in V.$) $

Nella base ortonormale questa proprietà equivale a $A^T = A$. Il *teorema spettrale* è il risultato fondamentale:

#riquadro("formula")[
  *Teorema spettrale reale.* Un endomorfismo di uno spazio euclideo è simmetrico se e solo se ammette una base *ortonormale di autovettori*. In termini matriciali:

  $ #cornice($A = A^T <==> exists Q "ortogonale", D "diagonale" : Q^T A Q = D.$) $

  Equivalentemente $A = Q D Q^T$. Una matrice simmetrica reale ha autovalori reali ed è sempre diagonalizzabile su $RR$.
]

#riquadro("dimostrazione")[
  *Proprietà fondamentale degli autospazi distinti.* Se $A$ è simmetrica e $A v = lambda v$, $A w = mu w$, allora

  $ lambda chevron.l v, w chevron.r = chevron.l A v, w chevron.r = chevron.l v, A w chevron.r = mu chevron.l v, w chevron.r. $

  Se $lambda != mu$, segue $(lambda - mu) chevron.l v, w chevron.r = 0$, dunque $chevron.l v, w chevron.r = 0$. \
  Questo spiega perché basta applicare Gram-Schmidt _dentro ogni autospazio_ quando l'autovalore è ripetuto: tra autospazi diversi l'ortogonalità è già garantita. La dimostrazione generale dell'esistenza della base ortonormale, nelle note, non viene sviluppata per intero.
]

== Diagonalizzazione ortogonale completa: esempio svolto

#riquadro("esempio")[
  Consideriamo la matrice simmetrica

  $ A = mat(delim: "(", 1, 3, 0; 3, 1, 0; 0, 0, -2). $

  *Procedimento 1.* Essendo $A = A^T$, sappiamo già che esiste una base ortonormale di autovettori. Calcolo comunque il polinomio caratteristico:

  $ p_A (t) &= det mat(delim: "(", t - 1, -3, 0; -3, t - 1, 0; 0, 0, t + 2) \
    &= (t + 2)((t - 1)^2 - 9) = (t + 2)^2 (t - 4). $

  Quindi $lambda = 4$ è semplice, mentre $lambda = -2$ ha molteplicità algebrica 2. \
  *Procedimento 2.* Per $lambda = 4$ risolvo $(4I - A)v = 0$:

  $ 4I - A = mat(delim: "(", 3, -3, 0; -3, 3, 0; 0, 0, 6) quad ==> quad cases(x = y\,, z = 0.) $

  Ottengo $V_4 = "Span"((1, 1, 0)^T)$. \
  *Procedimento 3.* Per $lambda = -2$:

  $ -2I - A = mat(delim: "(", -3, -3, 0; -3, -3, 0; 0, 0, 0) quad ==> quad x + y = 0. $

  Quindi $V_(-2) = "Span"((1, -1, 0)^T, (0, 0, 1)^T)$. I due generatori sono già ortogonali. \
  *Procedimento 4.* Normalizzo i tre autovettori:

  $ q_1 = 1/sqrt(2) mat(delim: "(", 1; 1; 0), quad q_2 = 1/sqrt(2) mat(delim: "(", 1; -1; 0), quad q_3 = mat(delim: "(", 0; 0; 1). $

  *Procedimento 5.* Costruisco $Q$ e $D$ con ordini coerenti:

  $ #cornice($Q = mat(delim: "(", 1\/sqrt(2), 1\/sqrt(2), 0; 1\/sqrt(2), -1\/sqrt(2), 0; 0, 0, 1), quad D = "diag"(4, -2, -2).$) $

  *Procedimento 6.* Controllo $Q^T Q = I$ e $A Q = Q D$. Segue $Q^T A Q = D$ e $A = Q D Q^T$.
]

== La decomposizione spettrale: somma di proiezioni

Se $A$ è simmetrica con autovalori distinti $lambda_1, dots, lambda_r$ e $pi_(V_(lambda_i))$ denota la proiezione ortogonale sull'autospazio corrispondente, allora

#riquadro("formula")[
  $ #cornice($A = sum_(i=1)^r lambda_i P_(V_(lambda_i)).$) $

  Questo esprime l'azione di $A$ come somma di proiezioni: prima estrai da un vettore la componente in ciascun autospazio, poi la moltiplichi per il relativo autovalore.
]

#riquadro("esempio")[
  Nell'esempio precedente, $V_4 = "Span"((1, 1, 0)^T)$ e $V_(-2)$ è il suo complemento ortogonale. Pertanto

  $ P_4 = 1/2 mat(delim: "(", 1, 1, 0; 1, 1, 0; 0, 0, 0), quad P_(-2) = I - P_4. $

  Applico la formula:

  $ 4 P_4 - 2 P_(-2) &= 4 P_4 - 2(I - P_4) = 6 P_4 - 2I \
    &= 3 mat(delim: "(", 1, 1, 0; 1, 1, 0; 0, 0, 0) - 2 mat(delim: "(", 1, 0, 0; 0, 1, 0; 0, 0, 1) \
    &= mat(delim: "(", 1, 3, 0; 3, 1, 0; 0, 0, -2) = A. $

  *Controllo:* La decomposizione torna esattamente alla matrice iniziale.
]
