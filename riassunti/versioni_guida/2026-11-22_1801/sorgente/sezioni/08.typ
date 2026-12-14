#import "../stile.typ": *

= Basi, dimensione, coordinate e rango (2.4)

== Base = generatori senza ridondanze

Una *base* di $V$ è una famiglia ordinata di vettori che è contemporaneamente

- *generatrice*: puoi costruire tutti i vettori di $V$;
- *linearmente indipendente*: nessun vettore è superfluo.

#align(center, cornice($cal(B) = (v_1, dots, v_r) "base di" V <==> "Span"(v_1, dots, v_r) = V "e" v_i "LI."$))

#riquadro("semplici")[
  Lo span dice *che cosa raggiungi*; la base ti dice quali sono le *direzioni minime sufficienti* per raggiungerlo, senza doppioni. Uno stesso spazio ha moltissime basi diverse.
]

La *dimensione* $dim V$ è il numero di vettori di una base. Non dipende dalla base scelta (_teorema della dimensione_, 2.14).
$ dim RR^3 = 3, quad dim KK^n = n, quad dim M_(m times n)(KK) = m n, quad dim KK[t]_(<= d) = d + 1, quad dim{0} = 0. $
La base di ${0}$ è la famiglia vuota: non occorre alcuna direzione per generare soltanto lo zero.

== Esempi di basi canoniche

$RR^3$ ha base canonica $e_1 = (1, 0, 0)^T$, $e_2 = (0, 1, 0)^T$, $e_3 = (0, 0, 1)^T$, perché
$ (x, y, z)^T = x e_1 + y e_2 + z e_3. $
Per lo spazio dei polinomi di grado al più 2, la base canonica è $(1, t, t^2)$. Il polinomio $2 - 3t + 5t^2$ ha coordinate $(2, -3, 5)^T$ rispetto a tale base. Lo spazio $M_(2 times 2)(KK)$ ha dimensione 4: una base è composta dalle quattro matrici con un singolo 1 e tre zeri.

== Perché le coordinate rispetto a una base sono uniche?

*Proposizione 2.11.* Data una base $cal(B) = (v_1, dots, v_r)$, ogni $v in V$ si scrive in un unico modo:
$ v = lambda_1 v_1 + dots.c + lambda_r v_r, quad quad [v]_cal(B) = mat(lambda_1; dots.v; lambda_r). $

*Dimostrazione.* Esistenza: la base genera $V$, quindi $v$ è qualche combinazione. Unicità: se $sum lambda_i v_i = v = sum mu_i v_i$, sottrai:
$ 0 = sum_(i=1)^r (lambda_i - mu_i) v_i. $
Poiché i $v_i$ sono LI, tutti $lambda_i - mu_i = 0$, quindi $lambda_i = mu_i$. Fine.

== Esercizio: trovare le coordinate in una base non canonica

In $RR^2$ considera $cal(B) = ((1, 1)^T, (1, -1)^T)$. Sono una base perché
$ det mat(1, 1; 1, -1) = -2 != 0. $
Trova le coordinate di $v = (4, 2)^T$ in $cal(B)$. Devi cercare $alpha, beta$ tali che
$ alpha mat(1; 1) + beta mat(1; -1) = mat(4; 2) quad <==> quad cases(alpha + beta = 4\,, alpha - beta = 2.) $
Sommando: $2 alpha = 6$, cioè $alpha = 3$, $beta = 1$. Perciò
$ #cornice($[v]_cal(B) = mat(3; 1)$), quad quad "anche se" v = mat(4; 2) "nella base canonica." $

*Da ricordare:* il vettore non è cambiato; è cambiato il _modo di descriverlo_.

== Tre criteri potentissimi per riconoscere una base

Se $dim V = n$ e hai _esattamente_ $n$ vettori, basta verificare *una sola* delle due proprietà: LI oppure generatori; l'altra segue automaticamente (Corollario 2.18).

In $RR^n$, per $n$ vettori $v_1, dots, v_n$ metti $A = (v_1 | dots.c | v_n)$. Le seguenti condizioni sono equivalenti:

#align(center, cornice($"base di" RR^n quad <==> quad "rg"(A) = n quad <==> quad det A != 0.$))

#riquadro("esame")[
  Il determinante si usa _solo se la matrice è quadrata._ Se hai due vettori in $RR^3$, la matrice è $3 times 2$, quindi il determinante di quella matrice *non esiste*. Per la loro indipendenza usa il rango o il sistema omogeneo.
]

== Teorema della base e della dimensione

*Teorema della base (2.13).* In uno spazio finitamente generato, puoi sempre partire dai generatori e scartare quelli dipendenti fino a ottenere una base.

*Teorema della dimensione (2.14).* Tutte le basi di uno stesso spazio hanno lo stesso numero di vettori.

*Dimostrazione della dimensione.* Siano $cal(B)$ una base con $n$ vettori e $cal(C)$ una base con $m$ vettori. La prima è LI e la seconda genera: per Steinitz $n <= m$. Scambiando i ruoli: $m <= n$. Quindi #cornice($m = n$).

*Completamento ed estrazione:* ogni famiglia LI si può completare fino a una base; da qualunque famiglia di generatori si può estrarre una base (Proposizione 2.17).

== Rango come dimensione dello spazio di righe e colonne

Per $A in M_(m times n)(KK)$, con righe $r_i$ e colonne $c_j$, definiamo
$ "Rig"(A) = "Span"(r_1, dots, r_m) subset.eq KK^n, quad quad "Col"(A) = "Span"(c_1, dots, c_n) subset.eq KK^m, $
$ ker(A) = {x in KK^n : A x = 0}. $
Il *Teorema 2.20* afferma

#align(center, cornice($"rg"(A) = dim "Rig"(A) = dim "Col"(A) = "rg"(A^T).$))

Dunque puoi interpretare il rango come il numero di direzioni indipendenti delle righe _oppure_ delle colonne. Lo spazio delle soluzioni del sistema omogeneo, chiamato _nucleo della matrice_, ha dimensione

#align(center, cornice($dim ker(A) = n - "rg"(A).$))

#perche[questa formula è la versione "spazi vettoriali" del conteggio delle variabili libere in Rouché-Capelli.]

== Trovare una base di uno span con le colonne pivot

#riquadro("metodo")[
  *Procedura da imparare a memoria:*
  + Metti i generatori come *colonne* della matrice iniziale $A$.
  + Fai Gauss e individua gli *indici* delle colonne con pivot.
  + Prendi le colonne con quegli indici nella *matrice originale* $A$, non nella matrice trasformata.
  + Quelle colonne sono una base dello span. Il numero di colonne scelte è la dimensione.
]

*Esempio.* Considera $v_1 = (1, 0, 1)^T$, $v_2 = (0, 1, 1)^T$, $v_3 = (1, 1, 2)^T$.
$ A = mat(1, 0, 1; 0, 1, 1; 1, 1, 2) stretch(arrow.r)^(R_3 <- R_3 - R_1 - R_2) mat(1, 0, 1; 0, 1, 1; 0, 0, 0). $
I pivot sono nella prima e seconda colonna. Quindi ${v_1, v_2}$ è una base di $"Span"(v_1, v_2, v_3)$, che ha dimensione 2.

#riquadro("esame")[
  Le operazioni sulle *righe* conservano il rango e lo spazio generato dalle righe, ma *non necessariamente* conservano lo span delle colonne come sottoinsieme dello stesso $KK^m$. Ecco perché, per la base di $"Col"(A)$, scegli le _colonne dell'originale_ corrispondenti alle posizioni pivot trovate con Gauss.
]

== Un esempio con polinomi, come nelle note

In $RR[t]_(<= 2)$, studia $p_1 = 1 + t$, $p_2 = t + t^2$, $p_3 = 1 + t^2$. Nella base canonica $(1, t, t^2)$ le colonne dei coefficienti sono
$ A = mat(1, 0, 1; 1, 1, 0; 0, 1, 1). $
Poiché $det A = 2 != 0$, sono LI. Essendo tre vettori in uno spazio di dimensione tre, formano anche una *base*. Non è necessario lavorare direttamente con i polinomi in ogni passaggio: tradurli in coefficienti li rende un normale problema di matrici.
