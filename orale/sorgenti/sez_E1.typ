// Sezione E, domande E.1 – E.21.
#import "orale_comune.typ": *

// ---------------- E.1 ----------------
#domanda("E.1", [Dare le definizione di forma bilineare. Fornire un esempio e un controesempio.], breve: [Forma bilineare],
  tipo: "Definizione", guida: "§17.1", note: "Def. 5.1, Lemma 5.2", tempo: "2 min")

#voce("Temi", [
  - $f : V times V -> KK$ lineare in ciascun argomento (B1–B4).
  - $f(0, w) = f(v, 0) = 0$.
  - Ogni matrice $A$ dà una forma: $f(v, w) = v^T A w$.
  - $"Bil"(V)$ è uno spazio vettoriale.
])

#voce("Risposta", [Una forma bilineare prende due vettori e restituisce uno scalare, ed è lineare in ciascuno dei due argomenti quando l’altro è fisso. Conseguenza immediata: vale zero se uno dei due vettori è nullo. L’esempio tipico è $v^T A w$ con $A$ matrice quadrata; il prodotto scalare standard è il caso $A = I$.])

#enunciato[
  *Def. 5.1.* $f : V times V -> KK$ è bilineare se per ogni $v, v_1, v_2, w, w_1, w_2 in V$ e $lambda in KK$: B1) $f(v_1 + v_2, w) = f(v_1, w) + f(v_2, w)$; B2) $f(lambda v, w) = lambda f(v, w)$; B3) $f(v, w_1 + w_2) = f(v, w_1) + f(v, w_2)$; B4) $f(v, lambda w) = lambda f(v, w)$. \
  *Lemma 5.2.* $f(0, w) = f(v, 0) = 0$.
]

#voce("Esempio", [
  - $f(v, w) = v^T A w$ su $KK^n$, per esempio $v_1 w_1 + v_2 w_2$ con $A = I$.
  - Dalle note: $h(p, q) = p(0) q(0) + 3 p(1) q(1)$ su $RR[t]_(<= 1)$.
  - Non simmetrica: $g(v, w) = v_1 w_2 - v_2 w_1$.
])

#voce("Attenzione", [
  Controesempi:
  - $f(v, w) = v_1 + w_1$: $f(0, w) = w_1 != 0$.
  - $f(v, w) = v_1^2 w_1$: non è lineare nel primo argomento, $f(2v, w) = 4 f(v, w)$.
])

#esercizio([$f(v, w) = v_1 w_2 + 1$ su $RR^2$ è bilineare?],
  [No: $f(0, w) = 1 != 0$, contro il Lemma 5.2.])

#scaletta((
  [Definizione: lineare in ciascun argomento, le quattro condizioni.],
  [Conseguenza: $f(0, w) = f(v, 0) = 0$.],
  [Esempio: $v^T A w$; il prodotto scalare standard.],
  [Controesempio: $v_1 + w_1$.],
), seguito: (
  [Ogni forma bilineare è $[v]^T G [w]$ in una base: matrice di Gram (E.2).],
))

// ---------------- E.2 ----------------
#domanda("E.2", [Dare la definizione di matrice di Gram. Fornire un esempio.], breve: [Matrice di Gram],
  tipo: "Definizione", guida: "§17.1", note: "Def. 5.3, Prop. 5.4", tempo: "2 min")

#voce("Temi", [
  - Forma bilineare $f in "Bil"(V)$ e base $cal(B) = (b_1, dots, b_n)$.
  - Definizione $g_(i j) = f(b_i, b_j)$: matrice quadrata $n times n$.
  - Formula $f(v, w) = [v]^T G [w]$: la matrice determina la forma.
  - $f$ simmetrica $<==>$ $G$ simmetrica.
])

#voce("Risposta", [Fissata una base, la matrice di Gram è la tabella dei valori di $f$ sulle coppie di vettori della base. Per bilinearità questi $n^2$ numeri determinano $f$, e la formula $[v]^T G [w]$ la calcola su ogni coppia.])

#enunciato[
  *Def. 5.3.* Sia $cal(B) = {b_1, dots, b_n}$ base di $V$ e $f in "Bil"(V)$. La matrice di Gram di $f$ rispetto a $cal(B)$ è $A = M_cal(B) (f) in cal(M)_KK (n)$ con $a_(i j) := f(b_i, b_j)$.
  #v(0.3em)
  *Prop. 5.4.* Per ogni $v, w in V$ vale $f(v, w) = [v]_cal(B)^T dot M_cal(B) (f) dot [w]_cal(B)$.
]

#voce("Dimostrazione", [
  + Scrivo $v = sum_i x_i b_i$ e $w = sum_j y_j b_j$.
  + Linearità nel primo argomento: $f(v, w) = sum_i x_i f(b_i, w)$.
  + Linearità nel secondo: $f(b_i, w) = sum_j a_(i j) y_j$, quindi $f(v, w) = sum_(i, j) x_i a_(i j) y_j = x^T A y$.
])

#voce("Figura", grid(columns: (auto, 1fr), column-gutter: 14pt, align: horizon,
  table(columns: 4, inset: 6pt, align: center, stroke: 0.4pt + filetto,
    fill: (x, y) => if x == 0 or y == 0 { rgb("#f2f5f9") },
    [$f$], [$b_1$], [$b_2$], [$b_3$],
    [$b_1$], [$f(b_1, b_1)$], [$f(b_1, b_2)$], [$f(b_1, b_3)$],
    [$b_2$], [$f(b_2, b_1)$], [$f(b_2, b_2)$], [$f(b_2, b_3)$],
    [$b_3$], [$f(b_3, b_1)$], [$f(b_3, b_2)$], [$f(b_3, b_3)$],
  ),
  text(size: 9.5pt)[Una tabella a doppia entrata: la riga dice il primo vettore, la colonna il secondo. Se $f$ è simmetrica, la tabella è simmetrica rispetto alla diagonale $g_(11), dots, g_(n n)$.],
))

#voce("Esempio", [
  In $RR[t]_(<= 1)$ prendo $f(p, q) = p(0) q(0) + 3 p(1) q(1)$ e la base $(1, t)$:
  $ f(1, 1) = 4, quad f(1, t) = f(t, 1) = 3, quad f(t, t) = 3 quad ==> quad G = pm(4, 3; 3, 3). $
  _Controllo._ Con $p = 1 + t$ e $q = t$ si ottiene $6$ sia con la formula sia direttamente.
])

#voce("Attenzione", [$G$ è simmetrica solo se $f$ lo è. Per esempio $f(v, w) = v_1 w_2 - v_2 w_1$ ha $G = pm(0, 1; -1, 0)$.])

#esercizio([Scrivi la matrice di Gram del prodotto standard di $RR^3$ nella base $(1, 1, 0)$, $(1, 0, 1)$, $(0, 1, 1)$.],
  [Sulla diagonale $norm(b_i)^2 = 2$, fuori diagonale $1$:
  $ G = pm(2, 1, 1; 1, 2, 1; 1, 1, 2) = P^T P, quad P = (b_1 | b_2 | b_3). $])

#scaletta((
  [Contesto: $f in "Bil"(V)$ e una base $cal(B)$.],
  [Definizione: $g_(i j) = f(b_i, b_j)$, matrice $n times n$.],
  [Perché serve: $f(v, w) = [v]^T G [w]$, per bilinearità.],
  [Esempio: $G = pm(4, 3; 3, 3)$, oppure $G = I$ per il prodotto standard.],
  [Simmetria: $f$ simmetrica $<==>$ $G = G^T$.],
), seguito: (
  [Cambiando base, $G' = P^T G P$: matrici congruenti (E.3).],
  [Una $G$ non simmetrica: $pm(0, 1; -1, 0)$.],
))

// ---------------- E.3 ----------------
#domanda("E.3", [Dare la definizione di matrici congruenti. Fornire un esempio e spiegare come questo concetto si lega alle matrici di Gram.], breve: [Matrici congruenti],
  tipo: "Definizione", guida: "§17.2", note: "Def. 5.5", tempo: "3 min")

#voce("Temi", [
  - $A$ e $B$ congruenti: $B = P^T A P$ con $P$ invertibile.
  - Legame: le matrici di Gram della stessa forma in due basi sono congruenti.
  - Differenza con la similitudine $P^(-1) A P$.
  - La congruenza conserva simmetria e rango, non gli autovalori.
])

#voce("Risposta", [Due matrici quadrate sono congruenti se $B = P^T A P$ con $P$ invertibile. È la legge con cui cambia la matrice di Gram: se $P$ porta le coordinate nuove in quelle vecchie, $[v]_cal(B) = P [v]_cal(C)$, sostituendo nella formula $x^T A y$ ottengo $P^T A P$ al centro. Quindi due matrici sono congruenti se e solo se rappresentano la stessa forma bilineare in due basi diverse.])

#enunciato[*Def. 5.5.* $A, B in cal(M)_KK (n)$ sono congruenti se esiste $P$ invertibile con $B = P^T A P$. Se $A = M_cal(B) (f)$, $B = M_cal(C) (f)$ e $P = M_cal(C)^cal(B) (id_V)$, allora $B = P^T A P$.]

#voce("Dimostrazione", [
  $[v]_cal(C)^T B [w]_cal(C) = f(v, w) = [v]_cal(B)^T A [w]_cal(B) = (P [v]_cal(C))^T A (P [w]_cal(C)) = [v]_cal(C)^T (P^T A P) [w]_cal(C)$. Vale per ogni $v, w$, quindi $B = P^T A P$.
])

#voce("Esempio", [Prodotto standard di $RR^2$ ($A = I$) nella base $(1, 0), (1, 1)$: $P = pm(1, 1; 0, 1)$ e $P^T I P = pm(1, 1; 1, 2)$. È la $G$ del §17.3 della guida.])

#voce("Attenzione", [Per gli endomorfismi la legge è $P^(-1) A P$ (similitudine), per le forme bilineari è $P^T A P$. Le due coincidono quando $P$ è ortogonale ($P^T = P^(-1)$). La congruenza cambia gli autovalori: $I$ e $pm(1, 1; 1, 2)$ hanno autovalori diversi.])

#esercizio([Le matrici $pm(1, 0; 0, 1)$ e $pm(2, 0; 0, 3)$ sono congruenti? Sono simili?],
  [Congruenti sì: $P = "diag"(sqrt(2), sqrt(3))$ dà $P^T I P = "diag"(2, 3)$. Simili no: $I$ è simile solo a se stessa.])

#scaletta((
  [Definizione: $B = P^T A P$, $P$ invertibile.],
  [Legame con Gram: cambio di base di una forma bilineare.],
  [Dimostrazione con $[v]_cal(B) = P [v]_cal(C)$.],
  [Esempio: $I$ diventa $pm(1, 1; 1, 2)$.],
  [Differenza con la similitudine.],
), seguito: (
  [Cosa conserva la congruenza? Rango e segni degli autovalori: legge di Sylvester (E.39).],
))

// ---------------- E.4 ----------------
#domanda("E.4", [Dare le definizione di forma bilineare simmetrica e spiegare cosa questo significa in termini di matrici di Gram.], breve: [Forma bilineare simmetrica],
  tipo: "Definizione e dimostrazione", guida: "§17.1", note: "Def. 5.6, Prop. 5.7", tempo: "2 min")

#voce("Temi", [
  - $f(v, w) = f(w, v)$ per ogni $v, w$.
  - $f$ simmetrica $<==>$ $M_cal(B) (f)$ simmetrica, per una (e quindi ogni) base.
  - Una matrice congruente a una simmetrica è simmetrica.
])

#voce("Risposta", [Una forma bilineare è simmetrica se scambiare i due argomenti non cambia il valore. In termini di matrice di Gram vuol dire $g_(i j) = g_(j i)$: la matrice è simmetrica. Basta verificarlo in una base, perché $P^T A P$ è simmetrica quando $A$ lo è.])

#enunciato[
  *Def. 5.6.* $f in "Bil"(V)$ è simmetrica se $f(v, w) = f(w, v)$ per ogni $v, w in V$. \
  *Prop. 5.7.* $f$ è simmetrica $<==>$ $M_cal(B) (f)$ è simmetrica per una (e quindi ogni) base $cal(B)$.
]

#voce("Dimostrazione", [
  + ($=>$) $a_(i j) = f(b_i, b_j) = f(b_j, b_i) = a_(j i)$.
  + ($<==$) Uno scalare è una matrice $1 times 1$, uguale al suo trasposto: $f(v, w) = x^T A y = (x^T A y)^T = y^T A^T x = y^T A x = f(w, v)$.
  + Ogni base: $(P^T A P)^T = P^T A^T P = P^T A P$.
])

#voce("Esempio", [$h(p, q) = p(0) q(0) + 3 p(1) q(1)$ è simmetrica, $G = pm(4, 3; 3, 3)$. $g(v, w) = v_1 w_2 - v_2 w_1$ non lo è: $g(e_1, e_2) = 1 != -1 = g(e_2, e_1)$.])

#esercizio([$f(v, w) = v_1 w_1 + 2 v_1 w_2 + 2 v_2 w_1$ su $RR^2$ è simmetrica?],
  [$G = pm(1, 2; 2, 0)$ è simmetrica: sì.])

#scaletta((
  [Definizione: $f(v, w) = f(w, v)$.],
  [Equivale a $G$ simmetrica.],
  [Dimostrazione nei due versi; trasposta di uno scalare.],
  [Basta una base: la congruenza conserva la simmetria.],
), seguito: (
  [Simmetrica e definita positiva: prodotto scalare (E.5).],
))

// ---------------- E.5 ----------------
#domanda("E.5", [Dare la definizione di prodotto scalare. Fornire un esempio e un controesempio.], breve: [Prodotto scalare],
  tipo: "Definizione", guida: "§17.3", note: "Def. 5.8", tempo: "2 min")

#voce("Temi", [
  - Su $V$ reale: forma bilineare simmetrica e definita positiva.
  - $ip(v, v) >= 0$ e $ip(v, v) = 0 <==> v = 0$.
  - Spazio euclideo $(V, ip(dot, dot))$.
  - Esempi: standard di $RR^n$, $tr(A^T B)$, $h$ sui polinomi.
])

#voce("Risposta", [Un prodotto scalare su uno spazio reale è una forma bilineare simmetrica definita positiva: il prodotto di un vettore con se stesso non è mai negativo ed è zero solo per il vettore nullo. Serve un campo ordinato per parlare di positività, e servono le radici quadrate per la norma: per questo si lavora su $RR$. Uno spazio con un prodotto scalare si chiama euclideo.])

#enunciato[*Def. 5.8.* Sia $V$ reale. Una forma bilineare simmetrica $f$ è un prodotto scalare se è definita positiva: $f(v, v) >= 0$ per ogni $v$ e $f(v, v) = 0 <==> v = 0$. $(V, ip(dot, dot))$ si chiama spazio euclideo.]

#voce("Esempio", [
  - Standard su $RR^n$: $ip(v, w) = v_1 w_1 + dots.c + v_n w_n$, $G = I$.
  - $G = pm(1, 1; 1, 2)$: $v^T G v = (x + y)^2 + y^2 >= 0$, zero solo per $v = 0$.
  - $ip(A, B) = tr(A^T B)$ su $cal(M)_RR (m, n)$; $h(p, p) = a^2 + 3(a + b)^2$ per $p = a + b t$.
])

#voce("Attenzione", [
  Controesempi:
  - $"diag"(-1, 1, 1, 1)$ su $RR^4$: simmetrica ma $f(e_1, e_1) = -1$.
  - $"diag"(1, 0)$: $f(e_2, e_2) = 0$ con $e_2 != 0$, solo semidefinita.
])

#esercizio([$f(v, w) = v_1 w_1 + 2 v_1 w_2 + 2 v_2 w_1 + v_2 w_2$ è un prodotto scalare?],
  [$f(v, v) = x^2 + 4 x y + y^2$; con $v = (1, -1)$ vale $1 - 4 + 1 = -2 < 0$: no.])

#scaletta((
  [Definizione: bilineare, simmetrica, definita positiva.],
  [Perché si lavora su $RR$.],
  [Spazio euclideo.],
  [Esempi: standard, $pm(1, 1; 1, 2)$, $tr(A^T B)$.],
  [Controesempi: $"diag"(-1, 1, 1, 1)$, $"diag"(1, 0)$.],
), seguito: (
  [Come si verifica la positività? Completando i quadrati, oppure con autovalori o minori di nord-ovest.],
))

// ---------------- E.6 ----------------
#domanda("E.6", [Dare la definizione di norma associata a un prodotto scalare. Fornire un esempio ed enunciare le sue proprietà.], breve: [Norma],
  tipo: "Definizione ed enunciato", guida: "§17.4", note: "Def. 5.9, Prop. 5.10", tempo: "2 min")

#voce("Temi", [
  - $norm(v) = sqrt(ip(v, v))$; versore: $norm(v) = 1$.
  - Proprietà: positività, omogeneità $norm(lambda v) = |lambda| norm(v)$, polarizzazione, triangolare.
  - Normalizzazione: $v \/ norm(v)$.
])

#voce("Risposta", [La norma di un vettore è la radice del prodotto scalare del vettore con se stesso: misura la lunghezza. È ben definita perché il prodotto scalare è definito positivo. È nulla solo per il vettore nullo, si comporta con il valore assoluto rispetto agli scalari, e soddisfa la disuguaglianza triangolare. Dividendo un vettore non nullo per la sua norma si ottiene un versore.])

#enunciato[
  *Def. 5.9.* $norm(v) := sqrt(ip(v, v))$. $v$ è un versore se $norm(v) = 1$. \
  *Prop. 5.10.* 1) $norm(v) >= 0$ e $norm(v) = 0 <==> v = 0$; 2) $norm(lambda v) = |lambda| norm(v)$; 3) $ip(v, w) = 1/2 (norm(v + w)^2 - norm(v)^2 - norm(w)^2)$. Inoltre (Lemma 5.12) $norm(v + w) <= norm(v) + norm(w)$.
]

#voce("Esempio", [In $RR^3$ standard: $norm((1, 2, 3)) = sqrt(14)$ e $(1, 2, 3)\/sqrt(14)$ è un versore. Con $h$ su $RR[t]_(<= 1)$: $norm(t)^2 = 0 + 3 = 3$, quindi $norm(t) = sqrt(3)$.])

#voce("Attenzione", [$norm(lambda v) = |lambda| norm(v)$, con il valore assoluto: $norm(-2 v) = 2 norm(v)$.])

#esercizio([Normalizza $v = (2, -1, 2)$.],
  [$norm(v) = sqrt(4 + 1 + 4) = 3$, versore $(2\/3, -1\/3, 2\/3)$.])

#scaletta((
  [Definizione: $norm(v) = sqrt(ip(v, v))$.],
  [Positività e omogeneità.],
  [Polarizzazione: dalla norma si recupera il prodotto scalare.],
  [Disuguaglianza triangolare.],
  [Esempio e versore.],
), seguito: (
  [Dimostra la polarizzazione: E.7. La triangolare: E.9.],
))

// ---------------- E.7 ----------------
#domanda("E.7", [Enunciare e dimostrare la formula di polarizzazione.], breve: [Formula di polarizzazione],
  tipo: "Enunciato e dimostrazione", guida: "§17.4, §17.20", note: "Prop. 5.10.3", tempo: "2 min")

#voce("Temi", [
  - $ip(v, w) = 1/2 (norm(v + w)^2 - norm(v)^2 - norm(w)^2)$.
  - Dimostrazione: sviluppo di $norm(v + w)^2$ con bilinearità e simmetria.
  - Significato: il prodotto scalare è determinato dalla norma.
  - Versione per le forme quadratiche: $f(v, w) = 1/2 (q(v + w) - q(v) - q(w))$.
])

#voce("Risposta", [Sviluppo il quadrato della norma della somma usando la bilinearità: escono $norm(v)^2$, $norm(w)^2$ e due volte $ip(v, w)$, perché per simmetria i due termini misti coincidono. Isolando $ip(v, w)$ ottengo la formula. Il senso è che conoscere le lunghezze basta per conoscere anche il prodotto scalare.])

#enunciato[*Prop. 5.10.3.* In uno spazio euclideo, per ogni $v, w$: $ip(v, w) = 1/2 (norm(v + w)^2 - norm(v)^2 - norm(w)^2)$.]

#voce("Dimostrazione", [
  + $norm(v + w)^2 = ip(v + w, v + w)$.
  + Bilinearità: $= ip(v, v) + ip(v, w) + ip(w, v) + ip(w, w)$.
  + Simmetria: $= norm(v)^2 + 2 ip(v, w) + norm(w)^2$.
  + Isolo $ip(v, w)$.
])

#voce("Esempio", [$v = (1, 2)$, $w = (3, 1)$: $norm(v + w)^2 = 16 + 9 = 25$, $norm(v)^2 = 5$, $norm(w)^2 = 10$; $1/2 (25 - 5 - 10) = 5 = 3 + 2$.])

#esercizio([Se $norm(v) = 3$, $norm(w) = 4$ e $norm(v + w) = 5$, quanto vale $ip(v, w)$?],
  [$1/2 (25 - 9 - 16) = 0$: sono ortogonali (Pitagora).])

#scaletta((
  [Enunciato.],
  [Sviluppo di $norm(v + w)^2$ per bilinearità.],
  [Simmetria: i termini misti si sommano.],
  [Isolo $ip(v, w)$; esempio numerico.],
), seguito: (
  [Conseguenze: Carnot e Pitagora (E.9).],
))

// ---------------- E.8 ----------------
#domanda("E.8", [Enunciare e dimostrare la disuguaglianza di Cauchy-Schwarz.], breve: [Cauchy-Schwarz],
  tipo: "Enunciato e dimostrazione", guida: "§17.5", note: "Teor. 5.11", tempo: "5 min")

#voce("Temi", [
  - Spazio euclideo $(V, ip(dot, dot))$ e norma $norm(v) = sqrt(ip(v, v))$.
  - Enunciato, con il caso di uguaglianza.
  - Vettore $u = v - (ip(v, w)\/norm(w)^2) w$ e positività di $norm(u)^2$.
  - Lettura geometrica come proiezione.
  - Conseguenze: angolo ben definito, disuguaglianza triangolare.
])

#voce("Risposta", [Tolgo a $v$ la sua componente lungo $w$. Il vettore che resta ha norma al quadrato non negativa, e sviluppando quella norma esce la disuguaglianza. L’uguaglianza vale quando non resta nulla, cioè quando $v$ è multiplo di $w$.])

#enunciato[
  *Teor. 5.11.* Sia $(V, ip(dot, dot))$ uno spazio euclideo. Per ogni $v, w in V$:
  $ abs(ip(v, w)) <= norm(v) dot norm(w), $
  con uguaglianza se e solo se $v$ e $w$ sono linearmente dipendenti.
]

#voce("Dimostrazione", [
  + Se $w = 0$ è banale. Da qui suppongo $w != 0$.
  + Pongo $u := v - display((ip(v, w))/(norm(w)^2)) w$, il resto della proiezione di $v$ su $w$.
  + Per bilinearità e simmetria: $norm(u)^2 = norm(v)^2 - display((ip(v, w)^2)/(norm(w)^2))$.
  + Da $norm(u)^2 >= 0$ segue $ip(v, w)^2 <= norm(v)^2 norm(w)^2$. Estraggo la radice.
  + Uguaglianza $<==>$ $u = 0$ $<==>$ $v$ multiplo di $w$.
])

#voce("Figura", grid(columns: (auto, 1fr), column-gutter: 14pt, align: horizon,
  piano(4.4, 3.1, s: 0.9, o: (0.8, 0.6), (
    segmento((-3, -1), (6, 2), grigio),
    freccia((0, 0), (3, 1), black),
    freccia((0, 0), (1, 2), blu),
    freccia((1.5, 0.5), (1, 2), grigio, spessore: 0.9pt, tratteggio: "dashed"),
    angolo-retto((1.5, 0.5), (3, 1), (-0.5, 1.5), grigio),
    scritta((3, 1), [$w$], dx: 0.0, dy: -0.05),
    scritta((1, 2), [$v$], colore: blu, dx: -0.3, dy: 0.0),
    scritta((1.25, 1.25), [$u$], colore: grigio, dx: 0.1, dy: 0.0),
  )),
  text(size: 9.5pt)[Con $v = (1, 2)$ e $w = (3, 1)$ la proiezione di $v$ su $w$ è $(1.5, 0.5)$ e il resto è $u = (-0.5, 1.5)$, ortogonale a $w$. La dimostrazione dice solo che $norm(u)^2 = 5 - 25\/10 = 2.5 >= 0$.],
))

#voce("Esempio", [Con $v = (1, 2, 3)$ e $w = (0, 1, -1)$: $abs(ip(v, w)) = 1 <= sqrt(14) dot sqrt(2) approx 5.29$. Il coseno $-1\/sqrt(28)$ sta in $[-1, 1]$ proprio grazie a Cauchy-Schwarz.])

#voce("Attenzione", [Refuso nelle note: «per ogni $v, w in RR^n$» va letto «per ogni $v, w in V$».])

#esercizio([Per quali $k$ i vettori $(1, k)$ e $(2, 4)$ danno l’uguaglianza, con il prodotto standard?],
  [Serve la dipendenza lineare: $det pm(1, 2; k, 4) = 4 - 2k = 0$, quindi $k = 2$. Controllo: $ip(v, w) = 10 = sqrt(5) dot sqrt(20)$.])

#scaletta((
  [Ambiente: spazio euclideo, $norm(v) = sqrt(ip(v, v))$.],
  [Enunciato e caso di uguaglianza.],
  [Caso $w = 0$, poi il vettore $u = v - (ip(v, w)\/norm(w)^2) w$, con il disegno.],
  [Conto: $norm(u)^2 = norm(v)^2 - ip(v, w)^2 \/ norm(w)^2 >= 0$.],
  [Uguaglianza $<==>$ $u = 0$.],
  [Conseguenze: $cos theta in [-1, 1]$ e disuguaglianza triangolare.],
), seguito: (
  [Perché proprio quel $u$? È ortogonale a $w$ (E.18).],
  [Dimostra la triangolare: $norm(v + w)^2 <= (norm(v) + norm(w))^2$ (E.9).],
))

// ---------------- E.9 ----------------
#domanda("E.9", [Enunciare la disuguaglianza triangolare e il teorema di Carnot.], breve: [Triangolare e Carnot],
  tipo: "Enunciato", guida: "§17.4–17.5", note: "Lemma 5.12, Prop. 5.14", tempo: "3 min")

#voce("Temi", [
  - Triangolare: $norm(v + w) <= norm(v) + norm(w)$.
  - Dimostrazione: polarizzazione e Cauchy-Schwarz.
  - Carnot: $norm(v + w)^2 = norm(v)^2 + norm(w)^2 + 2 norm(v) norm(w) cos theta$.
  - Pitagora: $ip(v, w) = 0 => norm(v + w)^2 = norm(v)^2 + norm(w)^2$.
])

#voce("Risposta", [La disuguaglianza triangolare dice che un lato del triangolo non supera la somma degli altri due. Si dimostra elevando al quadrato: $norm(v + w)^2 = norm(v)^2 + 2 ip(v, w) + norm(w)^2$, e per Cauchy-Schwarz $ip(v, w) <= norm(v) norm(w)$. Carnot è la stessa formula scritta con il coseno dell’angolo, e per vettori ortogonali diventa Pitagora.])

#enunciato[
  *Lemma 5.12.* $norm(v + w) <= norm(v) + norm(w)$. \
  *Prop. 5.14 (Carnot).* Per $v, w != 0$: $norm(v + w)^2 = norm(v)^2 + norm(w)^2 + 2 norm(v) norm(w) cos(theta_(v, w))$. In particolare, se $ip(v, w) = 0$: $norm(v + w)^2 = norm(v)^2 + norm(w)^2$ (Pitagora).
]

#voce("Dimostrazione", [
  + I due membri sono $>= 0$: basta confrontare i quadrati.
  + $norm(v + w)^2 = norm(v)^2 + norm(w)^2 + 2 ip(v, w) <= norm(v)^2 + norm(w)^2 + 2 norm(v) norm(w) = (norm(v) + norm(w))^2$.
  + Carnot: si sostituisce $ip(v, w) = norm(v) norm(w) cos theta$ nella prima uguaglianza.
])

#voce("Esempio", [$v = (3, 0)$, $w = (0, 4)$: ortogonali, $norm(v + w) = 5$ e $25 = 9 + 16$. Triangolare: $5 <= 3 + 4$.])

#voce("Attenzione", [Nella forma geometrica classica il teorema del coseno ha il segno meno: lì l’angolo è quello *fra i lati* del triangolo, opposto al lato $v + w$, cioè $pi - theta$.])

#esercizio([Quando vale l’uguaglianza nella triangolare?],
  [Quando $ip(v, w) = norm(v) norm(w)$: $v, w$ dipendenti e con lo stesso verso, cioè uno multiplo non negativo dell’altro.])

#scaletta((
  [Triangolare: enunciato.],
  [Dimostrazione: quadrati, polarizzazione, Cauchy-Schwarz.],
  [Carnot con il coseno.],
  [Pitagora come caso ortogonale.],
), seguito: (
  [Triangolare per la distanza: $d(v, w) <= d(v, u) + d(u, w)$ (E.19).],
))

// ---------------- E.10 ----------------
#domanda("E.10", [Dare la definizione di angolo fra due vettori. Fornire esempi.], breve: [Angolo fra due vettori],
  tipo: "Definizione", guida: "§17.4", note: "Def. 5.13", tempo: "2 min")

#voce("Temi", [
  - Per $v, w != 0$: $theta in [0, pi]$ con $cos theta = ip(v, w) \/ (norm(v) norm(w))$.
  - È ben definito grazie a Cauchy-Schwarz.
  - Il segno di $ip(v, w)$: acuto, retto, ottuso.
])

#voce("Risposta", [Per due vettori non nulli il rapporto $ip(v, w) \/ (norm(v) norm(w))$ sta fra $-1$ e $1$ per Cauchy-Schwarz, quindi è il coseno di un unico angolo in $[0, pi]$: quello è l’angolo fra $v$ e $w$. Ne segue $ip(v, w) = norm(v) norm(w) cos theta$, la formula vista nel corso di fisica. Prodotto positivo vuol dire angolo acuto, nullo retto, negativo ottuso.])

#enunciato[*Def. 5.13.* Per $v, w in V$ non nulli, l’angolo $theta_(v, w)$ è l’unico $theta in [0, pi]$ con $cos theta = display((ip(v, w))/(norm(v) norm(w)))$.]

#voce("Esempio", [
  - $v = (2, 1)$, $w = (1, 3)$: $cos theta = 5 \/ (sqrt(5) sqrt(10)) = 1\/sqrt(2)$, $theta = pi\/4$.
  - Dalle note: $v = (1, 2, 3)$, $w = (0, 1, -1)$: $cos theta = -1\/sqrt(28)$, ottuso.
  - Con $h$ su $RR[t]_(<= 1)$: $t$ e $1 - t$ formano un angolo $pi\/2$, perché $h(t, 1 - t) = 0 + 3 dot 1 dot 0 = 0$.
])

#voce("Attenzione", [L’angolo dipende dal prodotto scalare: con un prodotto non standard, vettori perpendicolari «a occhio» possono non essere ortogonali.])

#esercizio([Angolo fra $(1, 0, 1)$ e $(0, 1, 1)$.],
  [$cos theta = 1 \/ (sqrt(2) sqrt(2)) = 1\/2$: $theta = pi\/3$.])

#scaletta((
  [Cauchy-Schwarz: il rapporto sta in $[-1, 1]$.],
  [Definizione di $theta in [0, pi]$.],
  [Formula $ip(v, w) = norm(v) norm(w) cos theta$.],
  [Segno del prodotto e tipo di angolo.],
  [Esempi.],
), seguito: (
  [Angolo retto: vettori ortogonali (E.11).],
))

// ---------------- E.11 ----------------
#domanda("E.11", [Dare la definizione di angolo fra due vettori e la definizione di vettori ortogonali.], breve: [Angolo e vettori ortogonali],
  tipo: "Definizione", guida: "§17.4, §17.6", note: "Def. 5.13, Def. 5.15", tempo: "2 min")

#voce("Temi", [
  - Angolo: vedi E.10.
  - Ortogonali: $ip(v, w) = 0$, cioè angolo $pi\/2$ se non nulli.
  - $0$ è ortogonale a tutto ed è l’unico vettore ortogonale a se stesso.
  - Sottospazi ortogonali: ogni vettore dell’uno con ogni vettore dell’altro.
])

#voce("Risposta", [L’angolo è definito come in E.10. Due vettori sono ortogonali se il loro prodotto scalare è nullo: per vettori non nulli vuol dire angolo retto. Il vettore nullo è ortogonale a ogni vettore, ed è l’unico ortogonale a se stesso perché il prodotto scalare è definito positivo. Due sottospazi sono ortogonali se ogni vettore del primo è ortogonale a ogni vettore del secondo.])

#enunciato[*Def. 5.15.* $v, w in V$ sono ortogonali, $v perp w$, se $ip(v, w) = 0$. $U, W lt.tri V$ sono ortogonali se $ip(u, w) = 0$ per ogni $u in U$, $w in W$.]

#voce("Esempio", [$(1, 2) perp (-2, 1)$. Con $h$ su $RR[t]_(<= 1)$: i vettori ortogonali a $1 - t$ formano $"Span"(t)$.])

#voce("Attenzione", [Vettori ortogonali e non nulli sono linearmente indipendenti; il viceversa è falso: $(1, 0), (1, 1)$ sono indipendenti e non ortogonali.])

#esercizio([Trova i vettori di $RR^2$ ortogonali a $(3, 4)$.],
  [$3x + 4y = 0$: $"Span"((4, -3))$.])

#scaletta((
  [Angolo come in E.10.],
  [Ortogonali: $ip(v, w) = 0$.],
  [$0$ è ortogonale a tutto; $v perp v <==> v = 0$.],
  [Sottospazi ortogonali.],
), seguito: (
  [Indipendenza dei vettori ortogonali non nulli: E.13.],
))

// ---------------- E.12 ----------------
#domanda("E.12", [Dare la definizione di sottospazi (affini) ortogonali. Fornire esempi e controesempi.], breve: [Sottospazi affini ortogonali],
  tipo: "Definizione", guida: "§17.6", note: "Def. 5.15, Def. 5.16", tempo: "2 min")

#voce("Temi", [
  - Sottospazi vettoriali ortogonali: ogni coppia di vettori ha prodotto nullo.
  - Affini: ortogonali se lo sono le giaciture.
  - In $RR^3$: vettore normale $(alpha, beta, gamma)$ di un piano $alpha x + beta y + gamma z = delta$.
  - Due piani di $RR^3$ non sono mai ortogonali in questo senso.
])

#voce("Risposta", [Due sottospazi affini sono ortogonali quando le loro giaciture sono sottospazi vettoriali ortogonali. In $RR^3$ una retta è ortogonale a un piano se la sua direzione è un multiplo del vettore normale del piano. Due piani di $RR^3$ invece non sono mai ortogonali secondo questa definizione: due giaciture di dimensione $2$ ortogonali sarebbero in somma diretta, e $2 + 2 > 3$.])

#enunciato[*Def. 5.16.* Due sottospazi affini $S_1, S_2$ di uno spazio euclideo sono ortogonali se le loro giaciture sono sottospazi vettoriali ortogonali.]

#voce("Esempio", [
  - Dalle note: la retta con direzione $(1, -1, 1)$ è ortogonale a ogni piano $x - y + z = d$.
  - Il piano $x - 2y + 5z = 20$ è ortogonale a ogni retta con direzione $(1, -2, 5)$.
])

#voce("Attenzione", [Controesempio: i piani $x = 0$ e $y = 0$ sono «perpendicolari» nel linguaggio comune, ma non ortogonali secondo la Def. 5.16: entrambe le giaciture contengono $e_3$, e $ip(e_3, e_3) = 1 != 0$.])

#esercizio([La retta $(1, 0, 0) + t (2, 1, 0)$ è ortogonale al piano $2x + y = 3$?],
  [La direzione $(2, 1, 0)$ è il vettore normale del piano: sì.])

#scaletta((
  [Sottospazi vettoriali ortogonali.],
  [Affini: si guardano le giaciture.],
  [Retta-piano: direzione parallela al vettore normale.],
  [Controesempio: due piani «perpendicolari» non sono ortogonali.],
), seguito: (
  [Il vettore normale genera il complemento ortogonale della giacitura (E.16).],
))

// ---------------- E.13 ----------------
#domanda("E.13", [Dare la definizione di base ortogonale e base ortonormale. Fornire esempi e controesempi.], breve: [Basi ortogonali e ortonormali],
  tipo: "Definizione", guida: "§17.6", note: "Def. 5.17", tempo: "2 min")

#voce("Temi", [
  - Ortogonale: $ip(b_i, b_j) = 0$ per $i != j$. Ortonormale: in più $norm(b_i) = 1$.
  - Vettori ortogonali non nulli sono indipendenti.
  - In base ortonormale la matrice di Gram è $I$ e il prodotto scalare diventa quello standard sulle coordinate.
])

#voce("Risposta", [Una base è ortogonale se i suoi vettori sono a due a due ortogonali, ortonormale se in più hanno tutti norma $1$. La matrice di Gram di una base ortogonale è diagonale, di una ortonormale è l’identità: in quella base il prodotto scalare si calcola come quello standard sulle coordinate. Da una base ortogonale si passa a una ortonormale dividendo ogni vettore per la sua norma.])

#enunciato[*Def. 5.17.* Una base $cal(B) = \{b_1, dots, b_p\}$ di $W$ è ortogonale se $ip(b_i, b_j) = 0$ per $i != j$; è ortonormale se inoltre $norm(b_i) = 1$ per ogni $i$.]

#voce("Esempio", [
  - La base canonica di $RR^n$ è ortonormale per il prodotto standard.
  - $(1, 1), (1, -1)$ è ortogonale ma non ortonormale; ortonormale: $(1, 1)\/sqrt(2), (1, -1)\/sqrt(2)$.
  - Dalle note: $\{t, 1 - t\}$ è ortogonale per $h$; $norm(t)^2 = 3$, $norm(1 - t)^2 = 1$, quindi $\{t\/sqrt(3), 1 - t\}$ è ortonormale.
])

#voce("Attenzione", [Controesempio: $(1, 0), (1, 1)$ è una base di $RR^2$ ma non ortogonale. La stessa base può essere ortogonale per un prodotto scalare e non per un altro.])

#esercizio([Dimostra che vettori ortogonali non nulli sono indipendenti.],
  [Da $sum lambda_i v_i = 0$, facendo il prodotto con $v_j$: $lambda_j norm(v_j)^2 = 0$, quindi $lambda_j = 0$.])

#scaletta((
  [Ortogonale: prodotti a due a due nulli.],
  [Ortonormale: in più norma $1$.],
  [Gram diagonale o identità.],
  [Esempi: canonica, $(1, 1), (1, -1)$, $\{t, 1 - t\}$.],
  [Normalizzazione.],
), seguito: (
  [Esistono sempre? Sì, con Gram-Schmidt (E.15).],
))

// ---------------- E.14 ----------------
#domanda("E.14", [Enunciare e dimostrare il teorema per determinare le coordinate di un vettore rispetto ad una base ortogonale.], breve: [Coordinate in base ortogonale],
  tipo: "Enunciato e dimostrazione", guida: "§17.6", note: "Teor. 5.18, Def. 5.19", tempo: "3 min")

#voce("Temi", [
  - $v = sum_j display((ip(v, b_j))/(norm(b_j)^2)) b_j$; in base ortonormale $v = sum ip(v, b_j) b_j$.
  - Coefficienti di Fourier.
  - Dimostrazione: prodotto scalare con $b_j$.
])

#voce("Risposta", [In una base ortogonale le coordinate si trovano senza risolvere sistemi. Scrivo $v = sum lambda_i b_i$ e faccio il prodotto scalare con $b_j$: per l’ortogonalità sopravvive solo il termine $lambda_j norm(b_j)^2$, quindi $lambda_j = ip(v, b_j) \/ norm(b_j)^2$. In una base ortonormale il denominatore è $1$.])

#enunciato[*Teor. 5.18.* Se $\{b_1, dots, b_p\}$ è una base ortogonale di $W$, per ogni $v in W$: $v = sum_(j = 1)^p display((ip(v, b_j))/(norm(b_j)^2)) b_j$. Se è ortonormale: $v = sum_j ip(v, b_j) b_j$. I coefficienti si chiamano coefficienti di Fourier (Def. 5.19).]

#voce("Dimostrazione", [
  + $v = sum_i lambda_i b_i$ (coordinate uniche).
  + $ip(v, b_j) = sum_i lambda_i ip(b_i, b_j) = lambda_j ip(b_j, b_j)$, perché gli altri termini sono nulli.
  + $b_j != 0$, quindi $lambda_j = ip(v, b_j) \/ norm(b_j)^2$.
])

#voce("Esempio", [Dalle note: base ortogonale $(1, -2), (2, 1)$, $v = (4, 3)$. $lambda_1 = (4 - 6)\/5 = -2\/5$, $lambda_2 = (8 + 3)\/5 = 11\/5$. Controllo: $-2\/5 (1, -2) + 11\/5 (2, 1) = (4, 3)$.])

#voce("Attenzione", [La formula vale solo per basi ortogonali. Con una base qualsiasi si risolve il sistema.])

#esercizio([Coordinate di $(3, 1)$ nella base ortogonale $(1, 1), (1, -1)$.],
  [$lambda_1 = 4\/2 = 2$, $lambda_2 = 2\/2 = 1$: $(3, 1) = 2 (1, 1) + 1 (1, -1)$.])

#scaletta((
  [Enunciato: coefficienti $ip(v, b_j) \/ norm(b_j)^2$.],
  [Dimostrazione: prodotto con $b_j$, sopravvive un termine.],
  [Caso ortonormale: $ip(v, b_j)$.],
  [Esempio delle note.],
), seguito: (
  [La stessa formula su $v in.not W$ dà la proiezione ortogonale (E.18).],
))

// ---------------- E.15 ----------------
#domanda("E.15", [Enunciare il teorema di ortonormalizzazione di Gram-Schmidt e spiegare l’algoritmo di ortonormalizzazione di Gram-Schmidt.], breve: [Gram-Schmidt],
  tipo: "Enunciato e algoritmo", guida: "§17.7", note: "Teor. 5.20", tempo: "4 min")

#voce("Temi", [
  - Da una base $b_1, dots, b_p$ di $W$: base ortogonale $c_j$ e ortonormale $d_j$.
  - $"Span"(b_1, dots, b_j) = "Span"(c_1, dots, c_j)$ per ogni $j$.
  - $c_1 = b_1$, $c_j = b_j - sum_(k < j) display((ip(b_j, c_k))/(norm(c_k)^2)) c_k$, $d_j = c_j \/ norm(c_j)$.
  - Significato: a ogni passo si toglie la proiezione sui vettori già costruiti.
])

#voce("Risposta", [Gram-Schmidt trasforma una base qualsiasi di un sottospazio in una base ortonormale, senza cambiare lo span dei primi $j$ vettori a ogni passo. Tengo il primo vettore; a ogni nuovo vettore tolgo le sue proiezioni sui vettori ortogonali già costruiti, così il resto è ortogonale a tutti loro. Alla fine divido ogni vettore per la sua norma. In particolare ogni sottospazio ha una base ortonormale.])

#enunciato[*Teor. 5.20.* Sia $cal(B) = \{b_1, dots, b_p\}$ base di $W lt.tri V$. Esistono una base ortogonale $cal(C) = \{c_1, dots, c_p\}$ e una ortonormale $cal(D) = \{d_1, dots, d_p\}$ di $W$ con $"Span"(b_1, dots, b_j) = "Span"(c_1, dots, c_j) = "Span"(d_1, dots, d_j)$ per ogni $j$.]

#voce("Dimostrazione", [
  + $c_1 := b_1$; $c_j := b_j - sum_(k = 1)^(j - 1) display((ip(b_j, c_k))/(norm(c_k)^2)) c_k$; $d_j := c_j \/ norm(c_j)$.
  + Span: $c_j$ è $b_j$ più una combinazione di $c_1, dots, c_(j - 1)$, che per induzione hanno lo stesso span di $b_1, dots, b_(j - 1)$.
  + Ortogonalità: $ip(c_j, c_i) = ip(b_j, c_i) - display((ip(b_j, c_i))/(norm(c_i)^2)) norm(c_i)^2 = 0$ per $i < j$.
])

#voce("Esempio", [
  Dalla guida: $b_1 = (1, 1, 0)$, $b_2 = (1, 0, 1)$. $c_1 = b_1$; $ip(b_2, c_1)\/norm(c_1)^2 = 1\/2$; $c_2 = (1, 0, 1) - 1/2 (1, 1, 0) = (1\/2, -1\/2, 1)$.
  $ d_1 = 1/sqrt(2) (1, 1, 0), quad d_2 = 1/sqrt(6) (1, -1, 2). $
])

#voce("Attenzione", [Si divide per $norm(c_k)^2$, non per $norm(c_k)$. Alla fine bisogna ancora normalizzare: i $c_j$ sono solo ortogonali.])

#esercizio([Applica Gram-Schmidt a $b_1 = (1, 2)$, $b_2 = (3, 1)$.],
  [$c_2 = (3, 1) - (5\/5)(1, 2) = (2, -1)$; $ip(c_1, c_2) = 0$. $d_1 = (1, 2)\/sqrt(5)$, $d_2 = (2, -1)\/sqrt(5)$.])

#scaletta((
  [Enunciato: base ortogonale e ortonormale con gli stessi span parziali.],
  [Formula ricorsiva per $c_j$.],
  [Idea: si tolgono le proiezioni sui vettori precedenti.],
  [Verifica dell’ortogonalità.],
  [Normalizzazione ed esempio.],
), seguito: (
  [Ogni base ortonormale di $W$ si completa a base ortonormale di $V$.],
))

// ---------------- E.16 ----------------
#domanda("E.16", [Dare la definizione di complemento ortogonale. Fornire esempi.], breve: [Complemento ortogonale],
  tipo: "Definizione", guida: "§17.8", note: "Def. 5.21", tempo: "2 min")

#voce("Temi", [
  - $W^perp = {v in V : ip(v, w) = 0 space forall w in W}$, sottospazio.
  - Basta imporre l’ortogonalità ai generatori di $W$.
  - In $RR^n$ standard: $W = ker A => W^perp = "Rig"(A)$; $W = "Span"(v_i) => W^perp = ker(v_1^T; dots; v_p^T)$.
])

#voce("Risposta", [Il complemento ortogonale di $W$ è l’insieme dei vettori ortogonali a tutti i vettori di $W$. È un sottospazio, e per calcolarlo basta imporre l’ortogonalità ai generatori di $W$. In $RR^n$ con il prodotto standard: se $W$ è dato da equazioni, $W^perp$ è generato dai coefficienti; se $W$ è dato da generatori, $W^perp$ si trova risolvendo il sistema che li ha come righe.])

#enunciato[*Def. 5.21.* Se $W lt.tri V$, il complemento ortogonale è $W^perp := {v in V : ip(v, w) = 0 "per ogni" w in W}$.]

#voce("Esempio", [
  - $W = "Span"((1, 1, 1))$: $W^perp = {x + y + z = 0} = "Span"((-1, 1, 0), (-1, 0, 1))$.
  - $K = {x + 2y + 3z = 0, 4x + 5y + 6z = 0}$: $K^perp = "Span"((1, 2, 3), (4, 5, 6))$.
])

#voce("Attenzione", [Con un prodotto non standard si usa la matrice di Gram: $v in W^perp <==> [w_i]^T G [v] = 0$ per ogni generatore $w_i$.])

#esercizio([Complemento ortogonale di $W = {x - y = 0}$ in $RR^2$.],
  [$W = "Span"((1, 1))$, quindi $W^perp = "Span"((1, -1))$: i coefficienti dell’equazione.])

#scaletta((
  [Definizione: ortogonali a tutto $W$.],
  [È un sottospazio; basta controllare i generatori.],
  [In $RR^n$: equazioni $<->$ generatori scambiano ruolo.],
  [Esempi.],
), seguito: (
  [$V = W ⊕ W^perp$: E.17.],
))

// ---------------- E.17 ----------------
#domanda("E.17", [Dimostrare che un sottospazio e il suo ortogonale sono in somma diretta e questa è isomorfa allo spazio ambiente.], breve: [$V = W ⊕ W^perp$],
  tipo: "Dimostrazione", guida: "§17.8", note: "Prop. 5.22", tempo: "3–4 min")

#voce("Temi", [
  - $W inter W^perp = \{0\}$: $ip(u, u) = 0 => u = 0$.
  - $W + W^perp = V$: $v = w + (v - w)$ con $w$ proiezione.
  - $dim W + dim W^perp = dim V$.
])

#voce("Risposta", [Prima la somma è diretta: un vettore in $W$ e in $W^perp$ è ortogonale a se stesso, quindi nullo. Poi la somma è tutto $V$: dato $v$, con una base ortogonale di $W$ costruisco $w = sum (ip(v, b_i)\/norm(b_i)^2) b_i$, che sta in $W$, e verifico che $v - w$ è ortogonale a ogni $b_i$. Quindi $V = W ⊕ W^perp$: la somma diretta non è solo isomorfa, coincide con $V$.])

#enunciato[*Prop. 5.22.* Se $W lt.tri V$ spazio euclideo, allora $V = W ⊕ W^perp$; in particolare $dim W + dim W^perp = dim V$.]

#voce("Dimostrazione", [
  + $u in W inter W^perp$: $ip(u, u) = 0$, quindi $u = 0$.
  + Sia $\{b_1, dots, b_p\}$ base ortogonale di $W$ (Gram-Schmidt) e $w := sum_i display((ip(v, b_i))/(norm(b_i)^2)) b_i in W$.
  + $ip(v - w, b_j) = ip(v, b_j) - display((ip(v, b_j))/(norm(b_j)^2)) norm(b_j)^2 = 0$, quindi $v - w in W^perp$.
  + $v = w + (v - w) in W + W^perp$.
])

#voce("Esempio", [$W = "Span"((1, 1, 1))$ in $RR^3$: $dim W^perp = 2$, e $1 + 2 = 3$. $(1, 2, 3) = (2, 2, 2) + (-1, 0, 1)$ con il secondo in $W^perp$.])

#voce("Attenzione", [Il testo della domanda dice «isomorfa»: in realtà $W ⊕ W^perp$ è proprio uguale a $V$, e quindi anche isomorfo.])

#esercizio([Dimostra che $(W^perp)^perp = W$.],
  [$W subset.eq (W^perp)^perp$ per definizione; le dimensioni sono $dim V - (dim V - dim W) = dim W$.])

#scaletta((
  [Enunciato.],
  [Intersezione banale: $ip(u, u) = 0$.],
  [Somma totale: $w$ con la formula di Fourier.],
  [Verifica $v - w perp W$.],
  [Conseguenza sulle dimensioni.],
), seguito: (
  [Quel $w$ è la proiezione ortogonale (E.18).],
))

// ---------------- E.18 ----------------
#domanda("E.18", [Dare la definizione di proiezione ortogonale su un sottospazio vettoriale e spiegarne alcune proprietà.], breve: [Proiezione ortogonale],
  tipo: "Definizione", guida: "§17.9–17.11", note: "Def. 5.23, Teor. 5.24", tempo: "3–4 min")

#voce("Temi", [
  - $pi_W (v) = sum_i display((ip(v, b_i))/(norm(b_i)^2)) b_i$ con base ortogonale di $W$.
  - Proprietà: $pi_W (v) in W$; $pi_W (u) = u <==> u in W$, $pi_W^2 = pi_W$; $v - pi_W (v) in W^perp$.
  - $ker pi_W = W^perp$, $pi_(W^perp) = id - pi_W$.
  - Miglior approssimazione: $d(v, pi_W (v)) < d(v, w)$ per $w != pi_W (v)$.
  - Matrice: $sum d_i d_i^T$ con base ortonormale.
])

#voce("Risposta", [Ogni $v$ si scrive in modo unico come un pezzo in $W$ più un pezzo ortogonale a $W$: la proiezione ortogonale è il pezzo in $W$. Con una base ortogonale di $W$ si calcola con i coefficienti di Fourier. È un endomorfismo che fissa $W$, manda $W^perp$ in zero e ha $pi^2 = pi$. Soprattutto, $pi_W (v)$ è il punto di $W$ più vicino a $v$: per Pitagora ogni altro punto è più lontano.])

#enunciato[*Def. 5.23.* Se $\{b_1, dots, b_p\}$ è una base ortogonale di $W$: $pi_W (v) := sum_(i = 1)^p display((ip(v, b_i))/(norm(b_i)^2)) b_i$. Proprietà: 1) $pi_W (v) in W$; 2) $pi_W (u) = u <==> u in W$, quindi $pi_W compose pi_W = pi_W$; 3) $v - pi_W (v) in W^perp$.]

#voce("Figura", grid(columns: (auto, 1fr), column-gutter: 14pt, align: horizon,
  piano(4.2, 3, s: 0.85, o: (1.2, 0.8), (
    segmento((-3, -3), (4, 4), grigio),
    freccia((0, 0), (2, 0), blu),
    freccia((0, 0), (1, 1), black),
    segmento((2, 0), (1, 1), grigio, tratteggio: "dashed"),
    angolo-retto((1, 1), (1, -1), (-1, -1), grigio),
    scritta((2, 0), [$v$], colore: blu, dx: 0.05, dy: -0.05),
    scritta((1, 1), [$pi(v)$], dx: -0.75, dy: 0.15),
    scritta((2.6, 2.6), [$W$], colore: grigio, dx: 0.1, dy: -0.2),
  )),
  text(size: 9.5pt)[Dalla guida: $W = "Span"((1, 1))$, $v = (2, 0)$. $pi_W (v) = (2\/2)(1, 1) = (1, 1)$ e il resto $(1, -1)$ è ortogonale a $W$: $d(v, W) = sqrt(2)$.],
))

#voce("Esempio", [Dalle note: $v = (2, 3, 0)$, $H = "Span"((1, 0, 1), (0, 1, 0))$ con base ortogonale: $pi_H (v) = (2\/2)(1, 0, 1) + (3\/1)(0, 1, 0) = (1, 3, 1)$. Resto $(1, 0, -1)$, ortogonale ai due generatori.])

#voce("Attenzione", [La formula richiede una base *ortogonale* di $W$; altrimenti prima Gram-Schmidt. Errore tipico: dimenticare di dividere per $norm(b_i)^2$.])

#esercizio([Matrice della proiezione su $W = "Span"((1, 1, 0))$ in $RR^3$.],
  [$d = (1, 1, 0)\/sqrt(2)$, $P = d d^T = 1/2 pm(1, 1, 0; 1, 1, 0; 0, 0, 0)$. Controlli: $P^T = P$, $P^2 = P$.])

#scaletta((
  [Decomposizione $v = w + u$ con $w in W$, $u in W^perp$.],
  [Formula con base ortogonale.],
  [Tre proprietà: in $W$, idempotente, resto in $W^perp$.],
  [Miglior approssimazione per Pitagora.],
  [Esempio e matrice $d d^T$.],
), seguito: (
  [È diagonalizzabile? Sì: autovalori $1$ su $W$ e $0$ su $W^perp$; è simmetrica.],
))

// ---------------- E.19 ----------------
#domanda("E.19", [Dare la definizione di distanza tra due punti ed enunciarne le proprietà.], breve: [Distanza tra punti],
  tipo: "Definizione", guida: "§17.4", note: "§5.2.1, Def. 5.27", tempo: "1–2 min")

#voce("Temi", [
  - $d(P, Q) = norm(P - Q)$.
  - Proprietà: positività, simmetria, disuguaglianza triangolare.
])

#voce("Risposta", [La distanza tra due punti di uno spazio euclideo è la norma della loro differenza. Eredita le proprietà della norma: è sempre non negativa e nulla solo se i punti coincidono, è simmetrica, e soddisfa la disuguaglianza triangolare, che viene da quella della norma applicata a $(P - R) + (R - Q)$.])

#enunciato[*Def. 5.27.* $d(P, Q) = norm(P - Q)$. Proprietà: $d(P, Q) >= 0$ e $d(P, Q) = 0 <==> P = Q$; $d(P, Q) = d(Q, P)$; $d(P, Q) <= d(P, R) + d(R, Q)$.]

#voce("Esempio", [$d((1, 2), (4, 6)) = norm((-3, -4)) = 5$.])

#esercizio([Dimostra la disuguaglianza triangolare per $d$.],
  [$d(P, Q) = norm((P - R) + (R - Q)) <= norm(P - R) + norm(R - Q)$ (Lemma 5.12).])

#scaletta((
  [Definizione: norma della differenza.],
  [Positività, simmetria, triangolare.],
  [Esempio numerico.],
), seguito: (
  [Distanza tra insiemi: E.20.],
))

// ---------------- E.20 ----------------
#domanda("E.20", [Dare la definizione di distanza tra due sottospazi affini, e spiegare come calcolarla.], breve: [Distanza tra sottospazi affini],
  tipo: "Definizione ed enunciato", guida: "§17.13", note: "Def. 5.27, Prop. 5.28", tempo: "3 min")

#voce("Temi", [
  - $d(S_1, S_2) = inf{d(P, Q) : P in S_1, Q in S_2}$, ed è un minimo.
  - $d(S_1, S_2) = norm(pi_(W^perp) (P_2 - P_1))$ con $W = S_(1, 0) + S_(2, 0)$.
  - Si usa la *somma* delle giaciture.
  - Se si intersecano la distanza è $0$.
])

#voce("Risposta", [La distanza tra due sottospazi affini è il minimo delle distanze tra un punto del primo e uno del secondo. Scrivo i punti come $P_1 + v_1$ e $P_2 + v_2$: la loro differenza è $P_2 - P_1$ meno un vettore della somma delle giaciture $W$. Quindi cerco il vettore di $W$ più vicino a $P_2 - P_1$, cioè la proiezione, e la distanza è la norma della componente ortogonale.])

#enunciato[*Prop. 5.28.* Se $S_1 = P_1 + S_(1, 0)$ e $S_2 = P_2 + S_(2, 0)$, allora $d(S_1, S_2) = norm(pi_(W^perp) (P_2 - P_1))$, dove $W = S_(1, 0) + S_(2, 0)$.]

#voce("Esempio", [Rette $l_1 = t (1, 0, 0)$ e $l_2 = (0, 1, 0) + s (0, 0, 1)$ (sghembe): $W = "Span"(e_1, e_3)$, $W^perp = "Span"(e_2)$, $P_2 - P_1 = (0, 1, 0)$. Distanza $1$.])

#voce("Attenzione", [Si usa la somma $S_(1, 0) + S_(2, 0)$ e non l’intersezione.])

#esercizio([Distanza tra le rette parallele $y = 0$ e $y = 3$ in $RR^2$.],
  [$W = "Span"(e_1)$, $W^perp = "Span"(e_2)$, $P_2 - P_1 = (0, 3)$: distanza $3$.])

#scaletta((
  [Definizione come minimo delle distanze.],
  [Riduzione: $P_2 - P_1$ meno un vettore di $W$.],
  [Formula con $pi_(W^perp)$, $W$ somma delle giaciture.],
  [Esempio delle rette sghembe.],
), seguito: (
  [Caso punto-iperpiano: E.21.],
))

// ---------------- E.21 ----------------
#domanda("E.21", [Enunciare una formula per la distanza di un punto da un iperpiano. Fornire un esempio.], breve: [Distanza punto-iperpiano],
  tipo: "Enunciato", guida: "§17.13", note: "Cor. 5.29", tempo: "2 min")

#voce("Temi", [
  - $d(P, pi) = display((|a_1 y_1 + dots.c + a_n y_n - b|)/(norm(a)))$ per $pi : a^T x = b$.
  - Derivazione: proiezione di $P - Q$ sulla retta normale $"Span"(a)$.
  - Al denominatore la norma, non la norma al quadrato.
])

#voce("Risposta", [Per un iperpiano $a^T x = b$ la giacitura ha come complemento ortogonale la retta generata dal vettore normale $a$. Prendo un punto $Q$ del piano: la distanza è la norma della proiezione di $P - Q$ su $"Span"(a)$, cioè $|ip(P - Q, a)| \/ norm(a)$. Siccome $a^T Q = b$, il numeratore diventa $|a^T P - b|$.])

#enunciato[*Cor. 5.29.* In $RR^n$ standard, per $pi = {a_1 x_1 + dots.c + a_n x_n = b}$ e $P = (y_1, dots, y_n)$: $d(P, pi) = display((|a_1 y_1 + dots.c + a_n y_n - b|)/(sqrt(a_1^2 + dots.c + a_n^2)))$.]

#voce("Dimostrazione", [
  + $Q in pi$: $a^T Q = b$. La giacitura di $P$ è $\{0\}$, quella di $pi$ ha complemento $"Span"(a)$.
  + $norm(pi_("Span"(a)) (P - Q)) = |ip(P - Q, a)| \/ norm(a) = |a^T P - b| \/ norm(a)$.
])

#voce("Esempio", [Dalla guida: $P = (1, 2, 3)$, $pi : x - 3y + z = 10$. $|1 - 6 + 3 - 10| = 12$, $norm(a) = sqrt(11)$: $d = 12\/sqrt(11)$.])

#esercizio([Distanza di $(1, 1)$ dalla retta $3x + 4y = 2$ in $RR^2$.],
  [$|3 + 4 - 2| \/ 5 = 1$.])

#scaletta((
  [Formula $|a^T P - b| \/ norm(a)$.],
  [Vettore normale e retta $"Span"(a)$.],
  [Proiezione di $P - Q$ e $a^T Q = b$.],
  [Esempio della guida.],
), seguito: (
  [Il punto di $pi$ più vicino: $P - display((a^T P - b)/(norm(a)^2)) a$.],
))
