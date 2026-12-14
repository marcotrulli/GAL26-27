#import "../stile.typ": *

= Mini-simulazione: otto esercizi risolti

Questi esercizi sono costruiti per esercitare le tecniche delle note; *non* sono tracce ufficiali del midterm. Prova a risolverli coprendo il procedimento.

#heading(level: 2, numbering: none)[Esercizio 1. Sistema con un parametro]

Discuti il sistema, per $k in RR$:
$ cases(x + y + z = 1\,, 2x + 2y + k z = 2.) $

*Soluzione.* Scriviamo e riduciamo:
$ mat(1, 1, 1, 1; 2, 2, k, 2, augment: #3) stretch(arrow.r)^(R_2 <- R_2 - 2R_1) mat(1, 1, 1, 1; 0, 0, k - 2, 0, augment: #3). $
Se $k != 2$, allora $z = 0$ e $x + y = 1$: $(x, y, z) = (1 - t, t, 0)$, $t in RR$. Un parametro. Se $k = 2$, seconda riga nulla e $x + y + z = 1$: $(x, y, z) = (1 - s - t, s, t)$, $s, t in RR$. Due parametri. *Non c’è alcun caso impossibile* perché l’ultima colonna della seconda riga resta $0$.

#heading(level: 2, numbering: none)[Esercizio 2. Determinante e rango al variare di un parametro]

Studia
$ A_lambda = mat(1, 1, 0; 0, lambda - 1, 2; 0, 0, lambda + 2). $
*Soluzione.* È già triangolare, quindi
$ det A_lambda = (lambda - 1)(lambda + 2). $
Per $lambda != 1, -2$, rango 3. Per $lambda = 1$, le righe non nulle sono $(1, 1, 0)$ e $(0, 0, 2)$: rango 2. Per $lambda = -2$, rimangono $(1, 1, 0)$ e $(0, -3, 2)$: rango 2. *Non* è vero che quando il determinante è zero il rango è necessariamente zero: qui scende soltanto da tre a due.

#heading(level: 2, numbering: none)[Esercizio 3. Indipendenza e base dello span]

Siano
$ v_1 = mat(1; 1; 0), quad v_2 = mat(0; 1; 1), quad v_3 = mat(1; 2; 1). $
*Soluzione.* Poiché $v_3 = v_1 + v_2$, la famiglia dei tre vettori è LD. Inoltre $v_1$ e $v_2$ non sono multipli, quindi sono LI. Allora
$ #cornice($cal(B) = {v_1, v_2}, quad dim "Span"(v_1, v_2, v_3) = 2.$) $
La soluzione dell’omogeneo corrispondente contiene $(1, 1, -1)^T != 0$, che certifica la dipendenza.

#heading(level: 2, numbering: none)[Esercizio 4. Appartenenza a uno span]

Stabilisci se $b = (2, 3, 5)^T$ appartiene a $"Span"((1, 1, 2)^T, (0, 1, 1)^T)$.

*Soluzione.* Cerchi $alpha, beta$ con
$ alpha mat(1; 1; 2) + beta mat(0; 1; 1) = mat(2; 3; 5). $
Dalla prima riga $alpha = 2$, dalla seconda $2 + beta = 3 => beta = 1$. Terza: $2 dot 2 + 1 = 5$, corretto. Dunque $b = 2v_1 + v_2$ e $b in "Span"(v_1, v_2)$.

#heading(level: 2, numbering: none)[Esercizio 5. Da cartesiane a una base]

Trova una base di $W = {(x, y, z, w)^T : x + y - z = 0, space y + w = 0}$.

*Soluzione.* La seconda equazione dà $w = -y$, la prima $x = -y + z$. Scegli $y = s$, $z = t$:
$ mat(x; y; z; w) = mat(-s + t; s; t; -s) = s mat(-1; 1; 0; -1) + t mat(1; 0; 1; 0). $
I due vettori sono LI perché i coefficienti di $s$ e $t$ sono distinguibili nelle posizioni libere. Sono quindi una base e $dim W = 2$, in accordo con $4 - "rg" A = 4 - 2$.

#heading(level: 2, numbering: none)[Esercizio 6. Somma e intersezione senza confonderle]

In $RR^3$, siano $U = "Span"(e_1, e_2)$ e $W = "Span"(e_2, e_3)$. Determina $U inter W$, $U + W$, dimensioni e somma diretta.

*Soluzione.* I vettori di $U$ sono $(a, b, 0)$; quelli di $W$ sono $(0, c, d)$. Per appartenere a entrambi serve $a = 0$, $d = 0$, quindi $U inter W = "Span"(e_2)$, dimensione 1. Riunendo i generatori ottieni $U + W = "Span"(e_1, e_2, e_3) = RR^3$, dimensione 3. Grassmann conferma $2 + 2 = 1 + 3$. La somma *non* è diretta.

#heading(level: 2, numbering: none)[Esercizio 7. Controllare una formula senza fare conti inutili]

In uno spazio $V$ di dimensione 5, siano $dim U = 3$, $dim W = 4$. Quali valori può assumere $dim(U inter W)$?

*Soluzione.* Da Grassmann $dim(U inter W) = 3 + 4 - dim(U + W)$. Poiché $U + W subset.eq V$, hai $dim(U + W) <= 5$, quindi l’intersezione ha dimensione almeno 2. Inoltre $dim(U inter W) <= min(3, 4) = 3$. Dunque #cornice($dim(U inter W) in {2, 3}$). Entrambi i casi sono possibili. Questo esercizio si risolve quasi tutto senza Gauss.

#heading(level: 2, numbering: none)[Esercizio 8. Invertibilità con un conto minimo]

Studia l’invertibilità di $A_t = mat(t, 1; 1, t)$ e, quando è invertibile, trova $A_t^(-1)$.

*Soluzione.* $det A_t = t^2 - 1$. Quindi $A_t$ è invertibile se e solo se $t != 1, -1$. In tal caso, usando la formula diretta $2 times 2$ (che puoi anche ottenere con Gauss-Jordan):
$ #cornice($A_t^(-1) = 1/(t^2 - 1) mat(t, -1; -1, t), quad t != plus.minus 1.$) $
Per $t = 1$ le due righe coincidono; per $t = -1$ sono opposte. In entrambi i casi il rango è 1.
