// GAL – Scaletta generale per gli esercizi dello scritto.
// Niente conti numerici: per ogni tipo di esercizio dice come riconoscerlo, la teoria minima,
// le formule e i passi da fare, in forma generale.
// Fonti: fogli di esercizi 1–11, esercitazioni svolte 1–11, quiz 1–6, temi d'esame 2021/22–2026/27.
// Si compila dalla cartella gal:
//   typst compile --root . esercizi/sorgenti/scaletta_generale.typ esercizi/GAL_Scaletta_Generale.pdf
#import "../../guida_sorgente/stile.typ": *
#import "guidati_comune.typ": pm, rg, Span, Im, Col, Rig, tr, mg, ma, Sol
#show: stile
#set document(title: "GAL – Scaletta generale per gli esercizi")
#set heading(numbering: none)
#show table: set text(size: 9.3pt)
#let sc(a, b) = $chevron.l #a, #b chevron.r$
#let E = $cal(E)$

// ---------- blocchi della scheda ----------
#let riconosci(corpo) = riquadro("semplici", titolo: "Lo riconosci se")[#corpo]
#let teoria(corpo) = riquadro("formula", titolo: "Teoria minima")[#corpo]
#let passi(corpo) = riquadro("metodo", titolo: "Scaletta")[#corpo]
#let controllo(corpo) = riquadro("esempio", titolo: "Controllo finale")[#corpo]
#let trappole(corpo) = riquadro("errore", titolo: "Errori tipici")[#corpo]
#let scheda(n, titolo, nuova: true) = {
  if nuova { pagebreak(weak: true) }
  heading(level: 2, [#n. #titolo])
}

// ---------- Copertina ----------
#page(header: none, footer: none)[
  #parte("GAL • Scaletta generale", "Come usarla")
  #v(2cm)
  #text(size: 9pt, weight: "bold", fill: verde, tracking: 0.5pt)[SCALETTA GENERALE • GAL 2026/27]
  #v(1cm)
  #text(size: 28pt, weight: "bold", fill: blu)[Scaletta generale \ per gli esercizi]
  #v(0.3cm)
  #text(size: 13pt)[Dato un esercizio qualunque: riconoscere il tipo, \ sapere la teoria che serve e i passi da fare]
  #v(1cm)
  #riquadro("semplici", titolo: "Cosa contiene")[
    - Una *mappa per riconoscere* il tipo di esercizio dall'oggetto e dalla domanda.
    - Gli *strumenti trasversali*: rango, vettori come colonne di una matrice $P$, coordinate, le equivalenze per le matrici quadrate. Servono in quasi tutti gli esercizi.
    - *24 schede*, una per tipo di esercizio: quando si riconosce, teoria minima, formule, scaletta, controllo, errori tipici.
    - Un *formulario* finale e una checklist prima di consegnare.

    Non ci sono conti con matrici numeriche: ogni passo è scritto in forma generale, con $A$, $v_1, dots, v_k$, $lambda$.
  ]
  #riquadro("metodo", titolo: "Come si usa durante lo studio")[
    + Prendi un esercizio (foglio, esercitazione, tema d'esame).
    + Con la mappa di pagina 3 decidi *che oggetto hai* e *cosa ti chiede*: trovi il numero della scheda.
    + Leggi «Teoria minima» e «Scaletta», poi fai l'esercizio seguendo i passi.
    + Alla fine fai il «Controllo» e rileggi gli «Errori tipici».
  ]
  #v(1fr)
  #line(length: 100%, stroke: 0.5pt)
  #set text(size: 8pt)
  Ricavata da: fogli di esercizi 1–11 e quiz 1–6 (D. Frapporti, L. Marannino), 11 esercitazioni svolte, temi d'esame 2021/22–2026/27 (compresa la prova in itinere del 30 ottobre 2026). Notazioni come nelle note del corso; in caso di dubbio valgono le note.
]

#outline(title: [Indice], depth: 2, indent: auto)

// =====================================================================
= Come riconoscere il tipo di esercizio

Ogni esercizio ha un *oggetto* (cosa ti danno) e una *domanda* (cosa vuole). Prima individua l'oggetto nella colonna di sinistra, poi la domanda.

#table(
  columns: (1.05fr, 1.6fr, auto),
  stroke: 0.4pt + rgb("#c5ccd6"), inset: 4.5pt,
  table.header([*Ti danno…*], [*e ti chiedono…*], [*Scheda*]),
  [un sistema $A x = b$, spesso con parametro], [quante soluzioni, risolverlo, per quali valori è risolubile], [4],
  [una matrice quadrata $A$], [se è invertibile, l'inversa, il determinante, il rango al variare di $k$], [5, 6],
  [un sottoinsieme $S subset.eq V$ descritto da una condizione], [se è un sottospazio], [7],
  [dei vettori $v_1, dots, v_k$ (anche polinomi o matrici)], [indipendenza, generatori, base, coordinate, completamento], [8],
  [un sottospazio $U$ (con equazioni o come $Span$)], [base, dimensione, forma cartesiana o parametrica], [9],
  [due sottospazi $U$, $W$], [$U + W$, $U inter W$, somma diretta], [10],
  [un punto più un sottospazio, rette, piani], [equazioni, posizione reciproca, intersezioni], [11, 12],
  [una funzione $f: V -> W$], [se è lineare, nucleo, immagine, iniettiva, suriettiva, controimmagine], [13],
  [condizioni del tipo $f(v_i) = w_i$], [se $f$ esiste, se è unica, la sua matrice], [14],
  [una $f$ e delle basi $B$, $C$], [matrice rappresentativa, cambio di base, coordinate di $f(v)$], [15],
  [un endomorfismo $f: V -> V$ o una matrice quadrata], [autovalori, autospazi, diagonalizzabilità (anche al variare di $k$)], [16],
  [due matrici quadrate], [se sono simili; oppure $A^m v$], [17],
  [una forma bilineare $sc(x, y)$], [se è un prodotto scalare, norme, angoli, Gram-Schmidt], [18],
  [un sottospazio in uno spazio euclideo], [$U^perp$, proiezioni ortogonali, matrice di proiezione], [19],
  [rette e piani con il prodotto scalare], [distanze, perpendicolari, perpendicolare comune], [20],
  [una matrice simmetrica], [diagonalizzazione ortogonale, base ortonormale di autovettori], [21],
  [una matrice o una funzione ortogonale], [se è ortogonale, se è un'isometria], [22],
  [un polinomio di grado 2 in $n$ variabili, omogeneo], [matrice, segnatura, Sylvester, definita positiva], [23],
  [un polinomio di grado 2 non omogeneo, o un luogo di punti], [centro, forma canonica, classificazione, assi], [24, 25],
  [un'affermazione generale], [dimostrare o confutare], [26],
)

#riquadro("metodo", titolo: "Quattro domande da farsi prima di ogni esercizio")[
  + *In che spazio lavoro?* $K^n$, polinomi $K[t]_(<= n)$, matrici $M_K (m, n)$. Se non è $K^n$, passo alle coordinate (strumento B).
  + *Che oggetto ho?* Un insieme di vettori, un sottospazio, una mappa, un endomorfismo, un prodotto scalare, una forma quadratica, una quadrica.
  + *Quale numero decide la risposta?* Quasi sempre un rango, un determinante, un polinomio caratteristico o i segni degli autovalori.
  + *Quale teorema cito?* Rouché-Capelli, Grassmann, nullità più rango, criterio di diagonalizzabilità, teorema spettrale, Sylvester.
]

// =====================================================================
#parte("GAL • Scaletta generale", "Strumenti trasversali")
#pagebreak(weak: true)
= Strumenti trasversali

Questi strumenti non sono un tipo di esercizio: si usano dentro quasi tutte le schede. Conviene saperli prima del resto.

== A. Il rango risponde a quasi tutte le domande

#teoria[
  $rg A$ = numero di pivot dopo la riduzione a scala = numero massimo di colonne indipendenti = numero massimo di righe indipendenti. Vale $rg A = rg A^T$ e $rg A <= min(m, n)$ per $A in M(m, n)$.
  Le mosse di Gauss sulle righe non cambiano il rango, né lo spazio delle righe, né le soluzioni di $A x = 0$. Cambiano invece lo spazio delle colonne: per una base di $Col A$ si prendono le *colonne di $A$ originale* nelle posizioni dei pivot.
]
#table(
  columns: (1.3fr, 1.4fr),
  stroke: 0.4pt + rgb("#c5ccd6"), inset: 4.5pt,
  table.header([*Domanda*], [*Si risolve con*]),
  [$v_1, dots, v_k$ sono indipendenti?], [$rg(v_1 | dots | v_k) = k$],
  [$v_1, dots, v_k$ generano $V$ ($dim V = n$)?], [$rg(v_1 | dots | v_k) = n$],
  [$dim Span(v_1, dots, v_k)$], [$rg(v_1 | dots | v_k)$],
  [$w in Span(v_1, dots, v_k)$?], [$rg(v_1 | dots | v_k) = rg(v_1 | dots | v_k | w)$],
  [$A x = b$ è risolubile?], [$rg A = rg(A | b)$ (Rouché-Capelli)],
  [$dim Sol(A | 0) = dim ker A$], [$n - rg A$],
  [$dim Im f$], [$rg$ di una matrice rappresentativa di $f$],
  [$f$ iniettiva? suriettiva?], [$rg = dim V$? $rg = dim W$?],
  [$mg(lambda)$], [$n - rg(A - lambda I)$],
  [$dim(U + W)$], [$rg$ della matrice con i generatori di $U$ e di $W$],
  [rango di una forma quadratica], [$rg$ della sua matrice $= n_+ + n_-$],
)

== B. Vettori come colonne di una matrice $P$

Questa è l'idea che semplifica di più: un insieme ordinato di vettori è una matrice.

#teoria[
  Siano $B = {b_1, dots, b_n}$ vettori di $K^n$. Li metto in colonna:
  $ P = (b_1 | b_2 | dots | b_n) = M^B_E (id). $
  - $P x = x_1 b_1 + dots + x_n b_n$: *moltiplicare $P$ per una colonna è fare una combinazione lineare* delle colonne.
  - $B$ è una base $<=>$ $P$ è invertibile $<=>$ $det P != 0$ $<=>$ $rg P = n$.
  - *Coordinate*: $v = P (v)_B$, quindi $(v)_B = P^(-1) v$. Trovare le coordinate vuol dire risolvere il sistema $P x = v$.
  - $P^(-1) = M^E_B (id)$ porta coordinate canoniche in coordinate rispetto a $B$.
  - Per due basi $B$, $C$ con matrici $P_B$ e $P_C$: $M^B_C (id) = P_C^(-1) P_B$.
  - Se $f$ ha matrice $A$ nella base canonica, nella base $B$ ha matrice $P^(-1) A P$. Se $B$ è fatta di *autovettori*, $P^(-1) A P$ è diagonale.
  - Se le colonne di $P$ sono *ortonormali*, $P^T P = I$, cioè $P^(-1) = P^T$ (matrice ortogonale).
]
#riquadro("esempio", titolo: [Le stesse frasi, dette con $P$])[
  - «Le colonne di $A$ sono indipendenti» $<=>$ $ker A = {0}$ $<=>$ $A x = 0$ ha solo $x = 0$.
  - «$w$ è combinazione di $v_1, dots, v_k$» $<=>$ il sistema $(v_1 | dots | v_k) x = w$ è risolubile.
  - «$A P = P D$ con $D$ diagonale» $<=>$ ogni colonna di $P$ è un autovettore: $A p_j = d_j p_j$.
  - $Im L_A = Col A$, $ker L_A = Sol(A | 0)$.
]

== C. Coordinate: polinomi e matrici diventano colonne

#teoria[
  Fissata una base $B$ di $V$ con $dim V = n$, la funzione $v |-> (v)_B$ è un *isomorfismo* $V -> K^n$. Conserva somme, multipli, indipendenza, $Span$, dimensioni.
  - $K[t]_(<= n)$, base ${1, t, dots, t^n}$: $a_0 + a_1 t + dots + a_n t^n |-> (a_0, a_1, dots, a_n)^T$, dimensione $n + 1$.
  - $M_K (2)$, base canonica ${E_(11), E_(12), E_(21), E_(22)}$: $pm(a, b; c, d) |-> (a, b, c, d)^T$, dimensione 4. In generale $dim M_K (m, n) = m n$.
  Regola pratica: *traduci in colonne, risolvi in $K^n$, ritraduci il risultato* in polinomi o matrici.
]

== D. Equivalenze per una matrice quadrata $A in M_K (n)$

#teoria[
  Le seguenti sono tutte equivalenti:
  #grid(columns: (1fr, 1fr), column-gutter: 1em, row-gutter: 0.4em,
    [- $A$ è invertibile],
    [- $det A != 0$],
    [- $rg A = n$],
    [- $ker A = {0}$],
    [- le colonne (o le righe) sono una base di $K^n$],
    [- $A x = b$ ha una sola soluzione per ogni $b$],
    [- 0 non è autovalore di $A$],
    [- $L_A$ è iniettiva, o suriettiva, o biiettiva],
  )
  Per un endomorfismo di uno spazio di dimensione finita: *iniettivo $<=>$ suriettivo $<=>$ isomorfismo*.
]

== E. Sistemi: struttura delle soluzioni

#teoria[
  - *Rouché-Capelli*: $A x = b$ con $A in M(m, n)$ è risolubile $<=>$ $rg A = rg(A | b)$. Le soluzioni dipendono da $n - rg A$ parametri liberi.
  - *Struttura*: se $p$ è una soluzione, $Sol(A | b) = p + ker A$. Le soluzioni sono un sottospazio affine; sono un sottospazio vettoriale solo per $b = 0$.
  - *Omogeneo*: $A x = 0$ ha sempre $x = 0$; ha soluzioni non nulle $<=>$ $rg A < n$.
]

== F. Formule di dimensione

#teoria[
  $ dim ker f + dim Im f = dim V quad "(nullità più rango, per " f: V -> W ")" $
  $ dim(U + W) = dim U + dim W - dim(U inter W) quad "(Grassmann)" $
  $ dim U^perp = dim V - dim U, quad V = U plus.o U^perp $
  Conseguenze per le domande a risposta multipla:
  - $max(0, dim U + dim W - dim V) <= dim(U inter W) <= min(dim U, dim W)$.
  - Se $dim V > dim W$, nessuna $f: V -> W$ è iniettiva. Se $dim V < dim W$, nessuna è suriettiva.
  - $1 <= mg(lambda) <= ma(lambda)$ e $sum ma(lambda) <= n$.
]

// =====================================================================
#parte("GAL • Scaletta generale", "Primo midterm: capitoli 1–3")
#pagebreak(weak: true)
= Parte 1: sistemi, matrici, spazi vettoriali, applicazioni lineari

#scheda(4, nuova: false)[Sistema lineare con o senza parametro]
#riconosci[ti danno equazioni lineari o una matrice completa $(A | b)$ e chiedono di risolvere, «quante soluzioni», «per quali valori del parametro è risolubile».]
#teoria[Rouché-Capelli e struttura $Sol(A | b) = p + ker A$ (strumento E). Le mosse di riga ($R_i <-> R_j$, $R_i -> c R_i$ con $c != 0$, $R_i -> R_i + c R_j$) non cambiano le soluzioni.]
#passi[
  + Scrivi la matrice completa $(A | b)$.
  + Riduci a scala. Metti in alto una riga *senza parametro* con pivot semplice; sposta il parametro verso il basso.
  + Individua i valori del parametro che *annullano un pivot*: sono i casi speciali.
  + Caso generale: confronta $rg A$ e $rg(A | b)$, applica Rouché-Capelli.
  + Ogni caso speciale: sostituisci il valore nella matrice a scala e rileggi i ranghi.
  + Se risolubile: scegli come parametri liberi le incognite senza pivot, ricava le altre risalendo dal basso, scrivi $Sol(A | b) = p + RR w_1 + dots + RR w_s$, con $s = n - rg A$.
  + Conclusione con *tutti* i casi: nessuna, una, infinite soluzioni (con quanti parametri).
]
#controllo[Sostituisci $p$ nel sistema: deve dare $b$. Sostituisci ogni $w_i$: deve dare 0.]
#trappole[
  - Dividere per un'espressione con il parametro senza aver escluso il valore che la annulla.
  - Confondere il numero di parametri liberi ($n - rg A$, con $n$ = incognite) con il numero di equazioni.
  - Una riga $(0 dots 0 | c)$ con $c != 0$ va scritta: «$0 = c$, impossibile».
]

#scheda(5)[Determinante e invertibilità]
#riconosci[«calcolare il determinante», «per quali $k$ è invertibile», «calcolare l'inversa», oppure determinanti di matrici costruite da colonne date ($det(c_2, c_1 + c_3, dots)$).]
#teoria[
  - *Laplace*: $det A = sum_j (-1)^(i + j) a_(i j) det A_(i j)$ lungo la riga $i$ (o una colonna). Si sceglie la riga o colonna con più zeri.
  - *Gauss*: scambio di due righe: segno opposto; $R_i -> R_i + c R_j$: invariato; $R_i -> c R_i$: il determinante si moltiplica per $c$. Una matrice triangolare ha come determinante il prodotto della diagonale.
  - Il determinante è *multilineare* (lineare in ogni colonna separatamente) e *alternante* (scambiando due colonne cambia segno, con due colonne uguali vale 0).
  - $det(A B) = det A det B$ (Binet), $det A^T = det A$, $det(c A) = c^n det A$, $det A^(-1) = 1 / det A$.
  - Inversa: $(A | I) -> (I | A^(-1))$ con Gauss-Jordan. Per $n = 2$: $pm(a, b; c, d)^(-1) = 1 / (a d - b c) pm(d, -b; -c, a)$.
]
#passi[
  + Se c'è un parametro: calcola $det A$ come polinomio nel parametro e trova i suoi zeri. Fuori dagli zeri $A$ è invertibile.
  + Per i determinanti «di colonne»: usa la multilinearità per spezzare le somme, poi togli i termini con due colonne uguali, poi conta gli scambi.
  + Per l'inversa: riduci $(A | I)$ fino a $(I | A^(-1))$; se compare una riga nulla a sinistra, $A$ non è invertibile.
]
#controllo[$A A^(-1) = I$ su una riga e una colonna. Per un determinante con parametro, prova un valore semplice del parametro.]
#trappole[
  - $det(A + B) != det A + det B$ e $det(c A) != c det A$.
  - Nell'inversa con parametro, scrivere la formula senza dire per quali valori vale.
]

#scheda(6)[Rango al variare di un parametro]
#riconosci[«determinare il rango di $A_k$ al variare di $k$», spesso come primo passo per sistemi, basi o mappe.]
#teoria[Il rango è il numero di pivot. Per una matrice quadrata, $rg A = n$ $<=>$ $det A != 0$; per una non quadrata, $rg A >= r$ se c'è un minore $r times r$ con determinante non nullo.]
#passi[
  + Se la matrice è quadrata: $det A_k$ come polinomio; dove non si annulla il rango è massimo.
  + Per i valori che annullano il determinante (o per una matrice non quadrata): riduci a scala *sostituendo il valore* e conta i pivot.
  + Scrivi la risposta come tabella «valori di $k$ → rango».
]
#trappole[Dopo aver trovato $det A_k = 0$, concludere «$rg = n - 1$» senza controllare: può scendere di più.]

#scheda(7)[È un sottospazio vettoriale?]
#riconosci[«si decida se $S$ è un sottospazio», «si dimostri che $U$ è un sottospazio di $V$».]
#teoria[
  $S subset.eq V$ è un sottospazio $<=>$ $0 in S$ e $lambda u + mu w in S$ per ogni $u, w in S$ e $lambda, mu in K$.
  Sono *sempre* sottospazi: $Sol(A | 0)$, $Span(v_1, dots, v_k)$, $ker f$ e $Im f$ di una mappa lineare, intersezioni e somme di sottospazi, $U^perp$.
]
#passi[
  + *Test dello zero*: se $0 in.not S$ hai finito, non è un sottospazio.
  + *Cerca ostacoli* nella condizione: termini di grado diverso da 1 (quadrati, prodotti tra coordinate), costanti, disuguaglianze, condizioni come «di grado esattamente $d$», «invertibile», «rango uguale a $r$», «coordinate intere».
  + Con un ostacolo: trova un *controesempio esplicito*, cioè due elementi di $S$ la cui somma non sta in $S$, oppure un elemento e uno scalare il cui prodotto non sta in $S$.
  + Senza ostacoli: *dimostra* con elementi generici, oppure *riconosci* $S$ come $Sol(A | 0)$, $Span$, $ker$ o $Im$ di una mappa lineare. Questa seconda strada è la più corta.
]
#trappole[
  - $0 in S$ è necessario ma non sufficiente.
  - Un insieme scritto con un termine costante, come ${(a, a - b + c_0, b - c_0)}$, può essere un sottospazio: prova a cambiare parametro prima di dire di no.
  - L'unione di due sottospazi in generale *non* è un sottospazio.
]

#scheda(8)[Indipendenza, generatori, base, coordinate, completamento]
#riconosci[ti danno $v_1, dots, v_k$ (in $K^n$, polinomi o matrici) e chiedono: indipendenti? generatori? base (anche al variare di $k$)? coordinate di $v$? completare a una base?]
#teoria[
  - Indipendenti: $x_1 v_1 + dots + x_k v_k = 0$ solo con tutti gli $x_i = 0$. Generatori: ogni $v in V$ è loro combinazione.
  - In uno spazio di dimensione $n$: più di $n$ vettori sono dipendenti; meno di $n$ non generano; $n$ vettori indipendenti sono una base, e $n$ generatori sono una base.
  - Strumenti A, B, C: tutto si decide con il rango della matrice $P = (v_1 | dots | v_k)$ delle coordinate.
]
#passi[
  + Passa alle coordinate (strumento C) e metti i vettori *in colonna* in una matrice $P$.
  + Calcola $rg P$ (determinante se è quadrata, Gauss altrimenti; con parametro, scheda 6).
  + Leggi: indipendenti $<=>$ $rg P = k$; generatori $<=>$ $rg P = dim V$; base $<=>$ entrambe.
  + *Coordinate di $v$*: risolvi $P x = (v)_E$; la soluzione è $(v)_B$.
  + *Completare a base*: aggiungi vettori della base canonica uno alla volta e controlla che il rango salga; con $n$ vettori controlla $det != 0$.
  + *Estrarre una base* da generatori: riduci $P$ a scala e tieni i vettori nelle colonne dei pivot.
]
#controllo[Ricostruisci $x_1 b_1 + dots + x_n b_n$ con le coordinate trovate: deve tornare $v$.]
#trappole[
  - Le coordinate dipendono dall'*ordine* dei vettori della base.
  - Dire «non generano» senza giustificazione: basta «sono $k < dim V$» oppure «$rg P < dim V$».
]

#scheda(9)[Base, dimensione, forma cartesiana e parametrica di un sottospazio]
#riconosci[«trovare base e dimensione di $U$», «scrivere $U$ in forma cartesiana», «in forma parametrica».]
#teoria[
  Un sottospazio $U subset.eq K^n$ di dimensione $d$ si scrive in due modi:
  - *parametrico*: $U = Span(u_1, dots, u_d)$, cioè $U = {t_1 u_1 + dots + t_d u_d}$;
  - *cartesiano*: $U = Sol(A | 0)$ con $n - d$ equazioni indipendenti.
  Le due forme si passano l'una nell'altra risolvendo un sistema o eliminando i parametri.
]
#passi[
  + *Da cartesiana a base*: riduci $A$ a scala; i parametri liberi sono $n - rg A$; ponendo un parametro uguale a 1 e gli altri a 0 ottieni un vettore della base. $dim U = n - rg A$.
  + *Da parametrica a base*: i vettori che moltiplicano i parametri generano $U$; togli quelli dipendenti (strumento A).
  + *Da $Span$ a cartesiana*: affianca la colonna incognita: $(u_1 | dots | u_d | x)$. Riduci a scala; ogni riga che a sinistra diventa nulla deve avere 0 anche a destra. Quelle condizioni lineari in $x_1, dots, x_n$ sono le equazioni (servono $n - d$ equazioni).
  + *In spazi di polinomi o matrici*: scrivi l'elemento generico con i suoi coefficienti, traduci la condizione in equazioni sui coefficienti, risolvi e ritraduci la base.
]
#riquadro("formula", titolo: "Dimensioni da ricordare")[
  Matrici simmetriche $n times n$: $n(n + 1) / 2$. Antisimmetriche: $n(n - 1) / 2$. Triangolari superiori: $n(n + 1) / 2$. Diagonali: $n$. Matrici a traccia nulla: $n^2 - 1$. Polinomi con $p(a) = 0$ in $K[t]_(<= n)$: $n$.
]
#controllo[Ogni vettore della base soddisfa ogni equazione; numero di equazioni indipendenti più dimensione uguale a $n$.]
#trappole[Scrivere $dim U$ equazioni cartesiane invece di $n - dim U$.]

#scheda(10)[Somma e intersezione di sottospazi]
#riconosci[«$U + W$», «$U inter W$», «la somma è diretta?», «determinare $dim(U inter W)$».]
#teoria[
  - $U + W = Span("generatori di " U " e di " W)$.
  - $U inter W$: vettori che soddisfano le equazioni di $U$ *e* quelle di $W$.
  - Grassmann: $dim(U + W) = dim U + dim W - dim(U inter W)$.
  - Somma diretta $U plus.o W$ $<=>$ $U inter W = {0}$ $<=>$ ogni vettore di $U + W$ si scrive in un solo modo come $u + w$.
]
#passi[
  + Trova basi di $U$ e $W$ (scheda 9).
  + *Somma*: matrice con tutti i vettori delle due basi; il rango è $dim(U + W)$, le colonne pivot una base.
  + *Intersezione*, scegli la strada più corta:
    - entrambi cartesiani: metti insieme tutte le equazioni e risolvi;
    - $U = Span(u_1, dots, u_d)$ e $W$ cartesiano: prendi il vettore generico $t_1 u_1 + dots + t_d u_d$, imponi le equazioni di $W$, risolvi nei $t_i$ e sostituisci;
    - entrambi $Span$: risolvi $sum s_i u_i = sum t_j w_j$.
  + Controlla con Grassmann che le dimensioni tornino.
  + Somma diretta: guarda se $dim(U inter W) = 0$.
]
#trappole[
  - Unire due basi non dà sempre una base di $U + W$: vanno tolti i vettori dipendenti.
  - Se la consegna chiede una *base* di $U inter W$, le equazioni da sole non bastano: vanno risolte.
]

#scheda(11)[Sottospazi affini: rette, piani, $P + U$]
#riconosci[«sottospazio affine $S = P + U$», «di giacitura $W$ passante per $P$», «equazioni cartesiane di $S$», «$S inter T$», «retta per due punti», «piano per tre punti».]
#teoria[
  - $S = P + U$ con $U$ sottospazio (giacitura o direzione). $dim S = dim U$.
  - Forma cartesiana: $S = Sol(A | b)$; la giacitura è $Sol(A | 0)$.
  - Retta: $P + RR v$. Piano: $P + RR v + RR w$ con $v$, $w$ indipendenti. Per due punti $A$, $B$: direzione $B - A$.
  - $S$ è un sottospazio vettoriale solo se $0 in S$.
]
#passi[
  + *Cartesiana di $P + U$*: trova le equazioni omogenee $A x = 0$ di $U$ (scheda 9) e poni il termine noto $b = A P$.
  + *Parametrica di $Sol(A | b)$*: risolvi; ottieni $p + Span(dots)$.
  + *Intersezione $S inter T$*: metti insieme le equazioni e applica Rouché-Capelli. Se è vuota, lo dici; se no, è un punto comune più $U inter W$.
  + *Retta o piano parametrico in cartesiana di $RR^3$*: per un piano $det(x - P | v | w) = 0$; per una retta imponi $rg(v | x - P) = 1$ (due equazioni).
]
#trappole[Dimenticare che il termine noto non è 0: le equazioni di $S$ sono quelle di $U$ «spostate» in $P$.]

#scheda(12)[Posizione reciproca di rette e piani in $RR^3$]
#riconosci[«posizione reciproca», «sono complanari?», «fascio di piani per $r$», «piano contenente $r$ e $P$», «piano che contiene due rette».]
#teoria[
  - Due rette: *coincidenti, parallele, incidenti* o *sghembe*. Le prime tre stanno in un piano; le sghembe no.
  - Retta e piano: retta *contenuta*, *incidente* in un punto, *parallela e disgiunta*.
  - Con le cartesiane $l_i = Sol(A_i | b_i)$, guardando $r = rg pm(A_1; A_2)$ e $r' = rg pm(A_1, b_1; A_2, b_2)$: $(2, 2)$ coincidenti, $(2, 3)$ parallele distinte, $(3, 3)$ incidenti, $(3, 4)$ sghembe.
  - *Fascio di piani* per la retta $r: alpha_1 = 0, alpha_2 = 0$: $lambda alpha_1 + mu alpha_2 = 0$ con $(lambda, mu) != (0, 0)$.
]
#passi[
  + *Retta–retta* (parametriche): direzioni proporzionali? Poi uguaglia i punti generici e risolvi nei due parametri. Nessuna soluzione e direzioni non proporzionali: sghembe.
  + *Retta–piano*: sostituisci la parametrica della retta nell'equazione del piano. Identità: contenuta. Un solo valore del parametro: incidente. Contraddizione: parallela.
  + *Piano per $r$ e un punto $Q$*: imponi $Q$ nel fascio; trovi il rapporto $lambda : mu$.
  + *Piano per due rette incidenti o parallele*: punto di una retta più le due direzioni (o la direzione e il vettore tra due punti).
]
#trappole[In $RR^3$ «non parallele» non vuol dire «incidenti».]

#scheda(13)[Applicazione lineare: linearità, nucleo, immagine]
#riconosci[ti danno $f: V -> W$ con una formula o come $L_A (x) = A x$ e chiedono: è lineare? $ker f$, $Im f$, basi e dimensioni? iniettiva, suriettiva, isomorfismo? $f(U)$? $f^(-1)(w)$?]
#teoria[
  - Lineare: $f(lambda u + mu v) = lambda f(u) + mu f(v)$. Allora $f(0) = 0$.
  - $ker f = {v : f(v) = 0}$, $Im f = {f(v)}$; se $v_1, dots, v_n$ è base di $V$, $Im f = Span(f(v_1), dots, f(v_n))$.
  - Con una matrice $A$ di $f$: $ker f <-> Sol(A | 0)$, $Im f <-> Col A$, $dim Im f = rg A$.
  - Nullità più rango: $dim ker f + dim Im f = dim V$.
  - Iniettiva $<=>$ $ker f = {0}$. Suriettiva $<=>$ $Im f = W$ $<=>$ $rg A = dim W$.
  - $f(U) = Span(f(u_1), dots, f(u_d))$ per una base di $U$. $f|_U$ è iniettiva $<=>$ $U inter ker f = {0}$.
  - $f^(-1)(w) = {v : f(v) = w}$: vuota se $w in.not Im f$, altrimenti $p + ker f$ (un sottospazio affine).
]
#passi[
  + *Linearità*: con vettori generici. Per dire «non è lineare» basta un controesempio: $f(0) != 0$, oppure $f(2 v) != 2 f(v)$ per un $v$ scelto.
  + *Matrice*: immagini dei vettori della base canonica (in coordinate, se $V$ o $W$ sono polinomi o matrici) messe in colonna.
  + *Immagine*: riduci a scala; le colonne originali nelle posizioni dei pivot sono una base. Riportala in $W$ (polinomi o matrici).
  + *Nucleo*: risolvi $A x = 0$; riporta la base in $V$.
  + Controlla le dimensioni con nullità più rango, poi concludi iniettiva, suriettiva, isomorfismo.
  + *Sottospazi definiti da mappe*: ${x : f(x) = g(x)} = ker(f - g)$, dunque è un sottospazio.
]
#trappole[
  - Lasciare la base dell'immagine come colonne di numeri quando $W$ è uno spazio di polinomi o di matrici.
  - Usare le colonne della matrice *ridotta* come base dell'immagine: servono quelle della matrice di partenza.
]

#scheda(14)[Esiste una mappa lineare con valori assegnati?]
#riconosci[«esiste una mappa lineare $f$ tale che $f(v_1) = w_1$, …, $f(v_k) = w_k$? è unica?», «esiste $L$ con $ker L = U$ e $Im L = W$?»]
#teoria[
  - Se $v_1, dots, v_n$ è una *base* di $V$, per ogni scelta di $w_1, dots, w_n$ esiste *una sola* $f$ lineare con $f(v_i) = w_i$.
  - Se i $v_i$ sono dipendenti, $f$ esiste solo se le $w_i$ rispettano *le stesse relazioni*: se $v_3 = a v_1 + b v_2$ serve $w_3 = a w_1 + b w_2$.
  - Se i $v_i$ sono indipendenti ma non una base, $f$ esiste e non è unica (si completa a base e si sceglie liberamente il resto).
  - $L: V -> V'$ con $ker L = U$ e $Im L = W$ esiste $<=>$ $dim U + dim W = dim V$ (e $W subset.eq V'$).
]
#passi[
  + Controlla se i $v_i$ sono indipendenti (strumento A).
  + Se sono una base: $f$ esiste ed è unica. La sua matrice nella base canonica è $(w_1 | dots | w_n) (v_1 | dots | v_n)^(-1)$, oppure la scrivi rispetto alla base dei $v_i$ e cambi base (scheda 15).
  + Se sono dipendenti: trova la relazione tra i $v_i$ e controlla se vale tra i $w_i$.
]
#trappole[Concludere «non esiste» solo perché i $v_i$ sono dipendenti: va controllata la relazione.]

#scheda(15)[Matrice rappresentativa e cambio di base]
#riconosci[«scrivere $M^B_C (f)$», «matrice rispetto alla base $B$ nel dominio e $C$ nel codominio», «determinare $(f(v))_C$», «$f$ ha matrice $A$ rispetto a $B$: trovare $ker f$ e $Im f$».]
#teoria[
  - $M^B_C (f)$ ha come *colonna $j$* il vettore $(f(b_j))_C$, le coordinate in $C$ dell'immagine del $j$-esimo vettore di $B$.
  - $(f(v))_C = M^B_C (f) dot (v)_B$.
  - Composizione: $M^B_D (g compose f) = M^C_D (g) dot M^B_C (f)$.
  - Cambio di base: $M^(B')_(C') (f) = M^C_(C') (id) dot M^B_C (f) dot M^(B')_B (id)$. Per un endomorfismo con $P = M^(B')_B (id)$: $M^(B')_(B') (f) = P^(-1) M^B_B (f) P$.
  - Con lo strumento B: $M^B_E (id) = P_B$ (vettori di $B$ in colonna) e $M^E_C (id) = P_C^(-1)$.
]
#passi[
  + *Metodo per colonne*: per ogni $b_j$ calcola $f(b_j)$, poi le sue coordinate in $C$ risolvendo $P_C x = f(b_j)$. Le soluzioni sono le colonne.
  + *Metodo con prodotti*: scrivi la matrice di $f$ nelle basi canoniche $A$, poi $M^B_C (f) = P_C^(-1) A P_B$.
  + *Da matrice a mappa*: calcola $ker$ e $Col$ della matrice, poi *riconverti* ogni vettore di coordinate $(x_1, dots, x_n)$ in $x_1 b_1 + dots + x_n b_n$.
  + Scegli il metodo con meno inverse: se $C$ è la base canonica, il metodo per colonne è immediato.
]
#trappole[
  - Scambiare i ruoli: in $M^B_C (f)$ la base in alto ($B$) è del *dominio*.
  - Fermarsi a $ker$ e $Col$ della matrice quando la consegna chiede $ker f$ e $Im f$.
]

// =====================================================================
#parte("GAL • Scaletta generale", "Secondo midterm: capitoli 4–6")
#pagebreak(weak: true)
= Parte 2: autovalori, spazi euclidei, forme quadratiche, quadriche

#scheda(16, nuova: false)[Autovalori, autospazi, diagonalizzabilità]
#riconosci[«polinomio caratteristico», «spettro», «autospazi», «è diagonalizzabile?», «per quali $k$ è diagonalizzabile?», «trovare $P$ con $P^(-1) A P$ diagonale».]
#teoria[
  - $lambda$ è autovalore $<=>$ $det(A - lambda I) = 0$ $<=>$ esiste $v != 0$ con $A v = lambda v$.
  - $p_A (x) = det(x I - A)$, di grado $n$; $tr A$ = somma degli autovalori, $det A$ = prodotto (contati con molteplicità, su $CC$).
  - Autospazio $V_lambda = ker(A - lambda I)$; $mg(lambda) = dim V_lambda = n - rg(A - lambda I)$; $ma(lambda)$ = esponente di $(x - lambda)$ in $p_A$.
  - $1 <= mg(lambda) <= ma(lambda)$. Autovettori di autovalori distinti sono indipendenti.
  - *Criterio*: $A$ diagonalizzabile su $K$ $<=>$ $p_A$ si scompone in fattori lineari su $K$ *e* $mg(lambda) = ma(lambda)$ per ogni autovalore. Con $n$ autovalori distinti basta la prima condizione.
  - Se diagonalizzabile: $P = (v_1 | dots | v_n)$ con autovettori in colonna e $P^(-1) A P = D = "diag"(lambda_1, dots, lambda_n)$ nello *stesso ordine*.
  - Per un endomorfismo di polinomi o matrici: si lavora sulla matrice $M^B_B (f)$ e alla fine si ritraducono gli autovettori.
]
#passi[
  + Calcola $p_A (x) = det(x I - A)$ sviluppando lungo righe con zeri; *raccogli fattori comuni* invece di espandere tutto.
  + Fattorizza: radici evidenti, Ruffini (le radici razionali dividono il termine noto), formula per il grado 2.
  + Elenca autovalori con $ma$.
  + Per ogni autovalore con $ma >= 2$ calcola $rg(A - lambda I)$ e quindi $mg$. Gli autovalori semplici non vanno controllati.
  + Applica il criterio e concludi.
  + Se richiesto, base di ogni autospazio risolvendo $(A - lambda I) x = 0$, poi $P$ e $D$.
]
#riquadro("metodo", titolo: [Con il parametro $k$])[
  + Calcola $p_A$ in funzione di $k$ e trova per quali $k$ due autovalori *coincidono* (o diventano non reali).
  + Per gli altri valori di $k$: autovalori distinti, diagonalizzabile.
  + Per ogni valore speciale: sostituiscilo e confronta $mg$ e $ma$ dell'autovalore multiplo.
]
#riquadro("esempio", titolo: "Scorciatoie")[
  - Matrice triangolare: gli autovalori sono sulla diagonale.
  - Righe a somma costante $s$: $(1, dots, 1)^T$ è autovettore con autovalore $s$.
  - $rg(A - lambda I) = 1$ in dimensione $n$: $mg(lambda) = n - 1$ senza calcolare $p_A$.
  - Se $A v = lambda v$, allora $A^m v = lambda^m v$ e $q(A) v = q(lambda) v$ per ogni polinomio $q$.
  - $A$ invertibile $<=>$ 0 non è autovalore. $A^s = 0$ (nilpotente) $=>$ l'unico autovalore è 0.
  - Un polinomio di grado 2 o 3 è irriducibile su $K$ $<=>$ non ha radici in $K$.
]
#controllo[$A v = lambda v$ su ogni autovettore trovato; somma degli autovalori uguale a $tr A$.]
#trappole[
  - $mg(lambda) = rg(A - lambda I)$: sbagliato, è $n - rg(A - lambda I)$.
  - Un autovalore doppio non vuol dire «non diagonalizzabile»: va calcolata $mg$.
  - Su $RR$, radici complesse di $p_A$ impediscono la diagonalizzazione; su $CC$ no.
]

#scheda(17)[Similitudine e potenze di una matrice]
#riconosci[«$A$ e $B$ sono simili?», «per quali $t$ sono simili?», «trovare $S$ con $B = S^(-1) A S$», «calcolare $A^m v$».]
#teoria[
  - $A$ e $B$ simili: $B = S^(-1) A S$ con $S$ invertibile. Rappresentano lo stesso endomorfismo in basi diverse.
  - *Invarianti* (condizioni necessarie): $p_A$, autovalori con $ma$, $det$, $tr$, $rg$, $mg(lambda)$ per ogni $lambda$.
  - Due matrici *diagonalizzabili* con lo stesso $p_A$ sono simili (alla stessa diagonale). Una diagonalizzabile e una no non sono simili.
  - *Potenze*: se $v = c_1 v_1 + dots + c_k v_k$ con $A v_i = lambda_i v_i$, allora $A^m v = c_1 lambda_1^m v_1 + dots + c_k lambda_k^m v_k$. In forma matriciale $A^m = P D^m P^(-1)$.
]
#passi[
  + Confronta gli invarianti facili ($tr$, $det$, $p$). Se uno differisce: non simili.
  + Se $p_A = p_B$: studia la diagonalizzabilità di entrambe (confronta le $mg$).
  + Entrambe diagonalizzabili: simili. Con $P_A^(-1) A P_A = D = P_B^(-1) B P_B$ si ha $B = S^(-1) A S$ con $S = P_A P_B^(-1)$.
  + Per $A^m v$: scrivi $v$ in coordinate nella base di autovettori (strumento B), poi applica la formula.
]
#trappole[Stesso polinomio caratteristico non basta: servono anche le stesse $mg$.]

#scheda(18)[Prodotto scalare, norme, angoli, Gram-Schmidt]
#riconosci[«verificare che è un prodotto scalare», «matrice di Gram», «norma, distanza, angolo», «per quali $k$ sono ortogonali», «base ortonormale», «Gram-Schmidt».]
#teoria[
  - Prodotto scalare: bilineare, simmetrico, *definito positivo* ($sc(v, v) > 0$ per $v != 0$).
  - *Matrice di Gram* rispetto a una base: $G_(i j) = sc(b_i, b_j)$; allora $sc(x, y) = x^T G y$. È un prodotto scalare $<=>$ $G$ simmetrica e definita positiva (scheda 23).
  - $norm(v) = sqrt(sc(v, v))$, $d(v, w) = norm(v - w)$, $cos theta = sc(v, w) / (norm(v) norm(w))$.
  - $norm(v + w)^2 = norm(v)^2 + 2 sc(v, w) + norm(w)^2$; Pitagora solo se $sc(v, w) = 0$; Cauchy-Schwarz $|sc(v, w)| <= norm(v) norm(w)$.
  - In una base ortonormale ${e_1, dots, e_n}$: $v = sum sc(v, e_i) e_i$, cioè le coordinate sono i prodotti scalari.
  - *Gram-Schmidt*: da una base ${b_1, dots, b_k}$
  $ c_1 = b_1, quad c_j = b_j - sum_(i < j) sc(b_j, c_i) / norm(c_i)^2 c_i, quad e_j = c_j / norm(c_j). $
]
#passi[
  + Scrivi $G$. Controlla la simmetria; per la positività completa i quadrati di $sc(x, x)$, oppure controlla che gli autovalori di $G$ siano positivi, oppure che i minori di nord-ovest siano positivi.
  + Calcola norme, distanze, angoli *con $G$* se il prodotto non è quello standard.
  + Gram-Schmidt: un vettore alla volta, ogni volta togli le componenti lungo i $c_i$ già trovati; alla fine normalizza.
]
#controllo[$sc(c_i, c_j) = 0$ per $i != j$; ogni $e_j$ ha norma 1.]
#trappole[
  - Simmetria senza positività non basta.
  - Usare il prodotto standard quando l'esercizio ne fissa un altro.
  - Dimenticare la normalizzazione quando serve una base *ortonormale*.
]

#scheda(19)[Complemento ortogonale e proiezioni ortogonali]
#riconosci[«$U^perp$ in forma cartesiana o parametrica», «proiezione di $v$ su $U$ e su $U^perp$», «matrice della proiezione», «nucleo e immagine di $pi_U$».]
#teoria[
  - $U^perp = {x : sc(x, u) = 0 " per ogni " u in U}$; basta imporlo sui generatori di $U$.
  - Con prodotto standard: se $U = Span(u_1, dots, u_d)$, allora $U^perp = Sol(A | 0)$ con le $u_i$ come *righe* di $A$; se $U = Sol(A | 0)$, allora $U^perp = Rig A$ (spazio delle righe).
  - $V = U plus.o U^perp$, $dim U^perp = n - dim U$, $(U^perp)^perp = U$.
  - Con ${c_1, dots, c_d}$ base *ortogonale* di $U$:
  $ pi_U (v) = sum_(i = 1)^d sc(v, c_i) / norm(c_i)^2 c_i, quad pi_(U^perp) (v) = v - pi_U (v). $
  - Matrice di $pi_U$ (base canonica, prodotto standard, ${e_i}$ ortonormale di $U$): $sum_i e_i e_i^T$; matrice di $pi_(U^perp) = I - $ matrice di $pi_U$.
  - $pi_U$ è un endomorfismo simmetrico con $pi_U^2 = pi_U$; $Im pi_U = U = V_1$ e $ker pi_U = U^perp = V_0$.
]
#passi[
  + Trova una base di $U$; per $U^perp$ scrivi il sistema $sc(x, u_i) = 0$ (è già la cartesiana), risolvi per la parametrica.
  + Per la proiezione scegli il sottospazio *più piccolo* tra $U$ e $U^perp$: rendi ortogonale la sua base (Gram-Schmidt), proietta su di esso, ricava l'altra proiezione per differenza.
  + Per la matrice di proiezione normalizza la base ortogonale e somma i prodotti $e_i e_i^T$.
]
#controllo[$pi_U (v) + pi_(U^perp) (v) = v$; $pi_U (v) in U$; $v - pi_U (v)$ è ortogonale ai generatori di $U$.]
#trappole[Usare la formula di proiezione con una base *non ortogonale*.]

#scheda(20)[Distanze e perpendicolari in $RR^3$]
#riconosci[«distanza punto–piano», «distanza tra due rette», «rette sghembe», «retta perpendicolare a $g$ e $h$ che le interseca», «punti di $l$ a distanza $d$ da $pi$», «retta perpendicolare a un piano».]
#teoria[
  - Piano $pi: a x + b y + c z = d$: il vettore $n = (a, b, c)$ è *normale* al piano.
  - $d(P, pi) = |n dot P - d| / norm(n)$ (stessa formula per un iperpiano di $RR^n$).
  - Retta perpendicolare a $pi$: direzione $n$. Piano perpendicolare alla retta di direzione $v$: normale $v$.
  - Prodotto vettoriale $v times w = (v_2 w_3 - v_3 w_2, v_3 w_1 - v_1 w_3, v_1 w_2 - v_2 w_1)$, ortogonale a $v$ e $w$.
  - Rette $l_i = P_i + RR v_i$: con $W = Span(v_1, v_2)$, $d(l_1, l_2) = norm(pi_(W^perp) (P_2 - P_1))$. Se sghembe, $W^perp = RR (v_1 times v_2)$ e $d = |(P_2 - P_1) dot (v_1 times v_2)| / norm(v_1 times v_2)$.
]
#passi[
  + Stabilisci la posizione reciproca (scheda 12): se incidenti, la distanza è 0.
  + Parallele: proietta $P_2 - P_1$ sull'ortogonale della direzione comune.
  + Sghembe: usa $n = v_1 times v_2$ e la formula.
  + *Perpendicolare comune*: punti generici $P(t) in l_1$, $Q(s) in l_2$; imponi $Q(s) - P(t)$ parallelo a $n$ (oppure ortogonale a $v_1$ e a $v_2$); trovi $t$, $s$ e la retta per i due piedi.
  + *Punti a distanza data*: punto generico della retta nella formula punto–piano; risolvi l'equazione con il valore assoluto (due casi).
]
#trappole[Dimenticare il valore assoluto o il denominatore $norm(n)$ nella distanza punto–piano.]

#scheda(21)[Teorema spettrale: diagonalizzazione ortogonale]
#riconosci[«ortogonalmente diagonalizzabile», «base ortonormale di autovettori», «matrice ortogonale $P$ con $P^T A P = D$», «per quali $a$, $b$ è ortogonalmente diagonalizzabile».]
#teoria[
  - *Teorema spettrale*: $A in M_RR (n)$ è ortogonalmente diagonalizzabile $<=>$ $A = A^T$. Una simmetrica reale ha solo autovalori reali ed è sempre diagonalizzabile.
  - Autospazi di autovalori distinti di una simmetrica sono *ortogonali* tra loro.
  - Un endomorfismo è simmetrico ($sc(f(x), y) = sc(x, f(y))$) $<=>$ la sua matrice in una base *ortonormale* è simmetrica.
]
#passi[
  + Se c'è un parametro: imponi $A = A^T$.
  + Autovalori e autospazi (scheda 16); non serve controllare $mg$.
  + In ogni autospazio di dimensione maggiore di 1 applica Gram-Schmidt *dentro* l'autospazio.
  + Normalizza tutti i vettori e mettili in colonna: $P$ ortogonale, $P^T A P = D$.
  + Scorciatoia in $RR^3$: se un autospazio ha dimensione 1, l'altro autospazio (di dimensione 2) è il suo complemento ortogonale.
]
#controllo[$P^T P = I$: colonne di norma 1, a due a due ortogonali.]
#trappole[Una matrice diagonalizzabile ma non simmetrica non è ortogonalmente diagonalizzabile.]

#scheda(22)[Matrici ortogonali e isometrie]
#riconosci[«per quali $a$, $b$ la matrice è ortogonale», «$f$ è un'isometria?», «esiste un'isometria con $f(v_1) = w_1$…».]
#teoria[
  - $A in O(n)$ $<=>$ $A^T A = I$ $<=>$ $A^(-1) = A^T$ $<=>$ le colonne sono una base ortonormale $<=>$ $A$ conserva il prodotto scalare. Allora $det A = plus.minus 1$ e gli autovalori reali sono $plus.minus 1$.
  - $f$ isometria lineare $<=>$ $sc(f(x), f(y)) = sc(x, y)$ $<=>$ la matrice in una base *ortonormale* è ortogonale.
  - $O(2)$: rotazioni $pm(cos theta, -sin theta; sin theta, cos theta)$ ($det = 1$) e riflessioni $pm(cos theta, sin theta; sin theta, -cos theta)$ ($det = -1$).
]
#passi[
  + Imponi $A^T A = I$: equazioni «norma delle colonne uguale a 1» e «prodotto tra colonne diverse uguale a 0».
  + Per un'isometria con valori assegnati: controlla che le norme e i prodotti scalari tra i $v_i$ siano uguali a quelli tra le $w_i$. Se una uguaglianza fallisce, non esiste.
]
#trappole[$det A = plus.minus 1$ non basta perché $A$ sia ortogonale.]

#scheda(23)[Forme quadratiche: matrice, segnatura, Sylvester]
#riconosci[un polinomio omogeneo di grado 2, $q(x) = x^T A x$; «matrice associata», «rango, segno, segnatura», «definita positiva per quali $t$», «forma canonica di Sylvester», «cambio di base $L$».]
#teoria[
  - Matrice simmetrica $A$: $a_(i i)$ = coefficiente di $x_i^2$; $a_(i j) = a_(j i)$ = *metà* del coefficiente di $x_i x_j$.
  - *Segnatura* $(n_+, n_-, n_0)$: numero di autovalori positivi, negativi, nulli (con molteplicità). Rango $= n_+ + n_-$.
  - Definita positiva: $(n, 0, 0)$; definita negativa: $(0, n, 0)$; semidefinita positiva: $n_- = 0$; semidefinita negativa: $n_+ = 0$; indefinita: $n_+ > 0$ e $n_- > 0$.
  - *Sylvester*: esiste un cambio di base in cui $q = y_1^2 + dots + y_(n_+)^2 - y_(n_+ + 1)^2 - dots - y_(n_+ + n_-)^2$. Due forme sono congruenti $<=>$ stessa segnatura.
  - Teorema spettrale: in una base ortonormale di autovettori, $q = lambda_1 y_1^2 + dots + lambda_n y_n^2$.
]
#passi[
  + Scrivi $A$ (attenzione alle metà).
  + Trova i *segni* degli autovalori: non serve calcolarli esattamente. Per un fattore $x^2 + b x + c$: prodotto delle radici $c$, somma $-b$. Per una $2 times 2$: $det A < 0$ indefinita; $det A > 0$ definita con segno di $tr A$.
  + Leggi segnatura, rango, segno; scrivi la forma canonica di Sylvester.
  + *Cambio di base $L$*: completa i quadrati, chiama le parentesi nuove variabili, riscala per avere coefficienti $plus.minus 1$, poi inverti la sostituzione.
  + *Con parametro $t$*: autovalori in funzione di $t$, *tabella dei segni* per intervalli di $t$, una segnatura per intervallo; i valori di confine danno forme degeneri ($ker A != {0}$).
]
#trappole[
  - Mettere fuori diagonale il coefficiente intero di $x_i x_j$.
  - Contare un autovalore doppio una volta sola.
]

#scheda(24)[Luogo di punti che è una conica o una quadrica]
#riconosci[«si verifichi che ${x : d(x, P) = d(x, r)}$ è una conica», «${x : d(x, A) = c dot d(x, B)}$ è una quadrica: trovarne l'equazione».]
#teoria[
  - $d(x, P) = norm(x - P)$; punto–piano come nella scheda 20.
  - Distanza punto–retta $r = Q + RR u$: $d(x, r)^2 = norm(x - Q)^2 - sc(x - Q, u)^2 / norm(u)^2$.
  - Un'uguaglianza tra quantità non negative equivale all'uguaglianza dei quadrati.
]
#passi[
  + Scrivi le due distanze con le formule.
  + Imposta l'uguaglianza e *eleva al quadrato*, scrivendo il motivo.
  + Sviluppa, porta tutto a primo membro, togli i denominatori.
  + Confronta con l'equazione della consegna; poi classifica (scheda 25).
]
#trappole[Perdere il fattore $1 / norm(n)^2$ quando si eleva al quadrato la distanza punto–piano.]

#scheda(25)[Classificare coniche e quadriche]
#riconosci[«ha centro?», «forma canonica metrica e affine», «classificare», «assi», «piani di simmetria», «è di rotazione?», «rette contenute nella quadrica», «sezione con un piano».]
#teoria[
  - $Q = {x in RR^n : x^T A x + 2 b^T x + c = 0}$ con $A$ simmetrica, $b$ = *metà* dei coefficienti di primo grado, $c$ termine noto. Matrice completa $tilde(A) = pm(A, b; b^T, c)$.
  - *Centro*: soluzioni di $A x = -b$. $Q$ è a centro $<=>$ il sistema è risolubile.
  - *A centro*: traslando nel centro $P$ si ha $y^T A y + c' = 0$ con $c' = b^T P + c$. In una base ortonormale di autovettori: forma canonica metrica $lambda_1 y_1^2 + dots + lambda_n y_n^2 + c' = 0$.
  - *Senza centro*: con $r = rg A$, forma canonica metrica $lambda_1 y_1^2 + dots + lambda_r y_r^2 + 2 norm(pi_(ker A) (b)) y_n = 0$. Asse: $Sol(A | -tilde(b))$ con $tilde(b) = b - pi_(ker A) (b)$.
  - *Forma affine*: ogni $lambda_i$ diventa il suo segno; il termine noto diventa $-1$ o 0; il termine lineare $2 y_n$.
  - *Di rotazione*: due autovalori non nulli uguali.
  - Coniche: per una non degenere ($det tilde(A) != 0$) basta il segno di $det A$: positivo ellisse, negativo iperbole, nullo parabola.
]
#passi[
  + Scrivi $A$, $b$, $c$.
  + Risolvi $A x = -b$ (Rouché-Capelli): a centro o no.
  + Autovalori di $A$ e una base ortonormale di autovettori (scheda 21).
  + A centro: calcola $c'$ e scrivi la forma metrica. Senza centro: calcola $pi_(ker A) (b)$ e la sua norma.
  + Forma affine e nome (tabella sotto).
  + *Assi e piani di simmetria*: passano per il centro con direzioni gli autovettori (o ortogonali a un autovettore).
  + *Rette nella quadrica*: retta generica $P + t v$, sostituisci, imponi che il polinomio in $t$ sia identicamente nullo (coefficienti uguali a 0).
  + *Sezione con un piano*: sostituisci l'equazione del piano, ottieni una conica nelle due variabili rimaste e classificala.
]
#table(
  columns: (1.3fr, 1fr),
  stroke: 0.4pt + rgb("#c5ccd6"), inset: 4pt,
  table.header([*Forma canonica affine*], [*Nome*]),
  [$x^2 + y^2 = 1$ / $x^2 - y^2 = 1$ / $x^2 = 2 y$], [ellisse / iperbole / parabola],
  [$x^2 + y^2 + z^2 = 1$], [ellissoide],
  [$x^2 + y^2 - z^2 = 1$], [iperboloide iperbolico (una falda, doppiamente rigato)],
  [$x^2 - y^2 - z^2 = 1$], [iperboloide ellittico (due falde)],
  [$x^2 + y^2 = 2 z$ / $x^2 - y^2 = 2 z$], [paraboloide ellittico / iperbolico],
  [$x^2 + y^2 - z^2 = 0$], [cono],
  [$x^2 + y^2 = 1$, $x^2 - y^2 = 1$, $x^2 = 2 y$ in $RR^3$], [cilindro ellittico, iperbolico, parabolico],
  [$x^2 - y^2 = 0$ / $x^2 = 0$ / $x^2 + y^2 = 0$], [degeneri: due piani, piano doppio, retta],
)
#trappole[
  - Prendere come $b$ i coefficienti interi del primo grado.
  - Dimenticare che traslando cambia il termine noto.
  - Dare solo la forma metrica quando si chiede anche quella affine.
]

// =====================================================================
#parte("GAL • Scaletta generale", "Dimostrare o confutare")
#pagebreak(weak: true)
= Parte 3: esercizi teorici e domande a risposta multipla

#scheda(26, nuova: false)[Dimostrare o confutare, esempi e controesempi]
#riconosci[«dimostrare o confutare», «fornire un esempio di…», «quale affermazione è sicuramente vera», «si verifichi che $A^2$ è simmetrica». Sono i «Compiti» dei quiz 1–6 e un esercizio su tre della Parte II.]
#passi[
  + *Scrivi la definizione* di ciò che va verificato (simmetrica: $B^T = B$; sottospazio; lineare; ortogonale: $A^T A = I$).
  + Prova a *dimostrare con elementi generici* usando le regole: $(A B)^T = B^T A^T$, $(A B)^(-1) = B^(-1) A^(-1)$, $det(A B) = det A det B$, $tr(A B) = tr(B A)$.
  + Se non riesci, cerca un *controesempio piccolo*: matrici $2 times 2$ con molti zeri, vettori della base canonica, dimensioni minime.
  + Per «sicuramente vera»: elimina le risposte con un controesempio ciascuna; spesso basta contare dimensioni (strumento F).
  + Per «quante soluzioni ha $M X = N$ al variare dei parametri»: $X$ generica, sistema lineare nelle sue entrate, Rouché-Capelli caso per caso.
]
#riquadro("esempio", titolo: "Controesempi da sapere")[
  - $pm(0, 1; 0, 0)$: non nulla con quadrato nullo; non diagonalizzabile; autovalore 0 doppio con $mg = 1$.
  - $pm(0, -1; 1, 0)$: nessun autovalore reale (rotazione di un angolo retto); diagonalizzabile su $CC$.
  - $pm(1, 1; 0, 1)$: stesso polinomio caratteristico di $I_2$, ma non simile a $I_2$.
  - $pm(1, 0; 0, 0)$ e $pm(0, 1; 0, 0)$: prodotti in ordine diverso danno risultati diversi ($A B != B A$).
  - $I$ e $-I$: entrambe invertibili, somma non invertibile.
  - ${(x, y) : x y = 0}$: chiuso per multipli, non per somme. ${(x, y) : x >= 0, y >= 0}$: chiuso per somme, non per multipli negativi.
]
#riquadro("formula", titolo: "Fatti teorici che tornano spesso")[
  - Simmetriche: $M + M^T$, $M M^T$, $M^T M$. Antisimmetrica: $M - M^T$. Ogni matrice è somma di una simmetrica e una antisimmetrica.
  - Se $A$ è simmetrica, $ker A perp Im A$ e $RR^n = ker A plus.o Im A$.
  - Se $A v = lambda v$: $A^k v = lambda^k v$; se $A$ è invertibile, $A^(-1) v = lambda^(-1) v$.
  - $A$ simmetrica con autovalori $lambda_i$: $A^2$ ha autovalori $lambda_i^2 >= 0$, quindi $q_(A^2)$ è semidefinita positiva.
  - $A = S^T S$ con $S$ invertibile è simmetrica e definita positiva.
  - Matrici simili hanno stessi $p_A$, $tr$, $det$, $rg$; *non* gli stessi autovettori.
  - La derivazione su $K[t]_(<= n)$ non è iniettiva, ha solo l'autovalore 0 e non è diagonalizzabile (per $n >= 1$).
]

== Le domande a risposta multipla (Parte I)

#riquadro("metodo", titolo: "Strategia")[
  + 10 domande, 1 punto ciascuna, nessuna penalità: non lasciare risposte vuote.
  + Circa 2 minuti a domanda; quelle con conti lunghi si saltano e si riprendono alla fine.
  + Prima di calcolare, prova a *eliminare* risposte con un controesempio o contando dimensioni.
  + Le domande ricorrenti sono: sottospazio sì o no, numero di soluzioni di un sistema, proprietà del determinante, coordinate in una base, Grassmann, iniettività e suriettività per dimensioni, posizione retta–piano, diagonalizzabilità di una piccola matrice, segnatura, tipo di una conica, identità con norme.
]

// =====================================================================
#parte("GAL • Scaletta generale", "Formulario e checklist")
#pagebreak(weak: true)
= Formulario finale

#table(
  columns: (1fr, 1.6fr),
  stroke: 0.4pt + rgb("#c5ccd6"), inset: 4.5pt,
  table.header([*Argomento*], [*Formula*]),
  [Rouché-Capelli], [$A x = b$ risolubile $<=>$ $rg A = rg(A | b)$; parametri liberi $n - rg A$],
  [Soluzioni], [$Sol(A | b) = p + ker A$],
  [Nullità più rango], [$dim ker f + dim Im f = dim V$],
  [Grassmann], [$dim(U + W) = dim U + dim W - dim(U inter W)$],
  [Coordinate], [$v = P (v)_B$, $(v)_B = P^(-1) v$, $P = (b_1 | dots | b_n)$],
  [Matrice rappresentativa], [colonna $j$ di $M^B_C (f)$ = $(f(b_j))_C$; $(f(v))_C = M^B_C (f) (v)_B$],
  [Cambio di base], [$M^(B')_(B') (f) = P^(-1) M^B_B (f) P$, $P = M^(B')_B (id)$],
  [Determinante], [$det(A B) = det A det B$, $det(c A) = c^n det A$, $det A^T = det A$],
  [Inversa $2 times 2$], [$pm(a, b; c, d)^(-1) = 1 / (a d - b c) pm(d, -b; -c, a)$],
  [Autovalori], [$p_A (x) = det(x I - A)$; $mg(lambda) = n - rg(A - lambda I)$; $1 <= mg <= ma$],
  [Diagonalizzabile], [$p_A$ si spezza su $K$ e $mg = ma$ per ogni $lambda$; $P^(-1) A P = D$],
  [Potenze], [$A^m = P D^m P^(-1)$; $A^m v = sum c_i lambda_i^m v_i$],
  [Prodotto scalare], [$sc(x, y) = x^T G y$, $G$ simmetrica definita positiva],
  [Norma, angolo], [$norm(v) = sqrt(sc(v, v))$, $cos theta = sc(v, w) / (norm(v) norm(w))$],
  [Gram-Schmidt], [$c_j = b_j - sum_(i < j) sc(b_j, c_i) / norm(c_i)^2 c_i$],
  [Proiezione], [$pi_U (v) = sum sc(v, c_i) / norm(c_i)^2 c_i$ (base ortogonale); $pi_(U^perp) (v) = v - pi_U (v)$],
  [Matrice di proiezione], [$sum e_i e_i^T$ (base ortonormale di $U$)],
  [Distanza punto–piano], [$|n dot P - d| / norm(n)$],
  [Rette sghembe], [$d = |(P_2 - P_1) dot (v_1 times v_2)| / norm(v_1 times v_2)$],
  [Ortogonale], [$A^T A = I$, $A^(-1) = A^T$, $det A = plus.minus 1$],
  [Spettrale], [$A = A^T$ $<=>$ $P^T A P = D$ con $P$ ortogonale],
  [Forma quadratica], [$a_(i j)$ = metà del coefficiente di $x_i x_j$; segnatura dai segni degli autovalori],
  [Quadrica], [$x^T A x + 2 b^T x + c = 0$; centro: $A x = -b$; senza centro: termine $2 norm(pi_(ker A) (b)) y_n$],
)

= Checklist prima di consegnare

#riquadro("esame", titolo: "Per ogni esercizio della Parte II")[
  - Ho citato il teorema usato (Rouché-Capelli, Grassmann, nullità più rango, criterio di diagonalizzabilità, spettrale, Sylvester)?
  - Ho discusso *tutti* i valori del parametro, compresi quelli che annullano un pivot o il determinante?
  - Ho riportato le basi nello spazio giusto (polinomi o matrici, non solo colonne)?
  - Le basi richieste ortonormali hanno vettori di norma 1?
  - In $D$ gli autovalori sono nello stesso ordine degli autovettori in $P$?
  - Ho fatto almeno un controllo veloce ($A v = lambda v$, sostituzione nel sistema, dimensioni con Grassmann)?
  - Ogni risultato è scritto in una frase finale, non solo nei conti?
]
