// Sezione Q: Quadriche e loro classificazione (note cap. 6, guida §19).
#import "orale_comune.typ": *

#sezione("Q", [Quadriche e loro classificazione], [9 domande. Note cap. 6 (Def. 6.1 – Def. 6.13), guida §19.])

// ---------------- Q.1 ----------------
#domanda("Q.1", [Dare la definizione di quadrica e spiegarne le rappresentazioni matriciali. Fornire esempi.], breve: [Quadrica e matrici],
  tipo: "Definizione", guida: "§19.1–19.2", note: "Def. 6.1, Def. 6.2", tempo: "2–3 min")

#voce("Temi", [
  - Quadrica: zeri di un polinomio di grado $2$ in $n$ variabili; conica se $n = 2$.
  - Forma $q(x) = x^T A x + 2 b^T x + c$ con $A$ simmetrica non nulla.
  - Matrice completa $A' = pm(A, b; b^T, c) in cal(M)_RR (n + 1)$: $q(x) = (x^T, 1) A' (x; 1)$.
  - Degenere se $rg(A') < n + 1$.
])

#voce("Risposta", [Una quadrica di $RR^n$ è l’insieme dei punti che annullano un polinomio di secondo grado. Lo scrivo come $x^T A x + 2 b^T x + c$: la matrice simmetrica $A$ è la parte quadratica, con i termini misti divisi a metà; $b$ è la parte lineare, anch’essa divisa a metà; $c$ è il termine noto. Mettendo tutto insieme ho la matrice completa $A'$, di ordine $n + 1$. La quadrica è degenere quando $A'$ non ha rango massimo.])

#enunciato[
  *Def. 6.1.* Una quadrica di $RR^n$ è $Q = {x in RR^n : x^T A x + 2 b^T x + c = 0}$ con $A in cal(M)_RR (n)$ simmetrica non nulla, $b in RR^n$, $c in RR$. Matrice completa: $A' = pm(A, b; b^T, c)$, con $q(x) = (x^T, 1) A' (x; 1)$. \
  *Def. 6.2.* $Q$ è degenere se $rg(A') < n + 1$.
]

#voce("Esempio", [
  Dalle note: $x_1^2 + 2 x_2^2 - 4 x_1 x_2 + x_1 - 6 x_2 + 5 = 0$ ha
  $ A = pm(1, -2; -2, 2), quad b = pm(1\/2; -3), quad c = 5, quad A' = pm(1, -2, 1\/2; -2, 2, -3; 1\/2, -3, 5). $
  Coniche: $x_1^2 + 2 x_2^2 = 3$ (ellisse), $x_1 x_2 = 1$ (iperbole), $x_1^2 - 2 x_2 = 0$ (parabola).
])

#voce("Attenzione", [Si dividono per $2$ sia i termini misti (in $A$) sia i termini lineari (in $b$). Esempio di degenere: $x_1^2 - 1 = 0$, due rette parallele.])

#esercizio([Scrivi $A$, $b$, $c$ per $x^2 + y^2 - 4x + 2y = 0$.],
  [$A = I_2$, $2 b = (-4, 2)$ quindi $b = (-2, 1)$, $c = 0$. È la circonferenza di centro $(2, -1)$ e raggio $sqrt(5)$.])

#scaletta((
  [Definizione: zeri di un polinomio di grado $2$.],
  [Forma $x^T A x + 2 b^T x + c$, $A$ simmetrica.],
  [Matrice completa $A'$ e vettore $(x, 1)$.],
  [Degenere: $rg(A') < n + 1$.],
  [Esempi: ellisse, iperbole, parabola.],
), seguito: (
  [Come si semplifica l’equazione? Q.2.],
))

// ---------------- Q.2 ----------------
#domanda("Q.2", [Spiegare cosa si intende per processo di classificazione (o semplificazione) di una quadrica.], breve: [Processo di classificazione],
  tipo: "Spiegare", guida: "§19.3", note: "Def. 6.3", tempo: "2–3 min")

#voce("Temi", [
  - Cambiare coordinate per avere un’equazione semplice: forma canonica.
  - Metrico: solo isometrie (matrici ortogonali e traslazioni).
  - Affine: matrici invertibili qualsiasi e traslazioni.
  - Strumenti: traslazione (centro o vertice), teorema spettrale, riscalamento.
])

#voce("Risposta", [Classificare una quadrica vuol dire trovare un sistema di coordinate in cui la sua equazione è la più semplice possibile, la forma canonica. Se uso solo isometrie la classificazione è metrica: conservo distanze e angoli, quindi i coefficienti restano. Se ammetto anche trasformazioni invertibili non rigide è affine: posso riscalare gli assi e restano solo i segni. In pratica traslo per eliminare la parte lineare, ruoto con il teorema spettrale per eliminare i termini misti, e nel caso affine riscalo.])

#enunciato[*Def. 6.3.* Un processo di semplificazione dell’equazione di $Q$ è metrico se usa solo isometrie (matrici ortogonali e traslazioni), affine se usa matrici invertibili e traslazioni.]

#voce("Esempio", [Dalle note: $3 x_1^2 + 2 x_1 x_2 + 3 x_2^2 - 1 = 0$. $A = pm(3, 1; 1, 3)$ ha autovalori $4, 2$; con $P$ ortogonale e $x = P y$ diventa $4 y_1^2 + 2 y_2^2 = 1$ (metrica). Riscalando, $w_1^2 + w_2^2 = 1$ (affine): un’ellisse.])

#voce("Attenzione", [Nella forma metrica i coefficienti contano (dicono i semiassi); in quella affine ellissi diverse diventano tutte la stessa circonferenza.])

#esercizio([Le coniche $x^2 + 4 y^2 = 1$ e $x^2 + y^2 = 1$ hanno la stessa forma canonica affine? E metrica?],
  [Affine sì: $w_1^2 + w_2^2 = 1$. Metrica no: i coefficienti $1, 4$ e $1, 1$ sono diversi.])

#scaletta((
  [Scopo: forma canonica con un cambio di coordinate.],
  [Metrico: solo isometrie.],
  [Affine: invertibili e traslazioni.],
  [Passi: traslazione, rotazione spettrale, riscalamento.],
  [Esempio dell’ellisse.],
), seguito: (
  [Quando si può eliminare la parte lineare? Quadriche a centro (Q.3).],
))

// ---------------- Q.3 ----------------
#domanda("Q.3", [Dare la definizione di quadrica a centro. Fornire esempi e controesempi.], breve: [Quadrica a centro],
  tipo: "Definizione", guida: "§19.4", note: "Def. 6.4", tempo: "2–3 min")

#voce("Temi", [
  - Simmetrica rispetto a $0$ $<==>$ $b = 0$.
  - Traslando in $v_0$ la parte lineare diventa $A v_0 + b$.
  - Quadrica a centro: $A x = -b$ ha soluzione; $"Sol"(A | -b)$ insieme dei centri.
  - Se $rg(A) = n$ il centro è unico.
])

#voce("Risposta", [Una quadrica è simmetrica rispetto all’origine esattamente quando non ha parte lineare: $q(x) = q(-x)$ obbliga $b = 0$. Per cercare un centro in un punto $v_0$ traslo: la nuova parte lineare è $A v_0 + b$. Quindi la quadrica ha un centro di simmetria se e solo se il sistema $A x = -b$ ha soluzione. Se $A$ è invertibile il centro è unico; altrimenti può essercene una retta o un piano, oppure nessuno.])

#enunciato[*Def. 6.4.* $Q : x^T A x + 2 b^T x + c = 0$ è a centro se l’equazione dei centri $A x = -b$ ha almeno una soluzione; $"Sol"(A | -b)$ è l’insieme dei centri. Traslando in un centro $v_0$: $y^T A y + c' = 0$ con $c' = b^T v_0 + c$.]

#voce("Dimostrazione", [Con $x = y + v_0$: $q = y^T A y + 2 (A v_0 + b)^T y + (v_0^T A v_0 + 2 b^T v_0 + c)$, usando $y^T A v_0 = v_0^T A y$ ($A$ simmetrica). La parte lineare si annulla se $A v_0 = -b$.])

#voce("Esempio", [
  - Ellisse, iperbole, sfera: $A$ invertibile, centro unico.
  - Cilindro $x^2 + y^2 = 1$ in $RR^3$: centri tutta la retta $x = y = 0$.
  - Controesempio: parabola $x^2 - y = 0$: $A = "diag"(1, 0)$, $b = (0, -1\/2)$, il sistema $(x, 0) = (0, 1\/2)$ è impossibile.
])

#esercizio([Trova il centro di $3x^2 + 2x y + 3y^2 + 2x + 6y + 1 = 0$ (esempio delle note).],
  [$A = pm(3, 1; 1, 3)$, $b = (1, 3)$: $3x + y = -1$, $x + 3y = -3$ danno $v_0 = (0, -1)$. $c' = b^T v_0 + c = -3 + 1 = -2$.])

#scaletta((
  [Simmetria rispetto a $0$ $<==>$ $b = 0$.],
  [Traslazione: nuova parte lineare $A v_0 + b$.],
  [Definizione: $A x = -b$ risolubile; insieme dei centri.],
  [Centro unico se $rg(A) = n$.],
  [Esempi e controesempio della parabola.],
), seguito: (
  [Come si semplifica? Q.4.],
))

// ---------------- Q.4 ----------------
#domanda("Q.4", [Descrivere l’algoritmo di semplificazione di una quadrica a centro.], breve: [Semplificazione con centro],
  tipo: "Algoritmo", guida: "§19.5", note: "Def. 6.5, Def. 6.6", tempo: "4 min")

#voce("Temi", [
  - Passo 1: centro $v_0$ da $A x = -b$; $y = x - v_0$; $c' = b^T v_0 + c$.
  - Passo 2: teorema spettrale, $z = P^T y$: $lambda_1 z_1^2 + dots.c + lambda_p z_p^2 + c' = 0$ (forma metrica).
  - Passo 3: riscalare $w_i = sqrt(|lambda_i| \/ |c'|) z_i$ (o $sqrt(|lambda_i|)$ se $c' = 0$): forma affine con segni.
  - La segnatura di $A$ e il segno di $c'$ decidono il tipo.
])

#voce("Risposta", [Trovo un centro risolvendo $A x = -b$ e traslo lì: sparisce la parte lineare e resta $y^T A y + c' = 0$. Poi diagonalizzo $A$ con una matrice ortogonale: nelle nuove coordinate restano solo i quadrati, $lambda_1 z_1^2 + dots.c + c' = 0$, la forma canonica metrica. Infine, se ammetto trasformazioni non rigide, riscalo ogni coordinata e restano solo i segni: è la forma canonica affine, decisa dalla segnatura di $A$ e dal segno di $c'$.])

#enunciato[
  *Def. 6.5.* Forma canonica metrica di una quadrica a centro: $lambda_1 z_1^2 + dots.c + lambda_p z_p^2 + c' = 0$, con $lambda_i$ autovalori non nulli di $A$. \
  *Def. 6.6.* Forma canonica affine: $w_1^2 + dots.c + w_r^2 - w_(r + 1)^2 - dots.c - w_(r + s)^2 + epsilon = 0$ con $epsilon in \{-1, 0, 1\}$ il segno di $c'$, e $(r, s, n - r - s)$ segnatura di $A$.
]

#voce("Esempio", [
  Dalle note: $3x^2 + 2x y + 3y^2 + 2x + 6y + 1 = 0$. Centro $(0, -1)$, $c' = -2$, autovalori $2$ e $4$:
  $ "metrica:" quad 2 z_1^2 + 4 z_2^2 - 2 = 0, quad quad "affine:" quad w_1^2 + w_2^2 - 1 = 0 quad "(ellisse)". $
])

#voce("Attenzione", [Il termine noto dopo la traslazione è $c' = b^T v_0 + c$, non $c$. Errore tipico: dimenticare di aggiornarlo.])

#esercizio([Forma canonica affine di $x^2 - y^2 + 2x = 0$.],
  [$A = "diag"(1, -1)$, $b = (1, 0)$: centro $(-1, 0)$, $c' = b^T v_0 + c = -1$. Metrica $z_1^2 - z_2^2 - 1 = 0$, affine uguale: iperbole.])

#scaletta((
  [Centro con $A x = -b$ e traslazione; nuovo termine $c'$.],
  [Diagonalizzazione ortogonale: forma metrica.],
  [Riscalamento: forma affine con i segni.],
  [Il tipo dipende da segnatura e segno di $c'$.],
  [Esempio dell’ellisse delle note.],
), seguito: (
  [Il caso senza centro: Q.7.],
))

// ---------------- Q.5 ----------------
#domanda("Q.5", [Dare la definizione di asse di una quadrica e spiegare come determinarlo.], breve: [Asse di una quadrica],
  tipo: "Definizione", guida: "§19.6", note: "Lemma 6.7, Def. 6.8", tempo: "3 min")

#voce("Temi", [
  - $tilde(b) = pi_W (b)$ con $W = "Col"(A)$: la miglior approssimazione di $b$.
  - Asse: $cal(A)_Q = "Sol"(A | -tilde(b)) = "Sol"(A^2 | -A b)$.
  - Esiste sempre; se la quadrica è a centro coincide con l’insieme dei centri.
  - $ker A = ker A^2$, $"Col"(A)^perp = ker A$ (Lemma 6.7).
])

#voce("Risposta", [Se la quadrica non ha centro, $A x = -b$ non ha soluzione perché $b$ non sta in $"Col"(A)$. Lo risolvo in modo approssimato: sostituisco $b$ con la sua proiezione ortogonale su $"Col"(A)$, che è il vettore più vicino. Il sistema $A x = -tilde(b)$ ha sempre soluzione, e il suo insieme di soluzioni è l’asse. Per calcolarlo senza proiettare si usa $A^2 x = -A b$, che ha le stesse soluzioni.])

#enunciato[
  *Lemma 6.7.* Se $A$ è simmetrica e $W = "Col"(A)$: i) $ker A = ker A^2$; ii) $"Sol"(A | -tilde(b)) = "Sol"(A^2 | -A b)$ con $tilde(b) = pi_W (b)$. \
  *Def. 6.8.* L’asse di $Q$ è $cal(A)_Q := "Sol"(A | -tilde(b)) = "Sol"(A^2 | -A b)$.
]

#voce("Dimostrazione", [
  + i) $ker A subset.eq ker A^2$; se $A^2 v = 0$, allora $norm(A v)^2 = v^T A^T A v = v^T A^2 v = 0$.
  + $"Col"(A)^perp = "Rig"(A)^perp = ker A$ ($A$ simmetrica).
  + ii) $b = b' + tilde(b)$ con $A b' = 0$: $A v = -tilde(b)$ dà $A^2 v = -A tilde(b) = -A b$; stessa giacitura $ker A = ker A^2$.
])

#voce("Esempio", [Parabola $x^2 - y = 0$: $A = "diag"(1, 0)$, $b = (0, -1\/2)$. $"Col"(A) = "Span"(e_1)$, $tilde(b) = 0$, asse $= ker A = "Span"(e_2)$: l’asse $y$.])

#esercizio([Asse di $Q : x^2 + 2x + y = 0$.],
  [$A = "diag"(1, 0)$, $b = (1, 1\/2)$, $tilde(b) = (1, 0)$. $A x = -tilde(b)$: $x = -1$. L’asse è la retta $x = -1$.])

#scaletta((
  [Problema: $A x = -b$ impossibile senza centro.],
  [Soluzione approssimata con $tilde(b) = pi_("Col"(A)) (b)$.],
  [Definizione di asse, esiste sempre.],
  [Calcolo con $A^2 x = -A b$ (Lemma 6.7).],
  [Esempio della parabola.],
), seguito: (
  [Con un centro, l’asse è l’insieme dei centri.],
))

// ---------------- Q.6 ----------------
#domanda("Q.6", [Dare la definizione di vertice di una quadrica priva di centro. Fornire esempi.], breve: [Vertice],
  tipo: "Definizione", guida: "§19.6", note: "Def. 6.9", tempo: "2 min")

#voce("Temi", [
  - Vertice: punto di $Q inter cal(A)_Q$.
  - Esiste sempre (esercizio delle note).
  - Si trova mettendo la parametrica dell’asse nell’equazione della quadrica.
])

#voce("Risposta", [Per una quadrica senza centro il vertice è un punto della quadrica che sta anche sull’asse. Si trova scrivendo l’asse in forma parametrica e sostituendolo nell’equazione della quadrica. È il punto in cui si trasla per semplificare l’equazione, al posto del centro.])

#enunciato[*Def. 6.9.* Se $Q$ è priva di centro, un vertice di $Q$ è un punto di $Q inter cal(A)_Q$.]

#voce("Esempio", [
  - Parabola $x^2 - y = 0$: asse $x = 0$; sostituendo, $-y = 0$: vertice $(0, 0)$.
  - Dalle note: per $x^T pm(1, 1, 0; 1, 1, 0; 0, 0, -2) x + 2 (-1, 2, 3) x + 1 = 0$ il vertice è $(5\/8, -9\/8, 3\/2)$.
])

#esercizio([Vertice di $x^2 + 2x + y = 0$.],
  [Asse $x = -1$; sostituendo: $1 - 2 + y = 0$, $y = 1$. Vertice $(-1, 1)$. Infatti $y = -(x + 1)^2 + 1$.])

#scaletta((
  [Definizione: punto della quadrica sull’asse.],
  [Esiste sempre.],
  [Calcolo: parametrica dell’asse nell’equazione.],
  [Esempio della parabola.],
), seguito: (
  [A cosa serve? Si trasla nel vertice (Q.7).],
))

// ---------------- Q.7 ----------------
#domanda("Q.7", [Descrivere l’algoritmo di semplificazione di una quadrica priva di centro.], breve: [Semplificazione senza centro],
  tipo: "Algoritmo", guida: "§19.7", note: "Def. 6.10, Def. 6.11", tempo: "4 min")

#voce("Temi", [
  - Passo 1: vertice $v_0$ e traslazione; resta la parte lineare $b' = pi_(ker A) (b)$, nessun termine noto.
  - Passo 2: base ortonormale di autovettori con $b' \/ norm(b')$ fra i vettori di $ker A$.
  - Forma metrica: $lambda_1 z_1^2 + dots.c + lambda_p z_p^2 + 2 norm(b') z_(p + 1) = 0$.
  - Forma affine: $w_1^2 + dots.c - dots.c + 2 w_(p + 1) = 0$.
])

#voce("Risposta", [Traslo in un vertice: la parte lineare non sparisce, diventa la componente di $b$ nel nucleo di $A$, e il termine noto si annulla perché il vertice sta sulla quadrica. Poi scelgo una base ortonormale di autovettori di $A$ che contenga la direzione di $b'$ nel nucleo: in queste coordinate restano i quadrati degli autovalori non nulli e un solo termine lineare, $2 norm(b') z_(p + 1)$. È la forma metrica; riscalando ottengo la forma affine, con i segni e $2 w_(p + 1)$.])

#enunciato[
  *Def. 6.10.* Forma canonica metrica di una quadrica priva di centro: $lambda_1 z_1^2 + dots.c + lambda_p z_p^2 + 2 norm(b') z_(p + 1) = 0$, con $b' = pi_(ker A) (b)$. \
  *Def. 6.11.* Forma canonica affine: $w_1^2 + dots.c + w_r^2 - w_(r + 1)^2 - dots.c - w_(r + s)^2 + 2 w_(r + s + 1) = 0$.
]

#voce("Esempio", [
  Parabola $x^2 - y = 0$: vertice $0$, $b' = pi_(ker A) (0, -1\/2) = (0, -1\/2)$, $norm(b') = 1\/2$. Metrica: $z_1^2 + z_2 = 0$ (cambiando verso a $z_2$ il segno del termine lineare si sceglie). Dalle note: un cilindro parabolico ha forma affine $w_1^2 + 2 w_2 = 0$.
])

#voce("Attenzione", [Il termine lineare rimasto è $2 norm(b')$ con $b'$ la proiezione su $ker A$, non $2 norm(b)$.])

#esercizio([Forma canonica affine di $x^2 + 2x + y = 0$.],
  [Vertice $(-1, 1)$; con $x' = x + 1$, $y' = y - 1$: $x'^2 + y' = 0$. Forma affine $w_1^2 + 2 w_2 = 0$: parabola.])

#scaletta((
  [Vertice e traslazione: resta $b' = pi_(ker A) (b)$, termine noto nullo.],
  [Base ortonormale di autovettori con $b' \/ norm(b')$.],
  [Forma metrica con un solo termine lineare.],
  [Riscalamento: forma affine.],
  [Esempio della parabola.],
), seguito: (
  [Procedura completa (guida §19.8): prima si decide se c’è un centro, poi si sceglie l’algoritmo.],
))

// ---------------- Q.8 ----------------
#domanda("Q.8", [Spiegare le simmetrie assiali di una quadrica e fornire esempi.], breve: [Simmetrie assiali],
  tipo: "Spiegare", guida: "§19.9", note: "Def. 6.12", tempo: "3 min")

#voce("Temi", [
  - Simmetria: isometria $sigma$ con $sigma(Q) = Q$; $Q$ simmetrica rispetto a $S$ se la riflessione $sigma_S$ è una simmetria.
  - Con centro $v_0$: simmetrica rispetto a $v_0$ e agli iperpiani $v_0 + "Span"(v_i : i != j)$.
  - Senza centro: iperpiani per il vertice ortogonali agli autovettori di autovalore non nullo.
  - La quadrica è sempre simmetrica rispetto al suo asse.
])

#voce("Risposta", [Una simmetria di una quadrica è un’isometria che la manda in se stessa. In una base ortonormale di autovettori di $A$, centrata nel centro, l’equazione contiene solo quadrati: cambiare il segno di una coordinata non la cambia. Quindi la quadrica è simmetrica rispetto agli iperpiani per il centro ortogonali agli autovettori, e rispetto alle rette generate dagli autovettori. Senza centro si usano il vertice e solo gli autovettori con autovalore non nullo.])

#enunciato[*Def. 6.12.* Una simmetria di $Q$ è un’isometria $sigma : RR^n -> RR^n$ con $sigma(Q) = Q$. $Q$ è simmetrica rispetto al sottospazio affine $S$ se la riflessione $sigma_S$ è una simmetria di $Q$.]

#voce("Esempio", [
  - Ellisse $x^2 \/ 4 + y^2 = 1$: simmetrica rispetto all’origine e agli assi $x$ e $y$.
  - Dalle note: una quadrica con autovalori distinti $81, 45, 18$ e centro $0$ ha $6$ simmetrie assiali: le tre rette $V_lambda$ e i tre piani generati da due autovettori.
  - Parabola $x^2 - y = 0$: simmetrica rispetto all’asse $y$, cioè l’asse della quadrica.
])

#esercizio([Rispetto a quali rette è simmetrica l’iperbole $x y = 1$?],
  [$A = pm(0, 1\/2; 1\/2, 0)$, autovettori $(1, 1)$ e $(1, -1)$, centro $0$: le rette $y = x$ e $y = -x$.])

#scaletta((
  [Definizione di simmetria e di simmetria rispetto a un sottospazio.],
  [Con centro: base ortonormale di autovettori, solo quadrati.],
  [Cambio di segno di una coordinata: iperpiani e rette di simmetria.],
  [Senza centro: vertice e autovettori con $lambda != 0$.],
  [Esempi.],
), seguito: (
  [Autovalori ripetuti: simmetrie di rotazione (Q.9).],
))

// ---------------- Q.9 ----------------
#domanda("Q.9", [Dare la definizione di quadrica di rotazione e fornire esempi.], breve: [Quadrica di rotazione],
  tipo: "Definizione", guida: "§19.10", note: "Def. 6.13", tempo: "2–3 min")

#voce("Temi", [
  - $Q$ è di rotazione se $A$ ha un autovalore $lambda$ con $ma(lambda) >= 2$.
  - Una rotazione di asse $v_0 + V_lambda^perp$ è una simmetria di $Q$.
  - In $RR^3$: $lambda (x_1^2 + x_2^2) + dots$: le sezioni con $x_3 = alpha$ sono circonferenze.
])

#voce("Risposta", [Se la matrice $A$ ha un autovalore ripetuto, nel piano del suo autospazio la parte quadratica è $lambda (z_1^2 + z_2^2)$: dipende solo dalla distanza dall’asse. Quindi ogni rotazione attorno all’asse $v_0 + V_lambda^perp$ manda la quadrica in se stessa, e la quadrica si chiama di rotazione. Tagliandola con piani perpendicolari all’asse si ottengono circonferenze, un punto o l’insieme vuoto.])

#enunciato[*Def. 6.13.* Se $A$ ha un autovalore $lambda$ con $ma(lambda) >= 2$, $Q$ è una quadrica di rotazione: una rotazione di asse $v_0 + V_lambda^perp$ è una simmetria di $Q$.]

#voce("Esempio", [
  - Sfera $x^2 + y^2 + z^2 = 1$: autovalore $1$ triplo.
  - Cilindro $x^2 + y^2 = 1$ e paraboloide $z = x^2 + y^2$: autovalore $1$ doppio, asse $z$.
  - Dalle note: autovalori $0$ e $2$ (doppio): rotazione attorno all’asse dei centri, $v_0 + V_0$.
])

#voce("Attenzione", [Per una simmetrica $V_lambda^perp$ è la somma degli altri autospazi: con autovalori $0$ e $2$ doppio, l’asse ha direzione $V_0$.])

#esercizio([$x^2 + y^2 - z^2 = 1$ è di rotazione? Rispetto a quale asse?],
  [Autovalore $1$ doppio con autospazio il piano $x y$: sì, asse $z$. È un iperboloide a una falda di rotazione.])

#scaletta((
  [Definizione: autovalore con $ma >= 2$.],
  [Parte quadratica $lambda (z_1^2 + z_2^2)$: dipende dalla distanza dall’asse.],
  [Rotazioni di asse $v_0 + V_lambda^perp$ sono simmetrie.],
  [Sezioni circolari.],
  [Esempi: sfera, cilindro, paraboloide.],
), seguito: (
  [Nomenclatura completa: tabelle delle note §6.4 e guida §19.11.],
))
