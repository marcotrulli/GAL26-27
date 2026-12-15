// Sezione S: Spazi vettoriali (note cap. 2, guida §6–10 e §14).
#import "orale_comune.typ": *

#sezione("S", [Spazi vettoriali], [30 domande. Note cap. 2 (Def. 2.1 – Def. 2.33), guida §6–10 e §14.])

// ---------------- S.1 ----------------
#domanda("S.1", [Fornire un esempio e un controesempio di spazio vettoriale.], breve: [Spazio vettoriale: esempio e controesempio],
  tipo: "Definizione ed esempi", guida: "§6", note: "Def. 2.1", tempo: "2 min")

#voce("Temi", [
  - Insieme $V$ con somma e prodotto per scalare, e gli 8 assiomi SV1–SV8.
  - Esempi: $KK^n$, $cal(M)_KK (m, n)$, $KK[t]$, $C^0(RR)$, $"Sol"(A | 0)$.
  - Controesempi: un assioma che fallisce.
])

#voce("Risposta", [Uno spazio vettoriale su $KK$ è un insieme con una somma e un prodotto per scalare che rispettano otto assiomi: la somma è associativa e commutativa, ha elemento neutro e opposti; il prodotto è associativo, ha $1$ come neutro, ed è distributivo nei due sensi. Esempi: $RR^n$, le matrici, i polinomi, le soluzioni di un sistema omogeneo. Per un controesempio basta far fallire un assioma.])

#enunciato[
  *Def. 2.1.* Uno spazio vettoriale su $KK$ è un insieme $V$ con $+ : V times V -> V$ e $dot : KK times V -> V$ tali che, per ogni $u, v, w in V$ e $c, d in KK$: SV1–SV2 $+$ associativa e commutativa; SV3 esiste $0$ neutro; SV4 ogni $v$ ha un opposto; SV5 $(c d) v = c (d v)$; SV6 $1 dot v = v$; SV7 $(c + d) v = c v + d v$; SV8 $c (v + w) = c v + c w$.
]

#voce("Esempio", [
  - $"Sol"(A | 0)$: se $A v_1 = A v_2 = 0$ allora $A(v_1 + v_2) = 0$ e $A(lambda v_1) = 0$.
  - $RR[t]_(<= 2)$ con somma e prodotto per scalare usuali.
])

#voce("Attenzione", [
  Controesempi:
  - $RR^2$ con la somma usuale e $lambda (x, y) := (lambda x, 0)$: fallisce SV6, perché $1 dot (1, 1) = (1, 0)$.
  - $"Sol"(A | b)$ con $b != 0$: non contiene $0$, quindi la somma esce dall’insieme.
  - $ZZ$ come spazio su $RR$: $1\/2 dot 1 in.not ZZ$.
])

#esercizio([L’insieme dei polinomi di grado *esattamente* $2$ è uno spazio vettoriale?],
  [No: $(t^2 + t) + (-t^2) = t$ ha grado $1$, quindi la somma esce dall’insieme. Manca anche il polinomio nullo.])

#scaletta((
  [Definizione: insieme con somma e prodotto per scalare.],
  [Gli otto assiomi, raggruppati: quattro per la somma, quattro per il prodotto.],
  [Esempi: $KK^n$, matrici, polinomi, $"Sol"(A | 0)$.],
  [Controesempio con un assioma che fallisce.],
), seguito: (
  [Conseguenze degli assiomi: $0 dot v = 0$, $lambda v = 0 => lambda = 0$ o $v = 0$, opposto $= (-1) v$.],
))

// ---------------- S.2 ----------------
#domanda("S.2", [Dare la definizione di sottospazio vettoriale e fornire un esempio e un controesempio.], breve: [Sottospazio vettoriale],
  tipo: "Definizione", guida: "§6", note: "Def. 2.2", tempo: "2 min")

#voce("Temi", [
  - Tre condizioni: contiene $0$, chiuso per somma, chiuso per prodotto per scalare.
  - Un sottospazio è a sua volta uno spazio vettoriale.
  - In $RR^2$ e $RR^3$: $\{0\}$, rette e piani per l’origine, tutto lo spazio.
])

#voce("Risposta", [Un sottoinsieme $W$ di $V$ è un sottospazio se contiene il vettore nullo ed è chiuso rispetto alla somma e al prodotto per scalare. Con queste tre condizioni $W$ eredita le operazioni di $V$ ed è uno spazio vettoriale. In $RR^3$ i sottospazi sono l’origine, le rette e i piani per l’origine, e $RR^3$.])

#enunciato[
  *Def. 2.2.* $W subset.eq V$ è un sottospazio ($W lt.tri V$) se: S1) $0 in W$; S2) $w_1, w_2 in W => w_1 + w_2 in W$; S3) $w in W$, $lambda in KK => lambda w in W$.
]

#voce("Esempio", [$W = {(x, y, z) in RR^3 : x + 2y - z = 0}$ è un sottospazio: è $"Sol"(A | 0)$ con $A = (1, 2, -1)$. Anche $RR[t]_(<= d) lt.tri RR[t]$.])

#voce("Attenzione", [
  Controesempi delle note:
  - ${(x, y) : x >= 0, y >= 0}$: chiuso per somma ma non per $lambda = -1$.
  - ${(x, y) : x y >= 0}$: $(1, 0) + (0, -1) = (1, -1)$ esce.
  - ${x + 2y - z = 1}$: non contiene $0$.
])

#esercizio([$W = {(x, y) in RR^2 : y = x^2}$ è un sottospazio?],
  [No: $(1, 1) in W$ ma $2 dot (1, 1) = (2, 2) in.not W$, perché $2 != 4$.])

#scaletta((
  [Definizione: $0 in W$, chiuso per somma, chiuso per prodotto.],
  [Conseguenza: $W$ è uno spazio vettoriale.],
  [Esempio: soluzioni di un sistema omogeneo.],
  [Controesempi: primo quadrante, sistema non omogeneo.],
  [Sottospazi di $RR^2$ e $RR^3$.],
), seguito: (
  [L’intersezione di sottospazi è un sottospazio? Sì (S.21). L’unione? No (S.22).],
))

// ---------------- S.3 ----------------
#domanda("S.3", [Dare la definizione di combinazione lineare di vettori e fornire esempi.], breve: [Combinazione lineare],
  tipo: "Definizione", guida: "§7", note: "Def. 2.3", tempo: "1–2 min")

#voce("Temi", [
  - $lambda_1 v_1 + dots.c + lambda_n v_n$ con $lambda_i in KK$.
  - $"Span"(v_1, dots, v_n)$: tutte le combinazioni lineari.
  - In $KK^m$: $lambda_1 c_1 + dots.c + lambda_p c_p = A lambda$ con $A = (c_1 | dots | c_p)$.
])

#voce("Risposta", [Una combinazione lineare dei vettori $v_1, dots, v_n$ è un vettore della forma $lambda_1 v_1 + dots.c + lambda_n v_n$, con coefficienti nel campo. L’insieme di tutte le combinazioni è lo span. In $KK^m$ una combinazione delle colonne di $A$ è il prodotto $A lambda$: per questo $A x = b$ è risolubile se e solo se $b$ è combinazione delle colonne di $A$.])

#enunciato[
  *Def. 2.3.* Sia $\{v_1, dots, v_n\} subset V$. Una combinazione lineare è un elemento $lambda_1 v_1 + dots.c + lambda_n v_n$ con $lambda_i in KK$. L’insieme delle combinazioni è $"Span"(v_1, dots, v_n) = {lambda_1 v_1 + dots.c + lambda_n v_n : lambda_i in KK}$.
]

#voce("Esempio", [
  - In $RR^2$: $(3, 5) = 3 (1, 0) + 5 (0, 1)$, e anche $(3, 5) = -2 (1, 0) + 5 (1, 1)$.
  - In $RR[t]_(<= 2)$: $2 + 3t - t^2$ è combinazione di $1, t, t^2$ con coefficienti $2, 3, -1$.
])

#esercizio([$(1, 4)$ è combinazione lineare di $(1, 2)$ e $(2, 4)$?],
  [Le combinazioni sono i multipli di $(1, 2)$, perché $(2, 4) = 2 (1, 2)$. $(1, 4)$ non è multiplo di $(1, 2)$: no.])

#scaletta((
  [Definizione: $lambda_1 v_1 + dots.c + lambda_n v_n$.],
  [Esempio in $RR^2$ e nei polinomi.],
  [Span: l’insieme di tutte le combinazioni.],
  [Lettura matriciale: $A lambda$; $A x = b$ risolubile $<==>$ $b in "Col"(A)$.],
), seguito: (
  [Lo span è un sottospazio? Sì (S.4).],
))

// ---------------- S.4 ----------------
#domanda("S.4", [Dare la definizione di Span e dimostrare che lo Span di un sottoinsieme è un sottospazio vettoriale.], breve: [Span ed è un sottospazio],
  tipo: "Definizione e dimostrazione", guida: "§7", note: "Def. 2.3, Prop. 2.4", tempo: "2–3 min")

#voce("Temi", [
  - $"Span"(v_1, dots, v_n)$: insieme delle combinazioni lineari.
  - Verifica delle tre condizioni S1–S3.
  - È il più piccolo sottospazio che contiene i $v_i$.
])

#voce("Risposta", [Lo span di $v_1, dots, v_n$ è l’insieme di tutte le loro combinazioni lineari. Per dimostrare che è un sottospazio verifico le tre condizioni: il vettore nullo è la combinazione con tutti i coefficienti nulli; la somma di due combinazioni è la combinazione con la somma dei coefficienti; un multiplo di una combinazione è la combinazione con i coefficienti moltiplicati.])

#enunciato[*Prop. 2.4.* Per ogni $\{v_1, dots, v_n\} subset V$, $"Span"(v_1, dots, v_n)$ è un sottospazio vettoriale di $V$.]

#voce("Dimostrazione", [
  + S1) $0 = 0 v_1 + dots.c + 0 v_n in "Span"$.
  + S2) Se $u = sum lambda_i v_i$ e $w = sum mu_i v_i$, allora $u + w = sum (lambda_i + mu_i) v_i in "Span"$.
  + S3) Se $u = sum lambda_i v_i$ e $gamma in KK$, allora $gamma u = sum (gamma lambda_i) v_i in "Span"$.
])

#voce("Esempio", [$RR[t]_(<= d) = "Span"(1, t, dots, t^d)$. In $RR^3$, $"Span"((1, 0, 0), (0, 1, 0))$ è il piano $z = 0$.])

#voce("Attenzione", [Ogni sottospazio $W$ che contiene $v_1, dots, v_n$ contiene anche tutte le loro combinazioni, quindi $"Span"(v_1, dots, v_n) subset.eq W$: lo span è il più piccolo sottospazio che li contiene.])

#esercizio([Descrivi $"Span"((1, 1, 0), (2, 2, 0))$ in $RR^3$.],
  [$(2, 2, 0) = 2 (1, 1, 0)$, quindi lo span è la retta $"Span"((1, 1, 0)) = {(t, t, 0) : t in RR}$.])

#scaletta((
  [Definizione di Span come insieme delle combinazioni.],
  [S1: coefficienti tutti nulli danno $0$.],
  [S2: si sommano i coefficienti.],
  [S3: si moltiplicano i coefficienti.],
  [Osservazione: è il più piccolo sottospazio che contiene i $v_i$.],
), seguito: (
  [Esempio con un insieme non lineare: S.5.],
))

// ---------------- S.5 ----------------
#domanda("S.5", [Dare un esempio di sottospazio vettoriale generato da un sottoinsieme non lineare.], breve: [Span di un insieme non lineare],
  tipo: "Esempio", guida: "§7", note: "Def. 2.3", tempo: "1–2 min")

#voce("Temi", [
  - Lo span si può fare di qualsiasi sottoinsieme, anche non sottospazio.
  - Lo span è sempre un sottospazio (S.4).
  - Esempio: una circonferenza o una parabola che generano tutto $RR^2$.
])

#voce("Risposta", [Un sottoinsieme come la circonferenza unitaria non è un sottospazio: non contiene l’origine e non è chiuso per somma. Però il suo span sì: contiene $(1, 0)$ e $(0, 1)$, che generano tutto il piano. Quindi $"Span"(S^1) = RR^2$. Lo span «linearizza» un insieme qualsiasi.])

#voce("Esempio", [
  - $S = {(x, y) : x^2 + y^2 = 1}$: contiene $e_1$ ed $e_2$, quindi $"Span"(S) = RR^2$.
  - $P = {(x, x^2) : x in RR}$ (parabola): contiene $(1, 1)$ e $(-1, 1)$, indipendenti, quindi $"Span"(P) = RR^2$.
  - $S = {(t, t) : t >= 0}$ (semiretta): $"Span"(S)$ è la retta $y = x$.
])

#voce("Figura", grid(columns: (auto, 1fr), column-gutter: 14pt, align: horizon,
  piano(3.6, 3.2, s: 0.8, o: (1.8, 1.4), (
    P => {
      let pts = range(0, 61).map(k => { let a = k / 60 * 2 * calc.pi; P(calc.cos(a), calc.sin(a)) })
      place(polygon(stroke: 1pt + blu, fill: none, ..pts))
    },
    freccia((0, 0), (1, 0), black),
    freccia((0, 0), (0, 1), black),
    scritta((1, 0), [$e_1$], dx: 0.05, dy: -0.05),
    scritta((0, 1), [$e_2$], dx: 0.05, dy: 0.05),
  )),
  text(size: 9.5pt)[La circonferenza (blu) non è un sottospazio, ma contiene $e_1$ ed $e_2$: il suo span è tutto $RR^2$.],
))

#esercizio([Qual è lo span dell’iperbole $x y = 1$ in $RR^2$?],
  [Contiene $(1, 1)$ e $(2, 1\/2)$, che non sono proporzionali: lo span è $RR^2$.])

#scaletta((
  [Lo span si definisce per un insieme qualsiasi.],
  [Esempio: circonferenza unitaria, non è un sottospazio.],
  [Contiene $e_1$ ed $e_2$, quindi lo span è $RR^2$.],
  [Lo span è sempre un sottospazio (S.4).],
), seguito: (
  [Span di una semiretta: la retta intera.],
))

// ---------------- S.6 ----------------
#domanda("S.6", [Dare la definizione di generatori per uno spazio vettoriale e fornire esempi.], breve: [Generatori],
  tipo: "Definizione", guida: "§7", note: "Def. 2.5, Def. 2.9", tempo: "1–2 min")

#voce("Temi", [
  - $\{v_1, dots, v_n\}$ genera $V$ se $"Span"(v_1, dots, v_n) = V$.
  - Aggiungendo vettori si resta generatori.
  - Un insieme di generatori di $KK^m$ ha almeno $m$ elementi.
  - Spazio finitamente generato.
])

#voce("Risposta", [Un insieme di vettori genera $V$ se ogni vettore di $V$ si scrive come loro combinazione lineare, cioè se il loro span è tutto $V$. In $KK^m$ si controlla con il rango: le colonne di $A$ generano $KK^m$ se $A x = b$ è risolubile per ogni $b$, cioè $rg(A) = m$. Gli spazi con un insieme finito di generatori si dicono finitamente generati.])

#enunciato[
  *Def. 2.5.* $\{v_1, dots, v_n\}$ genera $V$ se $"Span"(v_1, dots, v_n) = V$. \
  *Def. 2.9.* $V$ è finitamente generato se esiste un insieme finito di generatori.
]

#voce("Esempio", [
  - $\{e_1, dots, e_n\}$ genera $KK^n$; $\{1, t, dots, t^d\}$ genera $KK[t]_(<= d)$.
  - $\{(1, 0), (0, 1), (1, 1)\}$ genera $RR^2$, con un vettore in più.
  - $\{(1, 0, 0), (0, 1, 0)\}$ non genera $RR^3$: $(0, 0, 1)$ non è combinazione.
  - $KK[t]$ non è finitamente generato: un numero finito di polinomi ha grado limitato.
])

#esercizio([$(1, 2, 0), (0, 1, 1), (1, 0, 1)$ generano $RR^3$?],
  [$det pm(1, 0, 1; 2, 1, 0; 0, 1, 1) = 1(1 - 0) - 0 + 1(2 - 0) = 3 != 0$: rango $3$, quindi sì.])

#scaletta((
  [Definizione: $"Span" = V$.],
  [Esempi: base canonica, $1, t, dots, t^d$.],
  [Test in $KK^m$: $rg(A) = m$.],
  [Almeno $m$ vettori per generare $KK^m$.],
  [Finitamente generato; $KK[t]$ non lo è.],
), seguito: (
  [Quando posso togliere un generatore? S.8.],
))

// ---------------- S.7 ----------------
#domanda("S.7", [Dare la definizione di indipendenza lineare e fornire esempi.], breve: [Indipendenza lineare],
  tipo: "Definizione", guida: "§7", note: "Def. 2.6", tempo: "2 min")

#voce("Temi", [
  - $lambda_1 v_1 + dots.c + lambda_n v_n = 0 => lambda_1 = dots.c = lambda_n = 0$.
  - Dipendenti $<==>$ uno è combinazione degli altri (Lemma 2.7).
  - Proprietà: un insieme con $0$ è dipendente; due vettori sono dipendenti se proporzionali.
  - Test in $KK^m$: $A x = 0$ ha solo la soluzione nulla.
])

#voce("Risposta", [I vettori $v_1, dots, v_n$ sono linearmente indipendenti se l’unica combinazione che dà il vettore nullo è quella con tutti i coefficienti nulli. Vuol dire che nessuno è ridondante: nessuno si scrive con gli altri. In $KK^m$ si controlla risolvendo $A x = 0$ con i vettori come colonne: indipendenti se e solo se $rg(A) = n$.])

#enunciato[
  *Def. 2.6.* $\{v_1, dots, v_n\} subset V$ è linearmente indipendente se $lambda_1 v_1 + dots.c + lambda_n v_n = 0$ implica $lambda_1 = dots.c = lambda_n = 0$. Altrimenti è linearmente dipendente.
]

#voce("Esempio", [
  - $(1, 0), (0, 1)$ indipendenti; $(1, 2), (2, 4)$ dipendenti, perché $2 (1, 2) - (2, 4) = 0$.
  - $1, t, dots, t^d$ sono indipendenti in $KK[t]_(<= d)$.
  - Un insieme che contiene $0$ è sempre dipendente: $1 dot 0 = 0$.
])

#voce("Attenzione", [Un sottoinsieme di un insieme indipendente è indipendente; un insieme che contiene un insieme dipendente è dipendente.])

#esercizio([$1 + t$, $t + t^2$, $1 + t^2$ sono indipendenti in $RR[t]_(<= 2)$? (esempio delle note)],
  [$lambda_1 (1 + t) + lambda_2 (t + t^2) + lambda_3 (1 + t^2) = 0$ dà $lambda_1 + lambda_3 = 0$, $lambda_1 + lambda_2 = 0$, $lambda_2 + lambda_3 = 0$. $det pm(1, 0, 1; 1, 1, 0; 0, 1, 1) = 2 != 0$: solo la soluzione nulla, indipendenti.])

#scaletta((
  [Definizione: solo la combinazione banale dà $0$.],
  [Significato: nessun vettore è ridondante.],
  [Esempi e il caso con il vettore nullo.],
  [Test in $KK^m$: $rg(A) = n$.],
), seguito: (
  [Quando posso aggiungere un vettore restando indipendente? S.9.],
))

// ---------------- S.8 ----------------
#domanda("S.8", [Descrivere sotto quali ipotesi possiamo rimuovere un vettore da un insieme di generatori ottenendo ancora un sistema di generatori.], breve: [Rimuovere un generatore],
  tipo: "Enunciato", guida: "§7–8", note: "Lemma 2.7.1", tempo: "2 min")

#voce("Temi", [
  - Si può togliere $v_j$ se e solo se $v_j$ è combinazione degli altri.
  - Questo succede se e solo se l’insieme è dipendente (Lemma 2.7.1).
  - Ripetendo si estrae una base da un insieme di generatori (Teor. 2.13).
])

#voce("Risposta", [Posso togliere un vettore senza cambiare lo span esattamente quando quel vettore è combinazione lineare degli altri. Infatti in ogni combinazione posso sostituirlo con la sua espressione negli altri. Per il Lemma di scarto questo è possibile se e solo se i generatori sono linearmente dipendenti. Ripetendo finché restano indipendenti ottengo una base.])

#enunciato[
  *Lemma 2.7.1.* $\{v_1, dots, v_n\}$ è linearmente dipendente se e solo se uno dei vettori è combinazione lineare degli altri. In tal caso, se $v_j in "Span"(v_i : i != j)$, allora $"Span"(v_1, dots, v_n) = "Span"(v_i : i != j)$.
]

#voce("Dimostrazione", [
  + Se $sum lambda_i v_i = 0$ con $lambda_j != 0$, allora $v_j = -lambda_j^(-1) sum_(i != j) lambda_i v_i$.
  + Viceversa, se $v_j = sum_(i != j) mu_i v_i$, allora $v_j - sum_(i != j) mu_i v_i = 0$ è una combinazione non banale.
  + In ogni combinazione $sum lambda_i v_i$ sostituisco $v_j$: ottengo una combinazione dei soli altri vettori.
])

#voce("Esempio", [$\{(1, 0), (0, 1), (1, 1)\}$ genera $RR^2$; $(1, 1) = (1, 0) + (0, 1)$, quindi tolgo $(1, 1)$ e resta una base.])

#esercizio([Da $\{(1, 1, 0), (0, 1, 1), (1, 2, 1), (0, 0, 1)\}$ estrai una base di $RR^3$.],
  [$(1, 2, 1) = (1, 1, 0) + (0, 1, 1)$: lo tolgo. $det pm(1, 0, 0; 1, 1, 0; 0, 1, 1) = 1 != 0$: gli altri tre sono una base.])

#scaletta((
  [Condizione: il vettore è combinazione degli altri.],
  [Equivale alla dipendenza lineare (Lemma di scarto).],
  [Perché lo span non cambia: sostituzione.],
  [Iterando: da generatori si estrae una base.],
), seguito: (
  [Esistenza delle basi negli spazi finitamente generati (Teor. 2.13).],
))

// ---------------- S.9 ----------------
#domanda("S.9", [Descrivere sotto quali ipotesi possiamo aggiungere un vettore a un insieme linearmente indipendente ottenendo ancora un sistema linearmente indipendente.], breve: [Aggiungere un vettore indipendente],
  tipo: "Enunciato", guida: "§7–8", note: "Lemma 2.7.2", tempo: "2 min")

#voce("Temi", [
  - Se $v_1, dots, v_n$ sono indipendenti: $v_1, dots, v_n, v$ indipendenti $<==>$ $v in.not "Span"(v_1, dots, v_n)$.
  - Iterando si completa a base (Prop. 2.17.1).
])

#voce("Risposta", [Se parto da vettori indipendenti, posso aggiungerne uno nuovo e restare indipendente esattamente quando il nuovo vettore non sta nel loro span. Se stesse nello span sarebbe combinazione degli altri, quindi dipendente. Se non ci sta, in una combinazione nulla il suo coefficiente deve essere zero, e poi sono nulli anche gli altri.])

#enunciato[*Lemma 2.7.2.* Se $\{v_1, dots, v_n\}$ è indipendente, allora $\{v_1, dots, v_n, v_(n + 1)\}$ è dipendente se e solo se $v_(n + 1) in "Span"(v_1, dots, v_n)$.]

#voce("Dimostrazione", [
  + Se $v_(n + 1) in "Span"$, è combinazione degli altri: dipendenti (Lemma 2.7.1).
  + Se $sum_(i = 1)^(n + 1) lambda_i v_i = 0$ con $lambda_(n + 1) != 0$, allora $v_(n + 1) in "Span"(v_1, dots, v_n)$.
  + Quindi se $v_(n + 1) in.not "Span"$, deve essere $lambda_(n + 1) = 0$, e poi tutti i $lambda_i = 0$ per l’indipendenza dei primi $n$.
])

#voce("Esempio", [$(1, 0, 0), (0, 1, 0)$ indipendenti; $(0, 0, 1) in.not$ piano $z = 0$, quindi i tre sono indipendenti. $(1, 1, 0)$ invece sta nel piano: aggiungendolo diventano dipendenti.])

#esercizio([Completa $\{(1, 1, 0)\}$ a una base di $RR^3$.],
  [$(0, 1, 0) in.not "Span"((1, 1, 0))$; poi $(0, 0, 1)$ non sta nel piano $z = 0$ generato dai primi due. Base: $(1, 1, 0), (0, 1, 0), (0, 0, 1)$.])

#scaletta((
  [Ipotesi: $v_1, dots, v_n$ indipendenti.],
  [Condizione: $v in.not "Span"(v_1, dots, v_n)$.],
  [Dimostrazione: il coefficiente di $v$ deve essere nullo.],
  [Iterando: completamento a base.],
), seguito: (
  [Quanti vettori servono per completare? $dim V - n$ (S.16).],
))

// ---------------- S.10 ----------------
#domanda("S.10", [Dire come si legano la cardinalità di un insieme di generatori e la cardinalità di vettori linearmente indipendenti. Fornire un esempio.], breve: [Lemma di Steinitz],
  tipo: "Enunciato", guida: "§8", note: "Teor. 2.8", tempo: "3 min")

#voce("Temi", [
  - Lemma di Steinitz: $n$ indipendenti e $m$ generatori di $V$ danno $n <= m$.
  - Idea della dimostrazione: si sostituiscono i generatori con gli indipendenti uno alla volta.
  - Conseguenza: tutte le basi hanno lo stesso numero di elementi (Teor. 2.14).
])

#voce("Risposta", [In uno spazio vettoriale un insieme indipendente non può avere più elementi di un insieme di generatori. La dimostrazione è per assurdo: se $m < n$, scrivo $v_1$ come combinazione dei $w_j$ e lo scambio con un $w_j$ che ha coefficiente non nullo, senza cambiare lo span. Ripeto $m$ volte e ottengo che $v_1, dots, v_m$ generano $V$; allora $v_(m + 1)$ è loro combinazione, contro l’indipendenza.])

#enunciato[*Teor. 2.8 (Steinitz).* Se $\{v_1, dots, v_n\} subset V$ è linearmente indipendente e $\{w_1, dots, w_m\}$ genera $V$, allora $n <= m$.]

#voce("Dimostrazione", [
  + Per assurdo $m < n$. $v_1 = sum lambda_i w_i$ con qualche $lambda_i != 0$, diciamo $lambda_1$: allora $V = "Span"(v_1, w_2, dots, w_m)$.
  + $v_2 = mu_1 v_1 + mu_2 w_2 + dots.c$: per l’indipendenza qualche $mu_j$ con $j >= 2$ è non nullo; scambio: $V = "Span"(v_1, v_2, w_3, dots)$.
  + Dopo $m$ passi $V = "Span"(v_1, dots, v_m)$, quindi $v_(m + 1) in "Span"(v_1, dots, v_m)$: assurdo.
])

#voce("Esempio", [In $RR^3$ i generatori sono almeno $3$ e gli indipendenti al massimo $3$: quattro vettori di $RR^3$ sono sempre dipendenti, due vettori non generano mai $RR^3$.])

#esercizio([$(1, 2), (3, 1), (0, 5)$ sono indipendenti in $RR^2$?],
  [No: $e_1, e_2$ generano $RR^2$, quindi per Steinitz gli indipendenti sono al massimo $2$.])

#scaletta((
  [Enunciato: $\#$indipendenti $<=$ $\#$generatori.],
  [Dimostrazione per assurdo, sostituzione uno alla volta.],
  [Contraddizione con l’indipendenza di $v_(m + 1)$.],
  [Conseguenza: le basi hanno tutte la stessa cardinalità.],
  [Esempio in $RR^3$.],
), seguito: (
  [Teorema della dimensione (S.13).],
))

// ---------------- S.11 ----------------
#domanda("S.11", [Dare la definizione di base di uno spazio vettoriale e fornire esempi.], breve: [Base],
  tipo: "Definizione", guida: "§8", note: "Def. 2.10, Teor. 2.13", tempo: "2 min")

#voce("Temi", [
  - Base: insieme ordinato di vettori indipendenti che generano $V$.
  - Basi canoniche di $KK^n$, $cal(M)_KK (m, n)$, $KK[t]_(<= d)$.
  - Ogni spazio finitamente generato ha una base (Teor. 2.13).
  - Coordinate uniche (S.12).
])

#voce("Risposta", [Una base è un insieme ordinato di vettori che generano $V$ e sono linearmente indipendenti: abbastanza per descrivere tutto, senza ridondanze. Ogni spazio finitamente generato ha una base, perché da un insieme di generatori posso togliere i vettori ridondanti finché restano indipendenti. Rispetto a una base ogni vettore ha coordinate uniche.])

#enunciato[
  *Def. 2.10.* Una base di $V$ è un insieme ordinato $cal(B) = \{v_1, dots, v_n\}$ di vettori linearmente indipendenti che generano $V$. \
  *Teor. 2.13.* Ogni spazio vettoriale finitamente generato ha una base.
]

#voce("Esempio", [
  - Base canonica di $KK^n$: $e_1, dots, e_n$.
  - Base canonica di $cal(M)_KK (m, n)$: le matrici $E_(i j)$ con un solo $1$.
  - Base canonica di $KK[t]_(<= d)$: $1, t, dots, t^d$.
  - $(1, 1), (1, -1)$ è un’altra base di $RR^2$: $det pm(1, 1; 1, -1) = -2 != 0$.
])

#voce("Attenzione", [In uno spazio di dimensione $n$, $n$ vettori sono una base se sono indipendenti *oppure* se generano: una condizione implica l’altra (Cor. 2.18).])

#esercizio([$\{1 + t, t + t^2, 1 + t^2\}$ è una base di $RR[t]_(<= 2)$?],
  [Sono indipendenti (S.7) e sono $3 = dim RR[t]_(<= 2)$: per il Cor. 2.18 sono una base.])

#scaletta((
  [Definizione: indipendenti e generatori, insieme ordinato.],
  [Basi canoniche: $KK^n$, matrici, polinomi.],
  [Esistenza: si estrae da un insieme di generatori.],
  [Coordinate uniche rispetto a una base.],
), seguito: (
  [Quanti elementi ha? Tutte le basi lo stesso numero (S.13).],
))

// ---------------- S.12 ----------------
#domanda("S.12", [Dare la definizione di coordinate rispetto ad una base e dimostrare che sono uniche.], breve: [Coordinate uniche],
  tipo: "Definizione e dimostrazione", guida: "§8", note: "Prop. 2.11, Def. 2.12", tempo: "2 min")

#voce("Temi", [
  - Ogni $v$ si scrive in modo unico come $lambda_1 v_1 + dots.c + lambda_n v_n$.
  - Esistenza dai generatori, unicità dall’indipendenza.
  - $(v)_cal(B) = (lambda_1, dots, lambda_n)^T in KK^n$; le coordinate sono lineari.
])

#voce("Risposta", [Se $cal(B)$ è una base, ogni vettore si scrive come combinazione dei vettori della base perché questi generano; la scrittura è unica perché sono indipendenti. I coefficienti si chiamano coordinate e formano un vettore di $KK^n$. Passare alle coordinate trasforma ogni problema su $V$ in un problema su $KK^n$.])

#enunciato[
  *Prop. 2.11.* Se $cal(B) = \{v_1, dots, v_n\}$ è una base di $V$, ogni $v in V$ si scrive in modo unico come $v = lambda_1 v_1 + dots.c + lambda_n v_n$. \
  *Def. 2.12.* $lambda_1, dots, lambda_n$ sono le coordinate di $v$ rispetto a $cal(B)$: $(v)_cal(B) = (lambda_1, dots, lambda_n)^T$.
]

#voce("Dimostrazione", [
  + Esistenza: $V = "Span"(v_1, dots, v_n)$.
  + Unicità: se $v = sum lambda_i v_i = sum mu_i v_i$, la differenza dà $0 = sum (lambda_i - mu_i) v_i$.
  + Per l’indipendenza $lambda_i - mu_i = 0$ per ogni $i$.
])

#voce("Esempio", [In $RR^2$ con $cal(B) = ((1, 1), (1, -1))$: $(3, 1) = 2 (1, 1) + 1 (1, -1)$, quindi $(3, 1)_cal(B) = (2, 1)^T$. Nella base canonica le coordinate di $(3, 1)$ sono $(3, 1)^T$.])

#voce("Attenzione", [Le coordinate dipendono dall’ordine dei vettori della base: per questo la base è un insieme *ordinato*.])

#esercizio([Coordinate di $p = 3 + 2t + t^2$ rispetto a $(1, 1 + t, 1 + t + t^2)$.],
  [$p = a + b (1 + t) + c (1 + t + t^2)$: $c = 1$, $b + c = 2$ dà $b = 1$, $a + b + c = 3$ dà $a = 1$. Coordinate $(1, 1, 1)^T$.])

#scaletta((
  [Enunciato: scrittura unica come combinazione della base.],
  [Esistenza: i vettori generano.],
  [Unicità: differenza delle due scritture e indipendenza.],
  [Definizione di $(v)_cal(B)$; dipende dall’ordine.],
), seguito: (
  [Le coordinate sono un isomorfismo $V -> KK^n$ (A.11).],
))

// ---------------- S.13 ----------------
#domanda("S.13", [Dare la definizione di dimensione di uno spazio vettoriale e fornire esempi.], breve: [Dimensione],
  tipo: "Definizione", guida: "§8", note: "Teor. 2.14, Def. 2.15", tempo: "2 min")

#voce("Temi", [
  - Teorema della dimensione: tutte le basi hanno lo stesso numero di elementi.
  - $dim V$ = numero di elementi di una base.
  - Esempi: $dim KK^n = n$, $dim cal(M)(m, n) = m n$, $dim KK[t]_(<= d) = d + 1$, $dim\{0\} = 0$.
  - $dim "Sol"(A | 0) = n - rg(A)$.
])

#voce("Risposta", [Per Steinitz due basi hanno lo stesso numero di elementi: ognuna è indipendente e l’altra genera, quindi $n <= m$ e $m <= n$. Questo numero comune si chiama dimensione. È il numero di parametri liberi necessari per descrivere un vettore dello spazio.])

#enunciato[
  *Teor. 2.14.* Se $cal(B)$ e $cal(C)$ sono basi di $V$, hanno lo stesso numero di elementi. \
  *Def. 2.15.* La dimensione di $V$, $dim V$, è il numero di elementi di una base di $V$.
]

#voce("Esempio", [
  - $dim KK^n = n$, $dim cal(M)_KK (m, n) = m n$, $dim KK[t]_(<= d) = d + 1$.
  - $dim\{0\} = 0$: la base è l’insieme vuoto.
  - $dim "Sol"(A | 0) = n - rg(A)$: per $x + y + z = 0$ in $RR^3$, $3 - 1 = 2$.
])

#voce("Attenzione", [$dim KK[t]_(<= d)$ è $d + 1$ e non $d$: la base $1, t, dots, t^d$ ha $d + 1$ elementi.])

#esercizio([Quanto vale la dimensione dello spazio delle matrici $2 times 2$ simmetriche?],
  [$pm(a, b; b, c) = a pm(1, 0; 0, 0) + b pm(0, 1; 1, 0) + c pm(0, 0; 0, 1)$: tre matrici indipendenti, $dim = 3$.])

#scaletta((
  [Teorema della dimensione: le basi hanno lo stesso numero di elementi.],
  [Dimostrazione: Steinitz nei due sensi.],
  [Definizione di $dim V$.],
  [Esempi: $KK^n$, matrici, polinomi, $\{0\}$, $"Sol"(A | 0)$.],
), seguito: (
  [Legame con i sottospazi: S.14.],
))

// ---------------- S.14 ----------------
#domanda("S.14", [Spiegare come si legano la dimensione di uno spazio vettoriale e la dimensione di un suo sottospazio.], breve: [Dimensione di un sottospazio],
  tipo: "Enunciato e dimostrazione", guida: "§8", note: "Teor. 2.16", tempo: "2 min")

#voce("Temi", [
  - $W lt.tri V => dim W <= dim V$.
  - $dim W = dim V <==> W = V$.
  - Dimostrazione con Steinitz e con il lemma di aggiunta.
])

#voce("Risposta", [Un sottospazio ha dimensione al massimo uguale a quella dello spazio: una base di $W$ è un insieme indipendente in $V$, e per Steinitz ha al massimo $dim V$ elementi. Se le dimensioni coincidono, $W = V$: altrimenti un vettore fuori da $W$ aggiunto a una base di $W$ darebbe $n + 1$ vettori indipendenti in $V$.])

#enunciato[*Teor. 2.16.* Se $W lt.tri V$, allora i) $dim W <= dim V$; ii) $dim W = dim V <==> W = V$.]

#voce("Dimostrazione", [
  + i) Una base $\{w_1, dots, w_s\}$ di $W$ è indipendente in $V$: per Steinitz $s <= dim V$.
  + ii) Se $dim W = dim V = n$ e per assurdo $v in V without W$, allora $v in.not "Span"(w_1, dots, w_n)$.
  + Per il Lemma 2.7.2 $w_1, dots, w_n, v$ sono $n + 1$ indipendenti in $V$: assurdo.
])

#voce("Esempio", [In $RR^3$ i sottospazi hanno dimensione $0$ (origine), $1$ (rette), $2$ (piani), $3$ (tutto $RR^3$).])

#esercizio([$W lt.tri RR^3$ contiene $(1, 0, 0), (0, 1, 1), (1, 1, 0)$. Chi è $W$?],
  [$det pm(1, 0, 1; 0, 1, 1; 0, 1, 0) = 1(0 - 1) - 0 + 1(0 - 0) = -1 != 0$: tre indipendenti, $dim W = 3$, quindi $W = RR^3$.])

#scaletta((
  [Enunciato: $dim W <= dim V$, uguaglianza $<==>$ $W = V$.],
  [i) con Steinitz.],
  [ii) per assurdo con il lemma di aggiunta.],
  [Esempio: i sottospazi di $RR^3$.],
), seguito: (
  [Vale in dimensione infinita? Le note trattano solo spazi finitamente generati.],
))

// ---------------- S.15 ----------------
#domanda("S.15", [Dire come si legano la dimensione di uno spazio vettoriale e la cardinalità di un insieme di generatori. Fornire un esempio.], breve: [Dimensione e generatori],
  tipo: "Enunciato", guida: "§8", note: "Prop. 2.17.2, Cor. 2.18", tempo: "2 min")

#voce("Temi", [
  - $m$ generatori di $V$ con $dim V = n$: $m >= n$.
  - Se $m = n$ sono una base; se $m > n$ se ne tolgono $m - n$ per avere una base.
  - Cor. 2.18: $n$ vettori in dimensione $n$ generano $<==>$ sono indipendenti.
])

#voce("Risposta", [Un insieme di generatori ha almeno tanti elementi quanta è la dimensione, per Steinitz applicato a una base (indipendente) e ai generatori. Se sono esattamente $n$, sono una base: se fossero dipendenti ne toglierei uno e avrei $n - 1$ generatori, impossibile. Se sono di più, ne tolgo $m - n$ ridondanti.])

#enunciato[*Prop. 2.17.2.* Se $dim V = n$ e $\{w_1, dots, w_m\}$ genera $V$, allora $m >= n$. Se $m = n$ è una base; se $m > n$ si possono togliere $m - n$ vettori ottenendo una base.]

#voce("Esempio", [$\{(1, 0), (0, 1), (1, 1)\}$ genera $RR^2$: $3 >= 2$, e togliendo $(1, 1)$ resta una base. $\{(1, 0, 0), (0, 1, 0)\}$ non può generare $RR^3$: $2 < 3$.])

#esercizio([Quattro polinomi possono generare $RR[t]_(<= 4)$?],
  [No: $dim RR[t]_(<= 4) = 5$, e servono almeno $5$ generatori.])

#scaletta((
  [Enunciato: $\#$generatori $>= dim V$.],
  [Perché: Steinitz con una base.],
  [$m = n$: base. $m > n$: si estrae una base.],
  [Esempio in $RR^2$ e controesempio in $RR^3$.],
), seguito: (
  [Il caso degli indipendenti: S.16.],
))

// ---------------- S.16 ----------------
#domanda("S.16", [Dire come si legano la dimensione di uno spazio vettoriale e la cardinalità di un insieme linearmente indipendente. Fornire un esempio.], breve: [Dimensione e indipendenti],
  tipo: "Enunciato", guida: "§8", note: "Prop. 2.17.1, Cor. 2.18", tempo: "2 min")

#voce("Temi", [
  - $p$ indipendenti in $V$ con $dim V = n$: $p <= n$.
  - Se $p = n$ sono una base; se $p < n$ si completano a base.
  - Cor. 2.18: $n$ vettori in dimensione $n$: indipendenti $<==>$ generatori.
])

#voce("Risposta", [Un insieme indipendente ha al massimo $n$ elementi, per Steinitz con una base come insieme di generatori. Se ne ha esattamente $n$ è una base, perché il suo span è un sottospazio di dimensione $n$, quindi tutto $V$. Se ne ha meno, posso aggiungere vettori fuori dallo span uno alla volta fino a una base.])

#enunciato[*Prop. 2.17.1.* Se $dim V = n$ e $\{v_1, dots, v_p\}$ è indipendente, allora $p <= n$. Se $p = n$ è una base; se $p < n$ esistono $v_(p + 1), dots, v_n$ che la completano a base.]

#voce("Esempio", [$(1, 1, 0), (0, 1, 1)$ sono indipendenti in $RR^3$: $2 <= 3$, e aggiungendo $(0, 0, 1)$ si ottiene una base ($det = 1$). Quattro vettori di $RR^3$ non sono mai indipendenti.])

#esercizio([$(1, 2, 3), (2, 4, 6)$ si possono completare a base di $RR^3$?],
  [No: sono dipendenti, $(2, 4, 6) = 2 (1, 2, 3)$. Il completamento parte da un insieme indipendente.])

#scaletta((
  [Enunciato: $\#$indipendenti $<= dim V$.],
  [$p = n$: base (Teor. 2.16 sullo span).],
  [$p < n$: completamento con il lemma di aggiunta.],
  [Corollario 2.18 per $n$ vettori.],
), seguito: (
  [Come si completa in pratica? Si aggiungono vettori della base canonica e si controlla il rango.],
))

// ---------------- S.17 ----------------
#domanda("S.17", [Dare la definizione di spazio delle righe e spazio delle colonne di una matrice e spiegarne il legame con il rango della matrice.], breve: [Spazio delle righe e delle colonne],
  tipo: "Definizione ed enunciato", guida: "§8", note: "Def. 2.19, Teor. 2.20, Prop. 2.21", tempo: "3 min")

#voce("Temi", [
  - $"Rig"(A) lt.tri KK^n$, $"Col"(A) lt.tri KK^m$.
  - $rg(A) = dim "Rig"(A) = dim "Col"(A) = rg(A^T)$.
  - Le operazioni elementari conservano $"Rig"(A)$ ma non $"Col"(A)$.
  - Base di $"Col"(A)$: le colonne di $A$ nelle posizioni dei pivot.
])

#voce("Risposta", [Lo spazio delle righe è lo span delle righe, quello delle colonne è lo span delle colonne. Hanno la stessa dimensione, uguale al rango. Le operazioni sulle righe non cambiano lo spazio delle righe, quindi $dim "Rig"(A)$ è il numero di righe non nulle della forma a scala. Per le colonne lo spazio cambia, ma la dimensione no, e una base si ottiene prendendo le colonne di $A$ dove la forma a scala ha i pivot.])

#enunciato[
  *Def. 2.19.* $"Rig"(A) = "Span"(r_1, dots, r_m) lt.tri KK^n$, $"Col"(A) = "Span"(c_1, dots, c_n) lt.tri KK^m$. \
  *Teor. 2.20.* $rg(A) = dim "Rig"(A) = dim "Col"(A) = rg(A^T)$. \
  *Prop. 2.21.* Se i pivot di $U$ stanno nelle colonne $q_1, dots, q_r$, allora $c_(q_1), dots, c_(q_r)$ (colonne di $A$) sono una base di $"Col"(A)$.
]

#voce("Esempio", [
  $A = pm(1, 2, 3; 4, 5, 6)$: $rg = 2$, $"Rig"(A) = "Span"((1, 2, 3), (4, 5, 6)) lt.tri RR^3$ di dimensione $2$, $"Col"(A) = RR^2$.
])

#voce("Attenzione", [La base di $"Col"(A)$ si prende dalle colonne di $A$, non di $U$: in generale $"Col"(A) != "Col"(U)$.])

#esercizio([Trova una base di $"Col"(A)$ per $A = pm(1, 2, 0; 2, 4, 1)$.],
  [$R_2 - 2 R_1$ dà $pm(1, 2, 0; 0, 0, 1)$: pivot nelle colonne $1$ e $3$. Base: $(1, 2)^T, (0, 1)^T$ di $A$.])

#scaletta((
  [Definizioni di $"Rig"(A)$ e $"Col"(A)$.],
  [Teorema: entrambe hanno dimensione $rg(A)$.],
  [Righe: Gauss non cambia $"Rig"(A)$.],
  [Colonne: base dalle colonne pivot di $A$.],
  [Conseguenza: $rg(A) = rg(A^T)$; nuova lettura di Rouché-Capelli.],
), seguito: (
  [Rouché-Capelli: $A x = b$ risolubile $<==>$ $b in "Col"(A)$ $<==>$ $dim "Col"(A) = dim "Col"(A | b)$.],
))

// ---------------- S.18 ----------------
#domanda("S.18", [Dare la definizione di nucleo di una matrice e spiegare come si lega al concetto di sistema lineare omogeneo.], breve: [Nucleo di una matrice],
  tipo: "Definizione", guida: "§8–9", note: "Def. 2.19", tempo: "2 min")

#voce("Temi", [
  - $ker A = "Sol"(A | 0) = {v in KK^n : A v = 0}$.
  - È un sottospazio di $KK^n$ di dimensione $n - rg(A)$.
  - Teorema di struttura: $"Sol"(A | b) = v_P + ker A$.
])

#voce("Risposta", [Il nucleo di $A$ è l’insieme delle soluzioni del sistema omogeneo $A x = 0$. È un sottospazio, perché somme e multipli di soluzioni sono soluzioni. Per Rouché-Capelli ha dimensione $n - rg(A)$, il numero di parametri liberi. Le soluzioni di un sistema non omogeneo sono il nucleo traslato di una soluzione particolare.])

#enunciato[*Def. 2.19.* $ker A = "Sol"(A | 0) = {v in KK^n : A v = 0} lt.tri KK^n$, con $dim ker A = n - rg(A)$.]

#voce("Esempio", [$A = pm(1, 1, 1)$: $ker A = {x + y + z = 0} = "Span"((-1, 1, 0), (-1, 0, 1))$, dimensione $3 - 1 = 2$.])

#voce("Attenzione", [$ker A = \{0\}$ $<==>$ $rg(A) = n$ $<==>$ le colonne di $A$ sono indipendenti.])

#esercizio([Calcola $ker pm(1, 2; 2, 4)$.],
  [$x + 2y = 0$: $ker = "Span"((-2, 1))$, dimensione $2 - 1 = 1$.])

#scaletta((
  [Definizione: $ker A = "Sol"(A | 0)$.],
  [È un sottospazio di $KK^n$.],
  [$dim ker A = n - rg(A)$.],
  [Legame con $A x = b$: $"Sol"(A | b) = v_P + ker A$.],
), seguito: (
  [Nucleo di un’applicazione lineare: A.2.],
))

// ---------------- S.19 ----------------
#domanda("S.19", [Spiegare cosa sono equazioni cartesiane ed equazioni parametriche di un sottospazio. Fornire degli esempi.], breve: [Equazioni cartesiane e parametriche],
  tipo: "Spiegare", guida: "§9", note: "§2.5", tempo: "2 min")

#voce("Temi", [
  - Cartesiane: $W = ker A$, descrizione implicita con equazioni.
  - Parametriche: $W = "Span"(w_1, dots, w_r)$, descrizione esplicita con parametri.
  - Se $dim W = r$ in $KK^n$: $r$ parametri, $n - r$ equazioni indipendenti.
])

#voce("Risposta", [Un sottospazio di $KK^n$ si può descrivere in due modi. In forma cartesiana come insieme delle soluzioni di un sistema omogeneo: un vettore sta in $W$ se soddisfa le equazioni. In forma parametrica come span di alcuni vettori: i vettori di $W$ si ottengono al variare dei parametri. Se $dim W = r$, bastano $r$ parametri oppure $n - r$ equazioni indipendenti.])

#voce("Esempio", [
  $ W = {(x, y, z) : x + y + z = 0} = "Span"((-1, 1, 0), (-1, 0, 1)) = {(-s - t, s, t) : s, t in RR}. $
  Una equazione ($3 - 2 = 1$) e due parametri ($dim W = 2$).
])

#voce("Attenzione", [Si possono usare più equazioni o più vettori del necessario, ma sono ridondanti: il numero minimo si legge dalla dimensione.])

#esercizio([Quante equazioni cartesiane servono per una retta per l’origine di $RR^4$?],
  [$dim = 1$, quindi $4 - 1 = 3$ equazioni indipendenti.])

#scaletta((
  [Cartesiane: $W = ker A$, equazioni.],
  [Parametriche: $W = "Span"$, parametri.],
  [Conteggio: $r$ parametri, $n - r$ equazioni.],
  [Esempio del piano $x + y + z = 0$ nelle due forme.],
), seguito: (
  [Come si passa da una all’altra? S.20.],
))

// ---------------- S.20 ----------------
#domanda("S.20", [Spiegare come si passa da equazioni cartesiane ad equazione parametriche e viceversa, fornendo degli esempi.], breve: [Da cartesiane a parametriche e viceversa],
  tipo: "Metodo", guida: "§9", note: "§2.5", tempo: "3 min")

#voce("Temi", [
  - Cartesiane $->$ parametriche: si risolve il sistema omogeneo.
  - Parametriche $->$ cartesiane: $u in "Col"(M)$ $<==>$ $rg(M) = rg(M | u)$.
  - Alternativa: eliminare i parametri.
])

#voce("Risposta", [Dalle cartesiane alle parametriche basta risolvere il sistema con Gauss e scrivere la soluzione con i parametri liberi. Per il viceversa metto i generatori come colonne di una matrice $M$: un vettore $u$ sta in $W$ se e solo se $rg(M) = rg(M | u)$. Riducendo $(M | u)$ a scala, le righe che devono annullarsi sono le equazioni cartesiane.])

#voce("Esempio", [
  Parametriche $->$ cartesiane per $W = "Span"((1, 1, 0), (0, 1, 1))$: con $u = (x, y, z)$,
  $ det pm(1, 0, x; 1, 1, y; 0, 1, z) = (z - y) + x = 0, quad "cioè" quad W = {x - y + z = 0}. $
  Controllo: $(1, 1, 0)$ e $(0, 1, 1)$ soddisfano $x - y + z = 0$.
])

#voce("Attenzione", [Il metodo con il determinante funziona solo quando $(M | u)$ è quadrata, cioè per un iperpiano. In generale si riduce $(M | u)$ a scala e si impongono le righe nulle.])

#esercizio([Scrivi in forma parametrica $W = {x - 2y = 0, z = 0} lt.tri RR^3$.],
  [$x = 2y$, $z = 0$, $y = t$ libera: $W = "Span"((2, 1, 0))$.])

#scaletta((
  [Cartesiane $->$ parametriche: risolvere il sistema.],
  [Parametriche $->$ cartesiane: $rg(M) = rg(M | u)$.],
  [Gauss su $(M | u)$: le righe nulle danno le equazioni.],
  [Esempio con il piano $x - y + z = 0$.],
), seguito: (
  [Stesso metodo per i sottospazi affini, con $u - v_P$ al posto di $u$ (S.25).],
))

// ---------------- S.21 ----------------
#domanda("S.21", [Mostrare che l’intersezione di due sottospazi vettoriali resta un sottospazio vettoriale.], breve: [Intersezione di sottospazi],
  tipo: "Dimostrazione", guida: "§10", note: "Lemma 2.22", tempo: "2 min")

#voce("Temi", [
  - Verifica di S1, S2, S3 su $U inter W$.
  - In forma cartesiana: si mettono insieme le equazioni.
])

#voce("Risposta", [Verifico le tre condizioni. Il vettore nullo sta in entrambi, quindi nell’intersezione. Se due vettori stanno in entrambi, la somma sta in $U$ e in $W$ perché entrambi sono sottospazi. Lo stesso per i multipli.])

#enunciato[*Lemma 2.22.* Se $U, W lt.tri V$, allora $U inter W lt.tri V$.]

#voce("Dimostrazione", [
  + S1) $0 in U$ e $0 in W$, quindi $0 in U inter W$.
  + S2) $v_1, v_2 in U inter W$: $v_1 + v_2 in U$ e $v_1 + v_2 in W$.
  + S3) $v in U inter W$, $lambda in KK$: $lambda v in U$ e $lambda v in W$.
])

#voce("Esempio", [$U = {x + 2y - z = 0}$, $W = {x - y = 0}$ in $RR^3$: $U inter W$ è la soluzione del sistema con entrambe le equazioni, $x = y$, $z = 3y$: la retta $"Span"((1, 1, 3))$.])

#esercizio([Due piani distinti per l’origine di $RR^3$: che cosa è la loro intersezione?],
  [Un sottospazio di dimensione $1$ (Grassmann: $2 + 2 = dim(U inter W) + 3$): una retta per l’origine.])

#scaletta((
  [Enunciato.],
  [S1, S2, S3 controllati in $U$ e in $W$.],
  [In forma cartesiana: si uniscono le equazioni.],
  [Esempio con due piani di $RR^3$.],
), seguito: (
  [E l’unione? S.22.],
))

// ---------------- S.22 ----------------
#domanda("S.22", [Mostrare o smentire che l’unione di due sottospazi vettoriali rimane un sottospazio vettoriale.], breve: [Unione di sottospazi],
  tipo: "Controesempio", guida: "§10", note: "§2.6", tempo: "2 min")

#voce("Temi", [
  - In generale l’unione non è un sottospazio: non è chiusa per somma.
  - Controesempio con due rette in $RR^2$.
  - $U union W$ è sottospazio $<==>$ $U subset.eq W$ o $W subset.eq U$.
  - Il sottospazio giusto è $U + W$.
])

#voce("Risposta", [In generale no. Prendo le rette $x + y = 0$ e $x - y = 0$ in $RR^2$: $(1, 1)$ e $(1, -1)$ stanno nell’unione, ma la loro somma $(2, 0)$ non sta su nessuna delle due. L’unione è un sottospazio solo quando uno dei due contiene l’altro. Il più piccolo sottospazio che contiene entrambi è la somma $U + W$.])

#voce("Figura", grid(columns: (auto, 1fr), column-gutter: 14pt, align: horizon,
  piano(3.8, 3.2, s: 0.75, o: (1.4, 1.6), (
    segmento((-3, -3), (3, 3), blu, spessore: 1pt),
    segmento((-3, 3), (3, -3), blu, spessore: 1pt),
    freccia((0, 0), (1, 1), black),
    freccia((0, 0), (1, -1), black),
    freccia((0, 0), (2, 0), grigio, tratteggio: "dashed"),
    scritta((2, 0), [$(2, 0)$], colore: grigio, dx: -0.4, dy: 0.25),
  )),
  text(size: 9.5pt)[Le due rette (blu) formano l’unione. La somma dei due vettori neri cade fuori da entrambe.],
))

#voce("Dimostrazione", [
  Se $U subset.not W$ e $W subset.not U$, prendo $u in U without W$ e $w in W without U$. Se $u + w in U$, allora $w = (u + w) - u in U$: assurdo. Allo stesso modo $u + w in.not W$. Quindi $u + w in.not U union W$.
])

#esercizio([$U = "Span"((1, 0))$ e $W = RR^2$: $U union W$ è un sottospazio?],
  [Sì: $U subset.eq W$, quindi $U union W = W$.])

#scaletta((
  [Risposta: in generale no.],
  [Controesempio: $(1, 1) + (1, -1) = (2, 0)$.],
  [Caratterizzazione: sottospazio $<==>$ uno contiene l’altro.],
  [Al posto dell’unione si usa $U + W$.],
), seguito: (
  [Definizione di somma: S.23.],
))

// ---------------- S.23 ----------------
#domanda("S.23", [Dare la definizione di sottospazio vettoriale somma e somma diretta. Fornire esempi.], breve: [Somma e somma diretta],
  tipo: "Definizione", guida: "§10", note: "Def. 2.23, Lemma 2.24, Def. 2.25", tempo: "2–3 min")

#voce("Temi", [
  - $U + W = {u + w : u in U, w in W}$, sottospazio (Lemma 2.24).
  - È il più piccolo sottospazio che contiene $U$ e $W$; generato da $B_U union B_W$.
  - Somma diretta $U ⊕ W$: $U inter W = \{0\}$, scrittura unica.
])

#voce("Risposta", [La somma di due sottospazi è l’insieme dei vettori che si scrivono come un vettore di $U$ più un vettore di $W$. È un sottospazio, il più piccolo che contiene entrambi, e un insieme di generatori si ottiene unendo le basi. La somma è diretta quando l’intersezione è solo lo zero: allora ogni vettore della somma si scrive in un solo modo.])

#enunciato[
  *Def. 2.23.* $U + W = {v in V : v = u + w, u in U, w in W}$. \
  *Def. 2.25.* La somma è diretta, $U ⊕ W$, se $U inter W = \{0\}$.
]

#voce("Esempio", [
  - $U = {x + y = 0}$, $W = {x - y = 0}$ in $RR^2$: $U inter W = \{0\}$ e $U ⊕ W = RR^2$.
  - $U = {z = 0}$, $W = {x = 0}$ in $RR^3$: $U + W = RR^3$, ma $U inter W$ è l’asse $y$: somma non diretta.
])

#voce("Attenzione", [Unendo le basi si ottengono generatori di $U + W$, non sempre una base: lo è solo se la somma è diretta (Cor. 2.27).])

#esercizio([$U = "Span"((1, 0, 0))$, $W = "Span"((0, 1, 0), (1, 1, 0))$: la somma è diretta?],
  [$(1, 0, 0) = (1, 1, 0) - (0, 1, 0) in W$, quindi $U subset.eq W$ e $U inter W = U != \{0\}$: non diretta.])

#scaletta((
  [Definizione di $U + W$; è un sottospazio.],
  [Il più piccolo che contiene $U$ e $W$; generatori $B_U union B_W$.],
  [Somma diretta: $U inter W = \{0\}$.],
  [Significato: scrittura unica $v = u + w$.],
  [Esempi in $RR^2$ e $RR^3$.],
), seguito: (
  [Quanto vale $dim(U + W)$? Grassmann (S.24).],
))

// ---------------- S.24 ----------------
#domanda("S.24", [Enunciare la formula di Grassmann.], breve: [Formula di Grassmann],
  tipo: "Enunciato", guida: "§10", note: "Teor. 2.26, Cor. 2.27", tempo: "2–3 min")

#voce("Temi", [
  - $dim U + dim W = dim(U inter W) + dim(U + W)$.
  - Idea della dimostrazione: base di $U inter W$ completata a $U$ e a $W$.
  - Corollario: somma diretta $<==>$ $dim(U + W) = dim U + dim W$.
])

#voce("Risposta", [La formula di Grassmann dice che la somma delle dimensioni di due sottospazi è uguale alla dimensione dell’intersezione più quella della somma. Idea: parto da una base dell’intersezione, la completo a una base di $U$ e a una di $W$; unendo tutto ottengo una base di $U + W$, e i vettori dell’intersezione li ho contati una volta sola.])

#enunciato[*Teor. 2.26 (Grassmann).* Se $U, W lt.tri V$: $dim U + dim W = dim(U inter W) + dim(U + W)$.]

#voce("Dimostrazione", [
  + Base $b_1, dots, b_r$ di $U inter W$; la completo con $c_(r + 1), dots, c_p$ a base di $U$ e con $d_(r + 1), dots, d_q$ a base di $W$.
  + Tutti insieme generano $U + W$.
  + Sono indipendenti: in una combinazione nulla, la parte in $U$ sta anche in $W$, quindi in $U inter W$; si conclude con l’indipendenza delle due basi.
  + Quindi $dim(U + W) = r + (p - r) + (q - r) = p + q - r$.
])

#voce("Esempio", [Due piani distinti per l’origine in $RR^3$: $U + W = RR^3$, quindi $2 + 2 = dim(U inter W) + 3$ e l’intersezione è una retta.])

#esercizio([In $RR^4$, $dim U = 3$ e $dim W = 2$. Quali valori può avere $dim(U inter W)$?],
  [$dim(U + W) <= 4$, quindi $dim(U inter W) = 5 - dim(U + W) >= 1$; inoltre $<= 2$. Valori possibili: $1$ o $2$.])

#scaletta((
  [Enunciato della formula.],
  [Idea: base dell’intersezione completata alle due basi.],
  [L’unione è una base della somma.],
  [Conteggio $r + (p - r) + (q - r)$.],
  [Corollario sulla somma diretta; esempio dei due piani.],
), seguito: (
  [Come si usa in pratica? Calcolo $dim(U + W)$ con il rango dei generatori, poi ricavo $dim(U inter W)$.],
))

// ---------------- S.25 ----------------
#domanda("S.25", [Dare la definizione di sottospazio affine e della sua giacitura. Fornire esempi e controesempi.], breve: [Sottospazio affine e giacitura],
  tipo: "Definizione", guida: "§14", note: "Def. 2.28", tempo: "2 min")

#voce("Temi", [
  - $S = v + S_0$ con $S_0 lt.tri V$ (giacitura), $dim S := dim S_0$.
  - Esempio principale: $"Sol"(A | b) = v_P + ker A$.
  - Se $P, Q in S$ allora $P - Q in S_0$.
  - Forme cartesiana e parametrica.
])

#voce("Risposta", [Un sottospazio affine è un sottospazio vettoriale traslato di un vettore: $S = v + S_0$. Il sottospazio $S_0$ si chiama giacitura e dà la dimensione di $S$. L’esempio tipico è l’insieme delle soluzioni di un sistema lineare risolubile, che per il teorema di struttura è una soluzione particolare più il nucleo. In $RR^3$ sono i punti, le rette e i piani, anche non passanti per l’origine.])

#enunciato[*Def. 2.28.* Se $S_0 lt.tri V$ e $v in V$, l’insieme $S = v + S_0$ è un sottospazio affine; $S_0$ è la giacitura e $dim S := dim S_0$.]

#voce("Esempio", [
  - $S = {x + y + z = 1} = (1, 0, 0) + "Span"((-1, 1, 0), (-1, 0, 1))$: piano affine, giacitura $x + y + z = 0$.
  - Ogni sottospazio vettoriale è affine ($W = 0 + W$); ogni punto è affine di dimensione $0$.
  - Dalle note: $t + "Span"(1, 1 + t^2 - t^3)$ in $RR[t]_(<= 3)$.
])

#voce("Attenzione", [Controesempi: la circonferenza $x^2 + y^2 = 1$; l’unione di due rette parallele distinte. Un sottospazio affine è vettoriale se e solo se contiene $0$.])

#esercizio([Scrivi giacitura e dimensione di $S = {x - y = 2, z = 1} subset RR^3$.],
  [Giacitura $S_0 = {x - y = 0, z = 0} = "Span"((1, 1, 0))$: $dim S = 1$, è una retta. Un punto: $(2, 0, 1)$.])

#scaletta((
  [Definizione: $S = v + S_0$, giacitura $S_0$.],
  [Dimensione $= dim S_0$.],
  [Esempio: soluzioni di $A x = b$.],
  [Controesempi: circonferenza, due rette parallele.],
  [Differenza di due punti sta nella giacitura.],
), seguito: (
  [Retta per due punti e piano per tre punti: S.26.],
))

// ---------------- S.26 ----------------
#domanda("S.26", [Spiegare come si determina una retta passante per 2 punti ed un piano passante per 3 punti dati.], breve: [Retta per 2 punti, piano per 3 punti],
  tipo: "Metodo", guida: "§2, §14", note: "§2.7", tempo: "2 min")

#voce("Temi", [
  - Retta per $P != Q$: $P + t (Q - P)$.
  - Piano per $P, Q, R$ non allineati: $P + t_1 (Q - P) + t_2 (R - P)$.
  - Condizione: $Q - P$ e $R - P$ indipendenti.
  - Passaggio alle cartesiane.
])

#voce("Risposta", [Una retta è determinata da due punti distinti: $Q - P$ dà la direzione e $P$ il punto di passaggio, quindi $P + t (Q - P)$. Un piano è determinato da tre punti non allineati: $Q - P$ e $R - P$ generano la giacitura. Se i tre punti sono allineati, i due vettori sono dipendenti e si ottiene una retta.])

#voce("Esempio", [
  $P = (1, 0, 0)$, $Q = (0, 1, 0)$, $R = (0, 0, 1)$:
  $ pi : P + t_1 (-1, 1, 0) + t_2 (-1, 0, 1), quad "cartesiana" quad x + y + z = 1. $
  Retta $P Q$: $(1 - t, t, 0)$, cioè $x + y = 1$, $z = 0$.
])

#voce("Attenzione", [Prima di scrivere il piano si controlla che i punti non siano allineati: $rg(Q - P | R - P) = 2$.])

#esercizio([$P = (1, 1, 1)$, $Q = (2, 3, 4)$, $R = (3, 5, 7)$ determinano un piano?],
  [$Q - P = (1, 2, 3)$, $R - P = (2, 4, 6) = 2 (Q - P)$: allineati, nessun piano unico.])

#scaletta((
  [Retta: $P + t (Q - P)$.],
  [Piano: $P + t_1 (Q - P) + t_2 (R - P)$.],
  [Condizione di non allineamento.],
  [Esempio e passaggio alle cartesiane.],
), seguito: (
  [Equazione cartesiana del piano: $det(u - P | Q - P | R - P) = 0$.],
))

// ---------------- S.27 ----------------
#domanda("S.27", [Caratterizzare le possibili posizioni reciproche tra due rette affini in $RR^3$. Fornire esempi.], breve: [Posizioni reciproche di due rette],
  tipo: "Spiegare", guida: "§14", note: "Def. 2.30, §2.7", tempo: "3 min")

#voce("Temi", [
  - Quattro casi: coincidenti, parallele, incidenti, sghembe.
  - Con le parametriche $l_i = P_i + v_i RR$: ranghi di $(v_1 | v_2)$ e $(v_1 | v_2 | P_2 - P_1)$.
  - Con le cartesiane: ranghi di $A$ e $(A | b)$ del sistema unito.
])

#voce("Risposta", [Due rette di $RR^3$ possono coincidere, essere parallele distinte, incidenti in un punto oppure sghembe. Con le equazioni parametriche guardo prima se le direzioni sono proporzionali, cioè $rg(v_1 | v_2)$, poi se aggiungendo $P_2 - P_1$ il rango sale. Se le direzioni sono uguali le rette sono coincidenti o parallele; se diverse sono incidenti o sghembe.])

#voce("Figura", table(columns: 3, inset: 5pt, align: (left, center, center), stroke: (x, y) => if y == 0 { (bottom: 0.6pt + blu) } else { (bottom: 0.3pt + filetto) },
  [*Posizione*], [$rg(v_1 | v_2)$], [$rg(v_1 | v_2 | P_2 - P_1)$],
  [coincidenti], [$1$], [$1$],
  [parallele], [$1$], [$2$],
  [incidenti], [$2$], [$2$],
  [sghembe], [$2$], [$3$],
))

#voce("Esempio", [
  $l_1 = (0, 0, 0) + t (1, 0, 0)$ e $l_2 = (0, 1, 0) + s (0, 0, 1)$: direzioni indipendenti e $det pm(1, 0, 0; 0, 0, 1; 0, 1, 0) = -1 != 0$, rango $3$: sghembe.
])

#voce("Attenzione", [In $RR^3$ «non parallele» non vuol dire «incidenti»: c’è anche il caso sghembo, che in $RR^2$ non esiste.])

#esercizio([$l_1 = (1, 0, 0) + t (1, 1, 0)$, $l_2 = (0, 1, 0) + s (1, -1, 0)$.],
  [Direzioni indipendenti. $P_2 - P_1 = (-1, 1, 0) = -(1, -1, 0)$: il rango resta $2$, incidenti. Infatti per $t = 0$, $s = 1$ entrambe passano per $(1, 0, 0)$.])

#scaletta((
  [Quattro casi: coincidenti, parallele, incidenti, sghembe.],
  [Prima le direzioni: $rg(v_1 | v_2)$.],
  [Poi $P_2 - P_1$: il rango sale o no.],
  [Tabella dei ranghi.],
  [Esempio di rette sghembe.],
), seguito: (
  [Versione con le cartesiane: $rg(A) in \{2, 3\}$, $rg(A | b) in \{rg(A), rg(A) + 1\}$.],
))

// ---------------- S.28 ----------------
#domanda("S.28", [Caratterizzare le possibili posizioni reciproche tra due piani affini in $RR^3$. Fornire esempi.], breve: [Posizioni reciproche di due piani],
  tipo: "Spiegare", guida: "§14", note: "§2.7", tempo: "2 min")

#voce("Temi", [
  - Tre casi: coincidenti, paralleli distinti, incidenti in una retta.
  - Sistema unito $A in cal(M)(2, 3)$: $rg(A) in \{1, 2\}$.
  - Due piani di $RR^3$ non sono mai sghembi.
])

#voce("Risposta", [Metto insieme le due equazioni cartesiane. Se $rg(A) = rg(A | b) = 1$ le equazioni sono proporzionali: piani coincidenti. Se $rg(A) = 1$ e $rg(A | b) = 2$ hanno la stessa giacitura ma nessun punto comune: paralleli. Se $rg(A) = 2$ il sistema ha $infinity^1$ soluzioni: si incontrano in una retta.])

#voce("Figura", table(columns: 3, inset: 5pt, align: (left, center, center), stroke: (x, y) => if y == 0 { (bottom: 0.6pt + blu) } else { (bottom: 0.3pt + filetto) },
  [*Posizione*], [$rg(A)$], [$rg(A | b)$],
  [coincidenti], [$1$], [$1$],
  [paralleli distinti], [$1$], [$2$],
  [incidenti (retta)], [$2$], [$2$],
))

#voce("Esempio", [$x + y + z = 1$ e $2x + 2y + 2z = 5$: paralleli. $x + y + z = 1$ e $x - y = 0$: incidenti nella retta $(t, t, 1 - 2t)$.])

#esercizio([Posizione di $x - 2y + z = 1$ e $-2x + 4y - 2z = -2$.],
  [La seconda è $-2$ volte la prima, termine noto compreso: coincidenti.])

#scaletta((
  [Sistema unito delle due equazioni.],
  [Tre casi con i ranghi.],
  [Coincidenti, paralleli, incidenti in una retta.],
  [Esempio di ciascun caso.],
), seguito: (
  [Versione parametrica: $rg(v_1 | v_2 | w_1 | w_2)$ e con $P_2 - P_1$.],
))

// ---------------- S.29 ----------------
#domanda("S.29", [Caratterizzare le possibili posizioni reciproche tra un piano ed una retta affini in $RR^3$. Fornire esempi.], breve: [Posizioni reciproche retta-piano],
  tipo: "Spiegare", guida: "§14", note: "§2.7", tempo: "2 min")

#voce("Temi", [
  - Tre casi: retta contenuta, parallela esterna, incidente in un punto.
  - Sistema unito $A in cal(M)(3, 3)$: $rg(A) in \{2, 3\}$.
  - Metodo pratico: parametrica della retta dentro la cartesiana del piano.
])

#voce("Risposta", [Unisco le due equazioni della retta e quella del piano: $A$ è $3 times 3$. Se $rg(A) = 3$ c’è un solo punto comune: incidenti. Se $rg(A) = 2$ la direzione della retta sta nella giacitura del piano: se anche $rg(A | b) = 2$ la retta è contenuta nel piano, se $rg(A | b) = 3$ è parallela ed esterna. In pratica sostituisco la parametrica della retta nell’equazione del piano.])

#voce("Figura", table(columns: 3, inset: 5pt, align: (left, center, center), stroke: (x, y) => if y == 0 { (bottom: 0.6pt + blu) } else { (bottom: 0.3pt + filetto) },
  [*Posizione*], [$rg(A)$], [$rg(A | b)$],
  [retta contenuta], [$2$], [$2$],
  [parallela esterna], [$2$], [$3$],
  [incidente in un punto], [$3$], [$3$],
))

#voce("Esempio", [Retta $(1, 0, 2) + s (2, 1, -1)$ e piano $x - y + z = 3$: sostituendo, $(1 + 2s) - s + (2 - s) = 3$ diventa $3 = 3$, sempre vero: la retta è contenuta nel piano.])

#esercizio([Stessa retta e piano $x + y + z = 1$.],
  [$(1 + 2s) + s + (2 - s) = 3 + 2s = 1$ dà $s = -1$: un solo punto, $(-1, -1, 3)$. Incidenti.])

#scaletta((
  [Sistema unito, $A$ $3 times 3$.],
  [Tre casi con i ranghi.],
  [Metodo pratico: parametrica nella cartesiana.],
  [Equazione in $s$: identità, impossibile, una soluzione.],
), seguito: (
  [Fascio di piani per una retta: S.30.],
))

// ---------------- S.30 ----------------
#domanda("S.30", [Spiegare cosa sono un fascio proprio ed un fascio improprio di piani in $RR^3$. Fornire esempi.], breve: [Fasci di piani],
  tipo: "Definizione", guida: "§14", note: "Def. 2.32, Def. 2.33", tempo: "2 min")

#voce("Temi", [
  - Fascio proprio: tutti i piani che contengono una retta $l$.
  - Equazione $lambda (alpha_1 x + beta_1 y + gamma_1 z - delta_1) + mu (alpha_2 x + beta_2 y + gamma_2 z - delta_2) = 0$, $(lambda, mu) != (0, 0)$.
  - Fascio improprio: tutti i piani paralleli a un piano dato, $alpha x + beta y + gamma z = k$.
])

#voce("Risposta", [Se una retta è data da due equazioni cartesiane, ogni piano che la contiene ha un’equazione che è combinazione lineare delle due: al variare di $lambda, mu$ non entrambi nulli ottengo tutti i piani per la retta, il fascio proprio. Il fascio improprio è l’insieme dei piani paralleli a un piano dato: si tiene fisso il vettore $(alpha, beta, gamma)$ e si fa variare il termine noto.])

#enunciato[
  *Def. 2.32.* Data $l = {alpha_1 x + beta_1 y + gamma_1 z = delta_1, alpha_2 x + beta_2 y + gamma_2 z = delta_2}$, il fascio proprio di asse $l$ è l’insieme dei piani $lambda (alpha_1 x + dots - delta_1) + mu (alpha_2 x + dots - delta_2) = 0$, con $(lambda, mu) != (0, 0)$. \
  *Def. 2.33.* Dato $pi_0 : alpha_0 x + beta_0 y + gamma_0 z = 0$, il fascio improprio è l’insieme dei piani $alpha_0 x + beta_0 y + gamma_0 z = k$, $k in RR$.
]

#voce("Esempio", [Il piano per $l = {x - y = 0, z = 1}$ e per il punto $(1, 0, 0)$: $lambda (x - y) + mu (z - 1) = 0$ in $(1, 0, 0)$ dà $lambda - mu = 0$; con $lambda = mu = 1$: $x - y + z = 1$.])

#voce("Attenzione", [$lambda$ e $mu$ sono definiti a meno di un multiplo comune: il fascio proprio dipende da un solo parametro effettivo.])

#esercizio([Il piano parallelo a $2x - y + z = 0$ passante per $(1, 1, 1)$.],
  [Fascio improprio $2x - y + z = k$; in $(1, 1, 1)$: $k = 2$. Piano $2x - y + z = 2$.])

#scaletta((
  [Fascio proprio: piani che contengono una retta.],
  [Equazione come combinazione $lambda (dots) + mu (dots) = 0$.],
  [Fascio improprio: piani paralleli, termine noto variabile.],
  [Esempio: piano per una retta e un punto.],
), seguito: (
  [Perché ogni piano per $l$ ha quella forma? Rouché-Capelli: retta contenuta nel piano $<==>$ l’equazione del piano dipende da quelle della retta.],
))
