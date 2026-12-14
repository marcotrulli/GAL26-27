#import "../stile.typ": *

= Coniche e quadriche: classificazione e simmetrie (cap. 6)

Questo è l'ultimo capitolo delle note, e mette insieme quasi tutto quello che hai studiato: sistemi lineari e Rouché-Capelli (per il centro), proiezioni ortogonali (per l'asse), teorema spettrale (per eliminare i termini misti) e segnatura (per la forma affine). Se questi strumenti sono chiari, il capitolo è soprattutto una _procedura_ da eseguire con ordine.

== Che cos'è una quadrica (6.1)

#riquadro("semplici")[
  Una quadrica è l'insieme dei punti che risolvono un'equazione di *grado 2* in $n$ variabili. Rispetto a una forma quadratica ci sono due ingredienti in più: una *parte lineare* (monomi di grado 1) e un *termine costante*. In $RR^2$ le quadriche si chiamano *coniche* (ellissi, iperboli, parabole...), in $RR^3$ ritroviamo sfere, cilindri, coni, paraboloidi.
]

#riquadro("formula")[
  *Definizione 6.1.* Una *(ipersuperficie) quadrica* di $RR^n$ è l'insieme
  $ #cornice($Q := {x in RR^n : q(x) = sum_(i,j=1)^n a_(i j) x_i x_j + 2 sum_(i=1)^n b_i x_i + c = 0}$) $
  dove $A = (a_(i j)) in cal(M)_RR (n)$ è *simmetrica e non nulla* (parte quadratica), $b = (b_1, dots, b_n)^T in RR^n$ (parte lineare) e $c in RR$ (termine costante). Se $n = 2$, la quadrica si dice *conica*. \
  In forma matriciale:
  $ #cornice($q(x) = x^T A x + 2 b^T x + c.$) $
]

#riquadro("esempio", titolo: [Esempi delle note])[
  - In $RR^2$: $x_1^2 + 2 x_2^2 = 3$ è un'*ellisse*, $x_1 x_2 = 1$ un'*iperbole*, $x_1^2 - 2 x_2 = 0$ una *parabola*.
  - In $RR^3$: $x_1^2 + x_2^2 + x_3^2 = 1$ è una *sfera*, $x_1^2 + x_2^2 = 1$ un *cilindro* (la variabile $x_3$ è libera).
]

#riquadro("errore")[
  Il fattore $2$ davanti a $b^T x$ funziona come per i termini misti delle forme quadratiche: $b_i$ è la *metà* del coefficiente di $x_i$. Nella conica $x_1^2 - 2 x_2 = 0$ si ha $b = (0, -1)^T$, non $(0, -2)^T$. Lo stesso vale per $A$: fuori diagonale va la metà del coefficiente di $x_i x_j$.
]

== La matrice completa e le quadriche degeneri

Tutti i dati della quadrica si possono mettere in un'unica matrice di ordine $n + 1$, aggiungendo una coordinata uguale a $1$:
$ q(x) = mat(x_1, dots, x_n, 1) mat(A, b; b^T, c; augment: #(hline: 1, vline: 1)) vec(x_1, dots.v, x_n, 1). $

#riquadro("formula")[
  La matrice $A' := mat(A, b; b^T, c; augment: #(hline: 1, vline: 1)) in cal(M)_RR (n + 1)$ è la *matrice completa* della quadrica. \
  *Definizione 6.2.* La quadrica è *degenere* se la matrice completa non ha rango massimo, cioè se $#cornice($det(A') = 0$)$.
]

#riquadro("metodo", titolo: [Metodo operativo: scrivere $A$, $b$, $c$ e $A'$])[
  + Diagonale di $A$: coefficienti dei quadrati $x_i^2$.
  + Fuori diagonale di $A$: metà del coefficiente di $x_i x_j$.
  + $b_i$: metà del coefficiente di $x_i$. $c$: termine noto.
  + $A'$: orla $A$ con la colonna $b$, la riga $b^T$ e l'angolo $c$.

  *Come verificare:* ricalcola $x^T A x + 2 b^T x + c$ e controlla di ritrovare l'equazione di partenza, monomio per monomio.
]

#riquadro("esempio")[
  Per la conica $x_1^2 + 2 x_2^2 - 4 x_1 x_2 + x_1 - 6 x_2 + 5 = 0$: diagonale $1, 2$; termine misto $-4 \/ 2 = -2$; $b = (1\/2, -3)^T$; $c = 5$. Quindi
  $ A = mat(1, -2; -2, 2), quad quad A' = mat(1, -2, 1\/2; -2, 2, -3; 1\/2, -3, 5). $
  *Controllo:* $2 b^T x = x_1 - 6 x_2$. #sym.checkmark
]

#riquadro("errore", titolo: [Refuso nelle note])[
  Nell'esempio di pagina 110 le note scrivono $A = mat(1, -2; -2, 1)$ e mettono $1$ anche in posizione $(2, 2)$ di $A'$. Poiché il coefficiente di $x_2^2$ è $2$, l'entrata corretta è $a_(22) = 2$, come sopra.
]

#riquadro("esempio", titolo: [Degeneri e non degeneri (esempi delle note)])[
  - Le tre coniche $x_1^2 + 2 x_2^2 = 3$, $x_1 x_2 = 1$, $x_1^2 - 2 x_2 = 0$ hanno matrici complete
    $ mat(1, 0, 0; 0, 2, 0; 0, 0, -3), quad mat(0, 1\/2, 0; 1\/2, 0, 0; 0, 0, -1), quad mat(1, 0, 0; 0, 0, -1; 0, -1, 0), $
    tutte con determinante non nullo: sono *non degeneri*.
  - $x_1^2 - 1 = 0$ ha $A' = "diag"(1, 0, -1)$, con $det = 0$: è una *coppia di rette parallele* $x_1 = plus.minus 1$.
  - $x_1^2 + 2 x_1 x_2 + x_2^2 - 2 x_1 - 2 x_2 + 1 = (x_1 + x_2 - 1)^2 = 0$ ha $A' = mat(1, 1, -1; 1, 1, -1; -1, -1, 1)$, di rango 1: è una *retta doppia*.
]

#riquadro("semplici")[
  “Degenere” significa che la quadrica si spezza in oggetti più semplici (rette, piani, un punto) oppure è vuota in modo “speciale”. Nelle tabelle finali le degeneri sono segnate con (D).
]

== Cambiare riferimento per semplificare: classificazione metrica e affine

La domanda delle note è: esiste un cambio di coordinate in cui l'equazione diventa più semplice? L'esempio guida è la conica
$ 3 x_1^2 + 2 x_1 x_2 + 3 x_2^2 - 1 = x^T A x - 1 = 0, quad A = mat(3, 1; 1, 3). $
$A$ è simmetrica, con autovalori $4$ e $2$ e autovettori ortonormali $1/sqrt(2) (1, 1)^T$, $1/sqrt(2) (1, -1)^T$. Detta $P$ la matrice ortogonale con queste colonne, $P^T A P = D = "diag"(4, 2)$, e con $x = P y$:
$ 0 = (P y)^T A (P y) - 1 = y^T P^T A P y - 1 = y^T D y - 1 <==> 4 y_1^2 + 2 y_2^2 = 1. $
È un'*ellisse*. Se poi poni $z_1 = 2 y_1$, $z_2 = sqrt(2) y_2$, ottieni $z_1^2 + z_2^2 = 1$: la circonferenza unitaria.

#riquadro("semplici")[
  Il primo cambio ($x = P y$ con $P$ ortogonale) è una *rotazione/riflessione*: non deforma nulla, quindi l'ellisse resta la stessa ellisse con gli assi allineati. Il secondo cambio *stira* gli assi: l'ellisse diventa una circonferenza. Entrambe le equazioni descrivono “un'ellisse”, ma solo la prima conserva le misure.
]

#riquadro("formula")[
  *Definizione 6.3.* Un processo di semplificazione (o *classificazione*) dell'equazione di $Q$ si dice
  - *metrico* se le trasformazioni ammesse sono solo *isometrie*: matrici ortogonali e traslazioni;
  - *affine* se le trasformazioni ammesse sono matrici *invertibili* e traslazioni.
  Classificare una quadrica significa determinarne la *forma canonica* (metrica o affine).
]

Nell'esempio, $4 y_1^2 + 2 y_2^2 = 1$ è il risultato di una semplificazione metrica; $z_1^2 + z_2^2 = 1$ di una semplificazione affine, perché $mat(2, 0; 0, sqrt(2))$ non è ortogonale.

#riquadro("esame")[
  La forma metrica conserva gli *autovalori* (quindi lunghezze dei semiassi, distanze...). La forma affine conserva solo i *segni*: per questo, come per Sylvester, tutti i coefficienti diventano $plus.minus 1$ o $0$. Se la consegna chiede la forma _metrica_, non normalizzare i coefficienti.
]

== Centro di simmetria (6.1.1)

#riquadro("semplici")[
  Un centro è un punto rispetto al quale la quadrica è simmetrica: se un punto sta su $Q$, ci sta anche il suo simmetrico. La sfera e l'ellisse hanno un centro, la parabola no. Se il centro esiste, ci si sposta lì con una traslazione e la parte lineare sparisce.
]

*Centro nell'origine.* $Q$ è simmetrica rispetto a $0$ quando $q(x) = q(-x)$ per ogni $x$, cioè
$ x^T A x + 2 b^T x + c = x^T A x - 2 b^T x + c <==> b^T x = 0 quad forall x in RR^n, $
cioè $b = 0$. Quindi *$Q$ è simmetrica rispetto a $0$ se e solo se $b = 0$*.

*Centro in un punto $v_0$.* La strategia delle note è traslare $v_0$ nell'origine e controllare se la parte lineare si annulla.

#riquadro("dimostrazione", titolo: [Dimostrazione ragionata: l'equazione dopo una traslazione (6.1)])[
  Pongo $y = x - v_0$, cioè $x = y + v_0$, e sviluppo:
  $ 0 = (y + v_0)^T A (y + v_0) + 2 b^T (y + v_0) + c = y^T A y + y^T A v_0 + v_0^T A y + v_0^T A v_0 + 2 b^T y + 2 b^T v_0 + c. $
  *Il punto chiave:* $y^T A v_0 = v_0^T A y$. Infatti $y^T A v_0$ è una matrice $1 times 1$, quindi coincide con la sua trasposta $(y^T A v_0)^T = v_0^T A^T y$, e $A^T = A$. Raccogliendo:
  $ #cornice($0 = y^T A y + 2 (A v_0 + b)^T y + c', quad quad c' = q(v_0) = v_0^T A v_0 + 2 b^T v_0 + c.$) $
  La parte quadratica *non cambia* ($A$ resta $A$); la nuova parte lineare è $b' = A v_0 + b$. Per eliminarla basta scegliere $v_0$ con $A v_0 = -b$.
]

#riquadro("formula")[
  *Definizione 6.4.* $Q$ si dice *a centro* se ha un centro di simmetria, cioè se l'*equazione dei centri*
  $ #cornice($A x = -b$) $
  ha almeno una soluzione. L'insieme $op("Sol")(A | -b)$ è l'*insieme dei centri di simmetria*. \
  *Osservazione.* Se $"rg"(A) = n$, $A$ è invertibile e il centro è unico.
]

#riquadro("esempio", titolo: [Esempi delle note: uno, infiniti, nessun centro])[
  - $A = mat(1, 1, -1; 1, 2, 0; -1, 0, -1)$, $b = (1, -1, 0)^T$, $c = 1$. Il sistema $(A | -b) = mat(1, 1, -1, -1; 1, 2, 0, 1; -1, 0, -1, 0; augment: #3)$ ha l'unica soluzione $(-1, 1, 1)^T$ ($det A = -3 != 0$): *un centro*.
  - $A = mat(1, 1, 0; 1, 1, 0; 0, 0, 2)$, $b = (-3, -3, -3)^T$, $c = 11$. Il sistema dà $x_1 + x_2 = 3$, $2 x_3 = 3$, quindi $op("Sol")(A | -b) = {(3 - t, t, 3/2)^T : t in RR}$: *una retta di centri*.
  - $A = mat(1, 1, 0; 1, 1, 0; 0, 0, -2)$, $b = (-1, 2, 3)^T$, $c = 1$. Le prime due equazioni sono $x_1 + x_2 = 1$ e $x_1 + x_2 = -2$: incompatibili, *nessun centro*.
  Vedremo che sono, nell'ordine, un iperboloide iperbolico, un cilindro ellittico e un paraboloide iperbolico.
]

#riquadro("errore")[
  Il termine noto dell'equazione dei centri è $-b$, cioè *meno la metà* dei coefficienti lineari. Un errore di segno qui sposta il centro e falsa $c'$, quindi la forma canonica.
]

== Quadriche a centro: forma canonica metrica e affine (6.2.1)

Le note separano le quadriche *a centro* (sfere, cilindri...) da quelle *senza centro* (parabole...): nel primo caso una traslazione elimina tutta la parte lineare, nel secondo no. Sia ora $Q$ a centro e $v_0 in op("Sol")(A | -b)$.

#riquadro("dimostrazione", titolo: [Dimostrazione ragionata: tre trasformazioni in fila])[
  + *Traslazione* $y = x - v_0$. Per la (6.1), con $A v_0 + b = 0$:
    $ 0 = y^T A y + c', quad c' = 2 b^T v_0 + underbrace(v_0^T A, -b^T) v_0 + c = #cornice($b^T v_0 + c$). $
  + *Isometria lineare* $y = P z$. Per il teorema spettrale esiste $P$ ortogonale, $P = M_cal(E)^cal(C) ("id")$ con $cal(C)$ base ortonormale di autovettori di $A$, tale che $P^T A P = D = "diag"(lambda_1, dots, lambda_n)$. Allora
    $ 0 = (P z)^T A (P z) + c' = z^T D z + c'. $
    Restano solo i quadrati e la costante: niente termini lineari, niente termini misti. La matrice completa è $"diag"(lambda_1, dots, lambda_n, c')$.
  + *Dilatazione* (solo nel caso affine): come nella dimostrazione del Teorema 5.50, divido ogni coordinata per la radice del valore assoluto del coefficiente. Con $z_i = w_i \/ alpha_i$, dove $alpha_i = sqrt(abs(lambda_i))$ se $c' = 0$ e $alpha_i = sqrt(abs(lambda_i \/ c'))$ se $c' != 0$:
    $ 0 = sum_i "sgn"(lambda_i) w_i^2 quad (c' = 0), quad quad 0 = 1 + sum_i "sgn"(lambda_i / c') w_i^2 quad (c' != 0). $
  In parole: *ogni coefficiente viene sostituito dal suo segno*.
]

#riquadro("formula")[
  *Definizione 6.5 (forma canonica metrica, quadrica a centro).* Detti $lambda_1, dots, lambda_p$ gli autovalori *non nulli* di $A$:
  $ #cornice($lambda_1 z_1^2 + dots + lambda_p z_p^2 = 0 quad "se" c' = 0, quad quad lambda_1 / c' z_1^2 + dots + lambda_p / c' z_p^2 + 1 = 0 quad "se" c' != 0.$) $
  *Definizione 6.6 (forma canonica affine, quadrica a centro).* Detta $(r, s, n - (r + s))$ la segnatura della forma quadratica associata ad $A$:
  $ w_1^2 + dots + w_r^2 - w_(r+1)^2 - dots - w_(r+s)^2 & = 0 quad "se" c' = 0, \
    w_1^2 + dots + w_r^2 - w_(r+1)^2 - dots - w_(r+s)^2 + 1 & = 0 quad "se" c' > 0, \
    w_1^2 + dots + w_r^2 - w_(r+1)^2 - dots - w_(r+s)^2 - 1 & = 0 quad "se" c' < 0. $
]

#riquadro("semplici")[
  Per la forma *affine* non servono gli autovalori esatti: bastano la segnatura di $A$ (Cartesio, traccia e determinante in $RR^2$) e il *segno* di $c'$. Per la forma *metrica* servono gli autovalori, ma non gli autovettori: la matrice $P$ garantisce che il cambio esiste, e non va calcolata se la consegna chiede solo la forma canonica.
]

#riquadro("esempio", titolo: [Esempio svolto: una conica a centro (dalle note)])[
  $C : 3 x_1^2 + 2 x_1 x_2 + 3 x_2^2 + 2 x_1 + 6 x_2 + 1 = 0$. \
  *Procedimento 1.* $A = mat(3, 1; 1, 3)$, $b = (1, 3)^T$, $c = 1$. \
  *Procedimento 2.* Equazione dei centri: $mat(3, 1, -1; 1, 3, -3; augment: #2) attach(-->, t: "MEG") mat(3, 0, 0; 0, 1, -1; augment: #2)$, quindi l'unico centro è $v_0 = (0, -1)^T$. \
  *Procedimento 3.* $c' = b^T v_0 + c = (1, 3) dot (0, -1)^T + 1 = -2$. Con $x = y + v_0$: $3 y_1^2 + 2 y_1 y_2 + 3 y_2^2 - 2 = 0$. \
  *Procedimento 4.* $p_A (t) = t^2 - 6 t + 8 = (t - 4)(t - 2)$: autovalori $2, 4$. \
  *Risultato:*
  $ "metrica: " #cornice($2 z_1^2 + 4 z_2^2 - 2 = 0$), quad quad "affine: " #cornice($w_1^2 + w_2^2 - 1 = 0$) quad ("ellisse"). $
  *Controllo:* il centro deve annullare il “gradiente”: $A v_0 + b = (-1, -3)^T + (1, 3)^T = 0$. #sym.checkmark Inoltre $c' = q(v_0) = 3 - 6 + 1 = -2$. #sym.checkmark
]

#riquadro("esempio", titolo: [Esempio svolto: infiniti centri])[
  $A = mat(1, 1, 0; 1, 1, 0; 0, 0, 2)$, $b = (-3, -3, -3)^T$, $c = 11$, con centri $(3 - t, t, 3/2)^T$. \
  *Procedimento 1.* Scelgo $v_0 = (3, 0, 3/2)^T$. Allora $c' = b^T v_0 + c = -9 - 9/2 + 11 = -5/2$, e con $y = x - v_0$:
  $ y_1^2 + 2 y_1 y_2 + y_2^2 + 2 y_3^2 - 5/2 = 0. $
  *Procedimento 2.* $p_A (t) = t (t - 2)^2$: autovalori $0$ e $2$ (doppio). \
  *Risultato:* forma metrica $2 z_1^2 + 2 z_2^2 - 5/2 = 0$, forma affine $w_1^2 + w_2^2 - 1 = 0$ (*cilindro ellittico*). \
  *Controllo:* $c' = q(v_0)$ direttamente: $(x_1 + x_2)^2 + 2 x_3^2 = 9 + 9/2$, $2 b^T v_0 = -27$, quindi $q(v_0) = 27/2 - 27 + 11 = -5/2$. #sym.checkmark
]

#riquadro("errore", titolo: [Refuso nelle note])[
  A pagina 115 le note scrivono $c' = -9 - 9/2 + 11 = -1/2$, ma la somma vale $-5/2$. L'equazione traslata è quindi $y_1^2 + 2 y_1 y_2 + y_2^2 + 2 y_3^2 - 5/2 = 0$ e la forma metrica $2 z_1^2 + 2 z_2^2 - 5/2 = 0$. La forma affine (cilindro ellittico) non cambia, perché dipende solo dal segno di $c'$.
]

#riquadro("esame")[
  Se i centri sono infiniti, *puoi scegliere quello che vuoi*: $c' = q(v_0)$ è lo stesso per tutti i centri. Infatti due centri differiscono per un $u in ker A$, e dalla (6.1) con $b' = 0$ si ha $q(v_0 + u) = u^T A u + c' = c'$. Scegli il centro con i conti più semplici.
]

== Quadriche senza centro: asse e vertice (6.2.2)

Ora $A x = -b$ non ha soluzioni, cioè $b in.not op("Col")(A)$. Per Rouché-Capelli $"rg"(A) < "rg"(A | -b)$, e in particolare $"rg"(A) < n$. L'idea delle note: risolvere il sistema *nel modo migliore possibile*, sostituendo $b$ con il vettore di $op("Col")(A)$ più vicino, cioè la sua proiezione ortogonale.

#riquadro("semplici")[
  Detto $W := op("Col")(A)$ e $tilde(b) := pi_W (b)$, il sistema $A x = -tilde(b)$ ha *sempre* soluzione, perché $-tilde(b) in W$. È la stessa idea della migliore approssimazione vista con le proiezioni: quando il bersaglio non è raggiungibile, punti al punto più vicino raggiungibile.
]

#teorema[
  *Lemma 6.7.* Sia $A in cal(M)_RR (n)$ simmetrica e $W = op("Col")(A)$. Allora:
  + $ker A = ker A^2 = W^perp$;
  + per ogni $b in RR^n$, detto $tilde(b) := pi_W (b)$, si ha $#cornice($op("Sol")(A | -tilde(b)) = op("Sol")(A^2 | -A b)$)$.
]

#riquadro("dimostrazione")[
  *i) $ker A subset.eq ker A^2$.* Se $A v = 0$, allora $A^2 v = A (A v) = A 0 = 0$. \
  *$ker A^2 subset.eq ker A$.* Se $A^2 v = 0$, uso la norma:
  $ norm(A v)^2 = ⟨A v, A v⟩ = v^T A^T A v = v^T A^2 v = 0 $
  (la terza uguaglianza usa $A^T = A$), quindi $A v = 0$. \
  *$W^perp = ker A$.* $op("Col")(A)^perp = op("Rig")(A)^perp$ perché $A = A^T$, e i vettori ortogonali a tutte le righe sono proprio le soluzioni di $A x = 0$. \
  *ii)* Scrivo $b = b' + tilde(b)$ con $b' = pi_(W^perp) (b)$; per il punto i), $b' in ker A$, cioè $A b' = 0$. Se $A v = -tilde(b)$, allora
  $ A^2 v = -A tilde(b) = -A (b' + tilde(b)) = -A b. $
  Quindi $op("Sol")(A | -tilde(b)) subset.eq op("Sol")(A^2 | -A b)$. Sono due sottospazi affini con la *stessa giacitura* ($ker A = ker A^2$), quindi della stessa dimensione: uno contenuto nell'altro, sono uguali.
]

#riquadro("formula")[
  *Definizione 6.8.* L'*asse* della quadrica è
  $ #cornice($cal(A)_Q = op("Sol")(A | -tilde(b)) = op("Sol")(A^2 | -A b)$), quad tilde(b) = pi_(op("Col")(A)) (b). $
  *Osservazioni.* (i) L'asse esiste sempre. (ii) Se $Q$ è a centro, $tilde(b) = b$ e l'asse coincide con l'insieme dei centri. (iii) Se $Q$ è senza centro, $"rg"(A) < n$ e quindi, per Rouché-Capelli, $dim cal(A)_Q >= 1$. \
  *Definizione 6.9.* Se $Q$ è senza centro, un *vertice* di $Q$ è un punto $v_0 in Q inter cal(A)_Q$. Le note affermano (lasciandolo come esercizio) che un vertice esiste sempre.
]

#riquadro("metodo", titolo: [Metodo operativo: asse e vertice])[
  + Calcola $A^2$ e $A b$, poi risolvi $A^2 x = -A b$ con Gauss: ottieni l'asse in forma parametrica. Così eviti di calcolare la proiezione $tilde(b)$.
  + Sostituisci il punto generico dell'asse nell'equazione $q(x) = 0$: ottieni un'equazione nel parametro, e le sue soluzioni danno i vertici.

  *Come verificare:* il vertice deve soddisfare $q(v_0) = 0$, e $A v_0 + b$ deve stare in $ker A$ (cioè $A (A v_0 + b) = 0$).
]

#riquadro("esempio", titolo: [Esempi delle note])[
  - *Parabola* $x_1^2 - x_2 = 0$: $A = "diag"(1, 0)$, $b = (0, -1/2)^T$. Poiché $A b = 0$, l'asse è $ker A^2 = ker A = "Span"((0, 1)^T)$. Sostituendo $(0, t)$: $-t = 0$, quindi il vertice è $v_0 = 0$.
  - $A = mat(1, 1, 0; 1, 1, 0; 0, 0, -2)$, $b = (-1, 2, 3)^T$, $c = 1$ (senza centro). Si ha $A^2 = mat(2, 2, 0; 2, 2, 0; 0, 0, 4)$ e $-A b = (-1, -1, 6)^T$:
    $ (A^2 | -A b) = mat(2, 2, 0, -1; 2, 2, 0, -1; 0, 0, 4, 6; augment: #3) quad ==> quad cal(A) = {(-1/2 - t, thick t, thick 3/2)^T : t in RR}. $
    Sostituendo nell'equazione ottieni $6 t + 27/4 = 0$, cioè $t = -9/8$: l'unico vertice è $v_0 = (5/8, -9/8, 3/2)^T$.
]

== Quadriche senza centro: forma canonica metrica e affine

Sia $v_0$ un vertice: $A v_0 = -pi_W (b)$ con $W = op("Col")(A)$, e $q(v_0) = 0$.

#riquadro("dimostrazione", titolo: [Dimostrazione ragionata: la parte lineare si riduce a un solo termine])[
  + *Traslazione* $y = x - v_0$. Per la (6.1):
    $ 0 = y^T A y + 2 b'^T y + c', quad b' = A v_0 + b = b - pi_W (b) = #cornice($pi_(ker A) (b)$), quad c' = q(v_0) = 0. $
    (Si usa $W^perp = ker A$ dal Lemma 6.7.) Nota che $b' != 0$: altrimenti $b in W$ e la quadrica avrebbe un centro.
  + *Isometria lineare* $y = P z$. Il vettore $b' \/ norm(b')$ sta in $ker A = V_0$, quindi (come nel Passo 3 della procedura del teorema spettrale) posso scegliere una base ortonormale di autovettori
    $ cal(C) = {c_1, dots, c_p, thick b' / norm(b'), thick c_(p+2), dots, c_n}, $
    con $c_1, dots, c_p$ relativi agli autovalori non nulli ($p = "rg"(A)$) e gli altri una base ortonormale di $ker A$. Con $P = M_cal(E)^cal(C) ("id")$:
    $ 0 = z^T P^T A P z + 2 (P^T b')^T z, quad P^T A P = "diag"(lambda_1, dots, lambda_p, 0, dots, 0). $
    $P^T b' = P^(-1) b'$ sono le coordinate di $b'$ nella base $cal(C)$, cioè $(0, dots, 0, norm(b'), 0, dots, 0)^T$ con $norm(b')$ al posto $p + 1$.
  + *Dilatazione* (solo nel caso affine): $z_i = w_i \/ sqrt(abs(lambda_i))$ per $i <= p$, $z_(p+1) = w_(p+1) \/ norm(b')$, le altre invariate. Si ottiene
    $ 0 = sum_(i=1)^p "sgn"(lambda_i) w_i^2 + 2 w_(p+1). $
    Usando $-norm(b')$ al posto di $norm(b')$ nella dilatazione si ottiene $-2 w_(p+1)$: il segno del termine lineare si può *sempre* scegliere positivo.
]

#riquadro("formula")[
  *Definizione 6.10 (forma canonica metrica, quadrica senza centro).*
  $ #cornice($lambda_1 z_1^2 + dots + lambda_p z_p^2 + 2 norm(b') z_(p+1) = 0, quad b' = pi_(ker A) (b)$) $
  con $lambda_1, dots, lambda_p$ autovalori non nulli di $A$. \
  *Definizione 6.11 (forma canonica affine, quadrica senza centro).* Con $(r, s, n - (r + s))$ segnatura di $A$:
  $ #cornice($w_1^2 + dots + w_r^2 - w_(r+1)^2 - dots - w_(r+s)^2 + 2 w_(r+s+1) = 0.$) $
]

#riquadro("semplici")[
  Per la forma metrica non ti serve il vertice: bastano gli autovalori non nulli e la *norma* della proiezione di $b$ su $ker A$. Il vertice serve solo se la consegna chiede dove si trova la quadrica (asse, vertice, simmetrie).
]

#riquadro("esempio", titolo: [Esempio svolto: paraboloide iperbolico (dalle note)])[
  $A = mat(1, 1, 0; 1, 1, 0; 0, 0, -2)$, $b = (-1, 2, 3)^T$, $c = 1$: senza centro, come visto. \
  *Procedimento 1.* $"rg"(A) = 2$, $ker A = "Span"((1, -1, 0)^T)$. Proietto $b$:
  $ b' = pi_(ker A) (b) = (⟨(-1, 2, 3)^T, (1, -1, 0)^T⟩) / norm((1, -1, 0)^T)^2 vec(1, -1, 0) = -3/2 vec(1, -1, 0), quad norm(b') = 3 / sqrt(2). $
  *Procedimento 2.* $p_A (t) = (t + 2)(t^2 - 2 t) = t (t - 2)(t + 2)$: autovalori non nulli $2, -2$. \
  *Risultato:* forma metrica $#cornice($2 z_1^2 - 2 z_2^2 + 3 sqrt(2) z_3 = 0$)$, forma affine $#cornice($w_1^2 - w_2^2 + 2 w_3 = 0$)$ (*paraboloide iperbolico*). \
  *Controllo:* $2 norm(b') = 6 \/ sqrt(2) = 3 sqrt(2)$, e $b'$ deve risolvere $A b' = 0$: $A (1, -1, 0)^T = 0$. #sym.checkmark
]

#riquadro("esempio", titolo: [Esempio svolto: cilindro parabolico])[
  $A = mat(1, -1, 0; -1, 1, 0; 0, 0, 0)$, $b = (-2, -2, -2)^T$, $c = 4$. \
  *Procedimento 1.* $(A | -b) = mat(1, -1, 0, 2; -1, 1, 0, 2; 0, 0, 0, 2; augment: #3)$ non ha soluzione: senza centro. \
  *Procedimento 2.* $A$ ha *rango 1*: $ker A = {x_1 = x_2} = "Span"((1, 1, 0)^T, (0, 0, 1)^T)$, base già ortogonale. Proietto $b$ su ciascun vettore:
  $ b' = (-4)/2 vec(1, 1, 0) + (-2)/1 vec(0, 0, 1) = vec(-2, -2, -2) = b, quad norm(b') = 2 sqrt(3). $
  (Infatti $b perp (1, -1, 0)^T$, che genera $op("Col")(A)$: $b$ sta già in $ker A$.) \
  *Procedimento 3.* $p_A (t) = t (t^2 - 2 t) = t^2 (t - 2)$: unico autovalore non nullo $2$. \
  *Risultato:* forma metrica $#cornice($2 z_1^2 + 4 sqrt(3) z_2 = 0$)$, forma affine $w_1^2 + 2 w_2 = 0$ (*cilindro parabolico*). \
  *Controllo:* $"rg"(A) = 1$ è coerente con $p_A$, che ha $0$ come radice doppia ($dim ker A = m_a (0) = 2$ per una simmetrica).
]

#riquadro("errore", titolo: [Refuso nelle note])[
  A pagina 118 le note dicono che questa $A$ ha rango 2 e che $ker A = "Span"((1, 1, 0)^T)$, e proiettano $(2, 2, 2)^T = -b$ ottenendo $norm(b') = 2 sqrt(2)$ e la forma metrica $2 z_1^2 + 4 sqrt(2) z_2 = 0$. In realtà $"rg"(A) = 1$ (lo conferma lo stesso $p_A = t^2 (t - 2)$), il nucleo ha dimensione 2 e $norm(b') = 2 sqrt(3)$, quindi la forma metrica corretta è $2 z_1^2 + 4 sqrt(3) z_2 = 0$. La forma affine $w_1^2 + 2 w_2 = 0$ resta giusta.
]

#riquadro("errore")[
  Quando $dim ker A >= 2$ devi proiettare $b$ su *tutto* $ker A$, usando una base *ortogonale* del nucleo (se non lo è, prima Gram-Schmidt). Proiettare su un solo vettore del nucleo dà una norma troppo piccola.
]

== La procedura di classificazione completa (6.2.3)

#riquadro("metodo", titolo: [Metodo operativo: sintesi delle note])[
  *Input:* $Q : x^T A x + 2 b^T x + c = 0$. *Domanda:* $A x = -b$ ha soluzione?

  *Sì (a centro):*
  + calcola un centro $v_0 in op("Sol")(A | -b)$ e $c' = b^T v_0 + c$;
  + calcola gli autovalori non nulli $lambda_1, dots, lambda_p$ di $A$;
  + forma metrica: $sum lambda_i z_i^2 = 0$ se $c' = 0$, $sum (lambda_i \/ c') z_i^2 + 1 = 0$ se $c' != 0$.

  *No (senza centro):*
  + calcola $b' = pi_(ker A) (b)$ e $norm(b')$;
  + calcola gli autovalori non nulli $lambda_1, dots, lambda_p$ di $A$;
  + forma metrica: $sum lambda_i z_i^2 + 2 norm(b') z_(p+1) = 0$.

  *In entrambi i casi*, per la forma affine sostituisci ogni coefficiente con il suo segno.

  *Come verificare:* $p$ deve essere $"rg"(A)$; nel caso a centro $c' = q(v_0)$; la forma affine deve comparire in una riga delle tabelle della sezione “Nomenclatura”.
]

#riquadro("esempio", titolo: [Esempio svolto: classificazione affine con Cartesio])[
  $A = mat(1, 1, -1; 1, 2, 0; -1, 0, -1)$, $b = (1, -1, 0)^T$, $c = 1$. \
  *Procedimento 1.* $op("tr")(A) = 2$, somma dei minori principali $2 times 2$: $1 - 2 - 2 = -3$, $det A = -3$. Quindi
  $ p_A (t) = t^3 - 2 t^2 - 3 t + 3. $
  Segni $(+, -, -, +)$: due variazioni, nessuna radice nulla. Segnatura $(2, 1, 0)$. \
  *Procedimento 2.* Il centro è $v_0 = (-1, 1, 1)^T$ (calcolato prima), quindi $c' = b^T v_0 + c = -1 - 1 + 1 = -1 < 0$. \
  *Risultato:* con $c' < 0$ la Definizione 6.6 dà $w_1^2 + w_2^2 - w_3^2 - 1 = 0$, cioè, cambiando segno e riordinando,
  $ #cornice($x_1^2 - x_2^2 - x_3^2 + 1 = 0$) quad ("iperboloide iperbolico, a una falda"). $
  *Controllo:* il prodotto degli autovalori è $det A = -3 < 0$, compatibile con due positivi e un negativo. #sym.checkmark
]

#riquadro("errore", titolo: [Refuso nelle note])[
  A pagina 119 il polinomio caratteristico è scritto $t^3 - 2 t^2 - 3 t + 2$. Il termine noto di $det(t I_3 - A)$ è $-det A = 3$, quindi $p_A (t) = t^3 - 2 t^2 - 3 t + 3$. La successione dei segni non cambia, e la segnatura $(2, 1, 0)$ resta corretta.
]

#riquadro("esame")[
  Per la forma *affine* di una quadrica a centro ti servono solo *tre informazioni*: la segnatura di $A$, l'esistenza del centro e il segno di $c'$. Non calcolare autovalori esatti se non è richiesta la forma metrica: Cartesio (o traccia e determinante in $RR^2$) basta.
]

== Simmetrie di una quadrica (6.3)

#riquadro("formula")[
  *Definizione 6.12.* Sia $Q subset RR^n$ una quadrica.
  + Una *simmetria* di $Q$ è un'isometria $sigma : RR^n -> RR^n$ con $sigma(Q) = Q$, cioè $sigma(v) in Q <==> v in Q$.
  + $Q$ è *simmetrica rispetto al sottospazio affine* $S = P_0 + W$ se la riflessione $sigma_S$ rispetto a $S$ è una simmetria di $Q$.
]

#riquadro("semplici")[
  Le simmetrie si leggono dagli *autovettori* di $A$: nella forma canonica compaiono solo quadrati $z_i^2$, quindi cambiare segno a una coordinata non cambia l'equazione. Cambiare segno a $z_j$ è proprio la riflessione rispetto all'iperpiano ortogonale a $v_j$; cambiare segno a tutte le coordinate tranne $z_j$ è la riflessione rispetto alla retta $v_0 + v_j RR$.
]

*Quadrica a centro.* Se $v_0$ è un centro, $Q$ è simmetrica rispetto a $v_0$: $v in Q <==> 2 v_0 - v in Q$. Se $cal(B) = {v_1, dots, v_n}$ è una base ortonormale di autovettori di $A$, ci sono due famiglie di riflessioni che sono simmetrie di $Q$ (la verifica è un esercizio delle note):
- rispetto alle *rette* $v_0 + v_j RR$;
- rispetto agli *iperpiani* per $v_0$ ortogonali a $v_j$:
  $ H_j = {x in RR^n : ⟨x - v_0, v_j⟩ = 0} = v_0 + "Span"(v_1, dots, v_(j-1), v_(j+1), dots, v_n). $

*Quadrica senza centro.* Se $v_1, dots, v_p$ sono gli autovettori con autovalore non nullo ($p = "rg"(A)$) e $v_0 in Q inter cal(A)_Q$ è un vertice, si hanno $p$ simmetrie, rispetto agli iperpiani
$ H_j = {x in RR^n : ⟨x - v_0, v_j⟩ = 0}, quad j in {1, dots, p}. $
Ognuno di questi iperpiani *contiene l'asse* $cal(A)_Q$. Le note osservano inoltre che una quadrica è sempre simmetrica rispetto al proprio asse (esercizio).

#riquadro("esempio", titolo: [Esempio svolto: sei simmetrie (dalle note)])[
  $x^T A x - 9 = 0$ con $A = mat(37, 20, 2; 20, 49, 22; 2, 22, 58)$. Poiché $b = 0$, l'unico centro è $0$ ($A$ è invertibile). \
  *Procedimento.* Autovalori distinti $81, 45, 18$, con autospazi
  $ V_81 = "Span"((1, 2, 2)^T), quad V_45 = "Span"((-2, -1, 2)^T), quad V_18 = "Span"((2, -2, 1)^T). $
  *Risultato:* 6 simmetrie: 3 rispetto alle rette $V_lambda$, e 3 rispetto ai piani generati da due dei tre autovettori, per esempio $H_1 = "Span"((1, 2, 2)^T, (-2, -1, 2)^T)$. \
  *Controllo:* $A (1, 2, 2)^T = (81, 162, 162)^T = 81 (1, 2, 2)^T$. #sym.checkmark
]

#riquadro("esempio", titolo: [Esempio svolto: simmetrie di una quadrica senza centro])[
  $A = mat(1, 1, 0; 1, 1, 0; 0, 0, -2)$, $b = (-1, 2, 3)^T$, $c = 1$, con asse $cal(A) = {(-1/2 - t, t, 3/2)^T}$. \
  Autospazi: $V_0 = "Span"((-1, 1, 0)^T)$, $V_(-2) = "Span"((0, 0, 1)^T)$, $V_2 = "Span"((1, 1, 0)^T)$. \
  Per ogni $lambda != 0$ prendo il piano ortogonale a $V_lambda$ per un punto dell'asse, per esempio $(-1/2, 0, 3/2)^T$:
  $ #cornice($pi_2 : x + y = -1/2, quad quad pi_(-2) : z = 3/2.$) $
  *Controllo:* entrambi i piani contengono l'asse: $(-1/2 - t) + t = -1/2$ e la terza coordinata è sempre $3/2$. #sym.checkmark
]

#riquadro("esempio", titolo: [Esempio svolto: una retta di centri])[
  La quadrica $(x_1 + x_2)^2 + 2 x_3^2 - 6 (x_1 + x_2 + x_3) + 11 = 0$ (cioè $A = mat(1, 1, 0; 1, 1, 0; 0, 0, 2)$, $b = (-3, -3, -3)^T$, $c = 11$) ha la retta di centri $S = {(3 - t, t, 3/2)^T}$. È simmetrica rispetto a ogni centro e anche rispetto alla retta $S$. \
  *Calcolo della riflessione.* $S$ passa per $(3/2, 3/2, 3/2)^T$ con direzione $(-1, 1, 0)^T$; con $sigma_S (v) = 2 pi_S (v) - v$ si ottiene
  $ sigma_S ((x, y, z)^T) = (3 - y, thick 3 - x, thick 3 - z)^T. $
  Sostituendo, $x + y$ diventa $6 - (x + y)$ e $z$ diventa $3 - z$: l'equazione si riottiene identica.
]

#riquadro("errore", titolo: [Refuso nelle note])[
  A pagina 120 le note scrivono $sigma_S ((x, y, z)^T) = (3 - x, 3 - y, 3 - z)^T$. Questa è la *simmetria centrale* rispetto al centro $(3/2, 3/2, 3/2)^T$, non la riflessione rispetto alla retta $S$ (i punti di $S$ non restano fermi). La riflessione rispetto a $S$ è $(3 - y, 3 - x, 3 - z)^T$, come sopra. Entrambe sono simmetrie della quadrica, perché l'equazione dipende solo da $x + y$ e da $z$.
]

== Quadriche di rotazione

#riquadro("formula")[
  *Definizione 6.13.* Se $A$ ha un autovalore $lambda$ con $m_a (lambda) >= 2$, allora $Q$ è una *quadrica di rotazione*: una rotazione di asse $v_0 + V_lambda^perp$ è una simmetria di $Q$.
]

#riquadro("semplici")[
  Se due autovalori coincidono, nella forma canonica compare $lambda (z_1^2 + z_2^2)$: conta solo la distanza dall'asse, quindi ruotare intorno all'asse non cambia nulla. In $RR^3$, per $lambda != 0$ le forme canoniche diventano
  $ x_1^2 + x_2^2 = -c' / lambda - lambda_3 / lambda x_3^2 quad ("a centro"), quad quad x_1^2 + x_2^2 = -(2 norm(b')) / lambda x_3 quad ("senza centro"), $
  e tagliando con un piano $x_3 = alpha$ ottieni l'insieme vuoto, un punto oppure una *circonferenza*.
]

#riquadro("esempio", titolo: [Esempi delle note])[
  - $A = mat(1, 1, 0; 1, 1, 0; 0, 0, 2)$, $b = (-3, -3, -3)^T$, $c = 11$: autovalori $0$ e $2$ (doppio). L'asse di rotazione è $v_0 + V_2^perp$ con $v_0 in cal(A)_Q$. Poiché $A$ è simmetrica, $V_2^perp = V_0$, quindi l'asse di rotazione coincide con l'asse della quadrica (la retta dei centri).
  - $x^T A x - 36 = 0$ con $A = mat(50, 16, -32; 16, 26, -16; -32, -16, 50)$: a centro, con centro $v_0 = 0$. Autovalori $18$ (doppio) e $90$, con $V_18 = "Span"((1, 2, 2)^T, (2, -2, 1)^T)$ e $V_90 = "Span"((-2, -1, 2)^T)$. Asse di rotazione: $v_0 + V_18^perp = V_90$.
]

#riquadro("esame")[
  Per trovare l'asse di rotazione non serve un conto nuovo: con $m_a (lambda) = 2$ in $RR^3$, $V_lambda^perp$ è l'autospazio dell'*altro* autovalore. Basta un autovettore e un punto (centro o vertice).
]

== Nomenclatura di coniche e quadriche in $RR^3$ (6.4)

Ogni quadrica ha una forma canonica metrica e una affine. Nelle tabelle i $lambda_j$ scritti sono non nulli (gli altri sono nulli), e (D) indica le degeneri. Nella forma metrica dei casi a centro con $c' != 0$ i coefficienti sono già divisi per $c'$.

#titoletto[Coniche]

#table(
  columns: (auto, auto, 1fr, auto),
  align: left,
  stroke: none,
  inset: (x: 5pt, y: 2.5pt),
  table.hline(),
  [*Forma metrica*], [*Forma affine*], [*Tipo affine*], [*Centro?*],
  table.hline(stroke: 0.5pt),
  [$lambda_1 x_1^2 + lambda_2 x_2^2 + 1 = 0$], [$lambda_1, lambda_2 > 0$: $x_1^2 + x_2^2 + 1 = 0$], [$emptyset$ (ellisse immaginaria)], [sì],
  [], [$lambda_1, lambda_2 < 0$: $x_1^2 + x_2^2 - 1 = 0$], [ellisse], [sì],
  [], [$lambda_1 > 0 > lambda_2$: $x_1^2 - x_2^2 + 1 = 0$], [iperbole], [sì],
  table.hline(stroke: 0.3pt),
  [(D) $lambda_1 x_1^2 + lambda_2 x_2^2 = 0$], [$lambda_1 lambda_2 > 0$: $x_1^2 + x_2^2 = 0$], [punto $(0, 0)$ (rette immaginarie incidenti $x_1 = plus.minus i x_2$)], [sì],
  [], [$lambda_1 lambda_2 < 0$: $x_1^2 - x_2^2 = 0$], [rette incidenti $x_1 = plus.minus x_2$], [sì],
  table.hline(stroke: 0.3pt),
  [(D) $lambda_1 x_1^2 + 1 = 0$], [$lambda_1 > 0$: $x_1^2 + 1 = 0$], [$emptyset$ (rette immaginarie parallele $x_1 = plus.minus i$)], [sì],
  [], [$lambda_1 < 0$: $x_1^2 - 1 = 0$], [rette parallele $x_1 = plus.minus 1$], [sì],
  table.hline(stroke: 0.3pt),
  [(D) $x_1^2 = 0$], [$x_1^2 = 0$], [retta doppia $x_1 = 0$], [sì],
  table.hline(stroke: 0.3pt),
  [$lambda_1 x_1^2 + 2 norm(b') x_2 = 0$], [$x_1^2 + 2 x_2 = 0$], [parabola], [no],
  table.hline(),
)

#titoletto[Quadriche in $RR^3$]

#table(
  columns: (auto, auto, 1fr, auto),
  align: left,
  stroke: none,
  inset: (x: 5pt, y: 2.5pt),
  table.hline(),
  [*Forma metrica*], [*Forma affine*], [*Tipo affine*], [*Centro?*],
  table.hline(stroke: 0.5pt),
  [$lambda_1 x_1^2 + lambda_2 x_2^2 + lambda_3 x_3^2 + 1 = 0$], [tutti $> 0$: $x_1^2 + x_2^2 + x_3^2 + 1 = 0$], [$emptyset$ (ellissoide immaginario)], [sì],
  [], [tutti $< 0$: $x_1^2 + x_2^2 + x_3^2 - 1 = 0$], [ellissoide], [sì],
  [], [$lambda_1, lambda_2 > 0 > lambda_3$: $x_1^2 + x_2^2 - x_3^2 + 1 = 0$], [iperboloide a due falde (ellittico)], [sì],
  [], [$lambda_1 > 0 > lambda_2, lambda_3$: $x_1^2 - x_2^2 - x_3^2 + 1 = 0$], [iperboloide a una falda (iperbolico)], [sì],
  table.hline(stroke: 0.3pt),
  [(D) $lambda_1 x_1^2 + lambda_2 x_2^2 + lambda_3 x_3^2 = 0$], [stesso segno: $x_1^2 + x_2^2 + x_3^2 = 0$], [punto $(0, 0, 0)$], [sì],
  [], [segni misti: $x_1^2 + x_2^2 = x_3^2$], [cono (a due falde)], [sì],
  table.hline(stroke: 0.3pt),
  [(D) $lambda_1 x_1^2 + lambda_2 x_2^2 + 1 = 0$], [$lambda_1, lambda_2 > 0$: $x_1^2 + x_2^2 + 1 = 0$], [$emptyset$ (cilindro immaginario)], [sì],
  [], [$lambda_1, lambda_2 < 0$: $x_1^2 + x_2^2 - 1 = 0$], [cilindro ellittico], [sì],
  [], [$lambda_1 > 0 > lambda_2$: $x_1^2 - x_2^2 + 1 = 0$], [cilindro iperbolico], [sì],
  table.hline(stroke: 0.3pt),
  [(D) $lambda_1 x_1^2 + lambda_2 x_2^2 = 0$], [$lambda_1 lambda_2 > 0$: $x_1^2 + x_2^2 = 0$], [retta doppia ${(0, 0, alpha)^T}$], [sì],
  [], [$lambda_1 lambda_2 < 0$: $x_1^2 - x_2^2 = 0$], [piani incidenti ${(alpha, alpha, beta)^T}$, ${(alpha, -alpha, beta)^T}$], [sì],
  table.hline(stroke: 0.3pt),
  [(D) $lambda_1 x_1^2 + 1 = 0$], [$lambda_1 > 0$: $x_1^2 + 1 = 0$], [$emptyset$ (piani immaginari paralleli $x_1 = plus.minus i$)], [sì],
  [], [$lambda_1 < 0$: $x_1^2 = 1$], [piani paralleli $x_1 = plus.minus 1$], [sì],
  table.hline(stroke: 0.3pt),
  [(D) $lambda_1 x_1^2 = 0$], [$x_1^2 = 0$], [piano doppio $x_1 = 0$], [sì],
  table.hline(stroke: 0.3pt),
  [$lambda_1 x_1^2 + lambda_2 x_2^2 + 2 norm(b') x_3 = 0$], [$lambda_1 lambda_2 > 0$: $x_1^2 + x_2^2 + 2 x_3 = 0$], [paraboloide ellittico], [no],
  [], [$lambda_1 lambda_2 < 0$: $x_1^2 - x_2^2 + 2 x_3 = 0$], [paraboloide iperbolico], [no],
  table.hline(stroke: 0.3pt),
  [(D) $lambda_1 x_1^2 + 2 norm(b') x_2 = 0$], [$x_1^2 + 2 x_2 = 0$], [cilindro parabolico], [no],
  table.hline(),
)

#riquadro("semplici", titolo: [Come leggere le tabelle senza impararle a memoria])[
  - *Ellissoide e ellisse:* tutti i quadrati con lo stesso segno, opposto a quello della costante.
  - *Iperboloidi:* un solo segno “diverso” dagli altri. Se il segno diverso è quello della costante insieme a un solo quadrato ($x_1^2 + x_2^2 - x_3^2 = -1$, cioè $x_3^2 = 1 + x_1^2 + x_2^2$) le falde sono due; se $x_1^2 + x_2^2 - x_3^2 = 1$, la falda è una.
  - *Cilindri:* una variabile non compare (autovalore nullo e centro): la sezione è una conica che si ripete lungo quella variabile.
  - *Coni e piani:* costante nulla ($c' = 0$), quindi degeneri.
  - *Paraboloidi e cilindro parabolico:* nessun centro, compare un termine di primo grado.
]

#riquadro("errore", titolo: [Refusi nelle tabelle delle note])[
  - Pagina 123, prima riga: la forma affine dell'ellissoide immaginario è $x_1^2 + x_2^2 + x_3^2 + 1 = 0$ (nelle note manca il quadrato su $x_3$).
  - Pagina 123, cono e punto: la forma metrica è $lambda_1 x_1^2 + lambda_2 x_2^2 + lambda_3 x_3^2 = 0$ (nelle note compare $lambda_3 x_3$).
  - Pagina 122, parabola: la forma metrica è $lambda_1 x_1^2 + 2 norm(b') x_2 = 0$, come dalla Definizione 6.10 (nelle note compare $2 lambda_2 x_2$, ma $lambda_2 = 0$).
]

#riquadro("esame")[
  *Scaletta per un esercizio sulle quadriche.*
  + Scrivi $A$, $b$, $c$ (metà dei coefficienti misti e lineari!).
  + Risolvi $A x = -b$: decide se la quadrica è a centro.
  + A centro: $c' = b^T v_0 + c$. Senza centro: $b' = pi_(ker A) (b)$ e $norm(b')$.
  + Autovalori (forma metrica) o solo segnatura (forma affine).
  + Scrivi la forma canonica e cerca la riga nelle tabelle per il nome.
  + Se richiesto: asse ($A^2 x = -A b$), vertice (asse $inter Q$), simmetrie (autovettori), rotazione ($m_a (lambda) >= 2$).
]

#v(1.5em)
#align(center, line(length: 85%, stroke: 0.5pt))
#align(center, text(size: 8.5pt, fill: rgb("#6b7280"))[Fine della guida ragionata • Fonte: note GAL 2026–2027 aggiornate al 05/12/2026.])
