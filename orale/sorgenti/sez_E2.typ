// Sezione E, domande E.22 – E.39.
#import "orale_comune.typ": *

// ---------------- E.22 ----------------
#domanda("E.22", [Dare la definizione di matrice ortogonale. Fornire esempi e controesempi.], breve: [Matrice ortogonale],
  tipo: "Definizione", guida: "§17.14", note: "Def. 5.30", tempo: "2 min")

#voce("Temi", [
  - $A in cal(M)_RR (n)$ ortogonale se $A^T = A^(-1)$, cioè $A^T A = I$.
  - $O(n)$ è chiuso per prodotto, inversa e trasposta.
  - $det A = plus.minus 1$.
  - Colonne: base ortonormale (E.23).
])

#voce("Risposta", [Una matrice reale quadrata è ortogonale se la sua trasposta è la sua inversa. Prodotti, inverse e trasposte di matrici ortogonali sono ortogonali. Il determinante vale $plus.minus 1$, perché $1 = det(A A^T) = det(A)^2$. Equivale a chiedere che le colonne siano una base ortonormale di $RR^n$; geometricamente sono le trasformazioni che conservano lunghezze e angoli.])

#enunciato[*Def. 5.30.* $A in cal(M)_RR (n)$ è ortogonale se $A^T = A^(-1)$. $O(n) := {A in cal(M)_RR (n) : A^T A = I_n}$. Se $A in O(n)$, allora $det A = plus.minus 1$.]

#voce("Esempio", [
  - Rotazione $R_theta = pm(cos theta, -sin theta; sin theta, cos theta)$, $det = 1$.
  - Riflessione $pm(1, 0; 0, -1)$, $det = -1$; matrici di permutazione.
  - $1/sqrt(2) pm(1, 1; 1, -1)$.
])

#voce("Attenzione", [
  Controesempi:
  - $pm(1, 1; 1, -1)$: colonne ortogonali ma di norma $sqrt(2)$, $A^T A = 2 I$.
  - $pm(1, 1; 0, 1)$: $det = 1$ ma $A^T A = pm(1, 1; 1, 2) != I$. Il determinante $plus.minus 1$ non basta.
])

#esercizio([Per quali $a, b$ la matrice $pm(a, b; -b, a)$ è ortogonale?],
  [$A^T A = (a^2 + b^2) I$: serve $a^2 + b^2 = 1$.])

#scaletta((
  [Definizione: $A^T = A^(-1)$.],
  [Proprietà: $O(n)$ chiuso per prodotto e inversa; $det = plus.minus 1$.],
  [Esempi: rotazioni, riflessioni.],
  [Controesempi: colonne non normalizzate; $det = 1$ non basta.],
), seguito: (
  [Colonne ortonormali: E.23. Classificazione in dimensione $2$: E.24.],
))

// ---------------- E.23 ----------------
#domanda("E.23", [Dimostrare che una matrice è ortogonale se e solo se le sue colonne formano una base ortonormale.], breve: [Ortogonale e colonne ortonormali],
  tipo: "Dimostrazione", guida: "§17.14", note: "Lemma 5.31, Lemma 5.32", tempo: "2–3 min")

#voce("Temi", [
  - $A^T A = I$ si legge entrata per entrata: $(A^T A)_(i j) = ip(c_i, c_j)$.
  - Quindi $A^T A = I$ $<==>$ $ip(c_i, c_j) = delta_(i j)$.
  - Conseguenza: il cambio di base fra basi ortonormali è ortogonale (Lemma 5.32).
])

#voce("Risposta", [La condizione $A^T = A^(-1)$ equivale a $A^T A = I$. Le righe di $A^T$ sono le colonne di $A$, quindi l’entrata $(i, j)$ di $A^T A$ è il prodotto scalare standard fra la colonna $i$ e la colonna $j$. Chiedere che sia l’identità vuol dire: prodotti nulli fra colonne diverse e norma $1$ per ogni colonna, cioè colonne ortonormali.])

#enunciato[*Lemma 5.31.* $A in cal(M)_RR (n)$ è ortogonale se e solo se le sue colonne formano una base ortonormale di $RR^n$ per il prodotto standard. \ *Lemma 5.32.* La matrice di cambio di base fra due basi ortonormali è ortogonale.]

#voce("Dimostrazione", [
  + $A^T = A^(-1)$ $<==>$ $A^T A = I_n$ (per matrici quadrate basta un lato).
  + $(A^T A)_(i j) = c_i^T c_j = ip(c_i, c_j)$.
  + $A^T A = I_n$ $<==>$ $ip(c_i, c_j) = 1$ se $i = j$, $0$ altrimenti.
  + $n$ vettori ortonormali sono indipendenti, quindi una base.
])

#voce("Esempio", [$A = 1/sqrt(2) pm(1, 1; 1, -1)$: colonne di norma $1$ e $ip(c_1, c_2) = 1/2 (1 - 1) = 0$: ortogonale.])

#esercizio([Completa $c_1 = (3\/5, 4\/5)$ a una matrice ortogonale $2 times 2$.],
  [$c_2 = (-4\/5, 3\/5)$ oppure $(4\/5, -3\/5)$: ortogonali a $c_1$ e di norma $1$.])

#scaletta((
  [Enunciato.],
  [$A^T A = I$ entrata per entrata.],
  [Entrate = prodotti scalari fra colonne.],
  [Quindi colonne ortonormali, e viceversa.],
  [Conseguenza: cambio fra basi ortonormali.],
), seguito: (
  [Vale anche per le righe, perché $A A^T = I$.],
))

// ---------------- E.24 ----------------
#domanda("E.24", [Enunciare e dimostrare il teorema di classificazione delle matrici ortogonali di ordine 2. Spiegarne il significato geometrico.], breve: [Matrici ortogonali $2 times 2$],
  tipo: "Enunciato e dimostrazione", guida: "§17.14", note: "Teor. 5.33", tempo: "4 min")

#voce("Temi", [
  - $A in O(2)$ $=>$ $A = pm(cos theta, -sin theta; sin theta, cos theta)$ oppure $pm(cos theta, sin theta; sin theta, -cos theta)$.
  - Dimostrazione: prima colonna sulla circonferenza unitaria, seconda ortogonale e unitaria.
  - Significato: rotazione di $theta$ ($det = 1$) o riflessione rispetto alla retta di inclinazione $theta\/2$ ($det = -1$).
])

#voce("Risposta", [Le colonne di una matrice ortogonale $2 times 2$ sono una base ortonormale. La prima ha norma $1$, quindi è $(cos theta, sin theta)$ per qualche $theta$. La seconda è ortogonale alla prima, quindi multipla di $(sin theta, -cos theta)$, e avendo norma $1$ il multiplo è $plus.minus 1$. Con il segno meno si ottiene la rotazione di angolo $theta$, con il segno più la riflessione rispetto alla retta che forma angolo $theta\/2$ con l’asse $x$.])

#enunciato[*Teor. 5.33.* Se $A in O(2)$, esiste $theta in RR$ con $A = pm(cos theta, -sin theta; sin theta, cos theta)$ (rotazione, $det = 1$) oppure $A = pm(cos theta, sin theta; sin theta, -cos theta)$ (riflessione, $det = -1$).]

#voce("Dimostrazione", [
  + Prima colonna $(a, b)$: $a^2 + b^2 = 1$, quindi $(a, b) = (cos theta, sin theta)$.
  + Seconda colonna $(c, d) perp (a, b)$; in $RR^2$ i vettori ortogonali a $(a, b)$ sono i multipli di $(b, -a)$.
  + $(c, d) = k (b, -a)$ con $1 = norm((c, d)) = |k|$: $k = plus.minus 1$.
])

#voce("Figura", grid(columns: (auto, 1fr), column-gutter: 14pt, align: horizon,
  piano(3.6, 3.2, s: 1.1, o: (1.6, 1.4), (
    P => {
      let pts = range(0, 61).map(k => { let a = k / 60 * 2 * calc.pi; P(calc.cos(a), calc.sin(a)) })
      place(polygon(stroke: 0.5pt + grigio, fill: none, ..pts))
    },
    freccia((0, 0), (0.866, 0.5), blu),
    freccia((0, 0), (-0.5, 0.866), blu),
    scritta((0.866, 0.5), [$A e_1$], colore: blu, dx: 0.05, dy: 0.0),
    scritta((-0.5, 0.866), [$A e_2$], colore: blu, dx: -0.7, dy: 0.05),
  )),
  text(size: 9.5pt)[Rotazione di $theta = pi\/6$: $e_1$ e $e_2$ vanno sulla circonferenza unitaria, restano perpendicolari e girano nello stesso verso.],
))

#voce("Esempio", [$pm(0, -1; 1, 0)$: rotazione di $pi\/2$. $pm(0, 1; 1, 0)$: riflessione rispetto a $y = x$ ($theta = pi\/2$, retta a $pi\/4$).])

#esercizio([Che trasformazione è $1/2 pm(1, sqrt(3); sqrt(3), -1)$?],
  [$det = 1/4 (-1 - 3) = -1$: riflessione, con $cos theta = 1\/2$, $theta = pi\/3$; asse la retta a $pi\/6$.])

#scaletta((
  [Enunciato: rotazioni o riflessioni.],
  [Prima colonna sulla circonferenza unitaria.],
  [Seconda colonna: $plus.minus (sin theta, -cos theta)$.],
  [$det = 1$ rotazione, $det = -1$ riflessione.],
  [Significato geometrico con un disegno.],
), seguito: (
  [Gli autovalori di una riflessione: $1$ sull’asse, $-1$ in direzione perpendicolare.],
))

// ---------------- E.25 ----------------
#domanda("E.25", [Dare la definizione di isometria lineare. Enunciarne le proprietà e spiegare la loro validità.], breve: [Isometria lineare],
  tipo: "Definizione ed enunciato", guida: "§17.15", note: "Def. 5.34", tempo: "3 min")

#voce("Temi", [
  - $f in End(V)$ con $ip(f(v), f(w)) = ip(v, w)$.
  - Conserva norme e angoli.
  - È un isomorfismo: $ker f = \{0\}$.
  - Gli autovalori reali sono $plus.minus 1$.
])

#voce("Risposta", [Un’isometria lineare è un endomorfismo che conserva il prodotto scalare. Siccome norme e angoli sono definiti con il prodotto scalare, si conservano anche loro: è una trasformazione rigida. È iniettiva, perché un vettore del nucleo ha norma uguale a quella di $f(v) = 0$, quindi è nullo; in dimensione finita è un isomorfismo. Se $f(v) = lambda v$ con $v != 0$, allora $ip(v, v) = lambda^2 ip(v, v)$, quindi $lambda = plus.minus 1$.])

#enunciato[*Def. 5.34.* $f in End(V)$ è un’isometria lineare se $ip(f(v), f(w)) = ip(v, w)$ per ogni $v, w$. Proprietà: $norm(f(v)) = norm(v)$; $theta_(f(v), f(w)) = theta_(v, w)$; $f$ è un isomorfismo; gli autovalori sono $plus.minus 1$.]

#voce("Dimostrazione", [
  + Norme: $norm(f(v))^2 = ip(f(v), f(v)) = ip(v, v)$. Angoli: il coseno usa solo prodotti scalari e norme.
  + $v in ker f$: $norm(v) = norm(f(v)) = 0$, quindi $v = 0$; iniettiva, e per nullità più rango biettiva.
  + $f(v) = lambda v$: $ip(v, v) = ip(lambda v, lambda v) = lambda^2 ip(v, v)$, e $v != 0$ dà $lambda^2 = 1$.
])

#voce("Esempio", [Rotazioni e riflessioni di $RR^2$. Controesempio: $f(v) = 2v$ conserva gli angoli ma raddoppia le norme.])

#esercizio([Una proiezione ortogonale su una retta di $RR^2$ è un’isometria?],
  [No: ha autovalore $0$, mentre un’isometria ha solo autovalori $plus.minus 1$; e non è iniettiva.])

#scaletta((
  [Definizione: conserva il prodotto scalare.],
  [Conserva norme e angoli.],
  [È un isomorfismo: nucleo banale.],
  [Autovalori $plus.minus 1$.],
  [Esempi: rotazioni e riflessioni.],
), seguito: (
  [Come si riconosce dalla matrice? E.26.],
))

// ---------------- E.26 ----------------
#domanda("E.26", [Spiegare come si legge se un endomorfismo è un’isometria lineare in termini di matrice rappresentativa.], breve: [Isometria e matrice rappresentativa],
  tipo: "Enunciato e dimostrazione", guida: "§17.15", note: "Prop. 5.35", tempo: "2–3 min")

#voce("Temi", [
  - In una base ortonormale: $f$ isometria $<==>$ $M_cal(B)^cal(B) (f)$ ortogonale.
  - In una base qualsiasi: $A^T G A = G$, con $G$ matrice di Gram.
  - La base ortonormale è indispensabile per la prima versione.
])

#voce("Risposta", [In una base ortonormale la matrice di Gram è l’identità, quindi il prodotto scalare è quello standard sulle coordinate. Allora $ip(f(v), f(w)) = (A x)^T (A y) = x^T A^T A y$, e deve essere uguale a $x^T y$ per ogni $x, y$: questo succede se e solo se $A^T A = I$. In una base qualsiasi la condizione diventa $A^T G A = G$.])

#enunciato[*Prop. 5.35.* Se $cal(B)$ è una base ortonormale di $V$, $f in End(V)$ è un’isometria lineare se e solo se $A = M_cal(B)^cal(B) (f)$ è ortogonale. In una base qualsiasi: $f$ isometria $<==>$ $A^T G A = G$, con $G = M_cal(B) (ip(dot, dot))$.]

#voce("Dimostrazione", [
  + Base ortonormale: $ip(v, w) = x^T y$ con $x = [v]_cal(B)$, $y = [w]_cal(B)$.
  + $ip(f(v), f(w)) = (A x)^T (A y) = x^T (A^T A) y$.
  + $x^T (A^T A) y = x^T y$ per ogni $x, y$ $<==>$ $A^T A = I_n$ (si prendono $x = e_i$, $y = e_j$).
])

#voce("Esempio", [$f(x, y) = (y, x)$: nella base canonica $A = pm(0, 1; 1, 0)$, $A^T A = I$, isometria. Nella base $(1, 0), (1, 1)$, non ortonormale, la matrice non è ortogonale, ma $f$ resta un’isometria.])

#esercizio([$f(x, y) = (x + y, y)$ è un’isometria di $RR^2$?],
  [$A = pm(1, 1; 0, 1)$, $A^T A = pm(1, 1; 1, 2) != I$: no. Infatti $norm(f(0, 1)) = sqrt(2)$.])

#scaletta((
  [Enunciato in base ortonormale: matrice ortogonale.],
  [Gram uguale a $I$: prodotto standard sulle coordinate.],
  [Calcolo $x^T A^T A y = x^T y$.],
  [Versione generale $A^T G A = G$.],
), seguito: (
  [Perché serve la base ortonormale? Altrimenti la condizione coinvolge $G$.],
))

// ---------------- E.27 ----------------
#domanda("E.27", [Dare la definizione di trasformazione affine e di isometria. Fornire esempi.], breve: [Trasformazioni affini e isometrie],
  tipo: "Definizione", guida: "§17.15", note: "Def. 5.36, Def. 5.37, Teor. 5.38", tempo: "3 min")

#voce("Temi", [
  - Trasformazione affine: $T(v) = f(v) + v_0$ con $f$ isomorfismo.
  - Isometria: $norm(T(v) - T(w)) = norm(v - w)$.
  - Teor. 5.38: isometria $<==>$ $T = f + v_0$ con $f$ isometria lineare.
  - Esempi: traslazioni, rotazioni attorno a un punto.
])

#voce("Risposta", [Una trasformazione affine è un isomorfismo lineare seguito da una traslazione. Un’isometria è una trasformazione affine che conserva le distanze. Il teorema dice che le isometrie sono esattamente le isometrie lineari seguite da una traslazione: «isometria = isometria lineare + traslazione». La parte lineare conserva le distanze se e solo se conserva il prodotto scalare, per la polarizzazione.])

#enunciato[
  *Def. 5.36.* $T : V -> V$ è affine se $T(v) = f(v) + v_0$ con $v_0 in V$ e $f in End(V)$ isomorfismo. \
  *Def. 5.37.* Un’affine $T$ è un’isometria se $norm(T(v) - T(w)) = norm(v - w)$ per ogni $v, w$. \
  *Teor. 5.38.* $T$ è un’isometria se e solo se $T(v) = f(v) + v_0$ con $f$ isometria lineare.
]

#voce("Dimostrazione", [
  + $T(v) - T(w) = f(v - w)$: quindi $T$ isometria $<==>$ $norm(f(u)) = norm(u)$ per ogni $u$.
  + Se $f$ conserva le norme, per polarizzazione conserva il prodotto scalare: $ip(f(v), f(w)) = 1/2 (norm(f(v + w))^2 - norm(f(v))^2 - norm(f(w))^2) = ip(v, w)$.
])

#voce("Esempio", [
  - Ogni traslazione $v |-> v + v_0$ è un’isometria.
  - Dalla guida: $T(v) = pm(0, -1; 1, 0) v + (2, -3)$, isometria (rotazione di $pi\/2$ più traslazione).
  - $T(v) = pm(2, 0; 0, 1) v + (1, 0)$: affine ma non isometria.
])

#esercizio([$T(x, y) = (-x + 4, y)$ è un’isometria? Che cosa fa?],
  [Parte lineare $pm(-1, 0; 0, 1)$, ortogonale: sì. È la riflessione rispetto alla retta $x = 2$: fissa i punti con $x = 2$.])

#scaletta((
  [Trasformazione affine: isomorfismo più traslazione.],
  [Isometria: conserva le distanze.],
  [Teorema: isometria lineare più traslazione.],
  [Dimostrazione: $T(v) - T(w) = f(v - w)$ e polarizzazione.],
  [Esempi.],
), seguito: (
  [Riflessioni e rotazioni rispetto a un sottospazio affine: E.28.],
))

// ---------------- E.28 ----------------
#domanda("E.28", [Spiegare riflessioni e rotazioni rispetto ad un sottospazio. Fornire esempi.], breve: [Riflessioni e rotazioni],
  tipo: "Definizione", guida: "§17.16", note: "Def. 5.39, Def. 5.40", tempo: "3 min")

#voce("Temi", [
  - Riflessione di asse $S = P_0 + W$: $sigma_S (v) = v - 2 pi_(W^perp) (v - P_0)$.
  - Fissa $S$; la parte lineare vale $1$ su $W$ e $-1$ su $W^perp$.
  - Rotazione di asse $P_0 + W^perp$: $rho(v) = f(v - P_0) + P_0$, con $f$ isometria che fissa $W^perp$ e senza autovalore $-1$; serve $dim W >= 2$.
])

#voce("Risposta", [La riflessione rispetto a un sottospazio affine $S = P_0 + W$ tiene fermi i punti di $S$ e ribalta la componente ortogonale: si porta l’origine in $P_0$, si toglie due volte la proiezione su $W^perp$, si torna indietro. La rotazione con asse $P_0 + W^perp$ usa un’isometria lineare che fissa $W^perp$ e muove solo la parte in $W$; per avere qualcosa di nuovo serve $dim W >= 2$.])

#enunciato[
  *Def. 5.39.* Se $S = P_0 + W$, $W != V$, la riflessione di asse $S$ è $sigma_S (v) = v - 2 pi_(W^perp) (v - P_0)$; equivalentemente $sigma_S (v) = f(v - P_0) + P_0$ con $f = id$ su $W$ e $f = -id$ su $W^perp$. \
  *Def. 5.40.* Se $dim W >= 2$ e $f$ è un’isometria lineare con $V_1 = W^perp$ e $V_(-1) = \{0\}$, allora $rho(v) = f(v - P_0) + P_0$ è una rotazione di asse $P_0 + W^perp$.
]

#voce("Esempio", [
  - In $RR^3$, riflessione rispetto al piano $x = 0$: $(x, y, z) |-> (-x, y, z)$.
  - Riflessione rispetto all’asse $z$: $(x, y, z) |-> (-x, -y, z)$.
  - Rotazione di angolo $theta$ attorno all’asse $z$: $pm(cos theta, -sin theta, 0; sin theta, cos theta, 0; 0, 0, 1)$.
  - Riflessione rispetto a un punto: $sigma_(P_0) (v) = 2 P_0 - v$.
])

#voce("Attenzione", [Nella rotazione l’asse è $P_0 + W^perp$ e il movimento avviene in $W$: non confondere i ruoli di $W$ e $W^perp$ fra le due definizioni.])

#esercizio([Scrivi la riflessione di $RR^2$ rispetto alla retta $y = 1$.],
  [$P_0 = (0, 1)$, $W = "Span"(e_1)$, $W^perp = "Span"(e_2)$: $sigma(x, y) = (x, y) - 2 (0, y - 1) = (x, 2 - y)$.])

#scaletta((
  [Riflessione: formula con $pi_(W^perp)$.],
  [Fissa $S$, ribalta la componente ortogonale.],
  [Forma $f(v - P_0) + P_0$, autovalori $1$ e $-1$.],
  [Rotazione: asse $P_0 + W^perp$, si muove la parte in $W$, $dim W >= 2$.],
  [Esempi in $RR^3$.],
), seguito: (
  [Sono isometrie? Sì: parte lineare isometrica più traslazione (Teor. 5.38).],
))

// ---------------- E.29 ----------------
#domanda("E.29", [Mostrare che un endomorfismo è simmetrico se e solo se la matrice rappresentativa in una base ortonormale è simmetrica.], breve: [Endomorfismo simmetrico e matrice],
  tipo: "Dimostrazione", guida: "§17.17", note: "Def. 5.41, Prop. 5.42", tempo: "3 min")

#voce("Temi", [
  - $f$ simmetrico: $ip(f(v), w) = ip(v, f(w))$.
  - In base ortonormale: $f$ simmetrico $<==>$ $A = A^T$.
  - In base qualsiasi: $A^T G = G A$.
  - Esempio: la proiezione ortogonale.
])

#voce("Risposta", [Un endomorfismo è simmetrico se si può spostare da un lato all’altro del prodotto scalare. In una base ortonormale il prodotto scalare è quello standard sulle coordinate: $ip(f(v), w) = x^T A^T y$ e $ip(v, f(w)) = x^T A y$. Sono uguali per ogni $x, y$ se e solo se $A^T = A$. In una base non ortonormale la matrice può non essere simmetrica anche se $f$ lo è.])

#enunciato[*Def. 5.41.* $f in End(V)$ è simmetrico se $ip(f(v), w) = ip(v, f(w))$ per ogni $v, w$. \ *Prop. 5.42.* Se $cal(B)$ è ortonormale, $f$ è simmetrico se e solo se $M_cal(B)^cal(B) (f)$ è simmetrica.]

#voce("Dimostrazione", [
  + $ip(f(v), w) = (A x)^T y = x^T A^T y$.
  + $ip(v, f(w)) = x^T (A y) = x^T A y$.
  + Uguali per ogni $x, y$ $<==>$ $A^T = A$ (con $x = e_i$, $y = e_j$ si confrontano le entrate).
])

#voce("Esempio", [La proiezione ortogonale su $W$: in una base ortonormale adattata a $W$ ha matrice $"diag"(1, dots, 1, 0, dots, 0)$, simmetrica. $pi_W$ su $"Span"((1, 1, 0))$ ha matrice $1/2 pm(1, 1, 0; 1, 1, 0; 0, 0, 0)$, simmetrica.])

#voce("Attenzione", [La simmetria si legge dalla matrice solo in una base ortonormale. In una base qualsiasi la condizione è $A^T G = G A$.])

#esercizio([$f(x, y) = (x + 2y, 2x)$ è simmetrico per il prodotto standard?],
  [Matrice canonica $pm(1, 2; 2, 0)$, simmetrica, e la base canonica è ortonormale: sì.])

#scaletta((
  [Definizione di endomorfismo simmetrico.],
  [Base ortonormale: prodotto standard sulle coordinate.],
  [$x^T A^T y = x^T A y$ per ogni $x, y$ $<==>$ $A = A^T$.],
  [Esempio: la proiezione ortogonale.],
  [Attenzione alle basi non ortonormali.],
), seguito: (
  [Perché conta: teorema spettrale (E.31).],
))

// ---------------- E.30 ----------------
#domanda("E.30", [Dare la definizione di endomorfismo ortogonalmente diagonalizzabile.], breve: [Ortogonalmente diagonalizzabile],
  tipo: "Definizione", guida: "§17.17", note: "Def. 5.43", tempo: "1–2 min")

#voce("Temi", [
  - Esiste una base ortogonale (quindi ortonormale) di autovettori.
  - Matrici: $P^T A P = D$ con $P$ ortogonale.
  - Un ortogonalmente diagonalizzabile è simmetrico.
])

#voce("Risposta", [Un endomorfismo di uno spazio euclideo è ortogonalmente diagonalizzabile se esiste una base ortogonale fatta di autovettori. Normalizzando si ottiene una base ortonormale, ancora di autovettori. Per le matrici vuol dire $P^T A P = D$ con $P$ ortogonale, perché il cambio di base fra basi ortonormali è ortogonale. In quella base la matrice è diagonale, quindi simmetrica: un tale endomorfismo è simmetrico.])

#enunciato[*Def. 5.43.* $f in End(V)$ è ortogonalmente diagonalizzabile se esiste una base ortogonale di $V$ formata da autovettori di $f$. Per $A in cal(M)_RR (n)$: esistono $P$ ortogonale e $D$ diagonale con $D = P^(-1) A P = P^T A P$.]

#voce("Esempio", [$A = pm(1, 2; 2, 1)$: autovettori $(1, 1)$ e $(1, -1)$, ortogonali; $P = 1/sqrt(2) pm(1, 1; 1, -1)$, $P^T A P = "diag"(3, -1)$. Controesempio: $pm(1, 0; 3, 4)$ è diagonalizzabile, ma gli autovettori $(1, -1)$ e $(0, 1)$ non sono ortogonali.])

#esercizio([Dimostra che se $A = P D P^T$ con $P$ ortogonale, allora $A$ è simmetrica.],
  [$A^T = (P D P^T)^T = P D^T P^T = P D P^T = A$.])

#scaletta((
  [Definizione: base ortogonale di autovettori.],
  [Normalizzando: ortonormale.],
  [Versione matriciale: $P^T A P = D$, $P$ ortogonale.],
  [Conseguenza: $A$ simmetrica.],
  [Esempio e controesempio.],
), seguito: (
  [Vale il viceversa? Sì, è il teorema spettrale (E.31).],
))

// ---------------- E.31 ----------------
#domanda("E.31", [Enunciare il teorema spettrale.], breve: [Teorema spettrale],
  tipo: "Enunciato", guida: "§17.17–17.18", note: "Teor. 5.44", tempo: "3 min")

#voce("Temi", [
  - $f$ simmetrico $<==>$ $f$ ortogonalmente diagonalizzabile.
  - Versione matriciale: $A = A^T$ $<==>$ $exists P$ ortogonale, $P^T A P = D$.
  - Conseguenze: autovalori reali, $mg = ma$, autovettori di autovalori distinti ortogonali.
  - Direzione facile dimostrata; l’altra fuori dal corso.
])

#voce("Risposta", [Il teorema spettrale dice che un endomorfismo di uno spazio euclideo è simmetrico esattamente quando ha una base ortonormale di autovettori. In termini di matrici: una matrice reale è simmetrica se e solo se si diagonalizza con una matrice ortogonale. Quindi una simmetrica reale è sempre diagonalizzabile, con autovalori reali, e le sue direzioni principali si possono scegliere perpendicolari. La direzione «ortogonalmente diagonalizzabile implica simmetrica» è un calcolo; l’altra le note non la dimostrano.])

#enunciato[*Teor. 5.44 (teorema spettrale).* Sia $(V, ip(dot, dot))$ euclideo e $f in End(V)$. Allora $f$ è simmetrico se e solo se è ortogonalmente diagonalizzabile. \ In forma matriciale: $A = A^T$ $<==>$ esistono $P$ ortogonale e $D$ diagonale con $P^T A P = D$.]

#voce("Dimostrazione", [Direzione facile: se $P^T A P = D$ allora $A = P D P^T$ e $A^T = P D^T P^T = P D P^T = A$.])

#voce("Figura", grid(columns: (auto, 1fr), column-gutter: 14pt, align: horizon,
  piano(3.6, 3.2, s: 0.6, o: (1.8, 1.6), (
    segmento((-3, -3), (3, 3), grigio, tratteggio: "dashed"),
    segmento((-3, 3), (3, -3), grigio, tratteggio: "dashed"),
    freccia((0, 0), (1, 1), blu),
    freccia((0, 0), (3, 3), blu, spessore: 0.7pt),
    freccia((0, 0), (1, -1), black),
    freccia((0, 0), (-1, 1), black, spessore: 0.7pt),
    angolo-retto((0, 0), (1, 1), (1, -1), grigio, s: 0.3),
  )),
  text(size: 9.5pt)[$A = pm(1, 2; 2, 1)$: le direzioni $(1, 1)$ (allungata di $3$) e $(1, -1)$ (ribaltata, autovalore $-1$) sono perpendicolari.],
))

#voce("Esempio", [Dalla guida: $A = pm(1, 3, 0; 3, 1, 0; 0, 0, -2)$ ha autovalori $4, -2, -2$ e $Q = pm(1\/sqrt(2), 1\/sqrt(2), 0; 1\/sqrt(2), -1\/sqrt(2), 0; 0, 0, 1)$ con $Q^T A Q = "diag"(4, -2, -2)$.])

#esercizio([Una matrice reale simmetrica $3 times 3$ ha polinomio $(t - 1)^2 (t - 4)$. Quanto vale $dim V_1$?],
  [Per il teorema spettrale è diagonalizzabile, quindi $mg(1) = ma(1) = 2$.])

#scaletta((
  [Enunciato: simmetrico $<==>$ ortogonalmente diagonalizzabile.],
  [Versione matriciale con $P$ ortogonale.],
  [Direzione facile con la trasposta.],
  [Conseguenze: sempre diagonalizzabile, autovalori reali.],
  [Esempio $2 times 2$ con direzioni perpendicolari.],
), seguito: (
  [Perché gli autovettori sono ortogonali? E.32.],
  [Come si costruisce $P$? E.33.],
))

// ---------------- E.32 ----------------
#domanda("E.32", [Mostrare che autovettori relativi ad autovalori distinti di un endomorfismo simmetrico sono fra loro ortogonali.], breve: [Autovettori ortogonali],
  tipo: "Dimostrazione", guida: "§17.17", note: "Lemma 5.45", tempo: "2–3 min")

#voce("Temi", [
  - $v in V_lambda$, $w in V_mu$, $lambda != mu$, $f$ simmetrico $=>$ $ip(v, w) = 0$.
  - Calcolo di $ip(v, f(w))$ in due modi.
  - Conseguenza: Gram-Schmidt solo dentro ogni autospazio.
])

#voce("Risposta", [Calcolo lo stesso numero $ip(v, f(w))$ in due modi. Usando $f(w) = mu w$ ottengo $mu ip(v, w)$. Usando la simmetria sposto $f$ su $v$ e ottengo $lambda ip(v, w)$. Sottraendo, $(lambda - mu) ip(v, w) = 0$, e siccome $lambda != mu$ il prodotto scalare è zero.])

#enunciato[*Lemma 5.45.* Se $f$ è simmetrico, $v in V_lambda$, $w in V_mu$ con $lambda != mu$, allora $ip(v, w) = 0$.]

#voce("Dimostrazione", [
  + $ip(v, f(w)) = ip(v, mu w) = mu ip(v, w)$.
  + $ip(v, f(w)) = ip(f(v), w) = ip(lambda v, w) = lambda ip(v, w)$.
  + $(lambda - mu) ip(v, w) = 0$ con $lambda - mu != 0$: $ip(v, w) = 0$.
])

#voce("Esempio", [$pm(3, 1, 1; 1, 3, 1; 1, 1, 3)$: $V_5 = "Span"((1, 1, 1))$ e $V_2 = {x + y + z = 0}$, che è proprio il complemento ortogonale di $V_5$.])

#voce("Attenzione", [Dentro lo stesso autospazio gli autovettori trovati con Gauss possono non essere ortogonali: $(-1, 1, 0)$ e $(-1, 0, 1)$ hanno prodotto $1$. Lì serve Gram-Schmidt.])

#esercizio([Senza calcoli: gli autovettori di $pm(2, 1; 1, 2)$ sono ortogonali?],
  [Sì: la matrice è simmetrica e gli autovalori $3$ e $1$ sono distinti. Infatti $(1, 1) perp (1, -1)$.])

#scaletta((
  [Enunciato.],
  [$ip(v, f(w)) = mu ip(v, w)$.],
  [Per simmetria $= lambda ip(v, w)$.],
  [Differenza e $lambda != mu$.],
  [Conseguenza: Gram-Schmidt solo dentro gli autospazi.],
), seguito: (
  [Algoritmo completo: E.33.],
))

// ---------------- E.33 ----------------
#domanda("E.33", [Descrivere sinteticamente l’algoritmo di diagonalizzazione di un endomorfismo simmetrico.], breve: [Diagonalizzazione ortogonale],
  tipo: "Algoritmo", guida: "§17.17–17.18", note: "§5.6.3", tempo: "3–4 min")

#voce("Temi", [
  - Come la diagonalizzazione classica: polinomio, autovalori, basi degli autospazi.
  - I controlli sono sempre superati (teorema spettrale).
  - Passo in più: Gram-Schmidt dentro ogni autospazio, poi normalizzare.
  - Output: $P$ ortogonale, $P^T A P = D$.
])

#voce("Risposta", [Scrivo la matrice in una base ortonormale, così è simmetrica. Calcolo il polinomio caratteristico e gli autovalori: per il teorema spettrale sono tutti reali e ogni autovalore ha $mg = ma$, quindi i controlli passano sempre. Trovo una base di ogni autospazio con Gauss. Autospazi diversi sono già ortogonali fra loro; dentro ogni autospazio di dimensione almeno $2$ applico Gram-Schmidt. Normalizzo tutto e metto i vettori come colonne di $P$.])

#enunciato[
  *Procedura delle note.* Passo 0: $A = M_cal(B)^cal(B) (f)$ con $cal(B)$ ortonormale. Passo 1: $p_A (t)$ e autovalori. Passo 2: base $cal(B)_(lambda_i)$ di ogni $V_(lambda_i)$. Passo in più: Gram-Schmidt dentro ogni $cal(B)_(lambda_i)$, poi normalizzazione. Output: $P$ ortogonale con queste colonne, $D$ con gli autovalori nello stesso ordine, $P^T A P = D$.
]

#voce("Esempio", [
  $A = pm(3, 1, 1; 1, 3, 1; 1, 1, 3)$: in $V_2$, Gram-Schmidt su $(-1, 1, 0), (-1, 0, 1)$ dà $(-1, 1, 0)$ e $(-1\/2, -1\/2, 1)$. Normalizzando:
  $ P = pm(-1\/sqrt(2), -1\/sqrt(6), 1\/sqrt(3); 1\/sqrt(2), -1\/sqrt(6), 1\/sqrt(3); 0, 2\/sqrt(6), 1\/sqrt(3)), quad D = "diag"(2, 2, 5). $
])

#voce("Attenzione", [Gram-Schmidt va applicato autospazio per autospazio: mescolando autovettori di autovalori diversi non si ottengono più autovettori. Alla fine bisogna normalizzare, altrimenti $P^T != P^(-1)$.])

#esercizio([Diagonalizza ortogonalmente $pm(1, 2; 2, 1)$.],
  [Autovalori $3$ e $-1$, autovettori $(1, 1)$ e $(1, -1)$, già ortogonali. $P = 1/sqrt(2) pm(1, 1; 1, -1)$, $D = "diag"(3, -1)$.])

#scaletta((
  [Matrice simmetrica in base ortonormale.],
  [Polinomio e autovalori: sempre reali, controlli superati.],
  [Basi degli autospazi con Gauss.],
  [Gram-Schmidt dentro ogni autospazio, poi normalizzare.],
  [$P$ ortogonale, $P^T A P = D$; esempio.],
), seguito: (
  [Decomposizione spettrale: $A = sum lambda_i P_(lambda_i)$, somma di proiezioni (Teor. 5.46).],
))

// ---------------- E.34 ----------------
#domanda("E.34", [Dare la definizione di forma quadratica. Fornire un esempio.], breve: [Forma quadratica],
  tipo: "Definizione", guida: "§17.20–17.21", note: "Def. 5.47", tempo: "2–3 min")

#voce("Temi", [
  - $q_f (v) = f(v, v)$ con $f$ bilineare simmetrica.
  - $q(lambda v) = lambda^2 q(v)$; polarizzazione: $f(v, w) = 1/2 (q(v + w) - q(v) - q(w))$.
  - In coordinate: $q(x) = x^T A x$, polinomio omogeneo di grado $2$.
  - Matrice: quadrati sulla diagonale, termine misto diviso a metà.
])

#voce("Risposta", [La forma quadratica associata a una forma bilineare simmetrica si ottiene mettendo lo stesso vettore nei due argomenti. In coordinate è $x^T A x$, un polinomio omogeneo di grado $2$. Dalla forma quadratica si ricostruisce la bilineare con la polarizzazione, quindi le due informazioni sono equivalenti. La matrice si legge dal polinomio: sulla diagonale i coefficienti dei quadrati, fuori diagonale metà del coefficiente dei termini misti.])

#enunciato[*Def. 5.47.* Se $f$ è bilineare simmetrica su $V$ reale, la forma quadratica associata è $q_f (v) := f(v, v)$. Proprietà: $q_f (0) = 0$, $q_f (lambda v) = lambda^2 q_f (v)$, $f(v, w) = 1/2 (q_f (v + w) - q_f (v) - q_f (w))$.]

#voce("Esempio", [
  - $q = x^2 + 4 x y + y^2$ ha $A = pm(1, 2; 2, 1)$.
  - Dalle note: $q(x) = x_1^2 + x_2^2 - 3 x_3^2 - 4 x_1 x_2 + 8 x_1 x_3 + 2 x_2 x_3$ ha $A = pm(1, -2, 4; -2, 1, 1; 4, 1, -3)$.
  - Per un prodotto scalare, $q(v) = norm(v)^2$.
])

#voce("Attenzione", [Errore tipico: mettere fuori diagonale tutto il coefficiente del termine misto. $pm(1, 4; 4, 1)$ darebbe $x^2 + 8 x y + y^2$. Refuso nelle note: $q_f (lambda v) = lambda^2 v$ va letto $lambda^2 q_f (v)$.])

#esercizio([$x_1^2 - 3 x_2^2 + 4 x_1$ è una forma quadratica?],
  [No: il monomio $4 x_1$ ha grado $1$.])

#scaletta((
  [Definizione: $q(v) = f(v, v)$.],
  [Proprietà: omogenea di grado $2$, polarizzazione.],
  [In coordinate: $x^T A x$.],
  [Matrice dal polinomio: termine misto a metà.],
  [Esempio ed errore tipico.],
), seguito: (
  [Il segno di $q$: E.35.],
))

// ---------------- E.35 ----------------
#domanda("E.35", [Dare la definizione di segno di una forma quadratica. Fornire esempi.], breve: [Segno di una forma quadratica],
  tipo: "Definizione", guida: "§17.22, §17.25", note: "Def. 5.48, Prop. 5.55", tempo: "3 min")

#voce("Temi", [
  - Definita positiva/negativa, semidefinita positiva/negativa, indefinita.
  - Definita positiva $<==>$ prodotto scalare.
  - Si legge dai segni degli autovalori di $A$.
  - In $RR^2$: bastano $det A$ e $tr A$.
])

#voce("Risposta", [Il segno dice quali valori assume $q$ sui vettori non nulli: sempre positivi (definita positiva), sempre negativi (definita negativa), mai negativi o mai positivi (semidefinite), di entrambi i segni (indefinita). Con i termini misti non si legge a occhio: si guardano i segni degli autovalori della matrice. In $RR^2$ il prodotto degli autovalori è $det A$ e la somma è $tr A$, quindi bastano questi due numeri.])

#enunciato[*Def. 5.48.* $q_f$ è: definita positiva se $q(v) > 0$ per ogni $v != 0$; definita negativa se $q(v) < 0$ per ogni $v != 0$; semidefinita positiva se $q(v) >= 0$ per ogni $v$; semidefinita negativa se $q(v) <= 0$ per ogni $v$; indefinita se esistono $v_1, v_2$ con $q(v_1) < 0 < q(v_2)$.]

#voce("Figura", table(columns: 3, inset: 5pt, align: (left, left, left), stroke: (x, y) => if y == 0 { (bottom: 0.6pt + blu) } else { (bottom: 0.3pt + filetto) },
  [*In $RR^2$*], [*Condizione*], [*Curva $q = 1$*],
  [definita positiva], [$det > 0$, $tr > 0$], [ellisse],
  [definita negativa], [$det > 0$, $tr < 0$], [vuota],
  [indefinita], [$det < 0$], [iperbole],
  [semidefinita], [$det = 0$, $tr != 0$], [due rette parallele o vuota],
))

#voce("Esempio", [
  Dalle note: $x_1^2 + x_2^2$ definita positiva; $-x_1^2 - 3 x_2^2$ definita negativa; $2 x_1^2$ semidefinita positiva ($q(0, 1) = 0$); $x_1^2 - 4 x_2^2$ indefinita. Dalla guida: $2x^2 + 2x y + y^2$ ha $det = 1$, $tr = 3$, definita positiva.
])

#voce("Attenzione", [In dimensione maggiore di $2$ traccia e determinante non bastano: $"diag"(-1, 3, -1)$ ha $det > 0$ e $tr > 0$ ma è indefinita.])

#esercizio([Segno di $q = x^2 + 4x y + y^2$.],
  [$A = pm(1, 2; 2, 1)$, $det = -3 < 0$: indefinita. Controllo: $q(1, 0) = 1$, $q(1, -1) = -2$.])

#scaletta((
  [Le cinque definizioni.],
  [Definita positiva = prodotto scalare.],
  [Lettura dai segni degli autovalori.],
  [In $RR^2$: $det$ e $tr$.],
  [Esempi delle note.],
), seguito: (
  [Perché i segni degli autovalori? Teorema spettrale: in una base ortonormale di autovettori $q = sum lambda_i y_i^2$.],
))

// ---------------- E.36 ----------------
#domanda("E.36", [Mostrare che ogni forma bilineare simmetrica è rappresentabile tramite una matrice diagonale, con solo 1, -1 e 0 come autovalori.], breve: [Forma canonica di Sylvester],
  tipo: "Dimostrazione", guida: "§17.23", note: "Def. 5.49, Teor. 5.50", tempo: "4 min")

#voce("Temi", [
  - $I_(r, s, t) = "diag"(1, dots, 1, -1, dots, -1, 0, dots, 0)$.
  - Esiste una base $cal(B)$ con $M_cal(B) (f) = I_(r, s, n - r - s)$.
  - Dimostrazione: teorema spettrale, poi divisione per $sqrt(|lambda_i|)$.
  - Congruenza: si possono riscalare i vettori, a differenza della similitudine.
])

#voce("Risposta", [Prendo la matrice $A$ di $f$ in una base ortonormale: è simmetrica. Per il teorema spettrale esiste $P$ ortogonale con $P^T A P = D$ diagonale; siccome $P^T = P^(-1)$, la stessa $P$ è anche una congruenza, quindi $D$ è la matrice di $f$ in una base di autovettori $w_i$. Riordino mettendo prima gli autovalori positivi, poi i negativi, poi gli zeri. Divido ogni $w_i$ con $lambda_i != 0$ per $sqrt(|lambda_i|)$: $f(v_i, v_i) = lambda_i \/ |lambda_i| = plus.minus 1$.])

#enunciato[*Teor. 5.50.* Sia $f in "Bil"(V)$ simmetrica, $dim V = n$. Esiste una base $cal(B) = \{v_1, dots, v_n\}$ con $f(v_i, v_j) = 0$ per $i != j$ e $f(v_i, v_i) in \{-1, 0, 1\}$, cioè $M_cal(B) (f) = I_(r, s, n - (r + s))$.]

#voce("Dimostrazione", [
  + $A = M_cal(C) (f)$ simmetrica; teorema spettrale: $P^T A P = "diag"(lambda_1, dots, lambda_n)$ con $P$ ortogonale.
  + $P$ è una matrice di congruenza: nella base $w_i$ data dalle colonne $f(w_i, w_j) = lambda_i delta_(i j)$.
  + Riordino: prima i $lambda_i > 0$, poi i $lambda_i < 0$, poi gli zeri.
  + $v_i = w_i \/ sqrt(|lambda_i|)$ se $lambda_i != 0$, $v_i = w_i$ altrimenti: $f(v_i, v_i) = plus.minus 1$ o $0$.
])

#voce("Esempio", [Dalla guida: $4 x_1 x_2 + x_3^2$ su $RR^4$ ha matrice con autovalori $2, -2, 1, 0$; forma canonica $"diag"(1, 1, -1, 0) = I_(2, 1, 1)$.])

#voce("Attenzione", [Per un endomorfismo gli autovalori sulla diagonale sono fissati; per una forma bilineare (congruenza) si possono riscalare i vettori: resta solo il segno.])

#esercizio([Forma canonica di Sylvester di $q = x^2 + 4x y + y^2$.],
  [Autovalori $3$ e $-1$: un positivo, un negativo. $I_(1, 1, 0) = "diag"(1, -1)$, cioè $q = y_1^2 - y_2^2$.])

#scaletta((
  [Enunciato con $I_(r, s, t)$.],
  [Teorema spettrale: $P^T A P = D$ con $P$ ortogonale.],
  [$P$ è anche una congruenza.],
  [Riordino e divisione per $sqrt(|lambda_i|)$.],
  [Esempio $4 x_1 x_2 + x_3^2$.],
), seguito: (
  [I numeri $r$ e $s$ dipendono dalla base? No: legge di inerzia (E.39).],
))

// ---------------- E.37 ----------------
#domanda("E.37", [Dare la definizione di indice di positività/negatività/nullità. Fornire un esempio.], breve: [Indici di positività, negatività, nullità],
  tipo: "Definizione", guida: "§17.23", note: "Def. 5.51", tempo: "2 min")

#voce("Temi", [
  - Numero di autovalori positivi, negativi, nulli di $M_cal(B) (f)$, con molteplicità.
  - Non dipendono dalla base (Sylvester).
  - Indice di nullità $= dim ker A = n - rg(A)$.
])

#voce("Risposta", [Data una matrice di Gram della forma, contando con molteplicità i suoi autovalori positivi, negativi e nulli ottengo l’indice di positività, di negatività e di nullità. Coincidono con il numero di $1$, $-1$ e $0$ nella forma canonica di Sylvester. Sono ben definiti perché non dipendono dalla base scelta: è il contenuto della legge di inerzia.])

#enunciato[*Def. 5.51.* Sia $f in "Bil"(V)$ simmetrica e $cal(B)$ una base. Il numero di autovalori positivi, negativi, nulli (contati con molteplicità) di $M_cal(B) (f)$ si chiama indice di positività, di negatività, di nullità.]

#voce("Esempio", [$4 x_1 x_2 + x_3^2$ su $RR^4$: matrice $pm(0, 2, 0, 0; 2, 0, 0, 0; 0, 0, 1, 0; 0, 0, 0, 0)$, autovalori $2, -2, 1, 0$. Indici: positività $2$, negatività $1$, nullità $1$.])

#voce("Attenzione", [Gli autovalori della matrice di Gram cambiano con la base; i loro *segni*, contati con molteplicità, no.])

#esercizio([Indici di $q = x^2 + y^2 + 2x y$ su $RR^2$.],
  [$A = pm(1, 1; 1, 1)$, autovalori $2$ e $0$: positività $1$, negatività $0$, nullità $1$. Infatti $q = (x + y)^2$.])

#scaletta((
  [Definizione: conteggio dei segni degli autovalori.],
  [Legame con la forma canonica di Sylvester.],
  [Nullità $= n - rg(A)$.],
  [Non dipendono dalla base.],
  [Esempio.],
), seguito: (
  [Insieme formano la segnatura: E.38.],
))

// ---------------- E.38 ----------------
#domanda("E.38", [Dare la definizione di segnatura di una forma quadratica. Fornire esempi.], breve: [Segnatura],
  tipo: "Definizione", guida: "§17.23–17.24", note: "Def. 5.52", tempo: "2 min")

#voce("Temi", [
  - Segnatura $(r, s, t)$: indici di positività, negatività, nullità.
  - $(r, s, t)$ $<==>$ $M_cal(B) (f)$ congruente a $I_(r, s, t)$.
  - Dalla segnatura si legge il segno della forma.
  - Le 6 classi di $RR^2$.
])

#voce("Risposta", [La segnatura di una forma quadratica è la terna degli indici di positività, negatività e nullità. Equivale a dire che la matrice di Gram è congruente a $I_(r, s, t)$, la forma canonica di Sylvester. Dalla segnatura si legge il segno: $(n, 0, 0)$ definita positiva, $(0, n, 0)$ definita negativa, $r > 0$ e $s > 0$ indefinita, e così via. Classificare una forma quadratica vuol dire trovarne la segnatura.])

#enunciato[*Def. 5.52.* La segnatura di $q_f$ è $(r, s, t)$ con $r$ indice di positività, $s$ di negatività, $t = dim V - (r + s)$ di nullità; equivalentemente $M_cal(B) (f)$ è congruente a $I_(r, s, t)$.]

#voce("Figura", table(columns: 2, inset: 5pt, stroke: (x, y) => if y == 0 { (bottom: 0.6pt + blu) } else { (bottom: 0.3pt + filetto) },
  [*Segnatura*], [*Segno*],
  [$(n, 0, 0)$], [definita positiva],
  [$(0, n, 0)$], [definita negativa],
  [$(r, 0, t)$, $t > 0$], [semidefinita positiva],
  [$(0, s, t)$, $t > 0$], [semidefinita negativa],
  [$r > 0$ e $s > 0$], [indefinita],
))

#voce("Esempio", [In $RR^2$ (Prop. 5.55), a meno di congruenza: $x^2 + y^2$ $(2, 0, 0)$, $x^2 - y^2$ $(1, 1, 0)$, $-x^2 - y^2$ $(0, 2, 0)$, $x^2$ $(1, 0, 1)$, $-x^2$ $(0, 1, 1)$, $0$ $(0, 0, 2)$.])

#esercizio([Segnatura di $q = 2x^2 + 2x y + y^2$.],
  [$det = 1 > 0$, $tr = 3 > 0$: due autovalori positivi, $(2, 0, 0)$, definita positiva.])

#scaletta((
  [Definizione come terna di indici.],
  [Equivalenza con la congruenza a $I_(r, s, t)$.],
  [Tabella segnatura $->$ segno.],
  [Le sei classi di $RR^2$.],
), seguito: (
  [Perché è ben definita? Legge di inerzia (E.39).],
  [Metodi veloci: Cartesio sui coefficienti di $p_A$, minori di nord-ovest.],
))

// ---------------- E.39 ----------------
#domanda("E.39", [Enunciare la legge di inerzia (di Sylvester) e le sue conseguenze.], breve: [Legge di inerzia di Sylvester],
  tipo: "Enunciato", guida: "§17.24", note: "Teor. 5.53, Cor. 5.54", tempo: "3–4 min")

#voce("Temi", [
  - Se $M_cal(B) (f) = I_(r, s, t)$ e $M_cal(C) (f) = I_(r', s', t')$, allora $r = r'$, $s = s'$.
  - Idea della dimostrazione: vettori indipendenti e confronto dei segni.
  - Conseguenza: due simmetriche sono congruenti $<==>$ stessa segnatura.
  - La segnatura classifica le forme quadratiche.
])

#voce("Risposta", [La legge di inerzia dice che il numero di $1$ e di $-1$ nella forma canonica di Sylvester non dipende dalla base: indici e segnatura sono ben definiti. Il rango è invariante per congruenza, quindi $r + s = r' + s'$. Poi si mostra che $b_1, dots, b_r$ insieme a $c_(r' + 1), dots, c_n$ sono indipendenti: su una loro combinazione nulla la forma sarebbe allo stesso tempo $>= 0$ e $<= 0$. Questo dà $r + n - r' <= n$, cioè $r <= r'$, e per simmetria $r = r'$.])

#enunciato[*Teor. 5.53 (legge di inerzia).* Sia $f in "Bil"(V)$ simmetrica, $dim V = n$, e $cal(B), cal(C)$ basi con $M_cal(B) (f) = I_(r, s, n - (r + s))$ e $M_cal(C) (f) = I_(r', s', n - (r' + s'))$. Allora $r = r'$ e $s = s'$. \ *Cor. 5.54.* Due matrici simmetriche reali sono congruenti se e solo se hanno la stessa segnatura.]

#voce("Dimostrazione", [
  + Matrici congruenti hanno lo stesso rango: $r + s = r' + s'$.
  + Se $sum_(i <= r) x_i b_i = sum_(j > r') y_j c_j = u$, allora $f(u, u) = sum x_i^2 >= 0$ e $f(u, u) = -sum_(r' < j <= r' + s') y_j^2 <= 0$.
  + Quindi entrambe sono $0$: $x_i = 0$, e allora anche gli $y_j = 0$. I $r + (n - r')$ vettori sono indipendenti: $r <= r'$.
  + Scambiando i ruoli $r' <= r$; poi $s = s'$ dal rango.
])

#voce("Esempio", [$I_2$ e $pm(1, 1; 1, 2)$ hanno segnatura $(2, 0, 0)$: congruenti (sono il prodotto standard in due basi). $I_2$ e $"diag"(1, -1)$ no.])

#voce("Attenzione", [Per la congruenza contano solo i segni degli autovalori; per la similitudine contano i valori. $"diag"(1, 2)$ e $"diag"(5, 7)$ sono congruenti ma non simili.])

#esercizio([$pm(1, 2; 2, 1)$ e $pm(-3, 0; 0, 1)$ sono congruenti?],
  [La prima ha $det = -3 < 0$: segnatura $(1, 1, 0)$. La seconda pure. Stessa segnatura: congruenti.])

#scaletta((
  [Enunciato: $r$ e $s$ non dipendono dalla base.],
  [Rango invariante: $r + s = r' + s'$.],
  [Vettori indipendenti e confronto dei segni.],
  [$r <= r'$ e viceversa.],
  [Conseguenza: congruenti $<==>$ stessa segnatura.],
), seguito: (
  [Uso nelle quadriche: la segnatura della parte quadratica decide la forma canonica (sezione Q).],
))
