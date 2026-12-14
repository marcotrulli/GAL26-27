#import "../stile.typ": *

= Applicazioni lineari: cosa fanno alle dimensioni? (cap. 3)

== Una funzione lineare non deforma le combinazioni

Una funzione $f : V -> W$ è *lineare* quando rispetta sia la somma sia il prodotto per uno scalare:

#riquadro("formula")[
  $ #cornice($f(u + v) = f(u) + f(v), quad quad f(lambda v) = lambda f(v).$) $
  Le due richieste possono essere sostituite dalla sola identità
  $ f(lambda u + mu v) = lambda f(u) + mu f(v). $
]

#riquadro("semplici")[
  Se sai calcolare $f$ su alcuni vettori, la linearità ti permette di calcolarla su _qualsiasi combinazione_ di quei vettori. Per esempio, se $f(v_1) = w_1$ e $f(v_2) = w_2$, allora $f(3 v_1 - 2 v_2) = 3 w_1 - 2 w_2$ senza conoscere altre informazioni su $f$.
]

*Esempi di mappe lineari* nelle note: $x |-> A x$, la trasposizione $A |-> A^T$, la derivata di un polinomio, la traccia $"tr"(A)$, la mappa nulla e l'identità. Invece $f(x, y) = x^2 + y$, $f(x) = e^x$ e il determinante di matrici di ordine $n > 1$ non sono mappe lineari.

#riquadro("dimostrazione")[
  *Una proprietà necessaria.* Ogni mappa lineare soddisfa $f(0_V) = 0_W$. Infatti, per ogni $v in V$:
  $ f(0_V) = f(0 dot v) = 0 dot f(v) = 0_W. $
  Quindi se $f(0) != 0$ puoi concludere _subito_ che non è lineare. Attenzione: $f(0) = 0$ non è sufficiente. Per esempio $f(x) = x^2$ la soddisfa ma $f(2) != 2 f(1)$.
]

#riquadro("esempio")[
  Studiamo $f : RR^2 -> RR^2$, $f(x, y) = (2x - y, x + 3y)^T$. \
  *Procedimento 1.* Prendo $u = (x_1, y_1)^T$, $v = (x_2, y_2)^T$ e $lambda, mu in RR$. \
  *Procedimento 2.* Calcolo la funzione sulla combinazione:
  $ f(lambda u + mu v) &= mat(delim: "(", 2(lambda x_1 + mu x_2) - (lambda y_1 + mu y_2); (lambda x_1 + mu x_2) + 3(lambda y_1 + mu y_2)) \
  &= lambda mat(delim: "(", 2x_1 - y_1; x_1 + 3y_1) + mu mat(delim: "(", 2x_2 - y_2; x_2 + 3y_2) \
  &= lambda f(u) + mu f(v). $
  Conclusione: $f$ è lineare e la sua matrice canonica è $A = mat(delim: "(", 2, -1; 1, 3)$.
]

== Immagine e nucleo: due domande diverse

Per una mappa lineare $f : V -> W$:
$ #cornice($ker(f) = {v in V : f(v) = 0}$), quad quad #cornice($"Im"(f) = {f(v) : v in V}$). $
Il *nucleo* raccoglie gli ingressi che diventano zero. L'*immagine* raccoglie tutte le uscite realmente ottenibili. Sono entrambi sottospazi; il primo di $V$, il secondo di $W$.

#riquadro("semplici")[
  Un nucleo grande significa che molte informazioni dell'ingresso vanno perse. Un'immagine piccola significa che la funzione riesce a raggiungere poche direzioni del codominio.
]

Per $f(x) = A x$, con $A$ matrice $m times n$:
$ #cornice($ker(f) = ker(A) = "Sol"(A | 0), quad "Im"(f) = "Col"(A), quad dim "Im"(f) = "rg"(A).$) $

#riquadro("esempio")[
  Sia $f : RR^3 -> RR^2$ data da
  $ f mat(delim: "(", x; y; z) = mat(delim: "(", x + y; 2x + 2y), quad quad A = mat(delim: "(", 1, 1, 0; 2, 2, 0). $
  *Procedimento 1: nucleo.* Risolvo $A x = 0$:
  $ cases(x + y = 0\,, 2x + 2y = 0) quad <==> quad x = -y, space z "libero". $
  Pongo $y = s$, $z = t$ e scrivo in colonne:
  $ ker(f) = {s mat(delim: "(", -1; 1; 0) + t mat(delim: "(", 0; 0; 1) : s, t in RR}. $
  *Procedimento 2: immagine.* Le colonne di $A$ sono $(1, 2)^T, (1, 2)^T, (0, 0)^T$. Perciò
  $ "Im"(f) = "Span"(mat(delim: "(", 1; 2)), quad quad "rg"(f) = 1. $
  *Procedimento 3: controllo delle dimensioni.* $dim ker(f) = 2$, $dim "Im"(f) = 1$ e $2 + 1 = 3 = dim RR^3$.
]

== Iniettività, suriettività, biettività senza confonderle

#riquadro("formula")[
  Per $f : V -> W$ lineare valgono:
  $ f "iniettiva" &<==> ker(f) = {0}, \
  f "suriettiva" &<==> "Im"(f) = W <==> "rg"(f) = dim W, \
  f "biettiva" &<==> "è sia iniettiva sia suriettiva". $
  Se $dim V = dim W < oo$, basta verificare _una sola_ delle prime due proprietà per ottenere la biettività.
]

#riquadro("dimostrazione")[
  *Perché nucleo nullo equivale a iniettività.* \
  Supponi che $ker(f) = {0}$ e che $f(u) = f(v)$. Allora
  $ 0 = f(u) - f(v) = f(u - v). $
  Quindi $u - v in ker(f)$, da cui $u - v = 0$, ossia $u = v$. \
  Viceversa, se $f$ è iniettiva e $f(v) = 0 = f(0)$, necessariamente $v = 0$. Questo dimostra l'equivalenza.
]

#riquadro("errore")[
  Iniettività e suriettività dipendono da _dominio e codominio dichiarati._ La stessa formula $f(x, y) = (x, 0)$ non è suriettiva come $RR^2 -> RR^2$, ma è suriettiva se il codominio è la retta ${(t, 0) : t in RR}$.
]

*Per matrici $m times n$:* $A x$ è iniettiva se $"rg"(A) = n$, suriettiva se $"rg"(A) = m$, biettiva se entrambe, il che richiede $m = n$. Dunque $m < n$ esclude l'iniettività, e $m > n$ esclude la suriettività. Non sono, invece, condizioni sufficienti nei versi opposti.

== Il teorema nullità più rango: la formula-ponte

#riquadro("formula")[
  Se $f : V -> W$ è lineare e $V$ è finitamente dimensionale, allora
  $ #cornice($dim ker(f) + dim "Im"(f) = dim V.$) $
  Per $A in M_(m times n)(KK)$ diventa $dim ker(A) = n - "rg"(A)$.
]

#riquadro("dimostrazione")[
  *Dimostrazione con le basi, spiegata.* Prendo una base $k_1, dots, k_p$ del nucleo e la completo a base del dominio:
  $ cal(B) = (k_1, dots, k_p, v_(p+1), dots, v_n). $
  Poiché $f(k_i) = 0$, l'immagine è generata dagli $n - p$ vettori $f(v_(p+1)), dots, f(v_n)$. \
  *Perché sono indipendenti?* Se $sum_(j=p+1)^n lambda_j f(v_j) = 0$, per linearità $sum_(j=p+1)^n lambda_j v_j in ker(f)$. Quindi questo vettore è una combinazione dei $k_i$. Ma $cal(B)$ è una base e quindi i suoi coefficienti sono unici: tutti i $lambda_j$ devono essere zero. \
  Pertanto quei $n - p$ vettori sono una base dell'immagine; $dim "Im"(f) = n - p$ e $p + (n - p) = n$.
]

== Il teorema di interpolazione: basta conoscere una base

Le note chiamano *teorema di interpolazione* il seguente risultato: fissata una base $cal(B) = (b_1, dots, b_n)$ di $V$, e scelti arbitrariamente $w_1, dots, w_n in W$, esiste _un'unica_ funzione lineare $f : V -> W$ con $f(b_i) = w_i$.
$ #cornice($v = lambda_1 b_1 + dots.c + lambda_n b_n quad => quad f(v) = lambda_1 w_1 + dots.c + lambda_n w_n.$) $

#riquadro("esempio")[
  Sia $cal(B) = ((1, 0)^T, (1, 1)^T)$ e siano $f(1, 0) = (1, 2)^T$, $f(1, 1) = (3, -1)^T$. Calcola $f(2, 5)$. \
  *Procedimento 1.* Scrivo $(2, 5)^T = alpha (1, 0)^T + beta (1, 1)^T$:
  $ cases(alpha + beta = 2\,, beta = 5\,) quad ==> quad alpha = -3, space beta = 5. $
  *Procedimento 2.* Applico la linearità:
  $ f mat(delim: "(", 2; 5) &= -3 f mat(delim: "(", 1; 0) + 5 f mat(delim: "(", 1; 1) \
  &= -3 mat(delim: "(", 1; 2) + 5 mat(delim: "(", 3; -1) = #cornice($mat(delim: "(", 12; -11)$). $
  *Controllo:* L'errore tipico è trattare $(2, 5)$ come coordinate nella base $cal(B)$: _non_ lo sono.
]

== Le matrici rappresentative trasformano la teoria in calcolo

Siano $cal(B) = (b_1, dots, b_n)$ base di $V$, $cal(C) = (c_1, dots, c_m)$ base di $W$, $f : V -> W$ lineare. La *matrice rappresentativa* $M_(cal(C) <- cal(B))(f)$ ha nella colonna $i$ le coordinate di $f(b_i)$ nella base $cal(C)$:
$ #cornice($M_(cal(C) <- cal(B))(f) = ([f(b_1)]_cal(C) | dots.c | [f(b_n)]_cal(C)).$) $
La scrittura con la freccia ricorda la direzione del passaggio: _coordinate in $cal(B)$ all'ingresso, coordinate in $cal(C)$ all'uscita._
$ #cornice($[f(v)]_cal(C) = M_(cal(C) <- cal(B))(f) [v]_cal(B).$) $

#riquadro("esempio")[
  Sia $f(x, y) = (2x + y, y)^T$, con basi
  $ cal(B) = (mat(delim: "(", 1; 1), mat(delim: "(", 1; -1)), quad quad cal(C) = (mat(delim: "(", 1; 0), mat(delim: "(", 1; 1)). $
  *Procedimento 1.* Calcolo le immagini dei _vettori della base del dominio_:
  $ f mat(delim: "(", 1; 1) = mat(delim: "(", 3; 1), quad quad f mat(delim: "(", 1; -1) = mat(delim: "(", 1; -1). $
  *Procedimento 2.* Trovo le coordinate nella base del codominio. Per $mat(delim: "(", a; b) = alpha mat(delim: "(", 1; 0) + beta mat(delim: "(", 1; 1)$ vale $alpha = a - b$, $beta = b$. Quindi
  $ [mat(delim: "(", 3; 1)]_cal(C) = mat(delim: "(", 2; 1), quad quad [mat(delim: "(", 1; -1)]_cal(C) = mat(delim: "(", 2; -1). $
  *Procedimento 3.* Metto questi risultati come colonne, nello _stesso ordine_ della base $cal(B)$:
  $ #cornice($M_(cal(C) <- cal(B))(f) = mat(delim: "(", 2, 2; 1, -1).$) $
]

== Cambi di base: perché compaiono le inverse

Siano $cal(B)$ e $cal(C)$ due basi di $V$. La matrice di transizione da $cal(B)$ a $cal(C)$ soddisfa
$ #cornice($[v]_cal(C) = T_(cal(C) <- cal(B)) [v]_cal(B)$), quad T_(cal(C) <- cal(B)) = ([b_1]_cal(C) | dots.c | [b_n]_cal(C)). $
Se lavori in $RR^n$ e le colonne delle matrici $P_cal(B)$ e $P_cal(C)$ sono i vettori delle due basi in coordinate canoniche, allora
$ #cornice($T_(cal(C) <- cal(B)) = P_cal(C)^(-1) P_cal(B).$) $
Per lo *stesso endomorfismo* con matrice $A$ in coordinate canoniche, la matrice nella base $cal(B)$ è
$ #cornice($A_cal(B) = P_cal(B)^(-1) A P_cal(B).$) $
Questa formula definisce le *matrici simili*. Due matrici simili hanno stesso determinante, rango, traccia e polinomio caratteristico.

#riquadro("dimostrazione")[
  *Perché la formula di somiglianza è corretta.* Se $x$ rappresenta le coordinate di $v$ nella base $cal(B)$, allora $v = P_cal(B) x$ in coordinate canoniche. Applico la mappa: $A v = A P_cal(B) x$. Per tornare alle coordinate della base $cal(B)$, moltiplico per $P_cal(B)^(-1)$:
  $ [f(v)]_cal(B) = P_cal(B)^(-1) A P_cal(B) [v]_cal(B). $
  Quindi la matrice nella nuova base deve essere $P_cal(B)^(-1) A P_cal(B)$.
]

#riquadro("errore")[
  Nelle mappe $V -> W$ sono _due_ le basi (una del dominio e una del codominio), quindi in generale la formula è $A' = Q^(-1) A P$. La formula $P^(-1) A P$ si applica allo _stesso spazio_ con un unico cambio di base. \
  Per la *composizione*, l'ordine delle matrici è invertito rispetto all'ordine in cui le funzioni sono scritte: $M(g compose f) = M(g) M(f)$, con basi intermedie compatibili.
]

== Applicazioni su polinomi e matrici: i "vettori" strani

Il termine vettore non implica che l'oggetto abbia la forma di una freccia. Nelle note compaiono $RR[t]_(<= d)$, matrici e funzioni. In questi casi *Metodo:* scegli una base canonica e passa alle coordinate dei coefficienti.

#riquadro("esempio")[
  Sia $D : RR[t]_(<= 2) -> RR[t]_(<= 1)$ la derivazione, $D(p) = p'$. \
  *Procedimento 1.* Prendo il polinomio generico $p(t) = a + b t + c t^2$:
  $ D(p) = b + 2 c t. $
  *Procedimento 2.* Trovo il nucleo risolvendo $b + 2 c t = 0$: $b = 0$, $c = 0$ e $a$ libero. Dunque
  $ ker(D) = "Span"(1), quad quad dim ker(D) = 1. $
  *Procedimento 3.* Calcolo l'immagine: scegliendo liberamente $b$ e $c$ ottengo tutti i polinomi $b + 2 c t$, quindi $"Im"(D) = RR[t]_(<= 1)$, $"rg"(D) = 2$. \
  *Procedimento 4.* Nelle basi canoniche $cal(B) = (1, t, t^2)$ e $cal(C) = (1, t)$:
  $ D(1) = 0, quad D(t) = 1, quad D(t^2) = 2t quad ==> quad #cornice($M_(cal(C) <- cal(B))(D) = mat(delim: "(", 0, 1, 0; 0, 0, 2)$). $
  *Controllo:* $1 + 2 = 3 = dim RR[t]_(<= 2)$.
]

*Altri casi presenti nelle note:* la traccia $"tr" : M_n (KK) -> KK$ è lineare; la trasposizione $M_(m times n) -> M_(n times m)$ è lineare; l'insieme $"Hom"(V, W)$ delle mappe lineari è uno spazio vettoriale, con $dim "Hom"(V, W) = dim V dot dim W$. Un endomorfismo è una mappa $V -> V$, e il relativo insieme è $"End"(V)$.
