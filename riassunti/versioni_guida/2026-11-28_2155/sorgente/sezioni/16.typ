#import "../stile.typ": *

= Autovalori, autovettori e diagonalizzazione (cap. 4)

== L’idea geometrica: trovare direzioni che non cambiano

Un endomorfismo $f : V -> V$ può spostare, dilatare e mescolare i vettori. Alcuni vettori particolari, però, quando applichi $f$ restano sulla loro retta: cambiano solo di lunghezza, eventualmente invertendo il verso.

#riquadro("formula")[
  Uno scalare $lambda in KK$ è un *autovalore* se esiste $v != 0$ tale che
  $ #cornice($f(v) = lambda v.$) $
  Un vettore $v != 0$ con questa proprietà è un *autovettore*. Per una matrice quadrata $A$, la stessa condizione è $A v = lambda v$.
]

#riquadro("semplici")[
  $lambda = 2$: il vettore raddoppia. $lambda = -1$: il vettore cambia verso senza cambiare lunghezza. $lambda = 0$: il vettore viene mandato a zero. Il vettore nullo è sempre escluso dalla definizione di autovettore, altrimenti sarebbe autovettore per qualunque valore di $lambda$.
]

#riquadro("esempio")[
  Sia $A = mat(2, 1; 0, 3)$. Verifico che $v = (1, 0)^T$ è autovettore:
  $ A mat(1; 0) = mat(2; 0) = 2 mat(1; 0). $
  Quindi $lambda = 2$. Anche $w = (1, 1)^T$ è autovettore perché
  $ A mat(1; 1) = mat(3; 3) = 3 mat(1; 1). $
  Quindi $lambda = 3$. Le direzioni dei due autovettori sono indipendenti: formeranno una base utile a descrivere $A$.
]

== La formula che permette di trovare gli autovalori

Parto da $A v = lambda v$. Porto tutto a sinistra e raccolgo:
$ A v - lambda I v = 0 quad <==> quad (lambda I - A) v = 0. $
Voglio una soluzione _non nulla_: il sistema omogeneo deve avere nucleo non banale, cioè la matrice $lambda I - A$ deve avere determinante zero.

#riquadro("formula")[
  *Polinomio caratteristico* delle note:
  $ #cornice($p_A (t) = det(t I_n - A).$) $
  Gli autovalori nel campo $KK$ sono esattamente le radici in $KK$ di $p_A (t)$:
  $ #cornice($p_A (lambda) = 0.$) $
  Il polinomio ha grado $n$ ed è *monico*. Per $A = mat(a, b; c, d)$:
  $ p_A (t) = t^2 - (a + d) t + (a d - b c) = t^2 - "tr"(A) t + det(A). $
]

#riquadro("esempio")[
  Con $A = mat(2, 1; 0, 3)$:
  $ p_A (t) &= det mat(t - 2, -1; 0, t - 3) \
            &= (t - 2)(t - 3) = t^2 - 5 t + 6. $
  Le radici sono #cornice($lambda_1 = 2, lambda_2 = 3$), come avevamo verificato direttamente.
]

== Autospazio e molteplicità: tre numeri che non sono uguali

Per ogni autovalore $lambda$ considera
$ #cornice($V_lambda = ker(lambda I - A).$) $
È l’*autospazio*: contiene tutti gli autovettori relativi a $lambda$, _più il vettore nullo._ La sua dimensione si chiama *molteplicità geometrica*:
$ #cornice($m_g (lambda) = dim V_lambda = n - "rg"(lambda I - A).$) $
La *molteplicità algebrica* $m_a (lambda)$ è il numero di volte che il fattore $(t - lambda)$ compare in $p_A (t)$.

#riquadro("formula")[
  Per ogni autovalore vale
  $ #cornice($1 <= m_g (lambda) <= m_a (lambda) <= n.$) $
  Se $m_a (lambda) = 1$, allora necessariamente $m_g (lambda) = 1$: ogni autovalore *semplice* è regolare. Se $m_g (lambda) = m_a (lambda)$, l’autovalore si dice *regolare*.
]

#riquadro("dimostrazione")[
  *Idea del perché $m_g <= m_a$.* Scegli una base di $V_lambda$ di $p = m_g (lambda)$ vettori e completala a una base di $V$. Le prime $p$ colonne della matrice rappresentativa hanno la forma $lambda e_1, dots, lambda e_p$; quindi la matrice è a blocchi triangolare con un blocco $lambda I_p$. Di conseguenza il polinomio caratteristico contiene il fattore $(t - lambda)^p$. La radice $lambda$ deve avere molteplicità algebrica almeno $p$.
]

== Trovare tutti gli autovettori: un Gauss per ciascuna radice

*Metodo:* Dopo aver trovato gli autovalori, _non provare a indovinare gli autovettori_: per ciascuna radice risolvi il sistema omogeneo $(lambda I - A) v = 0$. La soluzione parametrica descrive una base dell’autospazio.

#riquadro("esempio")[
  Calcoliamo gli autospazi di $A = mat(2, 1; 0, 3)$. *Procedimento 1: $lambda = 2$.*
  $ 2 I - A = mat(0, -1; 0, -1), quad quad mat(0, -1; 0, -1) mat(x; y) = mat(0; 0) <==> y = 0. $
  $x$ è libero, dunque $V_2 = "Span"((1, 0)^T)$ e $m_g (2) = 1$.

  *Procedimento 2: $lambda = 3$.*
  $ 3 I - A = mat(1, -1; 0, 0), quad quad x - y = 0 <==> x = y. $
  Quindi $V_3 = "Span"((1, 1)^T)$ e $m_g (3) = 1$. \
  *Controllo:* La somma delle dimensioni degli autospazi è $1 + 1 = 2$: abbiamo abbastanza direzioni indipendenti per una base di $RR^2$.
]

== Diagonalizzare significa scegliere una base di autovettori

#riquadro("formula")[
  Una matrice $A in M_n (KK)$ è diagonalizzabile sul $KK$ se e solo se esistono $P$ invertibile e $D$ diagonale tali che
  $ #cornice($P^(-1) A P = D quad <==> quad A P = P D.$) $
  Le colonne di $P$ sono *autovettori linearmente indipendenti*. Gli elementi diagonali di $D$ sono i *rispettivi autovalori, nello stesso ordine delle colonne*.
]

#riquadro("esempio")[
  Proseguiamo con $A = mat(2, 1; 0, 3)$. Prendo i due autovettori già trovati come colonne:
  $ P = mat(1, 1; 0, 1), quad quad D = mat(2, 0; 0, 3). $
  *Procedimento 1.* Verifico $det(P) = 1 != 0$, quindi è invertibile. *Procedimento 2.* Verifico _prima_ $A P = P D$, che è più rapido di calcolare l’inversa:
  $ A P &= mat(2, 1; 0, 3) mat(1, 1; 0, 1) = mat(2, 3; 0, 3), \
    P D &= mat(1, 1; 0, 1) mat(2, 0; 0, 3) = mat(2, 3; 0, 3). $
  *Controllo:* $A P = P D$ e $P$ è invertibile, dunque $P^(-1) A P = D$.
]

== Il criterio completo di diagonalizzabilità

Nelle note, la strategia è la seguente: il polinomio caratteristico deve avere tutte le radici nel campo scelto e devono esserci abbastanza autovettori indipendenti.

#riquadro("formula")[
  Se gli autovalori distinti di $A$ sono $lambda_1, dots, lambda_r$, allora $A$ è diagonalizzabile su $KK$ se e solo se
  $ #cornice($p_A (t) "si fattorizza completamente in" KK[t] quad "e" quad m_g (lambda_i) = m_a (lambda_i) space forall i.$) $
  Equivale a richiedere $sum_(i=1)^r m_g (lambda_i) = n$.
]

*Perché?* Autovettori relativi ad autovalori distinti sono linearmente indipendenti (e, in generale, gli autospazi distinti formano una somma diretta). Quindi sommando le dimensioni degli autospazi stai contando quante direzioni indipendenti puoi utilizzare nella base.

#riquadro("esempio")[
  *Matrice non diagonalizzabile.* Sia
  $ J = mat(1, 1; 0, 1). $
  *Procedimento 1.* $p_J (t) = (t - 1)^2$, quindi $m_a (1) = 2$. \
  *Procedimento 2.* Calcolo l’autospazio:
  $ I - J = mat(0, -1; 0, 0), quad quad (I - J) mat(x; y) = 0 <==> y = 0. $
  Dunque $V_1 = "Span"((1, 0)^T)$, quindi $m_g (1) = 1$. \
  *Conclusione.* $m_g (1) = 1 < 2 = m_a (1)$: la matrice _non_ è diagonalizzabile. Il polinomio ha tutte le radici reali, ma questo _da solo non basta_.
]

== Attenzione al campo: razionali, reali e complessi

La diagonalizzabilità dipende da $KK$.

- $R = mat(0, -1; 1, 0)$ ha $p_R (t) = t^2 + 1$: non ha autovalori reali, quindi non è diagonalizzabile su $RR$; su $CC$ ha gli autovalori distinti $i$ e $-i$, quindi è diagonalizzabile.

- $N = mat(0, 2; 1, 0)$ ha $p_N (t) = t^2 - 2$: non è diagonalizzabile su $QQ$ perché le radici $plus.minus sqrt(2)$ non sono razionali, ma lo è su $RR$ perché sono reali e distinte.

#riquadro("errore")[
  Prima di iniziare qualsiasi esercizio su autovalori, annota il campo richiesto dal testo. Le radici di un polinomio caratteristico potrebbero non appartenere al campo in cui stai lavorando.
]

== Esercizi con parametri: riconoscere il caso eccezionale

#riquadro("esempio")[
  Per quali $a in RR$ è diagonalizzabile $A_a = mat(2, a; 0, 2)$? *Procedimento 1.* Per ogni $a$, la matrice è triangolare, quindi
  $ p_(A_a) (t) = (t - 2)^2 quad quad ==> quad quad m_a (2) = 2. $
  *Procedimento 2.* Risolvo $(2 I - A_a) v = 0$:
  $ mat(0, -a; 0, 0) mat(x; y) = 0 <==> a y = 0. $
  *Procedimento 3.* _Distinguo i casi prima di dividere per $a$._
  - Se $a != 0$, allora $y = 0$, perciò $m_g (2) = 1$ e $A_a$ non è diagonalizzabile.
  - Se $a = 0$, allora $2 I - A_0 = 0$: ogni vettore appartiene a $V_2$, quindi $m_g (2) = 2$, e $A_0 = 2 I$ è già diagonale.

  *Risposta:* #cornice[$A_a$ diagonalizzabile $<==> a = 0$].
]

== La matrice compagna: un complemento delle note

Una domanda che le note affrontano è: dato un polinomio monico $p(t)$ di grado $n$, esiste una matrice $n times n$ che lo abbia come polinomio caratteristico? *Sì*, usando la matrice compagna.

#riquadro("formula")[
  Per $p(t) = t^n + a_(n-1) t^(n-1) + dots.c + a_1 t + a_0$, una matrice compagna è
  $ C(p) = mat(
    0, 0, dots.c, 0, -a_0;
    1, 0, dots.c, 0, -a_1;
    0, 1, dots.c, 0, -a_2;
    dots.v, dots.v, dots.down, dots.v, dots.v;
    0, 0, dots.c, 1, -a_(n-1)
  ), quad quad #cornice($p_(C(p)) (t) = p(t)$). $
]

#riquadro("esempio")[
  Sia $p(t) = (t - 2)(t^2 + 1) = t^3 - 2 t^2 + t - 2$. Leggo $a_0 = -2, a_1 = 1, a_2 = -2$ e costruisco
  $ C(p) = mat(0, 0, 2; 1, 0, -1; 0, 1, 2). $
  *Verifica diretta.*
  $ det(t I - C(p)) &= det mat(t, 0, -2; -1, t, 1; 0, -1, t - 2) \
                    &= t (t (t - 2) + 1) - 2 = t^3 - 2 t^2 + t - 2. $
  Il polinomio caratteristico è proprio quello richiesto.
]

== Procedura d’esame: una scaletta che evita salti

+ Scrivi $A in M_n (KK)$ e il campo $KK$.
+ Calcola $p_A (t) = det(t I_n - A)$ e fattorizzalo.
+ Se non si fattorizza in fattori lineari su $KK$, la diagonalizzazione su $KK$ è impossibile.
+ Per ciascun autovalore calcola $V_lambda = ker(lambda I - A)$ con Gauss.
+ Confronta $m_g (lambda)$ e $m_a (lambda)$, o verifica che le dimensioni degli autospazi sommino a $n$.
+ Se sì, prendi $P$ con colonne le basi degli autospazi e $D$ con gli autovalori corrispondenti. Controlla $A P = P D$.
