#import "../stile.typ": *

= Spazi euclidei: prodotto scalare, ortogonalità, proiezioni e forme quadratiche (cap. 5)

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

== Prodotto vettoriale in $RR^3$ (complemento 5.4)

Il prodotto scalare prende due vettori e restituisce un _numero_. Solo in $RR^3$ le note introducono un secondo prodotto, il *prodotto vettoriale* (o prodotto esterno), che prende due vettori e restituisce un _vettore_.

#riquadro("semplici")[
  Dati due vettori $v, w$ di $RR^3$, il prodotto vettoriale costruisce un terzo vettore che è perpendicolare a entrambi, lungo quanto l'area del parallelogramma che $v$ e $w$ formano, e orientato con la regola della mano destra. Il trucco per calcolarlo è un “determinante” un po' strano, in cui la prima colonna contiene i vettori della base canonica invece che numeri.
]

Le note lo definiscono come *determinante misto*: la matrice contiene sia scalari sia vettori, e si sviluppa _esclusivamente lungo la prima colonna_ (Definizione 5.26).

#riquadro("formula")[
  Se $v = (v_1, v_2, v_3)^T$, $w = (w_1, w_2, w_3)^T$ e $cal(E) = {e_1, e_2, e_3}$ è la base canonica:

  $ #cornice($v times w = det mat(delim: "(", e_1, v_1, w_1; e_2, v_2, w_2; e_3, v_3, w_3) = mat(delim: "(", det mat(v_2, w_2; v_3, w_3); -det mat(v_1, w_1; v_3, w_3); det mat(v_1, w_1; v_2, w_2)).$) $

  Svolgendo i tre determinanti $2 times 2$ si ottiene la forma esplicita
  $ v times w = mat(delim: "(", v_2 w_3 - v_3 w_2; v_3 w_1 - v_1 w_3; v_1 w_2 - v_2 w_1). $
  *Lettura geometrica.* Se $v = 0$ o $w = 0$, allora $v times w = 0$. Se $v, w != 0$:
  $ #cornice($v times w = norm(v) dot norm(w) dot sin(theta_(v, w)) dot n,$) $
  dove $theta_(v, w) in [0, pi]$ è l'angolo tra $v$ e $w$ (quindi $sin theta_(v, w) >= 0$) e $n$ è il versore ortogonale a $v$ e $w$ dato dalla *regola della mano destra*: $v$ pollice, $w$ indice, $n$ medio.
]

#riquadro("metodo", titolo: [Metodo operativo: calcolare $v times w$ senza errori di segno])[
  + Scrivi la matrice con $e_1, e_2, e_3$ in prima colonna, $v$ in seconda, $w$ in terza.
  + Per la componente $i$-esima cancella la riga $i$ e la prima colonna: resta un determinante $2 times 2$.
  + Applica i segni di Laplace lungo la prima colonna: $+, -, +$. Il segno meno va sulla _seconda_ componente.

  *Come verificare:* il risultato deve avere prodotto scalare nullo sia con $v$ sia con $w$.
]

#riquadro("esempio")[
  *Primo esempio delle note.* Con $v = (1, 1, 0)^T$ e $w = (0, 2, 2)^T$:
  $ v times w = det mat(delim: "(", e_1, 1, 0; e_2, 1, 2; e_3, 0, 2) = mat(delim: "(", 2 - 0; -(2 - 0); 2 - 0) = #cornice($mat(delim: "(", 2; -2; 2)$). $
  *Controllo:* $⟨v, v times w⟩ = 2 - 2 + 0 = 0$ e $⟨w, v times w⟩ = 0 - 4 + 4 = 0$. \
  *Secondo esempio delle note.* Con $v = (1, 2, 3)^T$ e $w = (4, 5, 6)^T$:
  $ v times w = det mat(delim: "(", e_1, 1, 4; e_2, 2, 5; e_3, 3, 6) = mat(delim: "(", 12 - 15; -(6 - 12); 5 - 8) = #cornice($mat(delim: "(", -3; 6; -3)$). $
  *Controllo:* $v^T (v times w) = -3 + 12 - 9 = 0$ e $w^T (v times w) = -12 + 30 - 18 = 0$: è ortogonale a entrambi.
]

#teorema[
  *Proprietà del prodotto vettoriale.* Siano $v, w in RR^3$. Allora:
  + $v times w$ è ortogonale sia a $v$ sia a $w$, e quindi a tutto $"Span"(v, w)$.
  + $norm(v times w) = norm(v) dot norm(w) dot sin theta$ è l'*area del parallelogramma* di vertici $0, v, w, v + w$.
  + $v times w = 0$ se e solo se $v, w$ sono *linearmente dipendenti*.
  + La funzione $RR^3 times RR^3 -> RR^3$, $(v, w) |-> v times w$, è *bilineare* (lineare in entrambe le componenti) e *alternante*: $v times w = -w times v$.
]

#riquadro("semplici", titolo: [Perché la proprietà 1 è naturale])[
  Se nel determinante misto sostituisci la colonna $(e_1, e_2, e_3)$ con le componenti di $v$, lo sviluppo lungo la prima colonna diventa proprio $⟨v, v times w⟩$. Ma la matrice ottenuta ha due colonne uguali ($v$ e $v$), quindi il suo determinante è zero. Lo stesso vale per $w$. Per le altre proprietà le note si limitano all'enunciato.
]

#riquadro("errore")[
  Il prodotto vettoriale *non è associativo*. L'esempio delle note:
  $ e_1 times (e_2 times e_2) = e_1 times 0 = 0, quad "ma" quad (e_1 times e_2) times e_2 = e_3 times e_2 = -e_1. $
  Quindi in un prodotto di tre vettori le parentesi sono obbligatorie. Ricorda anche che *non è commutativo*: scambiare i fattori cambia il segno.
]

#riquadro("esame")[
  Il prodotto vettoriale è lo strumento più rapido quando in $RR^3$ ti serve un vettore ortogonale a due vettori dati: per esempio il *vettore normale a un piano* di giacitura $"Span"(v, w)$, da cui leggi subito l'equazione cartesiana. Le note accennano anche a una generalizzazione a spazi euclidei di dimensione $n$ (il _duale di Hodge_), che però dichiarano esplicitamente di non trattare: non ti serve.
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

#teorema[
  *Teorema 5.44 (Teorema spettrale).* Siano $(V, ⟨dot, dot⟩)$ uno spazio euclideo e $f in op("End")(V)$ un endomorfismo. Allora $f$ è *simmetrico* se e solo se $f$ è *ortogonalmente diagonalizzabile*, cioè se e solo se esiste una base ortonormale di $V$ fatta di autovettori di $f$.
]

#riquadro("semplici")[
  Una matrice qualsiasi, se è diagonalizzabile, ha una base di autovettori, ma questi possono formare angoli “storti” tra loro. Una matrice simmetrica fa di più: le sue direzioni privilegiate si possono scegliere tutte *perpendicolari* tra loro, come gli assi cartesiani. Il teorema spettrale dice che la simmetria è esattamente la condizione che garantisce questo.
]

Le note rileggono subito il teorema in termini di matrici. Una matrice $A in cal(M)_RR (n)$ è *ortogonalmente diagonalizzabile* se esiste una base ortogonale $cal(B) = {b_1, dots, b_n}$ di $RR^n$ (rispetto al prodotto scalare standard) formata da autovettori di $A$. Normalizzando ottieni una base ortonormale $cal(C)$, che è ancora fatta di autovettori. Allora $A$ è simile alla matrice diagonale $D = M_cal(C)^cal(C) (cal(L)_A)$ tramite la matrice di cambio di base $P = M_cal(E)^cal(C) ("id"_(RR^n))$, che ha come colonne i vettori di $cal(C)$:
$ P^(-1) A P = D. $
In più $P$ è *ortogonale*, perché è una matrice di cambio di base tra due basi ortonormali (Lemma 5.32), quindi $P^(-1) = P^T$.

#riquadro("formula")[
  *Versione matriciale del teorema spettrale.*

  $ #cornice($A = A^T <==> exists P "ortogonale", D "diagonale" : P^T A P = D.$) $

  Equivalentemente $A = P D P^T$. Una matrice simmetrica reale ha quindi sempre $n$ autovalori reali (contati con molteplicità) ed è sempre diagonalizzabile su $RR$.
]

#riquadro("dimostrazione", titolo: [Dimostrazione ragionata: la direzione facile («ortogonalmente diagonalizzabile ⟹ simmetrica»)])[
  Supponi che esistano $P$ ortogonale e $D$ diagonale con $D = P^(-1) A P = P^T A P$. Moltiplicando a sinistra per $P$ e a destra per $P^T$ ottieni $A = P D P^T$. Ora fai la trasposta di entrambi i lati, ricordando che la trasposta di un prodotto inverte l'ordine e che $D^T = D$ perché $D$ è diagonale:
  $ A^T = (P D P^T)^T = (P^T)^T D^T P^T = P D P^T = A. $
  Quindi $A$ è simmetrica. \
  *L'altra direzione* (ogni simmetrica è ortogonalmente diagonalizzabile) è il vero contenuto del teorema: le note dichiarano che la sua dimostrazione _esula dallo scopo del corso_. Quello che invece ti mostrano è *come costruire* $P$ e $D$ in pratica.
]

=== La procedura delle note per costruire $P$ e $D$

L'idea è prendere la diagonalizzazione “classica” della Sezione 4.4 e adattarla.

#riquadro("metodo")[
  *Input:* un endomorfismo simmetrico $f : V -> V$ di $(V, ⟨dot, dot⟩)$, con $dim V = n$.
  + *Passo 0.* Scegli una base $cal(B)$ di $V$ (ortonormale, se vuoi una matrice simmetrica) e scrivi $A = M_cal(B)^cal(B) (f)$.
  + *Passo 1.* Calcola il polinomio caratteristico $p_A (t) = det(t I_n - A)$ e i suoi autovalori $lambda_1, dots, lambda_r$.
  + *Passo 2.* Per ogni $lambda_i$ trova una base $cal(B)_(lambda_i)$ dell'autospazio $V_(lambda_i) = ker(lambda_i I - A)$.
  + *Output “classico”.* $cal(B)_(lambda_1) union dots union cal(B)_(lambda_r)$ è una base di autovettori.
  + *Passo in più (ortogonale).* Applica Gram-Schmidt _separatamente dentro ogni_ $cal(B)_(lambda_i)$, poi normalizza tutti i vettori. Mettili come colonne di $P$; sulla diagonale di $D$ scrivi gli autovalori nello stesso ordine.

  *Perché i controlli non possono fallire.* Nella diagonalizzazione classica dovevi verificare che le radici fossero tutte reali e che $m_g = m_a$ per ogni autovalore. Qui, per il teorema spettrale, entrambi i controlli sono _necessariamente_ superati: troverai sempre $n$ radici reali contate con molteplicità e ogni autospazio avrà dimensione uguale alla molteplicità algebrica. Se un conto ti dà il contrario, hai sbagliato un calcolo.
]

La base ottenuta nell'output classico, in generale, *non* è ortogonale. Il motivo per cui basta lavorare dentro ogni autospazio è il lemma seguente.

#teorema[
  *Lemma 5.45.* Siano $(V, ⟨dot, dot⟩)$ uno spazio euclideo e $f : V -> V$ un endomorfismo simmetrico. Se $v in V_lambda$ e $w in V_mu$ sono autovettori di autospazi distinti ($lambda != mu$), allora $⟨v, w⟩ = 0$.
]

#riquadro("dimostrazione")[
  L'idea è calcolare lo stesso numero $⟨v, f(w)⟩$ in due modi diversi. Da una parte, poiché $f(w) = mu w$:
  $ ⟨v, f(w)⟩ = ⟨v, mu w⟩ = mu ⟨v, w⟩. $
  Dall'altra, usando la simmetria di $f$ e poi $f(v) = lambda v$:
  $ ⟨v, f(w)⟩ = ⟨f(v), w⟩ = ⟨lambda v, w⟩ = lambda ⟨v, w⟩. $
  Sottraendo ottieni $(lambda - mu) ⟨v, w⟩ = 0$. Poiché $lambda != mu$, deve essere $⟨v, w⟩ = 0$. \
  *Conseguenza pratica:* tra autospazi diversi l'ortogonalità è già garantita. Gram-Schmidt serve solo _dentro_ un autospazio di dimensione almeno 2, dove i vettori della base trovata con Gauss possono non essere ortogonali.
]

#riquadro("errore")[
  Gram-Schmidt va applicato *autospazio per autospazio*. Il motivo è che produce combinazioni lineari dei vettori di partenza: una combinazione di vettori dello _stesso_ autospazio è ancora un autovettore, mentre una somma di autovettori relativi ad autovalori _diversi_ in generale non lo è più. Tra autospazi diversi, d'altra parte, non c'è nulla da sistemare: per il Lemma 5.45 sono già ortogonali. \
  Ricorda anche di *normalizzare* alla fine: con vettori soltanto ortogonali la matrice $P$ non è ortogonale e $P^T != P^(-1)$.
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

Nell'esempio precedente i due generatori di $V_(-2)$ erano già ortogonali, quindi Gram-Schmidt non serviva. Le note mostrano anche il caso in cui serve davvero.

#riquadro("esempio", titolo: [Esempio svolto: un autospazio doppio che richiede Gram-Schmidt])[
  Consideriamo la matrice simmetrica
  $ A = mat(delim: "(", 2, -1, -1; -1, 2, -1; -1, -1, 2), $
  con autovalori $0$ (semplice) e $3$ (doppio). Per $lambda = 0$ si trova $V_0 = "Span"((1, 1, 1)^T)$: infatti ogni riga di $A$ ha somma zero. \
  *Procedimento 1.* Autospazio di $lambda = 3$. Ogni riga di $3 I - A$ è $(1, 1, 1)$, quindi
  $ V_3 = ker mat(delim: "(", 1, 1, 1; 1, 1, 1; 1, 1, 1) = ker mat(delim: "(", 1, 1, 1; 0, 0, 0; 0, 0, 0) = "Span"(mat(delim: "(", 1; -1; 0), mat(delim: "(", 1; 0; -1)). $
  *Procedimento 2.* Controllo l'ortogonalità dei due generatori: $⟨(1, -1, 0)^T, (1, 0, -1)^T⟩ = 1 != 0$. Non sono ortogonali, quindi applico Gram-Schmidt *dentro* $V_3$:
  $ c_1 = mat(delim: "(", 1; -1; 0), quad c_2 = mat(delim: "(", 1; 0; -1) - ⟨(1, 0, -1)^T, (1, -1, 0)^T⟩ / norm((1, -1, 0)^T)^2 mat(delim: "(", 1; -1; 0) = mat(delim: "(", 1; 0; -1) - 1/2 mat(delim: "(", 1; -1; 0) = mat(delim: "(", 1\/2; 1\/2; -1). $
  *Procedimento 3.* Normalizzo i tre vettori. Ho $norm((1, 1, 1)^T) = sqrt(3)$, $norm(c_1) = sqrt(2)$ e $norm(c_2) = sqrt(1\/4 + 1\/4 + 1) = sqrt(3\/2)$. La base ortonormale di autovettori è
  $ #cornice($mat(delim: "(", 1\/sqrt(3); 1\/sqrt(3); 1\/sqrt(3)), quad mat(delim: "(", 1\/sqrt(2); -1\/sqrt(2); 0), quad mat(delim: "(", 1\/sqrt(6); 1\/sqrt(6); -2\/sqrt(6)).$) $
  *Procedimento 4.* Con questi vettori come colonne:
  $ P = mat(delim: "(", 1\/sqrt(3), 1\/sqrt(2), 1\/sqrt(6); 1\/sqrt(3), -1\/sqrt(2), 1\/sqrt(6); 1\/sqrt(3), 0, -2\/sqrt(6)), quad #cornice($P^T A P = mat(delim: "(", 0, 0, 0; 0, 3, 0; 0, 0, 3)$). $
  *Controllo:* il terzo vettore deve essere ortogonale al primo: $1\/sqrt(18) + 1\/sqrt(18) - 2\/sqrt(18) = 0$. #sym.checkmark
]

#riquadro("errore", titolo: [Refuso nelle note])[
  Nelle note il terzo vettore della base ortonormale (e quindi l'ultima entrata della terza colonna di $P$) è scritto come $sqrt(2)\/sqrt(3)$, con il segno *più*. Il segno corretto è *meno*: normalizzando $c_2 = (1\/2, 1\/2, -1)^T$ la terza componente vale $-1 \/ sqrt(3\/2) = -sqrt(2)\/sqrt(3) = -2\/sqrt(6)$. Con il segno più il vettore non sarebbe ortogonale a $(1, 1, 1)^T$ e non apparterrebbe nemmeno a $V_3$ (la somma delle componenti non sarebbe zero). Il controllo “ogni colonna di $P$ ortogonale alle altre” ti permette di accorgerti subito di errori di questo tipo.
]

== La decomposizione spettrale: somma di proiezioni

Sia $f in op("End")(V)$ simmetrico, con autovalori distinti $lambda_1, dots, lambda_k$. Il teorema spettrale dice che $V$ è la somma degli autospazi, a due a due ortogonali. Quindi ogni vettore $v in V$ si decompone completamente come somma di pezzi che stanno in autospazi distinti:
$ v = w_1 + dots + w_k, quad "dove" quad w_i = pi_(V_(lambda_i)) (v) in V_(lambda_i). $
Su ciascun pezzo $f$ agisce nel modo più semplice possibile, cioè moltiplicando per l'autovalore. Per linearità:
$ f(v) = f(w_1 + dots + w_k) = f(w_1) + dots + f(w_k) = lambda_1 w_1 + dots + lambda_k w_k. $

#riquadro("semplici")[
  Per sapere che cosa fa $f$ a un vettore, puoi scomporlo nelle sue componenti lungo gli autospazi (proiezioni ortogonali), _allungare_ ogni componente del suo autovalore e poi risommare. Un endomorfismo simmetrico è quindi una combinazione di proiezioni ortogonali.
]

#teorema[
  *Teorema 5.46 (Decomposizione spettrale).* Siano $(V, ⟨dot, dot⟩)$ uno spazio euclideo, $f in op("End")(V)$ un endomorfismo simmetrico con autovalori $lambda_1, dots, lambda_k$, e sia $pi_j : V -> V$ la proiezione ortogonale sull'autospazio $V_(lambda_j)$. Allora, per ogni $v in V$,
  $ #cornice($f(v) = sum_(j=1)^k lambda_j pi_j (v), quad "cioè" quad M_cal(B)^cal(B) (f) = sum_(j=1)^k lambda_j M_cal(B)^cal(B) (pi_j).$) $
]

#riquadro("metodo", titolo: [Metodo operativo: scrivere la decomposizione spettrale di una matrice simmetrica])[
  + Trova autovalori e autospazi di $A$ come nella procedura del teorema spettrale.
  + Per ogni autospazio scegli una base *ortogonale* (Gram-Schmidt se serve).
  + Calcola la matrice di ogni proiezione con la formula delle proiezioni ortogonali: nel prodotto standard, per una base ortogonale $b_1, dots, b_p$ di $V_(lambda_j)$,
    $ #cornice($P_(V_(lambda_j)) = sum_(i=1)^p (b_i b_i^T) / norm(b_i)^2.$) $
  + Scrivi $A = sum_j lambda_j P_(V_(lambda_j))$.

  *Come verificare:* la somma deve restituire esattamente $A$; inoltre la somma di tutte le $P_(V_(lambda_j))$ deve dare $I$, perché ogni vettore è la somma delle sue componenti.
]

#riquadro("esempio", titolo: [Esempio svolto: il calcolo diretto delle note])[
  Riprendiamo $A = mat(delim: "(", 1, 3, 0; 3, 1, 0; 0, 0, -2)$, ortogonalmente diagonalizzabile, con
  $ V_4 = "Span"(b_1 = mat(delim: "(", 1; 1; 0)), quad V_(-2) = "Span"(b_2 = mat(delim: "(", 1; -1; 0), b_3 = mat(delim: "(", 0; 0; 1)). $
  ${b_1, b_2, b_3}$ è una base ortogonale di autovettori, con $norm(b_1)^2 = norm(b_2)^2 = 2$ e $norm(b_3)^2 = 1$. Allora
  $ A = M_cal(E)^cal(E) (cal(L)_A) &= 4 M_cal(E)^cal(E) (pi_4) - 2 M_cal(E)^cal(E) (pi_(-2)) \
    &= 4 dot 1/2 mat(delim: "(", 1; 1; 0) mat(delim: "(", 1, 1, 0) - 2 (1/2 mat(delim: "(", 1; -1; 0) mat(delim: "(", 1, -1, 0) + mat(delim: "(", 0; 0; 1) mat(delim: "(", 0, 0, 1)) \
    &= 4 mat(delim: "(", 1\/2, 1\/2, 0; 1\/2, 1\/2, 0; 0, 0, 0) - 2 mat(delim: "(", 1\/2, -1\/2, 0; -1\/2, 1\/2, 0; 0, 0, 1). $
  Nota che la proiezione su $V_(-2)$, che ha dimensione 2, è la *somma* dei contributi dei due vettori della sua base ortogonale. \
  *Controllo:* $4 P_4 = mat(delim: "(", 2, 2, 0; 2, 2, 0; 0, 0, 0)$ e $-2 P_(-2) = mat(delim: "(", -1, 1, 0; 1, -1, 0; 0, 0, -2)$; sommando si ritrova $mat(delim: "(", 1, 3, 0; 3, 1, 0; 0, 0, -2) = A$.
]

#riquadro("esempio", titolo: [Esempio svolto: la scorciatoia con il complemento ortogonale])[
  Nello stesso esempio, $V_4 = "Span"((1, 1, 0)^T)$ e $V_(-2)$ è il suo complemento ortogonale. Pertanto

  $ P_4 = 1/2 mat(delim: "(", 1, 1, 0; 1, 1, 0; 0, 0, 0), quad P_(-2) = I - P_4. $

  Applico la formula:

  $ 4 P_4 - 2 P_(-2) &= 4 P_4 - 2(I - P_4) = 6 P_4 - 2I \
    &= 3 mat(delim: "(", 1, 1, 0; 1, 1, 0; 0, 0, 0) - 2 mat(delim: "(", 1, 0, 0; 0, 1, 0; 0, 0, 1) \
    &= mat(delim: "(", 1, 3, 0; 3, 1, 0; 0, 0, -2) = A. $

  *Controllo:* La decomposizione torna esattamente alla matrice iniziale.
]

== Forme quadratiche: lo stesso vettore messo due volte (5.7)

Nell'ultima sezione del capitolo le note sospendono il discorso sui prodotti scalari e tornano alle *forme bilineari simmetriche*, anche quelle che non sono definite positive. L'obiettivo è introdurre le _forme quadratiche_ e imparare a *classificarle*: è lo strumento che servirà nel capitolo successivo per studiare coniche e quadriche.

#riquadro("semplici")[
  Una forma bilineare simmetrica prende due vettori e restituisce un numero. Se le dai _lo stesso vettore due volte_, ottieni una funzione di un solo vettore: è la forma quadratica. Il caso che conosci già è il prodotto scalare: $⟨v, v⟩ = norm(v)^2$, cioè la forma quadratica associata a un prodotto scalare è il quadrato della norma. In generale, però, una forma quadratica può anche assumere valori negativi o nulli su vettori non nulli.
]

#riquadro("formula")[
  *Definizione 5.47.* Sia $V$ uno spazio vettoriale reale e sia $f : V times V -> RR$ una forma bilineare simmetrica. La *forma quadratica associata* a $f$ è
  $ #cornice($q_f : V -> RR, quad q_f (v) := f(v, v).$) $
  *Proprietà.* Per ogni $v, w in V$ e ogni $lambda in RR$:
  $ q_f (0) = 0, quad quad q_f (lambda v) = lambda^2 q_f (v), $
  $ #cornice($f(v, w) = (q_f (v + w) - q_f (v) - q_f (w)) / 2$) quad "(formula di polarizzazione)." $
  L'ultima formula dice che *dalla forma quadratica si ricava la forma bilineare simmetrica*: le due informazioni sono equivalenti.
]

#riquadro("dimostrazione")[
  Per la seconda proprietà usa la bilinearità due volte: $q_f (lambda v) = f(lambda v, lambda v) = lambda^2 f(v, v)$. Per la polarizzazione sviluppa come già fatto per il prodotto scalare, ma usando solo bilinearità e simmetria:
  $ q_f (v + w) = f(v + w, v + w) = f(v, v) + f(v, w) + f(w, v) + f(w, w) = q_f (v) + 2 f(v, w) + q_f (w). $
  Isola $f(v, w)$. La prima proprietà segue dalla seconda con $lambda = 0$.
]

#riquadro("errore", titolo: [Refuso nelle note])[
  Nelle note la seconda proprietà è scritta $q_f (lambda v) = lambda^2 v$. A destra deve comparire un *numero*, non un vettore: la formula corretta è $q_f (lambda v) = lambda^2 q_f (v)$, come mostra il calcolo qui sopra.
]

#riquadro("esempio", titolo: [Esempi delle note])[
  - Su $RR^2$, se $f((x_1, y_1)^T, (x_2, y_2)^T) = x_1 x_2 - y_1 y_2$, allora $q_f ((x, y)^T) = x^2 - y^2$.
  - Se $f in op("Bil")(RR^2)$ ha matrice $mat(a, b; b, c)$, allora $q_f ((x, y)^T) = a x^2 + 2 b x y + c y^2$.
  - La forma bilineare nulla $n(v, w) = 0$ dà la *forma quadratica nulla* $q_n (v) = 0$.
  - Su $RR[t]_(<= 1)$, la forma $h(p, q) = p(0) q(0) + 3 p(1) q(1)$ (la stessa dell'esempio sulle matrici di Gram) dà $q_h (p) = p(0)^2 + 3 p(1)^2$.
  - Per un prodotto scalare, la forma quadratica associata è $norm(v)^2$.
]

== Dal polinomio omogeneo alla matrice, e ritorno

Fissata una base $cal(B)$ e detta $A = M_cal(B) (f)$ la matrice di Gram, la formula $f(v, w) = [v]_cal(B)^T A [w]_cal(B)$ con $w = v$ dà subito l'espressione in coordinate. Le note definiscono infatti la *matrice della forma quadratica* come la matrice di Gram della forma bilineare associata: $M_cal(B) (q_f) := M_cal(B) (f)$.

#riquadro("formula")[
  Se $x = [v]_cal(B) in RR^n$ e $A = M_cal(B) (f)$ (simmetrica):
  $ #cornice($q_f (v) = x^T A x = sum_(i=1)^n a_(i i) x_i^2 + 2 sum_(i < j) a_(i j) x_i x_j.$) $
  Quindi una forma quadratica, in coordinate, è un *polinomio omogeneo di grado 2* (nessun monomio di grado 1 o 0), oppure il polinomio nullo.
]

#riquadro("semplici")[
  Il fattore $2$ davanti ai termini misti viene dalla simmetria: il monomio $x_i x_j$ compare due volte nel prodotto $x^T A x$, una volta con $a_(i j)$ e una con $a_(j i) = a_(i j)$.
]

#riquadro("metodo", titolo: [Metodo operativo: leggere la matrice da un polinomio omogeneo])[
  + Sulla *diagonale* metti i coefficienti dei quadrati: $a_(i i)$ = coefficiente di $x_i^2$.
  + Fuori diagonale metti la *metà* del coefficiente del termine misto: $a_(i j) = a_(j i) = 1/2 dot ("coefficiente di" x_i x_j)$.

  *Come verificare:* ricalcola $x^T A x$ (oppure usa la formula con $sum a_(i i) x_i^2 + 2 sum a_(i j) x_i x_j$) e controlla di ritrovare il polinomio di partenza.
]

#riquadro("esempio")[
  In $RR^3$ consideriamo $q(x) = x_1^2 + x_2^2 - 3 x_3^2 - 4 x_1 x_2 + 8 x_1 x_3 + 2 x_2 x_3$. *Procedimento 1.* Diagonale: $1, 1, -3$. *Procedimento 2.* Termini misti dimezzati: $-4 \/ 2 = -2$ in posizione $(1,2)$, $8\/2 = 4$ in $(1,3)$, $2\/2 = 1$ in $(2,3)$. Quindi
  $ #cornice($A = mat(1, -2, 4; -2, 1, 1; 4, 1, -3).$) $
  *Controllo:* $2 a_(12) = -4$, $2 a_(13) = 8$, $2 a_(23) = 2$: tornano i coefficienti misti. \
  In $RR^1$, $q(x) = 2 x^2$ ha matrice $A = (2)$. Invece in $RR^2$ il polinomio $x_1^2 - 3 x_2^2 + 4 x_1$ *non* è una forma quadratica: il monomio $4 x_1$ ha grado 1.
]

#riquadro("errore")[
  L'errore più comune è mettere fuori diagonale l'intero coefficiente del termine misto. Con $q = x^2 + 4 x y + y^2$ la matrice è $mat(1, 2; 2, 1)$, *non* $mat(1, 4; 4, 1)$: quest'ultima darebbe $x^2 + 8 x y + y^2$.
]

== Il segno di una forma quadratica (5.7.1)

#riquadro("semplici")[
  La domanda è: quali valori assume $q$ sui vettori non nulli? Sempre positivi, sempre negativi, mai negativi, mai positivi, oppure di entrambi i segni? Questa è la versione “in più variabili” della domanda sul segno di una parabola $a x^2$.
]

#riquadro("formula")[
  *Definizione 5.48.* Sia $f in op("Bil")(V)$ simmetrica e $q_f$ la forma quadratica associata. Allora $q_f$ (e anche $f$) si dice:
  - *definita positiva* se $q_f (v) > 0$ per ogni $v != 0$ (cioè $f$ è un *prodotto scalare*);
  - *definita negativa* se $q_f (v) < 0$ per ogni $v != 0$;
  - *semi-definita positiva* se $q_f (v) >= 0$ per ogni $v$;
  - *semi-definita negativa* se $q_f (v) <= 0$ per ogni $v$;
  - *indefinita* altrimenti, cioè se esistono $v_1, v_2$ con $q_f (v_1) < 0 < q_f (v_2)$.
]

#riquadro("esempio", titolo: [Esempi delle note, in $RR^2$])[
  - $x_1^2 + x_2^2$ è definita positiva; $-x_1^2 - 3 x_2^2$ è definita negativa.
  - $2 x_1^2$ è semi-definita positiva ma non definita positiva: $q(0, 1) = 0$ con $(0, 1) != 0$.
  - $x_1^2 - 4 x_2^2$ è indefinita: $q(1, 0) = 1 > 0$ e $q(0, 1) = -4 < 0$.
]

Quando la forma è già una somma di quadrati con coefficienti, il segno si legge a occhio. Il problema è che con i termini misti (come $4 x_1 x_2$) non si vede nulla: serve una base in cui la matrice diventi diagonale.

== Segnatura e forma canonica di Sylvester (5.7.2)

Ricorda che cambiando base la matrice di Gram cambia per *congruenza*: se $A = M_cal(C) (f)$ e $B = M_cal(B) (f)$, allora $A = P^T B P$ con $P = M_cal(B)^cal(C) ("id"_V)$ invertibile (è la formula $G_cal(C) = P^T G_cal(B) P$ vista all'inizio del capitolo). L'obiettivo è trovare la base in cui $M_cal(B) (q_f)$ è *la più semplice possibile*.

#riquadro("formula")[
  *Definizione 5.49.* Dati interi $r, s, t >= 0$, si pone
  $ #cornice($I_(r,s,t) := "diag"(underbrace(1\, dots\, 1, r), underbrace(-1\, dots\, -1, s), underbrace(0\, dots\, 0, t)) in cal(M)_RR (r + s + t).$) $
]

#teorema[
  *Teorema 5.50.* Sia $f in op("Bil")(V)$ simmetrica, con $dim V = n$. Allora esiste una base $cal(B) = {v_1, dots, v_n}$ di $V$ in cui
  $ f(v_i, v_j) = 0 "se" i != j quad "e" quad f(v_i, v_i) in {-1, 0, 1}, $
  cioè $M_cal(B) (f) = I_(r,s,n-(r+s))$ per qualche $r, s$. In altre parole, *ogni forma bilineare simmetrica è diagonalizzabile*, nel senso che è rappresentabile in forma diagonale.
]

#riquadro("dimostrazione")[
  La strada delle note usa il teorema spettrale, seguito da una “normalizzazione” diversa da quella solita.
  + *Diagonalizzo con una matrice ortogonale.* Scelgo una base $cal(C)$ e pongo $A = M_cal(C) (f)$, che è simmetrica. Per il teorema spettrale in forma matriciale esiste $P in O(n)$ con
    $ P^(-1) A P = P^T A P = D = "diag"(lambda_1, dots, lambda_p, 0, dots, 0), $
    dove $lambda_1, dots, lambda_p$ sono gli autovalori non nulli, $p = "rg"(A)$ e $n - p = dim ker A$.
  + *Il punto chiave.* Poiché $P$ è ortogonale, $P^(-1) = P^T$: la stessa $P$ realizza sia una _similitudine_ sia una _congruenza_. Quindi, detta $cal(D) = {w_1, dots, w_n}$ la base con $P = M_cal(C)^cal(D) ("id"_V)$, si ha $D = M_cal(D) (f)$, cioè
    $ f(w_i, w_i) = lambda_i "per" i <= p, quad f(w_i, w_i) = 0 "per" i > p, quad f(w_i, w_j) = 0 "per" i != j. $
  + *Riordino.* A meno di riordinare $cal(D)$, i primi $r$ autovalori sono positivi e quelli da $r + 1$ a $p$ negativi.
  + *Normalizzo con il valore assoluto.* Pongo $v_i = w_i \/ sqrt(abs(lambda_i))$ per $i <= p$ e $v_j = w_j$ per $j > p$. Allora $f(v_i, v_i) = lambda_i \/ abs(lambda_i) = plus.minus 1$, mentre le entrate fuori diagonale restano nulle. Si ottiene $M_cal(B) (f) = I_(r,s,n-(r+s))$ con $s = p - r$.
]

#riquadro("errore")[
  Non confondere le due “diagonalizzazioni”. Per un *endomorfismo* sulla diagonale compaiono gli autovalori, e non puoi cambiarli. Per una *forma bilineare* (congruenza) puoi riscalare i vettori della base e ridurre ogni entrata diagonale a $1$, $-1$ o $0$: si conserva solo il *segno* degli autovalori, non il loro valore.
]

#riquadro("esempio", titolo: [Esempio svolto: la forma $4 x_1 x_2 + x_3^2$ su $RR^4$])[
  *Procedimento 1.* Matrice di Gram nella base canonica (termine misto dimezzato):
  $ M_cal(E) (f) = mat(0, 2, 0, 0; 2, 0, 0, 0; 0, 0, 1, 0; 0, 0, 0, 0). $
  *Procedimento 2.* Il polinomio caratteristico è $p(t) = t (t - 1)(t^2 - 4)$, con le quattro radici distinte $2, -2, 1, 0$. Quindi $M_cal(E) (f)$ è simile (e, essendo simmetrica, ortogonalmente) a $"diag"(2, -2, 1, 0)$. \
  *Procedimento 3.* Due autovalori positivi, uno negativo, uno nullo: esiste una base $cal(B)$ con
  $ #cornice($M_cal(B) (f) = "diag"(1, 1, -1, 0) = I_(2,1,1),$) quad q_f ((y_1, y_2, y_3, y_4)^T) = y_1^2 + y_2^2 - y_3^2. $
  *Completamento (calcolo nostro, con il metodo della dimostrazione).* Gli autovettori di norma 1 sono $w = (1, 1, 0, 0)^T \/ sqrt(2)$ per $2$, $e_3$ per $1$, $(1, -1, 0, 0)^T \/ sqrt(2)$ per $-2$, $e_4$ per $0$. Dividendo per $sqrt(abs(lambda))$:
  $ cal(B) = {1/2 (1, 1, 0, 0)^T, thick e_3, thick 1/2 (1, -1, 0, 0)^T, thick e_4}. $
  *Controllo:* $q_f (1/2, 1/2, 0, 0) = 4 dot 1/2 dot 1/2 = 1$ e $q_f (1/2, -1/2, 0, 0) = 4 dot 1/2 dot (-1/2) = -1$. #sym.checkmark
]

Le note osservano che la dimostrazione è anche un *metodo esplicito* per trovare $cal(B)$, e che rispetto a $cal(B)$ la forma si scrive come somma e differenza di quadrati:
$ #cornice($q_f (v) = sum_(i=1)^r x_i^2 - sum_(j=r+1)^(r+s) x_j^2, quad x = [v]_cal(B).$) $
Inoltre il numero $r$ di “$1$” è il numero di *autovalori positivi* di $A$ (contati con molteplicità), il numero $s$ di “$-1$” è il numero di *autovalori negativi*, e $n - (r + s) = dim ker A$.

#riquadro("formula")[
  *Definizione 5.51.* Data una base $cal(B)$, il numero di autovalori positivi / negativi / nulli (contati con molteplicità) di $M_cal(B) (f)$ si chiama *indice di positività / negatività / nullità*. \
  *Definizione 5.52.* La *segnatura* di $q_f$ è la terna $(r, s, t)$: $r$ indice di positività, $s$ indice di negatività, $t = dim V - (r + s)$ indice di nullità. La segnatura è $(r, s, t)$ se e solo se $M_cal(B) (f)$ è congruente a $I_(r,s,t)$, e la matrice
  $ #cornice($I_(r,s,n-(r+s))$) $
  si chiama *forma canonica di Sylvester* di $q_f$.
]

Nell'esempio precedente la segnatura di $4 x_1 x_2 + x_3^2$ è $(2, 1, 1)$. Resta un dubbio: in un'altra base si potrebbero ottenere numeri diversi? La risposta è no, ed è il prossimo teorema.

== La legge di inerzia di Sylvester

#riquadro("semplici")[
  Le basi che diagonalizzano una forma sono tantissime, e i numeri che compaiono sulla diagonale cambiano da una all'altra. Quello che *non* cambia è quanti sono positivi, quanti negativi e quanti nulli. Per questo la segnatura è una “carta d'identità” della forma quadratica.
]

#teorema[
  *Teorema 5.53 (legge di inerzia di Sylvester).* Siano $dim V = n$, $f in op("Bil")(V)$ simmetrica, e $cal(B), cal(C)$ basi di $V$ con $M_cal(B) (f) = I_(r,s,n-(r+s))$ e $M_cal(C) (f) = I_(r',s',n-(r'+s'))$. Allora $r = r'$ e $s = s'$.
]

#riquadro("dimostrazione")[
  *Passo 1: $r + s = r' + s'$.* Le due matrici sono congruenti ($P^T B P$ con $P$ invertibile), quindi hanno lo stesso rango; il rango di $I_(r,s,t)$ è $r + s$. \
  *Passo 2: un insieme indipendente “misto”.* Siano $cal(B) = {b_1, dots, b_n}$ e $cal(C) = {c_1, dots, c_n}$. Mostro che i vettori $b_1, dots, b_r, c_(r'+1), dots, c_n$ sono linearmente indipendenti. Suppongo
  $ 0 = sum_(i=1)^r x_i b_i + sum_(j=r'+1)^n y_j c_j $
  e pongo $v := sum_(i=1)^r x_i b_i$, così che $-v = sum_(j=r'+1)^n y_j c_j$. Calcolo $f(v, v)$ in due modi:
  $ f(v, v) = sum_(i,k=1)^r x_i x_k f(b_i, b_k) = sum_(i=1)^r x_i^2 >= 0, $
  con uguaglianza solo se tutti gli $x_i = 0$ (sui primi $r$ vettori di $cal(B)$ la forma vale $+1$). D'altra parte, sugli ultimi vettori di $cal(C)$ la forma vale $-1$ oppure $0$:
  $ f(-v, -v) = sum_(j,k=r'+1)^n y_j y_k f(c_j, c_k) = sum_(j=r'+1)^(r'+s') -y_j^2 <= 0. $
  Ma $f(-v, -v) = (-1)^2 f(v, v) = f(v, v)$: un numero $>= 0$ e $<= 0$ è zero, quindi entrambe le disuguaglianze sono uguaglianze. Segue $x_i = 0$ per ogni $i$, dunque $v = 0$, e allora $sum y_j c_j = 0$ dà $y_j = 0$ per ogni $j$ perché i $c_j$ sono indipendenti. \
  *Passo 3: contare.* Ho trovato $r + (n - r')$ vettori indipendenti in uno spazio di dimensione $n$, quindi $r + n - r' <= n$, cioè $r <= r'$. Scambiando i ruoli di $cal(B)$ e $cal(C)$ si ottiene $r' <= r$. Dunque $r = r'$ e, per il passo 1, $s = s'$.
]

#riquadro("semplici", titolo: [L'idea della dimostrazione in una riga])[
  Sullo span di $b_1, dots, b_r$ la forma è positiva, sullo span di $c_(r'+1), dots, c_n$ è $<= 0$: i due sottospazi possono incontrarsi solo in $0$. Se $r$ fosse maggiore di $r'$, le loro dimensioni sommerebbero a più di $n$ e (come in Grassmann) dovrebbero avere un vettore non nullo in comune: assurdo.
]

#teorema[
  *Corollario 5.54.* Due matrici simmetriche $A, B in cal(M)_RR (n)$ sono congruenti se e solo se hanno la stessa segnatura.
]

*Classificare* una forma quadratica significa determinarne la forma canonica di Sylvester, cioè la segnatura. La segnatura, a sua volta, dice subito il segno ($n = dim V$, e $*$ indica un intero strettamente positivo):

#table(
  columns: (auto, 1fr),
  align: left,
  stroke: none,
  inset: (x: 5pt, y: 2.5pt),
  table.hline(),
  [*Segnatura*], [*Segno*],
  table.hline(stroke: 0.5pt),
  [$(n, 0, 0)$], [definita positiva (prodotto scalare)],
  [$(0, n, 0)$], [definita negativa],
  [$(0, 0, n)$], [forma quadratica nulla: semi-definita positiva e negativa],
  [$(*, 0, *)$], [semi-definita positiva],
  [$(0, *, *)$], [semi-definita negativa],
  [$(*, *, 0)$ oppure $(*, *, *)$], [indefinita],
  table.hline(),
)

#riquadro("metodo", titolo: [Metodo operativo: classificare una forma quadratica])[
  + Scrivi la matrice simmetrica $A$ della forma in una base qualsiasi (di solito la canonica, dimezzando i termini misti).
  + Determina il *segno* degli autovalori di $A$, contati con molteplicità: non serve conoscerli esattamente.
  + $r$ = numero di positivi, $s$ = numero di negativi, $t = n - r - s = dim ker A$. Leggi il segno dalla tabella.

  *Come verificare:* $r + s$ deve coincidere con $"rg"(A)$; se la forma è indefinita, prova a esibire due vettori (spesso vettori canonici) su cui $q$ ha segni opposti.
]

Per il passo 2 le note propongono tre strumenti: traccia e determinante (solo in $RR^2$), il criterio di Cartesio, e i minori di nord-ovest.

== Forme quadratiche di $RR^2$: bastano traccia e determinante

#teorema[
  *Proposizione 5.55.* Le forme quadratiche di $RR^2$ sono, a meno di congruenza, le seguenti:
  $ x^2 + y^2, quad x^2 - y^2, quad -x^2 - y^2, quad x^2, quad -x^2, quad 0, $
  di segnature $(2, 0, 0)$, $(1, 1, 0)$, $(0, 2, 0)$, $(1, 0, 1)$, $(0, 1, 1)$, $(0, 0, 2)$.
]

Una forma quadratica di $RR^2$ è $q((x, y)^T) = a x^2 + 2 b x y + c y^2$, con matrice $A = mat(a, b; b, c)$. Il polinomio caratteristico è
$ det(lambda I_2 - A) = lambda^2 - op("tr")(A) lambda + det A, quad op("tr")(A) = a + c, quad det A = a c - b^2. $
Poiché $lambda_1 lambda_2 = det A$ e $lambda_1 + lambda_2 = op("tr")(A)$, i segni degli autovalori si leggono senza calcolarli.

#riquadro("formula")[
  - $det A > 0$ e $op("tr")(A) > 0$ $==>$ *definita positiva*;
  - $det A > 0$ e $op("tr")(A) < 0$ $==>$ *definita negativa*;
  - $det A = 0$ e $op("tr")(A) > 0$ $==>$ *semi-definita positiva*;
  - $det A = 0$ e $op("tr")(A) < 0$ $==>$ *semi-definita negativa*;
  - $det A = 0$ e $op("tr")(A) = 0$ $==>$ *forma nulla*;
  - $det A < 0$ $==>$ *indefinita*.
]

#riquadro("dimostrazione")[
  Se $det A = lambda_1 lambda_2 > 0$, i due autovalori hanno lo stesso segno, che è il segno della loro somma $op("tr")(A)$ (la traccia non può essere zero, altrimenti $lambda_2 = -lambda_1$ e il prodotto sarebbe $<= 0$). Se $det A < 0$, hanno segni opposti: segnatura $(1, 1, 0)$. Se $det A = 0$, almeno uno è nullo e l'altro è uguale alla traccia: se anche $op("tr")(A) = 0$, la matrice simmetrica (diagonalizzabile) con autovalori entrambi nulli è la matrice nulla.
]

#riquadro("esempio")[
  $q = 2 x^2 + 2 x y + y^2$: la matrice è $mat(2, 1; 1, 1)$, $det = 1 > 0$, $op("tr") = 3 > 0$, dunque è definita positiva, segnatura $(2, 0, 0)$. \
  $q = x^2 + 4 x y + y^2$: la matrice è $mat(1, 2; 2, 1)$, $det = 1 - 4 = -3 < 0$, dunque è indefinita, segnatura $(1, 1, 0)$. *Controllo:* $q(1, 0) = 1 > 0$ e $q(1, -1) = 1 - 4 + 1 = -2 < 0$.
]

#riquadro("esame")[
  In dimensione maggiore di 2 *non basta* guardare il segno di traccia e determinante. L'esempio delle note:
  $ mat(1, 0, 0; 0, 3, 0; 0, 0, 1) quad "e" quad mat(-1, 0, 0; 0, 3, 0; 0, 0, -1) $
  hanno entrambe determinante ($3$) e traccia ($5$ e $1$) positivi, ma la prima è definita positiva e la seconda è indefinita (segnatura $(1, 2, 0)$).
]

== Il criterio di Cartesio per i segni degli autovalori (5.7.3)

Per classificare serve il segno delle radici del polinomio caratteristico. Le note usano una conseguenza del *criterio di Cartesio*, che conta le radici positive guardando solo i segni dei coefficienti.

#teorema[
  *Teorema 5.56.* Sia $p(x) = a_n x^n + a_(n-1) x^(n-1) + dots + a_d x^d in RR[x]$ un polinomio reale di grado $n$ (con $a_d != 0$) le cui radici sono *tutte reali*. Allora:
  + $0$ è radice di $p(x)$ se e solo se $d >= 1$, e in tal caso $m_a (0) = d$;
  + detta $nu := (a_n, a_(n-1), dots, a_d)$ la successione _ordinata_ dei coefficienti, $p(x)$ ha tante radici *positive* (contate con molteplicità) quante sono le *variazioni di segno* tra elementi consecutivi di $nu$ (gli eventuali zeri non si contano).
]

#riquadro("semplici")[
  Le radici sono $n$ in tutto (sono tutte reali): $d$ sono nulle, $V$ (il numero di variazioni) sono positive, quindi le *negative* sono $n - d - V$. Ecco la segnatura senza risolvere l'equazione:
  $ #cornice($(r, s, t) = (V, thick n - d - V, thick d).$) $
  L'ipotesi “tutte le radici reali” è sempre soddisfatta per il polinomio caratteristico di una matrice *simmetrica*, che per il teorema spettrale è diagonalizzabile su $RR$.
]

#riquadro("metodo", titolo: [Metodo operativo: segnatura con Cartesio])[
  + Calcola $p_A (x) = det(x I - A)$ e ordinalo dal grado più alto al più basso.
  + Raccogli la potenza $x^d$ più alta possibile: $d$ è l'indice di nullità.
  + Scrivi la successione dei coefficienti, *cancella gli zeri* e conta le variazioni di segno $V$: è l'indice di positività.
  + Indice di negatività: $n - d - V$.

  *Come verificare:* $V + (n - d - V) = n - d$ deve essere il rango di $A$. Un controllo veloce sui segni: il coefficiente di $x^(n-1)$ è $-op("tr")(A)$ e il termine noto è $(-1)^n det A$.
]

#riquadro("esempio", titolo: [Esempi delle note])[
  - $p_B (x) = x^4 - 2 x^3 - 11 x^2 + 28 x - 16$. Coefficienti $(1, -2, -11, 28, -16)$: variazioni $1 -> -2$, $-11 -> 28$, $28 -> -16$, quindi $V = 3$. Il termine noto è non nullo ($d = 0$), quindi le negative sono $4 - 3 = 1$: segnatura $(3, 1, 0)$.
  - $p_B (x) = x^4 - 2 x^3 - 12 x^2 + 16$. Coefficienti $(1, -2, -12, 0, 16)$, che diventano $(1, -2, -12, 16)$ togliendo lo zero: $V = 2$, segnatura $(2, 2, 0)$.
]

#riquadro("esempio", titolo: [Esempio svolto: per quali $k$ si ha un prodotto scalare?])[
  Sia $A = mat(1, k, 1; k, -1, 2; 1, 2, 0)$, $k in RR$. Per quali $k$ la forma quadratica associata è definita positiva? \
  *Procedimento 1.* Polinomio caratteristico. La traccia è $0$; la somma dei minori principali $2 times 2$ è $(-1 - k^2) + (0 - 1) + (0 - 4) = -(k^2 + 6)$; il determinante è
  $ det A = 1 (0 - 4) - k (0 - 2) + 1 (2 k + 1) = 4 k - 3. $
  Quindi $p_A (x) = x^3 - (k^2 + 6) x - (4 k - 3) = x^3 - (k^2 + 6) x + 3 - 4 k$. \
  *Procedimento 2.* Coefficienti, senza lo zero: $(1, -(k^2 + 6), 3 - 4 k)$. I primi due hanno sempre segni opposti, quindi c'è sempre almeno una variazione.
  - Se $k > 3\/4$: termine noto negativo, $(+, -, -)$, $V = 1$: segnatura $(1, 2, 0)$.
  - Se $k < 3\/4$: termine noto positivo, $(+, -, +)$, $V = 2$: segnatura $(2, 1, 0)$.
  - Se $k = 3\/4$: $p_A (x) = x (x^2 - (k^2 + 6))$, $d = 1$, coefficienti $(+, -)$, $V = 1$: segnatura $(1, 1, 1)$.
  *Conclusione:* la segnatura non è mai $(3, 0, 0)$, quindi $A$ *non definisce un prodotto scalare per nessun* $k$. \
  *Controllo:* per $k = 0$ si ha $det A = -3 < 0$ e $op("tr")(A) = 0$: il prodotto dei tre autovalori è negativo e non possono essere tutti negativi (somma nulla), quindi ce n'è uno negativo e due positivi, cioè $(2, 1, 0)$, come previsto per $k < 3\/4$.
]

#riquadro("errore", titolo: [Refuso nelle note])[
  Nelle note il polinomio è scritto $x^3 - (k^2 + 6) x + 4 k - 3$, ma il termine noto di $det(x I_3 - A)$ è $det(-A) = -det A = 3 - 4 k$. Di conseguenza i casi delle note risultano scambiati: la segnatura è $(1, 2, 0)$ per $4 k - 3 > 0$ e $(2, 1, 0)$ per $4 k - 3 < 0$ (il caso $k = 3\/4$, con segnatura $(1, 1, 1)$, è corretto). La conclusione “mai definita positiva” non cambia, ed è confermata dai minori di nord-ovest qui sotto. Ricorda il controllo: per $n$ dispari il termine noto di $p_A$ è $-det A$.
]

== Metodo dei minori di nord-ovest (complemento 5.7.4)

Se la domanda è soltanto “la forma è definita positiva (o negativa)?”, c'è un metodo che usa solo alcuni determinanti, senza calcolare il polinomio caratteristico.

#riquadro("formula")[
  *Definizione 5.57.* Per $A in cal(M)_RR (n)$, l'*$s$-esimo minore di nord-ovest* è la matrice $attach(A, tl: s) in cal(M)_RR (s)$ ottenuta togliendo le ultime $n - s$ righe e le ultime $n - s$ colonne (il blocco $s times s$ in alto a sinistra). \
  *Proposizione 5.58 (metodo dei minori di nord-ovest).* Se $A$ rappresenta la forma quadratica $q$:
  + $q$ è *definita positiva* se e solo se $#cornice($det(attach(A, tl: s)) > 0$)$ per ogni $s = 1, dots, n$;
  + $q$ è *definita negativa* se e solo se $#cornice($(-1)^s det(attach(A, tl: s)) > 0$)$ per ogni $s$, cioè i determinanti alternano il segno partendo da un negativo.
  Le note danno l'enunciato senza dimostrazione.
]

#riquadro("esempio", titolo: [Esempi delle note])[
  - $A = mat(1, 1, 0; 1, 2, 0; 0, 0, 3)$: $det(attach(A, tl: 1)) = 1 > 0$, $det(attach(A, tl: 2)) = det mat(1, 1; 1, 2) = 1 > 0$, $det(attach(A, tl: 3)) = det A = 3 > 0$. È un *prodotto scalare*.
  - $A = mat(1, k, 1; k, -1, 2; 1, 2, 0)$: $det(attach(A, tl: 1)) = 1 > 0$ ma $det(attach(A, tl: 2)) = det mat(1, k; k, -1) = -(1 + k^2) < 0$. Il primo minore esclude “definita negativa”, il secondo esclude “definita positiva”: per nessun $k$ la forma è definita. Con due righe di conti ritrovi la conclusione ottenuta con Cartesio.
]

#riquadro("esame")[
  *Quale strumento scegliere?*
  - Domanda “è un prodotto scalare?” / “è definita?” → *minori di nord-ovest*: pochi determinanti, ottimo anche con parametri.
  - Domanda “trova la segnatura” / “classifica” → *Cartesio* sul polinomio caratteristico (i minori di nord-ovest, quando falliscono, non dicono se la forma è semi-definita o indefinita).
  - Forma su $RR^2$ → *traccia e determinante*.
  - Serve anche la base $cal(B)$ della forma canonica → procedura della dimostrazione del Teorema 5.50 (autovettori ortonormali divisi per $sqrt(abs(lambda_i))$).
]
