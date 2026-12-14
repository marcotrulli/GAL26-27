// Guida «I polinomi in GAL»: tutto il corso visto dal punto di vista dei polinomi.
// Si compila dalla cartella gal:  typst compile --root . esercizi/sorgenti/polinomi.typ
#import "../../guida_sorgente/stile.typ": *
#show: stile
#set document(title: "GAL – I polinomi in algebra lineare")

#let pm(..x) = math.display(math.mat(delim: "(", ..x))
#let rg = math.op("rg")
#let Span = math.op("Span")
#let Im = math.op("Im")
#let ev = math.op("ev")
#let Sol = math.op("Sol")
#let Rt(d) = $RR[t]_(<= #d)$
#let Kt(d) = $KK[t]_(<= #d)$
#let guidato(n, titolo, corpo) = block(above: 1.2em, below: 1em, breakable: true)[
  #text(weight: "bold", fill: ocra)[Esercizio guidato #n] #h(0.3em) #text(weight: "bold")[#titolo] \
  #corpo
]
#let sol(n, corpo) = block(above: 1.1em, below: 0.9em, breakable: true)[
  #text(weight: "bold", fill: verde)[Soluzione #n.] #corpo
]

#parte("GAL • I polinomi in algebra lineare", "Tutto il corso, visto dai polinomi")

// ---------- Copertina ----------
#page(header: none, footer: none)[
  #v(2.5cm)
  #text(size: 9pt, weight: "bold", fill: verde, tracking: 0.5pt)[GUIDA ALLO STUDIO • GAL 2026/27 • APPROFONDIMENTO]
  #v(2cm)
  #text(size: 28pt, weight: "bold", fill: blu)[I polinomi \ in algebra lineare]
  #v(0.6cm)
  #text(size: 13pt)[Spazi vettoriali, basi, mappe lineari, autovalori e prodotti scalari, visti dal punto di vista dei polinomi.]
  #v(1.8cm)
  #block(width: 100%, inset: 10pt, radius: 4pt, stroke: 0.7pt + verde, fill: rgb("#eaf4f6"))[
    *Tutti i punti delle note in cui compaiono i polinomi* \
    #set text(size: 9.5pt)
    $KK[t]$ e $KK[t]_(<= d)$ come spazi vettoriali (2.1–2.2), generatori, basi e dimensione (2.3–2.4), sottospazi affini (2.7), applicazioni lineari e matrici rappresentative (cap. 3), polinomio caratteristico e matrice compagna (cap. 4), prodotti scalari su $RR[t]_(<= 1)$ (cap. 5).
  ]
  #v(1.5cm)
  *La filosofia della dispensa*

  Come nella _Guida ragionata_: prima un'idea intuitiva, poi la formula precisa, infine un esempio o una dimostrazione commentata. Il filo conduttore è uno solo: *un polinomio è un vettore, e le sue coordinate sono i coefficienti*. Una volta tradotto in colonne, ogni problema sui polinomi diventa un problema già visto in $KK^n$.
  #v(1fr)
  #line(length: 100%, stroke: 0.5pt)
  #set text(size: 8pt)
  Fonte: Davide Frapporti, _Note del corso Geometria e Algebra Lineare_, Politecnico di Milano, a.a. 2026/27, versione delle note del 21 novembre 2026. Rielaborazione autonoma per lo studio; gli esempi segnati «dalle note» sono quelli del docente, gli altri sono nuovi. Tutti i calcoli sono stati verificati al calcolatore.
]

#outline(title: [Indice], depth: 2, indent: auto)
#pagebreak()

// =====================================================================
= Perché un polinomio è un vettore

#riquadro("semplici")[
  Un «vettore» non è per forza una freccia: è un oggetto che si può *sommare* ad altri dello stesso tipo e *moltiplicare per un numero*, con le regole solite. I polinomi lo fanno benissimo: $(1 + t) + (2 - t^2) = 3 + t - t^2$ e $3 dot (1 + t) = 3 + 3t$. Quindi tutto quello che sai sui vettori (span, basi, dimensione, mappe lineari…) vale anche per loro.
]

== Gli spazi $KK[t]$ e $KK[t]_(<= d)$

#riquadro("formula")[
  L'insieme dei polinomi a coefficienti in un campo $KK$ ($QQ$, $RR$ o $CC$)
  $ KK[t] = { a_0 + a_1 t + dots.c + a_n t^n : n in NN, space a_i in KK } $
  è uno spazio vettoriale con le operazioni usuali, che agiscono *coefficiente per coefficiente*:
  $ #cornice($sum a_k t^k + sum b_k t^k = sum (a_k + b_k) t^k, quad quad lambda sum a_k t^k = sum (lambda a_k) t^k.$) $
  Per ogni $d in NN$, i polinomi di grado al più $d$ formano un sottospazio:
  $ KK[t]_(<= d) = {p in KK[t] : deg p <= d}, quad quad KK[t]_(<= d) subset.eq KK[t]_(<= d + k) subset.eq KK[t]. $
]

*Il vettore nullo* è il polinomio nullo $0$, quello con tutti i coefficienti uguali a zero. Attenzione: non è «il polinomio che vale zero in qualche punto», ma quello che ha *tutti* i coefficienti nulli. *L'opposto* di $p$ è $-p$, con tutti i coefficienti cambiati di segno.

#riquadro("errore")[
  $KK[t]_(<= d)$ contiene i polinomi di grado *al più* $d$, non esattamente $d$. L'insieme dei polinomi di grado *esattamente* 2 non è un sottospazio:
  $ t^2 + t quad "e" quad -t^2 quad "hanno grado 2, ma" quad (t^2 + t) + (-t^2) = t quad "ha grado 1." $
  E non contiene nemmeno il polinomio nullo.
]

== $KK[t]$ è «troppo grande»: non è finitamente generato

#riquadro("dimostrazione")[
  *Perché nessun insieme finito genera $KK[t]$ (dalle note).* Prendo un numero finito di polinomi $p_1, dots, p_r$ e chiamo $N$ il grado massimo tra loro. Ogni combinazione lineare $lambda_1 p_1 + dots.c + lambda_r p_r$ ha grado $<= N$, perché sommando e moltiplicando per numeri il grado non può crescere. Quindi $t^(N+1)$ non è nello span: nessun insieme finito genera tutto $KK[t]$.
]

#perche Nel corso si lavora solo con spazi *finitamente generati*. Per questo con i polinomi si usa quasi sempre $KK[t]_(<= d)$, che invece ha dimensione finita.

// =====================================================================
= Base canonica, coordinate e vettori colonna

== La base canonica $(1, t, dots, t^d)$

#riquadro("formula")[
  $ #cornice($cal(E) = (1, t, t^2, dots, t^d) "è una base di" KK[t]_(<= d), quad quad dim KK[t]_(<= d) = d + 1.$) $
]

#riquadro("dimostrazione")[
  *Generano.* Ogni $p in KK[t]_(<= d)$ si scrive $p = a_0 dot 1 + a_1 dot t + dots.c + a_d dot t^d$: è già una combinazione lineare di $1, t, dots, t^d$. \
  *Sono indipendenti.* Se $lambda_0 + lambda_1 t + dots.c + lambda_d t^d = 0$ (il polinomio nullo), allora per definizione di polinomio nullo *tutti* i coefficienti sono zero: $lambda_0 = dots.c = lambda_d = 0$. \
  Generatori indipendenti: è una base, con $d + 1$ elementi.
]

#riquadro("errore")[
  $dim KK[t]_(<= d) = d + 1$, *non* $d$: c'è anche il termine noto. Per esempio $dim RR[t]_(<= 2) = 3$ (base $1, t, t^2$) e $dim RR[t]_(<= 3) = 4$.
]

== Il dizionario: polinomio $<-->$ colonna

Le *coordinate* di $p$ nella base canonica sono i suoi coefficienti. Conviene scriverle in colonna, nell'ordine dei gradi crescenti:
#riquadro("formula", titolo: "Il dizionario da usare sempre")[
  $ p(t) = a_0 + a_1 t + a_2 t^2 + dots.c + a_d t^d quad <--> quad [p]_cal(E) = pm(a_0; a_1; a_2; dots.v; a_d) in KK^(d+1). $
  La corrispondenza rispetta le operazioni: $[p + q] = [p] + [q]$ e $[lambda p] = lambda [p]$.
]

#riquadro("esempio")[
  In $RR[t]_(<= 2)$, con base $(1, t, t^2)$:
  $ 1 + t <--> pm(1; 1; 0), quad quad t^2 - 1 <--> pm(-1; 0; 1), quad quad 3t <--> pm(0; 3; 0), quad quad 5 <--> pm(5; 0; 0). $
  *Controllo:* $(1 + t) + (t^2 - 1) = t + t^2$, e infatti $pm(1; 1; 0) + pm(-1; 0; 1) = pm(0; 1; 1)$. ✓
]

#riquadro("errore")[
  - *L'ordine conta.* Se scrivi $p = a t^2 + b t + c$, la colonna «naturale» è $(c, b, a)^T$, non $(a, b, c)^T$. Scegli un ordine e non cambiarlo durante l'esercizio.
  - *I coefficienti mancanti sono zeri.* In $RR[t]_(<= 3)$ il polinomio $t^3 - 2$ è la colonna $(-2, 0, 0, 1)^T$: gli zeri vanno scritti.
  - *Lo spazio decide la lunghezza.* $1 + t$ è $(1, 1, 0)^T$ in $RR[t]_(<= 2)$ ma $(1, 1, 0, 0)^T$ in $RR[t]_(<= 3)$.
]

== Il teorema di isomorfismo con $KK^n$

#teorema[
  *Teorema 3.22 (isomorfismo con $KK^n$).* Se $V$ ha dimensione $n$ e $cal(B)$ è una sua base, la mappa «coordinate» $v |-> [v]_cal(B)$ è un isomorfismo $V -> KK^n$. In particolare $KK[t]_(<= d) tilde.equiv KK^(d+1)$.
]

#riquadro("semplici")[
  È la frase che giustifica tutta questa dispensa: *ogni domanda lineare sui polinomi si può tradurre in colonne, risolvere in $KK^(d+1)$ con Gauss, e ritradurre*. Le coordinate rispettano somma, prodotto per scalari, indipendenza, span e dimensione: niente si perde nella traduzione.
]

#riquadro("metodo", titolo: "Metodo operativo: tradurre, calcolare, ritradurre")[
  + *Tradurre:* ogni polinomio diventa la colonna dei suoi coefficienti; ogni condizione lineare diventa un'equazione sui coefficienti.
  + *Calcolare:* Gauss, rango, nucleo, determinante… esattamente come in $KK^n$.
  + *Ritradurre:* le colonne della risposta tornano polinomi. *All'esame la risposta finale va scritta in polinomi.*
]

// =====================================================================
= Sottospazi di polinomi

== Il criterio, applicato ai polinomi

Un sottoinsieme $U subset.eq KK[t]_(<= d)$ è un sottospazio se e solo se
$ #cornice($0 in U quad "e" quad p, q in U, space lambda, mu in KK ==> lambda p + mu q in U.$) $

#riquadro("semplici")[
  Quasi tutte le condizioni che si incontrano sui polinomi («vale zero in 1», «la derivata in 0 è nulla», «è pari»…) sono *lineari* nei coefficienti. Se sono anche *omogenee* (uguagliate a zero), descrivono il nucleo di una matrice e quindi un sottospazio. Se compare un termine noto $!= 0$, o un prodotto tra valori, il sottospazio non c'è.
]

#riquadro("formula", titolo: "Perché valutazione e derivata sono lineari")[
  Per ogni punto $a$ e per ogni $p, q$:
  $ (lambda p + mu q)(a) = lambda p(a) + mu q(a), quad quad (lambda p + mu q)' = lambda p' + mu q'. $
  Quindi ogni condizione costruita con valori e derivate, uguagliata a zero, è chiusa per combinazioni lineari.
]

== Catalogo: sì o no?

#align(center)[
  #table(
    columns: (auto, auto, auto),
    inset: 6pt,
    stroke: 0.5pt + rgb("#8a94a3"),
    fill: (_, r) => if r == 0 { rgb("#eaf4f6") },
    [*Condizione su $p in RR[t]_(<= d)$*], [*In coordinate*], [*Sottospazio?*],
    [$p(1) = 0$], [$a_0 + a_1 + dots.c + a_d = 0$], [sì],
    [$p'(0) = 0$], [$a_1 = 0$], [sì],
    [$p(0) = p(1)$], [$a_1 + dots.c + a_d = 0$], [sì],
    [$p(-t) = p(t)$ (pari)], [coefficienti dispari nulli], [sì],
    [$p(1) = p'(1) = 0$], [due equazioni omogenee], [sì],
    [$p(0) = 1$], [$a_0 = 1$], [no: manca lo 0],
    [$p(2) = p(0) + 1$], [$2a_1 + 4a_2 + dots.c = 1$], [no: è affine],
    [$deg p = 2$ esatto], [non lineare], [no],
    [$p(0) dot p(1) = 0$], [prodotto], [no],
    [coefficienti $>= 0$], [disuguaglianza], [no],
  )
]

#riquadro("esempio", titolo: "Esempio svolto: un sì, con base e dimensione")[
  $U = {p in RR[t]_(<= 2) : p(1) = 0}$. \
  *Procedimento 1: tradurre.* Con $p = a_0 + a_1 t + a_2 t^2$ la condizione è
  $ p(1) = a_0 + a_1 + a_2 = 0 quad <==> quad pm(1, 1, 1) pm(a_0; a_1; a_2) = 0. $
  È omogenea: $U$ è il nucleo di $(1 space 1 space 1)$, quindi è un sottospazio. \
  *Procedimento 2: risolvere.* Variabili libere $a_1 = s$, $a_2 = r$, quindi $a_0 = -s - r$:
  $ [p] = s pm(-1; 1; 0) + r pm(-1; 0; 1). $
  *Procedimento 3: ritradurre.*
  $ #cornice($U = Span(t - 1, space t^2 - 1), quad quad dim U = 2$) $
  *Controllo:* $3 - 1 = 2$ (dimensione meno numero di condizioni), e $t - 1$, $t^2 - 1$ si annullano davvero in $t = 1$. ✓
]

#riquadro("esempio", titolo: "Esempio svolto: un no, e cosa è davvero")[
  $B = {p in RR[t]_(<= 3) : p(2) = p(0) + 1}$. \
  *Lo zero:* $0(2) = 0 != 1 = 0(0) + 1$, quindi $0 in.not B$: *non è un sottospazio*. \
  *In coordinate* la condizione è $pm(0, 2, 4, 8) [p] = 1$: un sistema *non omogeneo*. Per il teorema di struttura
  $ B = 1/2 t + Span(1, space t^2 - 2t, space t^3 - 4t), $
  cioè una soluzione particolare più il nucleo: è un *sottospazio affine* di dimensione 3.
]

== Sottospazi affini di polinomi

#riquadro("formula")[
  Un sottospazio affine è $S = v + S_0$, con $S_0$ sottospazio vettoriale (la *giacitura*); $dim S := dim S_0$. \
  *Esempio dalle note:* in $RR[t]_(<= 3)$,
  $ S = t + Span(1, space 1 + t^2 - t^3), quad quad S_0 = Span(1, space 1 + t^2 - t^3), quad quad dim S = 2. $
]

#riquadro("esame")[
  Una domanda tipica: «$S$ è un sottospazio vettoriale?». Basta controllare se $0 in S$, cioè se il punto di partenza $v$ sta nella giacitura. Qui $t in.not Span(1, space 1 + t^2 - t^3)$ (nessuna combinazione di $1$ e $1 + t^2 - t^3$ dà il termine $t$), quindi $S$ è affine ma non vettoriale.
]

// =====================================================================
= Span, indipendenza e basi di polinomi

== I generatori come colonne di una matrice

#riquadro("metodo", titolo: "Metodo operativo: la matrice delle coordinate")[
  Dati $p_1, dots, p_k in KK[t]_(<= d)$, costruisci la matrice che ha *come colonne* le loro coordinate:
  $ M = ([p_1] | [p_2] | dots.c | [p_k]). $
  - *Indipendenza:* i $p_i$ sono LI $<==> rg M = k$.
  - *Base dello span:* MEG sulle righe, poi prendi i polinomi corrispondenti alle *colonne pivot*.
  - *Appartenenza:* $q in Span(p_1, dots, p_k) <==> M x = [q]$ è compatibile; la soluzione $x$ dà i coefficienti.
  - *Base di $KK[t]_(<= d)$:* servono $d + 1$ polinomi e $det M != 0$.
]

#riquadro("esempio", titolo: "Esempio svolto dalle note: $1 + t$, $t + t^2$, $1 + t^2$")[
  Sono una base di $KK[t]_(<= 2)$? Poiché $dim = 3$ e sono tre, basta controllare l'indipendenza. \
  *Procedimento 1.* Pongo una combinazione uguale al polinomio nullo e raccolgo per potenze:
  $ 0 = lambda_1 (1 + t) + lambda_2 (t + t^2) + lambda_3 (1 + t^2) = (lambda_1 + lambda_3) + (lambda_1 + lambda_2) t + (lambda_2 + lambda_3) t^2. $
  *Procedimento 2.* Un polinomio è nullo se e solo se lo sono tutti i coefficienti:
  $ cases(lambda_1 + lambda_3 = 0, lambda_1 + lambda_2 = 0, lambda_2 + lambda_3 = 0) quad <==> quad pm(1, 0, 1; 1, 1, 0; 0, 1, 1) pm(lambda_1; lambda_2; lambda_3) = 0. $
  *Procedimento 3.* $det = 2 != 0$: solo la soluzione nulla. Sono LI, quindi *una base*. \
  *Osservazione delle note:* le colonne della matrice sono esattamente le coordinate di $1 + t$, $t + t^2$, $1 + t^2$ nella base canonica. Il metodo «combinazione = 0» e il metodo «matrice delle colonne» sono lo stesso calcolo.
]

#riquadro("esempio", titolo: "Esempio svolto: appartenenza allo span")[
  $1 + 2t + 3t^2 in Span(1 + t, space t + t^2, space 1 + 2t + t^2)$? \
  $ mat(delim: "(", augment: #3, 1, 0, 1, 1; 1, 1, 2, 2; 0, 1, 1, 3) arrow.r^(R_2 - R_1) mat(delim: "(", augment: #3, 1, 0, 1, 1; 0, 1, 1, 1; 0, 1, 1, 3) arrow.r^(R_3 - R_2) mat(delim: "(", augment: #3, 1, 0, 1, 1; 0, 1, 1, 1; 0, 0, 0, 2). $
  L'ultima riga è $0 = 2$: *non appartiene*. Dalla stessa riduzione: pivot nelle colonne 1 e 2, quindi i tre generatori sono dipendenti ($1 + 2t + t^2 = (1 + t) + (t + t^2)$) e una base dello span è $(1 + t, space t + t^2)$.
]

== Un criterio veloce: gradi tutti diversi

#teorema[
  *Polinomi non nulli con gradi tutti diversi sono linearmente indipendenti.*
]
#riquadro("dimostrazione")[
  Ordino $p_1, dots, p_k$ per grado crescente, $deg p_1 < dots.c < deg p_k$. Se $lambda_1 p_1 + dots.c + lambda_k p_k = 0$, guardo il termine di grado massimo $deg p_k$: compare solo in $p_k$, quindi il suo coefficiente è $lambda_k dot (dots) = 0$ e dunque $lambda_k = 0$. Ripeto con $p_(k-1)$, e così via: tutti i $lambda_i$ sono nulli. ∎
]
#riquadro("esempio")[
  $3$, $t - 1$, $t^2 + 5t$, $t^3 - t$ hanno gradi $0, 1, 2, 3$: sono LI, e sono 4 in $RR[t]_(<= 3)$, quindi *una base*, senza fare calcoli.
]

== Basi notevoli (diverse da quella canonica)

#titoletto[La base di Taylor in un punto $a$]
$cal(T)_a = (1, space t - a, space (t - a)^2, dots, (t - a)^d)$ è una base (gradi tutti diversi). Le coordinate di $p$ in questa base sono date dalle derivate:
$ #cornice($p(t) = p(a) + p'(a)(t - a) + (p''(a))/2 (t - a)^2 + dots.c$) $
#riquadro("esempio")[
  Coordinate di $p = 2 + 3t + t^2$ nella base $(1, space t - 1, space (t - 1)^2)$: \
  $p(1) = 6$, $p'(1) = 5$, $p''(1)/2 = 1$, quindi $[p]_(cal(T)_1) = (6, 5, 1)^T$, cioè $p = 6 + 5(t - 1) + (t - 1)^2$. \
  *Controllo:* $6 + 5t - 5 + t^2 - 2t + 1 = 2 + 3t + t^2$. ✓
]

#titoletto[La base di Lagrange (interpolazione)]
Fissati $d + 1$ punti distinti $x_0, dots, x_d$, i polinomi $L_i$ con $L_i (x_j) = 1$ se $i = j$ e $0$ altrimenti formano una base di $RR[t]_(<= d)$, e
$ #cornice($p = p(x_0) L_0 + p(x_1) L_1 + dots.c + p(x_d) L_d$) $
#riquadro("esempio")[
  Nodi $0, 1, 2$: $L_0 = ((t-1)(t-2))/2$, $L_1 = -t(t - 2)$, $L_2 = (t(t-1))/2$. Il polinomio con $p(0) = 1$, $p(1) = 3$, $p(2) = 7$ è
  $ p = L_0 + 3 L_1 + 7 L_2 = #cornice($1 + t + t^2$). $
  *Controllo:* $p(0) = 1$, $p(1) = 3$, $p(2) = 7$. ✓ Le coordinate di $p$ nella base di Lagrange sono semplicemente i suoi *valori* nei nodi.
]

#riquadro("semplici")[
  Tre basi, tre significati delle coordinate: nella base canonica sono i *coefficienti*, in quella di Taylor le *derivate* in $a$, in quella di Lagrange i *valori* nei nodi. Lo spazio è sempre lo stesso.
]

// =====================================================================
= Radici e dimensione

#riquadro("semplici")[
  Imporre che un polinomio si annulli in un punto è *una* condizione lineare: abbassa la dimensione di 1. Imporre $k$ radici distinte (con $k <= d + 1$) abbassa la dimensione di $k$.
]

#teorema[
  *Regola del fattore.* $p(a) = 0 <==> p(t) = (t - a) q(t)$ per un polinomio $q$ con $deg q = deg p - 1$. \
  *Conseguenza.* Per $a_1, dots, a_k$ distinti e $k <= d$:
  $ {p in KK[t]_(<= d) : p(a_1) = dots.c = p(a_k) = 0} = (t - a_1) dots.c (t - a_k) dot KK[t]_(<= d - k), $
  un sottospazio di dimensione $d + 1 - k$.
]

#riquadro("esempio")[
  $U = {p in RR[t]_(<= 3) : p(1) = p(-1) = 0}$. Ogni $p in U$ è multiplo di $(t - 1)(t + 1) = t^2 - 1$ con quoziente di grado $<= 1$:
  $ p = (t^2 - 1)(alpha + beta t) quad ==> quad #cornice($U = Span(t^2 - 1, space t(t^2 - 1)), quad dim U = 2$) $
  *Controllo:* $4 - 2 = 2$ condizioni indipendenti. ✓
]

#riquadro("esempio", titolo: "Esempio svolto: radice doppia")[
  $p(1) = p'(1) = 0$ significa che $1$ è radice *almeno doppia*: $p = (t - 1)^2 q$. In $RR[t]_(<= 3)$:
  $ {p : p(1) = p'(1) = 0} = Span((t - 1)^2, space t(t - 1)^2), quad quad dim = 2. $
]

#riquadro("errore")[
  Un polinomio non nullo di grado $<= d$ ha *al più $d$ radici* (Teorema 4.8 delle note). Quindi se $p in KK[t]_(<= d)$ si annulla in $d + 1$ punti distinti, allora $p = 0$. È il motivo per cui $d + 1$ valori determinano un polinomio di grado $<= d$ (interpolazione).
]

// =====================================================================
= Equazioni, intersezione, somma e Grassmann

== Da parametriche a cartesiane e viceversa

#riquadro("semplici")[
  Come in $KK^n$: la forma *parametrica* è uno span ($Span(p_1, dots, p_k)$), quella *cartesiana* è un elenco di condizioni lineari omogenee sui coefficienti (o su valori e derivate). Si passa dall'una all'altra con Gauss sulle coordinate.
]

#riquadro("esempio")[
  *Parametrica → cartesiana.* $W = Span(1 + t, space t^2) subset.eq RR[t]_(<= 2)$. Un elemento è $alpha(1 + t) + beta t^2 = alpha + alpha t + beta t^2$, cioè $a_0 = alpha$, $a_1 = alpha$, $a_2 = beta$. Eliminando i parametri:
  $ #cornice($W = {a_0 + a_1 t + a_2 t^2 : a_0 = a_1}$) quad "oppure, in forma intrinseca," quad W = {p : p(0) = p'(0)}. $
  *Cartesiana → parametrica.* È il procedimento «risolvi e ritraduci» visto per $p(1) = 0$.
]

== Intersezione e somma

#riquadro("metodo", titolo: "Metodo operativo")[
  - *Intersezione:* metti insieme le equazioni cartesiane dei due sottospazi; oppure prendi l'elemento generico di uno e imponi le equazioni dell'altro.
  - *Somma:* unisci i generatori e togli quelli dipendenti (colonne pivot).
  - *Grassmann:* $dim(U + W) + dim(U inter W) = dim U + dim W$. Usala per controllare, o per ottenere una dimensione senza calcolarla.
]

#riquadro("esempio", titolo: "Esempio svolto: due condizioni di annullamento")[
  In $RR[t]_(<= 2)$: $U = {p(1) = 0}$, $W = {p(-1) = 0}$. \
  *Basi.* $U = Span(t - 1, space t^2 - 1)$ e $W = Span(t + 1, space t^2 - 1)$, entrambi di dimensione 2. \
  *Intersezione.* $p in U inter W <==> p(1) = p(-1) = 0 <==> p = c(t^2 - 1)$:
  $ U inter W = Span(t^2 - 1), quad dim = 1. $
  *Somma (Grassmann).* $dim(U + W) = 2 + 2 - 1 = 3 = dim RR[t]_(<= 2)$, quindi $U + W = RR[t]_(<= 2)$. Non è una somma diretta (l'intersezione non è ${0}$).
]

#riquadro("esempio", titolo: "Esempio svolto: due span")[
  In $RR[t]_(<= 2)$: $U = Span(1 + t, space t^2)$ e $W = Span(1 - t, space t + t^2)$. \
  *Intersezione.* Cerco $x_1 (1 + t) + x_2 t^2 = y_1 (1 - t) + y_2 (t + t^2)$. Confrontando i coefficienti:
  $ cases(x_1 = y_1, x_1 = -y_1 + y_2, x_2 = y_2) quad ==> quad y_1 = x_1, space y_2 = 2x_1, space x_2 = 2x_1. $
  Con $x_1 = 1$: $(1 + t) + 2t^2 = 1 + t + 2t^2$. Quindi $U inter W = Span(1 + t + 2t^2)$. \
  *Controllo:* $1 + t + 2t^2 = (1 - t) + 2(t + t^2)$ sta anche in $W$. ✓ \
  *Grassmann:* $dim(U + W) = 2 + 2 - 1 = 3$: $U + W = RR[t]_(<= 2)$.
]

// =====================================================================
= Applicazioni lineari tra spazi di polinomi

== Le mappe da conoscere

#align(center)[
  #table(
    columns: (auto, auto, auto),
    inset: 6pt,
    stroke: 0.5pt + rgb("#8a94a3"),
    fill: (_, r) => if r == 0 { rgb("#eaf4f6") },
    [*Mappa*], [*Formula*], [*Cosa fa al grado*],
    [derivata $D$], [$p |-> p'$], [abbassa di 1],
    [valutazione $ev_a$], [$p |-> p(a) in KK$], [arriva in $KK$],
    [moltiplicazione per $t$], [$p |-> t p$], [alza di 1],
    [traslazione], [$p |-> p(t + 1)$], [conserva],
    [«dalle note»], [$p |-> t p'' - p'$], [$KK[t]_(<= 2) -> KK[t]_(<= 1)$],
  )
]

Tutte sono lineari perché valutazione, derivata e prodotto per un polinomio fissato rispettano le combinazioni lineari.

== Nucleo, immagine e nullità più rango

#riquadro("esempio", titolo: "Esempio svolto dalle note: $f(p) = t p'' - p'$")[
  $f : KK[t]_(<= 2) -> KK[t]_(<= 1)$. \
  *Linearità:* $f(lambda p + mu q) = t(lambda p'' + mu q'') - (lambda p' + mu q') = lambda f(p) + mu f(q)$. \
  *Calcolo:* con $p = a_0 + a_1 t + a_2 t^2$, $p' = a_1 + 2a_2 t$ e $p'' = 2a_2$:
  $ f(p) = 2a_2 t - (a_1 + 2a_2 t) = -a_1. $
  *Nucleo:* $-a_1 = 0$, quindi $ker f = {a_0 + a_2 t^2} = Span(1, t^2)$. *Immagine:* $Im f = {-a_1} = Span(1)$. \
  *Controllo:* $dim ker f + rg f = 2 + 1 = 3 = dim KK[t]_(<= 2)$. ✓
]

#riquadro("esempio", titolo: "Esempio svolto dalle note: due valutazioni")[
  $h : KK[t]_(<= 2) -> KK^2$, $h(p) = (p(1), space p(-1))^T$, cioè $h(a_0 + a_1 t + a_2 t^2) = (a_0 + a_1 + a_2, space a_0 - a_1 + a_2)^T$. \
  $ker h$: $a_0 + a_1 + a_2 = 0$ e $a_0 - a_1 + a_2 = 0$, da cui $a_1 = 0$, $a_2 = -a_0$: $ker h = Span(1 - t^2)$. \
  Quindi $h$ non è iniettiva, ma $rg h = 3 - 1 = 2 = dim KK^2$: *è suriettiva*.
]

#riquadro("esempio", titolo: "Esempio dalle note: un isomorfismo con le matrici")[
  $f : KK[t]_(<= 3) -> M_2(KK)$, $f(p) = pm(p(0), p'(0); p''(0), p'''(0)) = pm(a_0, a_1; 2a_2, 6a_3)$. \
  $f(p) = 0 <==> a_0 = a_1 = 2a_2 = 6a_3 = 0$: $ker f = {0}$, iniettiva. Siccome $dim KK[t]_(<= 3) = dim M_2(KK) = 4$, è anche suriettiva: *un isomorfismo*. \
  Se invece $g(p) = pm(p(0), p'(0); -p(0), -p''(0))$, si ottiene $ker g = Span(t^3)$ e $rg g = 3$: né iniettiva né suriettiva.
]

#riquadro("esame")[
  Per mappe tra spazi della *stessa dimensione* (come $KK[t]_(<= 3) -> M_2(KK)$, entrambi di dimensione 4) basta controllare *una* tra iniettività e suriettività: l'altra segue da nullità più rango.
]

== Definire una mappa sui vettori di una base

#riquadro("esempio", titolo: "Esempio dalle note")[
  $f : QQ^2 -> QQ[t]_(<= 2)$ lineare con $f(1, 0) = 1 + t$ e $f(1, 1) = t^2 - t$. Per calcolare $f(1, 3)$ scrivo $(1, 3) = -2(1, 0) + 3(1, 1)$:
  $ f(1, 3) = -2(1 + t) + 3(t^2 - t) = #cornice($-2 - 5t + 3t^2$). $
  È il *teorema di interpolazione* del §15 della guida: una mappa lineare è determinata dai valori su una base.
]

== Matrici rappresentative

#riquadro("formula")[
  Le colonne di $M_(cal(C) <- cal(B))(f)$ sono le coordinate in $cal(C)$ delle immagini dei vettori di $cal(B)$:
  $ M_(cal(C) <- cal(B))(f) = ([f(b_1)]_cal(C) | dots.c | [f(b_n)]_cal(C)). $
]

#riquadro("esempio", titolo: "Esempio svolto: la derivata")[
  $D : RR[t]_(<= 3) -> RR[t]_(<= 3)$, base canonica. $D(1) = 0$, $D(t) = 1$, $D(t^2) = 2t$, $D(t^3) = 3t^2$:
  $ #cornice($M(D) = pm(0, 1, 0, 0; 0, 0, 2, 0; 0, 0, 0, 3; 0, 0, 0, 0)$) $
  $ker D = Span(1)$ (le costanti), $Im D = Span(1, t, t^2) = RR[t]_(<= 2)$; $1 + 3 = 4$. ✓ \
  *Curiosità:* $D^4 = 0$, perché derivando quattro volte un polinomio di grado $<= 3$ si ottiene sempre zero.
]

#riquadro("esempio", titolo: "Esempio svolto: la traslazione $T(p) = p(t + 1)$")[
  In $RR[t]_(<= 2)$: $T(1) = 1$, $T(t) = 1 + t$, $T(t^2) = 1 + 2t + t^2$, quindi
  $ M(T) = pm(1, 1, 1; 0, 1, 2; 0, 0, 1), quad quad M(T)^(-1) = pm(1, -1, 1; 0, 1, -2; 0, 0, 1). $
  $det M(T) = 1 != 0$: $T$ è un isomorfismo, e l'inversa è la traslazione all'indietro $p |-> p(t - 1)$.
]

#riquadro("esempio", titolo: "Esempio dalle note: basi non canoniche")[
  $h : KK[t]_(<= 2) -> KK^2$, $h(a_0 + a_1 t + a_2 t^2) = (a_0 + a_1 + a_2, space a_1 - 2a_2)^T$, con $cal(B) = (1, space 1 + t, space 1 + t^2)$ e $cal(C) = (e_1, space e_1 + e_2)$:
  $ h(1) &= pm(1; 0) = 1 dot e_1 + 0 dot (e_1 + e_2), \
  h(1 + t) &= pm(2; 1) = 1 dot e_1 + 1 dot (e_1 + e_2), \
  h(1 + t^2) &= pm(2; -2) = 4 e_1 - 2(e_1 + e_2). $
  $ #cornice($M_(cal(C) <- cal(B))(h) = pm(1, 1, 4; 0, 1, -2)$) $
]

#riquadro("errore")[
  Nelle colonne vanno le coordinate delle immagini *nella base del codominio* $cal(C)$, non le immagini stesse. Qui $h(1 + t^2) = (2, -2)^T$, ma la colonna è $(4, -2)^T$.
]

== Cambio di base tra canonica e Taylor

La matrice di cambio base dalla base di Taylor $cal(T)_1 = (1, space t - 1, space (t - 1)^2)$ alla canonica ha per colonne le coordinate canoniche di $1$, $t - 1$, $(t - 1)^2 = 1 - 2t + t^2$:
$ T_(cal(E) <- cal(T)_1) = pm(1, -1, 1; 0, 1, -2; 0, 0, 1), quad quad [p]_cal(E) = T_(cal(E) <- cal(T)_1) [p]_(cal(T)_1). $
*Controllo* con $p = 2 + 3t + t^2$ e $[p]_(cal(T)_1) = (6, 5, 1)^T$: $T (6, 5, 1)^T = (6 - 5 + 1, space 5 - 2, space 1)^T = (2, 3, 1)^T$. ✓

// =====================================================================
= Polinomi e autovalori

== Il polinomio caratteristico

#riquadro("formula")[
  *Definizione 4.5.* Il polinomio caratteristico di $A in M_n (KK)$ è
  $ #cornice($p_A (t) = det(t I_n - A) in KK[t]$) $
  È un polinomio (il determinante usa solo somme e prodotti), *monico* e di grado $n$. Gli autovalori di $A$ sono le sue *radici in $KK$*.
]

#riquadro("esempio")[
  $A = pm(2, 1; 1, 2)$: $p_A (t) = det pm(t - 2, -1; -1, t - 2) = (t - 2)^2 - 1 = t^2 - 4t + 3 = #cornice($(t - 1)(t - 3)$)$. Autovalori $1$ e $3$.
]

#riquadro("errore", titolo: "Attenzione al campo (dalle note)")[
  Le radici dipendono dal campo. $M = pm(0, -1; 1, 0)$ ha $p_M = t^2 + 1$: nessuna radice in $RR$ (quindi nessun autovalore reale), ma radici $plus.minus i$ in $CC$. $N = pm(0, 2; 1, 0)$ ha $p_N = t^2 - 2$: nessuna radice in $QQ$, due in $RR$.
]

== Radici, molteplicità e teorema fondamentale

#teorema[
  *Teorema 4.8.* Un polinomio di grado $n$ ha al più $n$ radici in $KK$, contate con molteplicità. \
  *Teorema 4.9 (fondamentale dell'algebra).* Ogni polinomio complesso non nullo di grado $n$ ha *esattamente* $n$ radici in $CC$, contate con molteplicità.
]
#riquadro("esempio", titolo: "Esempio dalle note")[
  $p_2 (t) = (t + 1)^4 (t^2 + 1)^2$ ha grado 8. Su $QQ$ o $RR$ ha la sola radice $-1$ con $m_a (-1) = 4$; su $CC$ si scompone come $(t + 1)^4 (t - i)^2 (t + i)^2$: radici $-1, i, -i$ con molteplicità $4 + 2 + 2 = 8$.
]

== La matrice compagna

#riquadro("formula")[
  Per ogni polinomio monico $p(t) = t^n + a_(n-1) t^(n-1) + dots.c + a_1 t + a_0$ la *matrice compagna*
  $ C(p) = pm(0, 0, dots.c, 0, -a_0; 1, 0, dots.c, 0, -a_1; 0, 1, dots.c, 0, -a_2; dots.v, dots.v, dots.down, dots.v, dots.v; 0, 0, dots.c, 1, -a_(n-1)) quad "ha" quad p_(C(p)) (t) = p(t). $
]
#riquadro("esempio", titolo: "Esempi dalle note")[
  - La compagna di $t^2 - 2$ è $pm(0, 2; 1, 0)$.
  - La compagna di $t^3 - 2t^2 + 1$ è $pm(0, 0, -1; 1, 0, 0; 0, 1, 2)$.
  - Una matrice $3 times 3$ con tre autovalori reali di cui uno solo razionale: $p = (t - 1)(t^2 - 2) = t^3 - t^2 - 2t + 2$, quindi $M = C(p) = pm(0, 0, -2; 1, 0, 2; 0, 1, 1)$.
]
#riquadro("semplici")[
  Leggi la compagna così: sotto la diagonale ci sono degli 1, e l'ultima colonna contiene i coefficienti di $p$ *cambiati di segno*, dal termine noto in su. Risponde alla domanda «ogni polinomio monico è il polinomio caratteristico di qualche matrice?»: sì.
]

== Autovalori di mappe tra polinomi

Qui i polinomi giocano *due ruoli insieme*: sono i vettori su cui agisce la mappa, e il polinomio caratteristico della mappa è a sua volta un polinomio.

#riquadro("esempio", titolo: "Esempio svolto: $T(p) = t p'$ su $RR[t]_(<= 2)$")[
  $T(1) = 0$, $T(t) = t$, $T(t^2) = 2t^2$: la matrice nella base canonica è già diagonale, $M(T) = "diag"(0, 1, 2)$. \
  Quindi $p_T (t) = t(t - 1)(t - 2)$, autovalori $0, 1, 2$, e $1, t, t^2$ sono *autovettori* ($T(t^k) = k t^k$). $T$ è diagonalizzabile.
]
#riquadro("esempio", titolo: "Esempio svolto: la derivata non è diagonalizzabile")[
  $D$ su $RR[t]_(<= 2)$ ha matrice $pm(0, 1, 0; 0, 0, 2; 0, 0, 0)$, quindi $p_D (t) = t^3$: unico autovalore $0$, con $m_a = 3$. Ma l'autospazio è $ker D = Span(1)$, con $m_g = 1 < 3$: *non diagonalizzabile*. \
  *Intuizione:* un autovettore $p$ dovrebbe verificare $p' = lambda p$; per un polinomio non nullo il grado di $p'$ è minore di quello di $p$, quindi l'unica possibilità è $lambda = 0$ e $p$ costante.
]

// =====================================================================
= Polinomi e prodotti scalari

#riquadro("semplici")[
  Un prodotto scalare permette di parlare di lunghezze, angoli e perpendicolarità anche tra polinomi. Le note usano su $RR[t]_(<= 1)$ un prodotto scalare costruito con le valutazioni in $0$ e in $1$.
]

== Il prodotto scalare delle note

#riquadro("formula")[
  Su $V = RR[t]_(<= 1)$:
  $ #cornice($chevron.l p, q chevron.r = p(0) q(0) + 3 p(1) q(1)$) $
]
#riquadro("dimostrazione")[
  *Perché è un prodotto scalare (dalle note).* È bilineare e simmetrico perché valutare è lineare e il prodotto di numeri è commutativo. *Definito positivo:* per $p = a + b t$,
  $ chevron.l p, p chevron.r = a^2 + 3(a + b)^2 >= 0, $
  e vale $0$ solo se $a = 0$ e $a + b = 0$, cioè $p$ è il polinomio nullo. ∎
]

#riquadro("esempio", titolo: "Esempio svolto: la matrice di Gram")[
  Nella base $(1, t)$: $chevron.l 1, 1 chevron.r = 1 + 3 = 4$, $chevron.l 1, t chevron.r = 0 + 3 = 3$, $chevron.l t, t chevron.r = 0 + 3 = 3$:
  $ G = pm(4, 3; 3, 3), quad quad chevron.l p, q chevron.r = [p]^T G [q]. $
  Simmetrica, con $4 > 0$ e $det G = 3 > 0$: definita positiva, come previsto.
]

== Basi ortogonali e coordinate

#riquadro("esempio", titolo: "Esempio dalle note: la base ${t, 1 - t}$")[
  $chevron.l t, 1 - t chevron.r = 0 dot 1 + 3 dot 1 dot 0 = 0$: *ortogonale*. Ma $||t||^2 = 3$ e $||1 - t||^2 = 1$, quindi non è ortonormale; lo diventa riscalando: $(t / sqrt(3), space 1 - t)$. \
  *Coordinate con i coefficienti di Fourier:* per $1 + t$,
  $ 1 + t = (chevron.l 1 + t, t chevron.r)/(||t||^2) t + (chevron.l 1 + t, 1 - t chevron.r)/(||1 - t||^2) (1 - t) = 6/3 t + 1/1 (1 - t) = 2t + (1 - t). $
  *Controllo:* $2t + 1 - t = 1 + t$. ✓
]

#riquadro("esempio", titolo: "Esempio svolto: Gram-Schmidt su $(1, t)$")[
  $u_1 = 1$. Poi
  $ u_2 = t - (chevron.l t, 1 chevron.r)/(chevron.l 1, 1 chevron.r) dot 1 = t - 3/4. $
  *Controllo:* $chevron.l 1, t - 3/4 chevron.r = 1 dot (-3/4) + 3 dot 1 dot (1/4) = 0$. ✓ \
  Quindi $(1, space t - 3/4)$ è una base ortogonale di $RR[t]_(<= 1)$ per questo prodotto scalare (diversa da ${t, 1 - t}$: le basi ortogonali non sono uniche).
]

== Proiezioni ortogonali

#riquadro("esempio", titolo: "Esempi dalle note")[
  - *Su $W = Span(2 - t)$:* $||2 - t||^2 = 4 + 3 = 7$ e $chevron.l a + b t, 2 - t chevron.r = 2a + 3(a + b) = 5a + 3b$, quindi
  $ pi_W (a + b t) = (5a + 3b)/7 (2 - t). $
  - *Matrice della proiezione su $W = Span(1 - 2t)$* nella base ortogonale $cal(B) = {t, 1 - t}$: $[1 - 2t]_cal(B) = (-1, 1)^T$, $||1 - 2t||^2 = 4$ e $M_cal(B)(chevron.l dot, dot chevron.r) = "diag"(3, 1)$, quindi
  $ M_cal(B)^cal(B)(pi_W) = 1/4 pm(-1; 1) pm(-1, 1) pm(3, 0; 0, 1) = 1/4 pm(3, -1; -3, 1). $
]
#riquadro("esempio", titolo: "Esempio svolto: proiettare $1$ su $Span(t)$")[
  $chevron.l 1, t chevron.r = 3$ e $||t||^2 = 3$, quindi $pi(1) = 3/3 t = t$. Il «resto» $1 - t$ è ortogonale a $t$ (lo abbiamo visto sopra). ✓
]

// =====================================================================
= Formulario sui polinomi

#align(center)[
  #table(
    columns: (auto, 1fr),
    inset: 6pt,
    stroke: 0.5pt + rgb("#8a94a3"),
    fill: (c, _) => if c == 0 { rgb("#eaf4f6") },
    [Dimensione], [$dim KK[t]_(<= d) = d + 1$; $KK[t]$ non è finitamente generato.],
    [Coordinate], [$a_0 + a_1 t + dots.c + a_d t^d <--> (a_0, a_1, dots, a_d)^T$ (gradi crescenti, zeri compresi).],
    [Sottospazio?], [condizioni lineari *omogenee* su valori/derivate/coefficienti: sì. Termine noto $!= 0$, prodotti, grado esatto: no.],
    [Indipendenza], [matrice delle coordinate in colonna: LI $<==>$ rango $=$ numero di polinomi. Gradi tutti diversi $==>$ LI.],
    [Radici], [$k$ radici distinte imposte in $KK[t]_(<= d)$: dimensione $d + 1 - k$; $p(a) = 0 <==> (t - a) | p$.],
    [Basi notevoli], [canonica (coefficienti), Taylor in $a$ (derivate), Lagrange (valori nei nodi).],
    [Mappe], [$D$: $ker = $ costanti, $D^(d+1) = 0$. $ev_a$: suriettiva su $KK$. $p |-> p(t + 1)$: isomorfismo.],
    [Matrice], [colonne $=$ coordinate (nel codominio) delle immagini della base del dominio.],
    [Autovalori], [$p_A (t) = det(t I - A)$, monico di grado $n$; compagna $C(p)$ ha $p_(C(p)) = p$.],
    [Prodotto scalare], [$chevron.l p, q chevron.r = p(0) q(0) + 3 p(1) q(1)$ su $RR[t]_(<= 1)$; $\{t, 1 - t\}$ ortogonale.],
  )
]

// =====================================================================
= Esercizi guidati

#riquadro("semplici", titolo: "Come usarli")[
  Ogni esercizio è diviso in passi, con un suggerimento per ciascuno. Prova a completare i passi da solo, scrivendo sul foglio; le soluzioni complete sono nella sezione successiva. Se un passo non ti viene, rileggi la sezione indicata.
]

#guidato("G1", [Sottospazio, base e dimensione (§3)])[
  $U = {p in RR[t]_(<= 3) : p(0) + p'(0) = 0}$.
  + *Tradurre.* Scrivi $p = a_0 + a_1 t + a_2 t^2 + a_3 t^3$ e calcola $p(0)$ e $p'(0)$. Che equazione ottieni sui coefficienti? _(Suggerimento: una sola equazione, omogenea.)_
  + *Decidere.* È un sottospazio? Perché?
  + *Risolvere.* Quali variabili sono libere? Scrivi $[p]$ come combinazione di colonne.
  + *Ritradurre e controllare.* Scrivi una base in polinomi e verifica la dimensione con «4 meno numero di condizioni».
]

#guidato("G2", [Coordinate in una base non canonica (§4)])[
  Trova le coordinate di $q = 1 + 4t + t^2$ nella base $cal(B) = (1 + t, space t + t^2, space 1 + t^2)$ dell'esempio delle note.
  + Scrivi $q = alpha(1 + t) + beta(t + t^2) + gamma(1 + t^2)$ e raccogli per potenze di $t$.
  + Confronta i coefficienti con quelli di $q$: scrivi il sistema $3 times 3$ (o la matrice completa con le colonne di $cal(B)$).
  + Risolvi con Gauss. _(Suggerimento: sommando le tre equazioni trovi $alpha + beta + gamma$.)_
  + *Controllo:* ricostruisci $q$ dalle coordinate trovate.
]

#guidato("G3", [Indipendenza con parametro (§4)])[
  Per quali $k in RR$ i polinomi $1 + t$, $space t + k t^2$, $space 1 + k t^2$ sono linearmente dipendenti?
  + Scrivi le coordinate in colonna e forma la matrice $3 times 3$.
  + Calcolane il determinante in funzione di $k$.
  + Per il valore critico, trova una relazione di dipendenza esplicita _(suggerimento: con quel $k$ i polinomi diventano molto semplici)_.
]

#guidato("G4", [Grassmann in $RR[t]_(<= 3)$ (§6)])[
  $U = {p in RR[t]_(<= 3) : p(0) = 0}$ e $W = Span(1 + t, space t^2, space t^3 - 1)$.
  + Trova $dim U$ e una base di $U$.
  + Verifica che i tre generatori di $W$ sono indipendenti _(suggerimento: gradi, oppure matrice delle coordinate)_.
  + Prendi l'elemento generico $z_1 (1 + t) + z_2 t^2 + z_3 (t^3 - 1)$ di $W$ e imponi la condizione di $U$. Che legame trovi tra $z_1, z_2, z_3$?
  + Scrivi una base di $U inter W$ e calcola $dim(U + W)$ con Grassmann. Chi è $U + W$?
]

#guidato("G5", [Una mappa con due valutazioni (§7)])[
  $f : RR[t]_(<= 2) -> RR^2$, $f(p) = (p(0), space p(1))^T$.
  + Scrivi la matrice di $f$ rispetto alla base $(1, t, t^2)$ e alla base canonica di $RR^2$.
  + Trova $ker f$ _(suggerimento: quali polinomi di grado $<= 2$ si annullano in $0$ e in $1$?)_.
  + Usa nullità più rango per decidere se $f$ è suriettiva.
]

#guidato("G6", [La mappa $p |-> p + p'$ (§7)])[
  $S : RR[t]_(<= 2) -> RR[t]_(<= 2)$, $S(p) = p + p'$.
  + Dimostra che $S$ è lineare.
  + Calcola $S(1)$, $S(t)$, $S(t^2)$ e scrivi la matrice nella base canonica.
  + $S$ è invertibile? _(Suggerimento: la matrice è triangolare.)_
  + *Sfida:* trova il polinomio $p$ tale che $p + p' = t^2$.
]

#guidato("G7", [Autovalori della derivata (§8)])[
  $D : RR[t]_(<= 2) -> RR[t]_(<= 2)$, $D(p) = p'$.
  + Scrivi $M(D)$ e calcola $p_D (t) = det(t I - M(D))$.
  + Quali sono gli autovalori e le loro molteplicità algebriche?
  + Trova l'autospazio e la molteplicità geometrica. $D$ è diagonalizzabile?
]

#guidato("G8", [Proiezione con il prodotto scalare delle note (§9)])[
  Su $RR[t]_(<= 1)$ con $chevron.l p, q chevron.r = p(0) q(0) + 3 p(1) q(1)$.
  + Calcola $chevron.l 1 + 2t, space t chevron.r$ e $||t||^2$.
  + Calcola la proiezione ortogonale di $1 + 2t$ su $W = Span(t)$.
  + *Controllo:* verifica che $(1 + 2t) - pi_W (1 + 2t)$ è ortogonale a $t$.
]

// =====================================================================
#pagebreak()
#parte("GAL • I polinomi in algebra lineare", "Soluzioni degli esercizi guidati")
= Soluzioni degli esercizi guidati

#sol("G1")[
  + $p(0) = a_0$ e $p'(t) = a_1 + 2a_2 t + 3a_3 t^2$, quindi $p'(0) = a_1$. Condizione: $a_0 + a_1 = 0$, cioè $pm(1, 1, 0, 0) [p] = 0$.
  + È omogenea: $U$ è il nucleo di una matrice, quindi *è un sottospazio*.
  + Libere $a_1 = s$, $a_2 = r$, $a_3 = u$; $a_0 = -s$:
    $ [p] = s pm(-1; 1; 0; 0) + r pm(0; 0; 1; 0) + u pm(0; 0; 0; 1). $
  + $ #cornice($U = Span(1 - t, space t^2, space t^3)$) $
    $dim U = 3 = 4 - 1$. ✓ _(Controllo: per $1 - t$: $p(0) + p'(0) = 1 + (-1) = 0$.)_
]
#sol("G2")[
  + $q = (alpha + gamma) + (alpha + beta) t + (beta + gamma) t^2$.
  + $alpha + gamma = 1$, $alpha + beta = 4$, $beta + gamma = 1$.
  + Sommando: $2(alpha + beta + gamma) = 6$, quindi $alpha + beta + gamma = 3$. Da qui $beta = 3 - 1 = 2$, $gamma = 3 - 4 = -1$, $alpha = 3 - 1 = 2$:
    $ #cornice($[q]_cal(B) = (2, space 2, space -1)^T$) $
  + $2(1 + t) + 2(t + t^2) - (1 + t^2) = 1 + 4t + t^2$. ✓
]
#sol("G3")[
  + $ M = pm(1, 0, 1; 1, 1, 0; 0, k, k). $
  + $det M = 1 dot (k - 0) - 0 + 1 dot (k - 0) = 2k$. Dipendenti $<==> k = 0$.
  + Con $k = 0$ i polinomi sono $1 + t$, $t$, $1$, e $(1 + t) - t - 1 = 0$.
]
#sol("G4")[
  + $p(0) = a_0 = 0$: $U = Span(t, t^2, t^3)$, $dim U = 3$.
  + Gradi $1, 2, 3$ tutti diversi: LI, quindi $dim W = 3$.
  + Il termine noto dell'elemento generico è $z_1 - z_3$; la condizione $p(0) = 0$ dà $z_1 = z_3$.
  + Con $z_1 = z_3 = 1, z_2 = 0$: $(1 + t) + (t^3 - 1) = t + t^3$; con $z_2 = 1$: $t^2$. Quindi
    $ U inter W = Span(t + t^3, space t^2), quad dim = 2. $
    Grassmann: $dim(U + W) = 3 + 3 - 2 = 4$, quindi $U + W = RR[t]_(<= 3)$.
]
#sol("G5")[
  + $f(1) = (1, 1)^T$, $f(t) = (0, 1)^T$, $f(t^2) = (0, 1)^T$:
    $ M(f) = pm(1, 0, 0; 1, 1, 1). $
  + $p(0) = p(1) = 0 <==> p = c t (t - 1)$: $ker f = Span(t^2 - t)$, dimensione 1.
  + $rg f = 3 - 1 = 2 = dim RR^2$: *suriettiva*.
]
#sol("G6")[
  + $S(lambda p + mu q) = lambda p + mu q + lambda p' + mu q' = lambda S(p) + mu S(q)$.
  + $S(1) = 1$, $S(t) = t + 1$, $S(t^2) = t^2 + 2t$:
    $ M(S) = pm(1, 1, 0; 0, 1, 2; 0, 0, 1). $
  + Triangolare con diagonale $1, 1, 1$: $det = 1 != 0$, *invertibile*.
  + Cerco $p = a + b t + c t^2$ con $p + p' = (a + b) + (b + 2c) t + c t^2 = t^2$: $c = 1$, $b = -2$, $a = 2$, cioè $p = 2 - 2t + t^2$. Controllo: $(2 - 2t + t^2) + (-2 + 2t) = t^2$. ✓
]
#sol("G7")[
  + $ M(D) = pm(0, 1, 0; 0, 0, 2; 0, 0, 0), quad quad p_D (t) = det pm(t, -1, 0; 0, t, -2; 0, 0, t) = t^3. $
  + Unico autovalore $0$, con $m_a (0) = 3$.
  + Autospazio $= ker D = Span(1)$, $m_g = 1 < 3$: *non diagonalizzabile*.
]
#sol("G8")[
  + $chevron.l 1 + 2t, t chevron.r = 1 dot 0 + 3 dot 3 dot 1 = 9$; $||t||^2 = 0 + 3 = 3$.
  + $pi_W (1 + 2t) = 9/3 t = #cornice($3t$)$.
  + Resto: $(1 + 2t) - 3t = 1 - t$, e $chevron.l 1 - t, t chevron.r = 1 dot 0 + 3 dot 0 dot 1 = 0$. ✓
]

#riquadro("esame", titolo: "Per concludere")[
  Quando all'esame compaiono i polinomi, la prima riga del tuo svolgimento dovrebbe quasi sempre essere: «scrivo $p = a_0 + a_1 t + dots.c$ e lavoro con le coordinate rispetto alla base $(1, t, dots, t^d)$». Da lì l'esercizio diventa uno di quelli che sai già fare in $KK^n$; ricordati solo di ritradurre la risposta finale in polinomi.
]
