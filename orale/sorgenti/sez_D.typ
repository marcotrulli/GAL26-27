// Sezione D: Endomorfismi e diagonalizzazione (note cap. 4, guida §16).
#import "orale_comune.typ": *
#let End = math.op("End")
#let id = math.op("id")
#let ma = math.op("ma")
#let mg = math.op("mg")

#sezione("D", [Endomorfismi e diagonalizzazione], [13 domande. Note cap. 4 (Def. 4.1 – Cor. 4.15), guida §16.])

// ---------------- D.1 ----------------
#domanda("D.1", [Dare la definizione di autovalore e autovettore. Fornire esempi.], breve: [Autovalore e autovettore],
  tipo: "Definizione", guida: "§16.1", note: "Def. 4.2", tempo: "2 min")

#voce("Temi", [
  - Autovettore: $v != 0$ con $f(v) = lambda v$; $lambda$ è l’autovalore.
  - Spettro $S(f)$: insieme degli autovalori.
  - Significato: direzioni che $f$ allunga senza ruotarle.
  - $0$ è autovalore $<==>$ $ker f != \{0\}$.
])

#voce("Risposta", [Un autovettore di un endomorfismo è un vettore non nullo che $f$ manda in un suo multiplo: $f(v) = lambda v$. Lo scalare $lambda$ è l’autovalore. Geometricamente la retta generata da $v$ resta ferma: viene solo allungata, accorciata o ribaltata. Il vettore nullo è escluso, altrimenti ogni $lambda$ sarebbe autovalore.])

#enunciato[*Def. 4.2.* Sia $f in End(V)$. $lambda in KK$ è un autovalore di $f$ se esiste $v in V$, $v != 0$, con $f(v) = lambda v$; un tale $v$ è un autovettore relativo a $lambda$. Lo spettro di $f$ è $S(f) = {lambda in KK : lambda "è autovalore di" f}$.]

#voce("Esempio", [
  - Dalle note: se ogni riga di $A$ ha somma $6$, allora $u = (1, 1, 1)$ dà $A u = (6, 6, 6) = 6 u$, autovalore $6$.
  - Riflessione rispetto a una retta $l$: i vettori di $l$ hanno autovalore $1$, quelli perpendicolari autovalore $-1$.
  - $A = pm(1, 0; 3, 4)$: $A (0, 1)^T = (0, 4)^T = 4 (0, 1)^T$, autovalore $4$.
])

#voce("Attenzione", [Una rotazione di $90°$ in $RR^2$ non ha autovettori reali: nessuna retta resta ferma. Il campo conta (D.5).])

#esercizio([$(1, -1)$ è autovettore di $A = pm(1, 0; 3, 4)$?],
  [$A (1, -1)^T = (1, 3 - 4)^T = (1, -1)^T$: sì, con autovalore $1$.])

#scaletta((
  [Definizione: $v != 0$, $f(v) = lambda v$.],
  [Perché $v != 0$.],
  [Significato geometrico: rette invarianti.],
  [Esempio della riflessione: autovalori $1$ e $-1$.],
  [$0$ autovalore $<==>$ $f$ non iniettiva.],
), seguito: (
  [Come si trovano? Con il polinomio caratteristico (D.5, D.7).],
))

// ---------------- D.2 ----------------
#domanda("D.2", [Dare la definizione di autospazio. Fornire esempi.], breve: [Autospazio],
  tipo: "Definizione", guida: "§16.3", note: "Def. 4.7", tempo: "2 min")

#voce("Temi", [
  - $V_lambda = ker(lambda id_V - f)$: autovettori di $lambda$ e il vettore nullo.
  - È un sottospazio; $mg(lambda) = dim V_lambda >= 1$.
  - Si calcola con $(lambda I - A | 0)$.
])

#voce("Risposta", [L’autospazio di un autovalore $lambda$ è l’insieme dei vettori che $f$ manda in $lambda$ volte se stessi. Coincide con il nucleo di $lambda id - f$, quindi è un sottospazio: contiene tutti gli autovettori di $lambda$ più il vettore nullo. La sua dimensione è la molteplicità geometrica. In pratica si trova risolvendo il sistema omogeneo $(lambda I - A) x = 0$.])

#enunciato[*Def. 4.7.* Se $lambda$ è autovalore di $f$, l’autospazio è $V_lambda := ker(lambda dot id_V - f)$ e $mg(lambda) := dim V_lambda = dim V - rg(lambda dot id_V - f)$.]

#voce("Esempio", [
  $A = pm(3, 1, 1; 1, 3, 1; 1, 1, 3)$: $2 I - A = -pm(1, 1, 1; 1, 1, 1; 1, 1, 1)$, quindi $V_2 = {x + y + z = 0} = "Span"((-1, 1, 0), (-1, 0, 1))$, $mg(2) = 2$. $V_5 = "Span"((1, 1, 1))$.
])

#voce("Attenzione", [Si usa $ker(lambda I - A)$ e non $ker(A)$: $ker A$ è solo l’autospazio di $0$.])

#esercizio([Trova $V_1$ per $A = pm(1, 0; 3, 4)$.],
  [$I - A = pm(0, 0; -3, -3)$: $x + y = 0$, $V_1 = "Span"((1, -1))$.])

#scaletta((
  [Definizione: $V_lambda = ker(lambda id - f)$.],
  [Contiene gli autovettori di $lambda$ e lo zero; è un sottospazio.],
  [$mg(lambda) = dim V_lambda >= 1$.],
  [Calcolo: sistema $(lambda I - A | 0)$.],
  [Esempio con $mg = 2$.],
), seguito: (
  [Autospazi di autovalori diversi si intersecano solo in $0$ (D.11).],
))

// ---------------- D.3 ----------------
#domanda("D.3", [Dare la definizione di diagonalizzabilità per matrici e per endomorfismi. Fornire esempi e controesempi.], breve: [Diagonalizzabilità],
  tipo: "Definizione", guida: "§16.5", note: "Def. 4.3, Teor. 4.4", tempo: "2–3 min")

#voce("Temi", [
  - Endomorfismo: esiste una base di $V$ di autovettori.
  - Matrice: $A$ simile a una diagonale, $P^(-1) A P = D$.
  - Legame: $f$ diagonalizzabile $<==>$ $M_cal(B)^cal(B) (f)$ diagonalizzabile.
  - Colonne di $P$ = autovettori, diagonale di $D$ = autovalori nello stesso ordine.
])

#voce("Risposta", [Un endomorfismo è diagonalizzabile se esiste una base di autovettori: in quella base la sua matrice è diagonale, con gli autovalori sulla diagonale. Una matrice è diagonalizzabile se è simile a una matrice diagonale. Le due definizioni si corrispondono: $P$ ha per colonne gli autovettori, e $D$ gli autovalori nello stesso ordine.])

#enunciato[
  *Def. 4.3.* $f in End(V)$ è diagonalizzabile se esiste una base di $V$ formata da autovettori di $f$. \
  $A in cal(M)_KK (n)$ è diagonalizzabile se esistono $D$ diagonale e $P$ invertibile con $D = P^(-1) A P$.
]

#voce("Esempio", [
  - $A = pm(1, 0; 3, 4)$: $P = pm(1, 0; -1, 1)$, $D = "diag"(1, 4)$.
  - Controesempio: $B = pm(1, 1; 0, 1)$, $p_B = (t - 1)^2$ ma $V_1 = "Span"(e_1)$: un solo autovettore indipendente.
  - Controesempio su $RR$: $pm(0, -1; 1, 0)$, $p = t^2 + 1$ senza radici reali; su $CC$ è diagonalizzabile.
])

#voce("Attenzione", [Diagonalizzabile non vuol dire invertibile: $pm(0, 0; 0, 1)$ è diagonale e ha $det = 0$.])

#esercizio([$pm(2, 0; 0, 2)$ e $pm(2, 1; 0, 2)$ sono diagonalizzabili?],
  [La prima è già diagonale. La seconda ha $V_2 = ker pm(0, -1; 0, 0) = "Span"(e_1)$, dimensione $1 < 2 = ma(2)$: no.])

#scaletta((
  [Endomorfismo: base di autovettori.],
  [Matrice: simile a una diagonale.],
  [Legame: colonne di $P$ autovettori, $D$ autovalori.],
  [Esempio diagonalizzabile e due controesempi.],
), seguito: (
  [Come si decide? Secondo criterio (D.12).],
))

// ---------------- D.4 ----------------
#domanda("D.4", [Enunciare il primo criterio di diagonalizzazione e spiegarne la validità.], breve: [Primo criterio di diagonalizzazione],
  tipo: "Enunciato", guida: "§16.5", note: "Teor. 4.4", tempo: "2–3 min")

#voce("Temi", [
  - $f$ diagonalizzabile $<==>$ la sua matrice in una base è simile a una diagonale.
  - ($=>$) $P = M_cal(C)^cal(B) (id)$ con $cal(C)$ base di autovettori.
  - ($<==$) le colonne di $P$ sono autovettori.
])

#voce("Risposta", [Il primo criterio collega la definizione per gli endomorfismi a quella per le matrici. Se $cal(C)$ è una base di autovettori, la matrice di $f$ in $cal(C)$ è diagonale, e per la formula del cambio di base è $P^(-1) A P$ con $P$ che ha per colonne i vettori di $cal(C)$. Viceversa, se $P^(-1) A P = D$ diagonale, le colonne di $P$ formano una base in cui $f$ è diagonale, quindi sono autovettori.])

#enunciato[*Teor. 4.4 (primo criterio).* Sia $dim V = n$ e $f in End(V)$. $f$ è diagonalizzabile se e solo se $A := M_cal(B)^cal(B) (f)$, per una base $cal(B)$, è simile a una diagonale: esistono $D$ diagonale e $P$ invertibile con $D = P^(-1) A P$.]

#voce("Dimostrazione", [
  + ($=>$) $cal(C) = \{c_1, dots, c_n\}$ base di autovettori: $f(c_i) = lambda_i c_i$, quindi $M_cal(C)^cal(C) (f) = "diag"(lambda_1, dots, lambda_n)$.
  + Cambio di base: $M_cal(C)^cal(C) (f) = P^(-1) A P$ con $P = M_cal(C)^cal(B) (id)$.
  + ($<==$) $P$ determina la base $cal(C)$; $D = M_cal(C)^cal(C) (f)$ diagonale vuol dire $f(c_i) = delta_i c_i$.
])

#voce("Esempio", [$A = pm(1, 0; 3, 4)$, autovettori $(1, -1)$ e $(0, 1)$: $P = pm(1, 0; -1, 1)$, $P^(-1) A P = "diag"(1, 4)$.])

#esercizio([Verifica $A P = P D$ per l’esempio.],
  [$A P = pm(1, 0; 3, 4) pm(1, 0; -1, 1) = pm(1, 0; -1, 4)$ e $P D = pm(1, 0; -1, 1) "diag"(1, 4) = pm(1, 0; -1, 4)$.])

#scaletta((
  [Enunciato: diagonalizzabile $<==>$ matrice simile a una diagonale.],
  [($=>$) base di autovettori e cambio di base.],
  [($<==$) colonne di $P$ autovettori.],
  [Esempio e verifica $A P = P D$.],
), seguito: (
  [Il criterio non dice come trovare $P$: serve il polinomio caratteristico.],
))

// ---------------- D.5 ----------------
#domanda("D.5", [Definire il polinomio caratteristico di una matrice e di un endomorfismo.], breve: [Polinomio caratteristico],
  tipo: "Definizione", guida: "§16.2", note: "Def. 4.5, Lemma 4.6", tempo: "2 min")

#voce("Temi", [
  - $p_A (t) = det(t I_n - A)$.
  - $p_f (t) = p_A (t)$ con $A = M_cal(B)^cal(B) (f)$: non dipende dalla base (Lemma 4.6).
  - Monico di grado $n$; le radici in $KK$ sono gli autovalori.
  - Dipende dal campo: $t^2 + 1$ su $RR$ e su $CC$.
])

#voce("Risposta", [Il polinomio caratteristico di una matrice quadrata è $det(t I - A)$: è un polinomio monico di grado $n$. Per un endomorfismo si usa una sua matrice in una base qualsiasi; il risultato non dipende dalla base, perché matrici simili hanno lo stesso polinomio caratteristico. Le sue radici nel campo sono gli autovalori.])

#enunciato[
  *Def. 4.5.* $p_A (t) = det(t I_n - A) in KK[t]$; per $f in End(V)$, $p_f (t) = det(t I_n - A)$ con $A = M_cal(B)^cal(B) (f)$. \
  *Lemma 4.6.* Se $A$ e $B$ sono simili, $p_A (t) = p_B (t)$.
]

#voce("Dimostrazione", [Lemma 4.6: $det(t I - P^(-1) A P) = det(P^(-1) (t I - A) P) = det(P^(-1)) det(t I - A) det(P) = p_A (t)$.])

#voce("Esempio", [$pm(0, -1; 1, 0)$ ha $p(t) = t^2 + 1$: nessun autovalore reale, autovalori $plus.minus i$ su $CC$. $pm(0, 1; 2, 0)$ ha $p(t) = t^2 - 2$: nessuna radice in $QQ$, radici $plus.minus sqrt(2)$ in $RR$.])

#voce("Attenzione", [Alcuni testi usano $det(A - t I)$: differisce per $(-1)^n$ e ha le stesse radici. Le note usano $det(t I - A)$, che è monico.])

#esercizio([Calcola $p_A$ per $A = pm(1, 2; 2, 1)$.],
  [$det pm(t - 1, -2; -2, t - 1) = (t - 1)^2 - 4 = (t - 3)(t + 1)$.])

#scaletta((
  [Definizione per matrici: $det(t I - A)$.],
  [Per endomorfismi: con una matrice qualsiasi, indipendente dalla base.],
  [Dimostrazione dell’indipendenza con Binet.],
  [Monico di grado $n$, radici = autovalori.],
  [Attenzione al campo.],
), seguito: (
  [Altre proprietà: D.6.],
))

// ---------------- D.6 ----------------
#domanda("D.6", [Enunciare le proprietà del polinomio caratteristico di un endomorfismo.], breve: [Proprietà del polinomio caratteristico],
  tipo: "Enunciato", guida: "§16.2", note: "Def. 4.5, Lemma 4.6", tempo: "2 min")

#voce("Temi", [
  - Ha grado $n = dim V$ ed è monico.
  - Le sue radici in $KK$ sono esattamente gli autovalori; quindi $|S(f)| <= n$.
  - Non dipende dalla base: è un invariante di similitudine.
  - Coefficienti: $p_A (t) = t^n - tr(A) t^(n - 1) + dots.c + (-1)^n det A$.
])

#voce("Risposta", [Il polinomio caratteristico ha grado uguale alla dimensione di $V$ ed è monico. Le sue radici nel campo sono gli autovalori, quindi un endomorfismo ha al massimo $n$ autovalori distinti. Non dipende dalla base scelta. Due coefficienti hanno un significato: quello di $t^(n - 1)$ è meno la traccia, il termine noto è $(-1)^n det A$.])

#enunciato[
  Sia $f in End(V)$, $dim V = n$. Allora: gli autovalori di $f$ sono le radici in $KK$ di $p_f (t)$; $p_f$ ha grado $n$; quindi $S(f)$ ha al più $n$ elementi. Inoltre $p_A (t) = t^n - tr(A) t^(n - 1) + a_(n - 2) t^(n - 2) + dots.c + (-1)^n det A$.
]

#voce("Esempio", [$A = pm(3, 1, 1; 1, 3, 1; 1, 1, 3)$: $p_A (t) = (t - 2)^2 (t - 5) = t^3 - 9 t^2 + 24 t - 20$. Coefficiente di $t^2$: $-9 = -tr A$; termine noto $-20 = (-1)^3 det A$, con $det A = 20$.])

#voce("Attenzione", [Conseguenza utile per i controlli: somma degli autovalori $= tr A$, prodotto $= det A$, contando le molteplicità (quando $p_A$ si scompone completamente).])

#esercizio([Una matrice $3 times 3$ reale ha autovalori $1$ e $2$ con $tr A = 5$. Qual è il terzo autovalore?],
  [Le radici sono tre contate con molteplicità; se si scompone su $RR$: $1 + 2 + lambda = 5$, quindi $lambda = 2$. Autovalori $1, 2, 2$.])

#scaletta((
  [Grado $n$, monico.],
  [Radici in $KK$ = autovalori; al più $n$ autovalori.],
  [Invariante per similitudine.],
  [Coefficienti: traccia e determinante.],
  [Controllo con somma e prodotto degli autovalori.],
), seguito: (
  [Formula esplicita per $n = 2$: D.8.],
))

// ---------------- D.7 ----------------
#domanda("D.7", [Enunciare e dimostrare il legame tra autovalori e polinomio caratteristico.], breve: [Autovalori e polinomio caratteristico],
  tipo: "Enunciato e dimostrazione", guida: "§16.2", note: "§4.1–4.2", tempo: "3 min")

#voce("Temi", [
  - $lambda$ autovalore $<==>$ $p_f (lambda) = 0$.
  - Catena: $exists v != 0$, $f(v) = lambda v$ $<==>$ $ker(lambda id - f) != \{0\}$ $<==>$ $rg(lambda I - A) < n$ $<==>$ $det(lambda I - A) = 0$.
])

#voce("Risposta", [Uno scalare $lambda$ è autovalore se e solo se è radice del polinomio caratteristico. Infatti $f(v) = lambda v$ con $v != 0$ significa che $(lambda id - f) v = 0$ ha una soluzione non nulla, cioè che il nucleo di $lambda I - A$ non è banale. Questo succede se e solo se la matrice non ha rango massimo, cioè se il suo determinante è zero.])

#enunciato[Sia $f in End(V)$ e $A = M_cal(B)^cal(B) (f)$. Allora $lambda in KK$ è autovalore di $f$ se e solo se $p_f (lambda) = det(lambda I_n - A) = 0$.]

#voce("Dimostrazione", [
  + $lambda$ autovalore $<==>$ esiste $v != 0$ con $f(v) = lambda v$ $<==>$ $(lambda id - f)(v) = 0$.
  + $<==>$ $ker(lambda id - f) != \{0\}$ $<==>$ $(lambda I - A) x = 0$ ha soluzioni non nulle.
  + $<==>$ $rg(lambda I - A) < n$ (Rouché-Capelli) $<==>$ $det(lambda I - A) = 0$ (Teor. 1.28).
])

#voce("Esempio", [$A = pm(1, 2; 2, 1)$: $p_A (t) = (t - 3)(t + 1)$. Per $lambda = 3$: $3 I - A = pm(2, -2; -2, 2)$, rango $1$, autovettore $(1, 1)$. Per $lambda = 0$: $det(-A) = -3 != 0$, quindi $0$ non è autovalore.])

#esercizio([$0$ è autovalore di $A$ se e solo se...?],
  [$p_A (0) = det(-A) = (-1)^n det A = 0$, cioè $det A = 0$: $A$ non invertibile.])

#scaletta((
  [Enunciato: autovalore $<==>$ radice di $p_f$.],
  [Riscrittura: $(lambda id - f) v = 0$ con $v != 0$.],
  [Nucleo non banale $<==>$ rango non massimo.],
  [Rango non massimo $<==>$ determinante nullo.],
  [Esempio $2 times 2$.],
), seguito: (
  [Conseguenza: al più $n$ autovalori.],
))

// ---------------- D.8 ----------------
#domanda("D.8", [Esibire una formula per il polinomio caratteristico di matrici di ordine 2.], breve: [Polinomio caratteristico $2 times 2$],
  tipo: "Formula", guida: "§16.2, §17.25", note: "§4.2", tempo: "1–2 min")

#voce("Temi", [
  - $p_A (t) = t^2 - tr(A) t + det(A)$.
  - Autovalori: $lambda_1 + lambda_2 = tr A$, $lambda_1 lambda_2 = det A$.
  - Discriminante $tr(A)^2 - 4 det A$: decide se ci sono autovalori reali.
])

#voce("Risposta", [Per $A = pm(a, b; c, d)$ il polinomio caratteristico è $(t - a)(t - d) - b c = t^2 - (a + d) t + (a d - b c)$, cioè $t^2 - tr(A) t + det(A)$. Quindi la somma degli autovalori è la traccia e il prodotto è il determinante. Il discriminante dice quanti autovalori reali ci sono.])

#enunciato[Per $A = pm(a, b; c, d) in cal(M)_KK (2)$: $p_A (t) = det pm(t - a, -b; -c, t - d) = t^2 - (a + d) t + (a d - b c) = t^2 - tr(A) t + det(A)$.]

#voce("Esempio", [$A = pm(1, 2; 2, 1)$: $tr = 2$, $det = -3$, $p_A = t^2 - 2t - 3 = (t - 3)(t + 1)$. $pm(0, -1; 1, 0)$: $tr = 0$, $det = 1$, $p = t^2 + 1$.])

#esercizio([Autovalori di $pm(4, 1; 2, 3)$ con la formula.],
  [$tr = 7$, $det = 10$: $t^2 - 7t + 10 = (t - 2)(t - 5)$. Autovalori $2$ e $5$.])

#scaletta((
  [Calcolo diretto di $det(t I - A)$.],
  [Formula $t^2 - tr(A) t + det(A)$.],
  [Somma e prodotto degli autovalori.],
  [Discriminante e autovalori reali.],
), seguito: (
  [Uso per le forme quadratiche: in $RR^2$ i segni degli autovalori si leggono da $det$ e $tr$ (E.35).],
))

// ---------------- D.9 ----------------
#domanda("D.9", [Dare la definizione di molteplicità algebrica e di molteplicità geometrica di un autovalore. Fornire esempi.], breve: [Molteplicità algebrica e geometrica],
  tipo: "Definizione", guida: "§16.3", note: "Def. 4.7, Def. 4.11", tempo: "2 min")

#voce("Temi", [
  - $ma(lambda)$: esponente di $(t - lambda)$ in $p_f (t)$.
  - $mg(lambda) = dim V_lambda = n - rg(lambda I - A)$.
  - Autovalore regolare ($ma = mg$) e semplice ($ma = 1$).
])

#voce("Risposta", [La molteplicità algebrica conta quante volte $lambda$ è radice del polinomio caratteristico. La molteplicità geometrica è la dimensione dell’autospazio, cioè quanti autovettori indipendenti ci sono per $lambda$. In generale sono diverse, e la geometrica non supera mai l’algebrica. Un autovalore è regolare se coincidono, semplice se l’algebrica vale $1$.])

#enunciato[
  *Def. 4.7.* $ma(lambda) := max{k : (t - lambda)^k "divide" p_f (t)}$, $mg(lambda) := dim V_lambda$. \
  *Def. 4.11.* $lambda$ è regolare se $ma(lambda) = mg(lambda)$, semplice se $ma(lambda) = 1$. Un autovalore semplice è regolare.
]

#voce("Esempio", [
  - $pm(3, 1, 1; 1, 3, 1; 1, 1, 3)$: $p = (t - 2)^2 (t - 5)$, $ma(2) = mg(2) = 2$, regolare.
  - $pm(2, 0, 0; 1, 1, 1; 1, 0, 2)$: $p = (t - 2)^2 (t - 1)$, ma $mg(2) = 1 < 2$.
  - $pm(1, 1; 0, 1)$: $ma(1) = 2$, $mg(1) = 1$.
])

#esercizio([Calcola $ma$ e $mg$ dell’autovalore $3$ per $A = pm(3, 0, 0; 0, 3, 1; 0, 0, 3)$.],
  [$p_A = (t - 3)^3$, $ma(3) = 3$. $3 I - A = pm(0, 0, 0; 0, 0, -1; 0, 0, 0)$, rango $1$: $mg(3) = 2$.])

#scaletta((
  [Algebrica: molteplicità come radice di $p_f$.],
  [Geometrica: $dim V_lambda = n - rg(lambda I - A)$.],
  [Regolare e semplice.],
  [Esempio con $mg = ma$ ed esempio con $mg < ma$.],
), seguito: (
  [Relazione fra le due: $1 <= mg <= ma$ (D.10).],
))

// ---------------- D.10 ----------------
#domanda("D.10", [Enunciare e dimostrare il teorema di dominazione algebro-geometrica. Fornire esempi.], breve: [Dominazione algebrico-geometrica],
  tipo: "Enunciato e dimostrazione", guida: "§16.3", note: "Teor. 4.10", tempo: "4 min")

#voce("Temi", [
  - $1 <= mg(lambda) <= ma(lambda) <= dim V$.
  - Dimostrazione: base dell’autospazio completata; matrice a blocchi; $(t - lambda)^p$ divide $p_f$.
  - Conseguenza: gli autovalori semplici sono regolari.
])

#voce("Risposta", [La molteplicità geometrica è almeno $1$ perché un autovalore ha almeno un autovettore, e l’algebrica è al massimo $n$ perché il polinomio ha grado $n$. Per la disuguaglianza centrale prendo una base dell’autospazio, di $p = mg(lambda)$ vettori, e la completo a base di $V$. In questa base le prime $p$ colonne della matrice sono $lambda e_1, dots, lambda e_p$: il determinante di $t I - A$ si sviluppa e contiene il fattore $(t - lambda)^p$. Quindi $ma(lambda) >= p$.])

#enunciato[*Teor. 4.10.* Se $lambda$ è autovalore di $f in End(V)$: $1 <= mg(lambda) <= ma(lambda) <= dim V$.]

#voce("Dimostrazione", [
  + $mg >= 1$: esiste un autovettore. $ma <= n$: $deg p_f = n$.
  + Base $b_1, dots, b_p$ di $V_lambda$, completata a $cal(B) = \{b_1, dots, b_n\}$.
  + $M_cal(B)^cal(B) (f) = pm(lambda I_p, B; 0, C)$, perché $f(b_i) = lambda b_i$ per $i <= p$.
  + Sviluppando lungo le prime $p$ colonne: $p_f (t) = (t - lambda)^p det(t I - C)$, quindi $ma(lambda) >= p = mg(lambda)$.
])

#voce("Esempio", [$pm(1, 1; 0, 1)$: $mg(1) = 1 < 2 = ma(1)$, disuguaglianza stretta. $I_2$: $mg(1) = ma(1) = 2$.])

#esercizio([Un autovalore con $ma(lambda) = 1$: quanto vale $mg(lambda)$?],
  [$1 <= mg(lambda) <= 1$: $mg(lambda) = 1$. Gli autovalori semplici non vanno controllati.])

#scaletta((
  [Enunciato: $1 <= mg <= ma <= n$.],
  [Estremi: autovettore esiste; grado $n$.],
  [Base dell’autospazio completata a base di $V$.],
  [Matrice a blocchi, fattore $(t - lambda)^p$.],
  [Esempio con disuguaglianza stretta.],
), seguito: (
  [Uso: basta controllare $mg$ per gli autovalori con $ma >= 2$ (D.12).],
))

// ---------------- D.11 ----------------
#domanda("D.11", [Dimostrare che due autospazi relativi ad autovalori distinti si intersecano trivialmente.], breve: [Autospazi distinti: intersezione banale],
  tipo: "Dimostrazione", guida: "§16.4", note: "Prop. 4.12, Prop. 4.13", tempo: "2–3 min")

#voce("Temi", [
  - $lambda_1 != lambda_2$ $=>$ $V_(lambda_1) inter V_(lambda_2) = \{0\}$.
  - Dimostrazione: $lambda_1 v = f(v) = lambda_2 v$.
  - Generalizzazione: autovettori di autovalori distinti sono indipendenti (Prop. 4.13).
])

#voce("Risposta", [Se un vettore sta in due autospazi, $f$ lo manda sia in $lambda_1 v$ sia in $lambda_2 v$. Quindi $(lambda_1 - lambda_2) v = 0$, e siccome $lambda_1 != lambda_2$, per la legge di annullamento $v = 0$. Più in generale, autovettori relativi ad autovalori diversi sono sempre linearmente indipendenti: per questo, unendo le basi degli autospazi, si ottengono vettori indipendenti.])

#enunciato[
  *Prop. 4.12.* Se $lambda_1 != lambda_2$ sono autovalori di $f$, allora $V_(lambda_1) inter V_(lambda_2) = \{0\}$. \
  *Prop. 4.13.* Autovettori $v_1, dots, v_k$ relativi ad autovalori a due a due distinti sono linearmente indipendenti.
]

#voce("Dimostrazione", [
  + $v in V_(lambda_1) inter V_(lambda_2)$: $lambda_1 v = f(v) = lambda_2 v$.
  + $(lambda_1 - lambda_2) v = 0$ con $lambda_1 - lambda_2 != 0$, quindi $v = 0$.
  + Prop. 4.13 per induzione: da $sum mu_i v_i = 0$ applico $f$ e sottraggo $lambda_k$ volte la relazione; resta una combinazione di $v_1, dots, v_(k - 1)$ con coefficienti $mu_i (lambda_i - lambda_k)$, tutti nulli.
])

#voce("Esempio", [$A = pm(1, 0; 3, 4)$: $V_1 = "Span"((1, -1))$, $V_4 = "Span"((0, 1))$, due rette distinte: si incontrano solo nell’origine.])

#esercizio([Una matrice $3 times 3$ ha autovalori distinti $1, 2, 3$. È diagonalizzabile?],
  [Sì: tre autovettori di autovalori distinti sono indipendenti, quindi una base (Cor. 4.15).])

#scaletta((
  [Enunciato: intersezione solo $\{0\}$.],
  [$lambda_1 v = f(v) = lambda_2 v$.],
  [$(lambda_1 - lambda_2) v = 0$ e annullamento del prodotto.],
  [Generalizzazione: indipendenza degli autovettori (Prop. 4.13).],
), seguito: (
  [Conseguenza: $n$ autovalori distinti $=>$ diagonalizzabile.],
))

// ---------------- D.12 ----------------
#domanda("D.12", [Enunciare il secondo criterio di diagonalizzazione e spiegarne la validità.], breve: [Secondo criterio di diagonalizzazione],
  tipo: "Enunciato", guida: "§16.6", note: "Teor. 4.14, Cor. 4.15", tempo: "3–4 min")

#voce("Temi", [
  - Equivalenti: $f$ diagonalizzabile; $sum ma(lambda_i) = n$ e $ma(lambda_i) = mg(lambda_i)$ per ogni $i$; $sum mg(lambda_i) = n$.
  - Perché: l’unione delle basi degli autospazi è indipendente (Prop. 4.13).
  - Corollario: tutte le radici in $KK$ e semplici $=>$ diagonalizzabile.
])

#voce("Risposta", [Diagonalizzare vuol dire trovare $n$ autovettori indipendenti. Unendo le basi degli autospazi ottengo sempre vettori indipendenti, quindi $f$ è diagonalizzabile se e solo se le molteplicità geometriche sommano a $n$. Siccome $mg <= ma$ e la somma delle $ma$ è al massimo $n$, questo succede se e solo se il polinomio si scompone completamente nel campo e ogni autovalore è regolare.])

#enunciato[
  *Teor. 4.14 (secondo criterio).* Sia $dim V = n$, $f in End(V)$, $S(f) = \{lambda_1, dots, lambda_r\}$. Sono equivalenti: (1) $f$ è diagonalizzabile; (2) $sum_i ma(lambda_i) = n$ e $ma(lambda_i) = mg(lambda_i)$ per ogni $i$; (3) $sum_i mg(lambda_i) = n$. \
  *Cor. 4.15.* Se $p_f$ ha tutte le radici in $KK$ e sono tutte semplici, $f$ è diagonalizzabile.
]

#voce("Dimostrazione", [
  + L’unione $cal(C)$ delle basi degli autospazi è indipendente (Prop. 4.13), con $sum mg(lambda_i)$ elementi.
  + (1) $<==>$ (3): $cal(C)$ è una base di autovettori se e solo se ha $n$ elementi.
  + (2) $<==>$ (3): $sum mg <= sum ma <= n$; l’uguaglianza $sum mg = n$ forza entrambe le uguaglianze.
])

#voce("Esempio", [
  - $pm(3, 1, 1; 1, 3, 1; 1, 1, 3)$: $ma(2) = mg(2) = 2$, $ma(5) = 1$: diagonalizzabile.
  - $pm(2, 0, 0; 1, 1, 1; 1, 0, 2)$: $mg(2) = 1 < 2$: no.
  - $pm(0, -1; 1, 0)$ su $RR$: $sum ma = 0 < 2$: no.
])

#esercizio([Per quali $k$ è diagonalizzabile $pm(1, k; 0, 1)$?],
  [$p = (t - 1)^2$, $mg(1) = 2 - rg pm(0, -k; 0, 0)$: $mg = 2$ solo se $k = 0$. Diagonalizzabile solo per $k = 0$.])

#scaletta((
  [Enunciato con le tre condizioni equivalenti.],
  [Basi degli autospazi unite: indipendenti.],
  [Servono $n$ vettori: $sum mg = n$.],
  [Catena $sum mg <= sum ma <= n$.],
  [Corollario: radici semplici in $KK$.],
), seguito: (
  [Due modi di fallire: radici fuori dal campo, oppure $mg < ma$.],
))

// ---------------- D.13 ----------------
#domanda("D.13", [Descrivere sinteticamente l’algoritmo di diagonalizzazione di un endomorfismo.], breve: [Algoritmo di diagonalizzazione],
  tipo: "Algoritmo", guida: "§16.10", note: "§4.4 (sintesi)", tempo: "3 min")

#voce("Temi", [
  - Passo 0: matrice $A$ in una base. Passo 1: $p_A (t)$. Passo 2: autovalori e $ma$.
  - Controllo 1: $sum ma = n$. Passo 3: basi degli autospazi e $mg$. Controllo 2: $mg = ma$.
  - Output: $P$ con le basi come colonne, $D$ con gli autovalori nello stesso ordine.
])

#voce("Risposta", [Scrivo la matrice in una base e calcolo $det(t I - A)$. Trovo le radici nel campo con le molteplicità: se la loro somma è minore di $n$ mi fermo. Per ogni autovalore risolvo $(lambda I - A) x = 0$ con Gauss e trovo una base dell’autospazio: se per qualche autovalore $mg < ma$ mi fermo. Altrimenti metto le basi come colonne di $P$, e $D$ ha gli autovalori nello stesso ordine; $P^(-1) A P = D$.])

#enunciato[
  *Sintesi delle note.* Passo 0: $A = M_cal(B)^cal(B) (f)$. Passo 1: $p_A (t) = det(t I_n - A)$. Passo 2: autovalori $lambda_i$ e $ma(lambda_i)$. Controllo 1: se $sum ma(lambda_i) < n$, non diagonalizzabile. Passo 3: base $cal(C)_(lambda_i)$ di ogni $V_(lambda_i)$ e $mg(lambda_i)$. Controllo 2: se $mg(lambda_i) < ma(lambda_i)$ per qualche $i$, non diagonalizzabile. Output: $cal(C) = union.big cal(C)_(lambda_i)$, $P^(-1) A P = D$.
]

#voce("Esempio", [
  $A = pm(3, 1, 1; 1, 3, 1; 1, 1, 3)$: $p_A = (t - 2)^2 (t - 5)$; $V_2 = "Span"((-1, 1, 0), (-1, 0, 1))$, $V_5 = "Span"((1, 1, 1))$:
  $ P = pm(-1, -1, 1; 1, 0, 1; 0, 1, 1), quad D = pm(2, 0, 0; 0, 2, 0; 0, 0, 5). $
])

#voce("Attenzione", [Gli autovalori non si trovano riducendo $A$ con Gauss: il metodo di Gauss cambia gli autovalori. Si riduce $lambda I - A$ con $lambda$ già sostituito. Controllo finale: $A v_i = lambda_i v_i$ per ogni colonna.])

#esercizio([Diagonalizza $A = pm(1, 2; 2, 1)$.],
  [$p_A = (t - 3)(t + 1)$, autovalori semplici. $V_3 = "Span"((1, 1))$, $V_(-1) = "Span"((1, -1))$. $P = pm(1, 1; 1, -1)$, $D = "diag"(3, -1)$.])

#scaletta((
  [Matrice in una base, polinomio caratteristico.],
  [Autovalori e $ma$; controllo $sum ma = n$.],
  [Autospazi con Gauss su $lambda I - A$; controllo $mg = ma$.],
  [$P$ dalle basi, $D$ dagli autovalori nello stesso ordine.],
  [Verifica $A P = P D$.],
), seguito: (
  [Caso simmetrico: si aggiunge Gram-Schmidt in ogni autospazio (E.33).],
))
