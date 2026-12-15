// Sezione A: Applicazioni lineari (note cap. 3, guida §15).
#import "orale_comune.typ": *
#let Hom = math.op("Hom")
#let End = math.op("End")
#let Im = math.op("Im")
#let id = math.op("id")

#sezione("A", [Applicazioni lineari], [18 domande. Note cap. 3 (Def. 3.2 – Def. 3.30), guida §15.])

// ---------------- A.1 ----------------
#domanda("A.1", [Dare la definizione di applicazione lineare. Fornire un esempio e un controesempio.], breve: [Applicazione lineare],
  tipo: "Definizione", guida: "§15.1", note: "Def. 3.2, Lemma 3.3", tempo: "2 min")

#voce("Temi", [
  - Additività e omogeneità, oppure insieme: $f(lambda v + mu w) = lambda f(v) + mu f(w)$.
  - $f(0_V) = 0_W$: condizione necessaria, non sufficiente.
  - Esempi: $L_A$, traccia, trasposizione, mappa nulla, identità.
  - Controesempi: $x^2 + y^2$, $e^x$, $det$ per $n > 1$.
])

#voce("Risposta", [Un’applicazione lineare tra due spazi vettoriali sullo stesso campo è una funzione che rispetta somma e prodotto per scalare, cioè manda combinazioni lineari in combinazioni lineari con gli stessi coefficienti. L’esempio fondamentale è $L_A (v) = A v$. Conseguenza immediata: $f(0) = 0$. Se $f(0) != 0$ la mappa non è lineare, ma $f(0) = 0$ da solo non basta.])

#enunciato[
  *Def. 3.2.* $f : V -> W$ è lineare se L1) $f(v_1 + v_2) = f(v_1) + f(v_2)$ e L2) $f(lambda v) = lambda f(v)$ per ogni $v, v_1, v_2 in V$, $lambda in KK$. \
  *Lemma 3.3.* Se $f$ è lineare, $f(0_V) = 0_W$.
]

#voce("Esempio", [
  - $L_A : KK^n -> KK^m$, $v |-> A v$: $A(v_1 + v_2) = A v_1 + A v_2$ e $A(lambda v) = lambda A v$.
  - $tr : cal(M)_KK (n) -> KK$ e $A |-> A^T$ sono lineari.
  - Dalla guida: $f(x, y) = (2x - y, x + 3y)$, cioè $L_A$ con $A = pm(2, -1; 1, 3)$.
])

#voce("Attenzione", [
  Controesempi delle note:
  - $f(x, y) = x^2 + y^2$: $f(0) = 0$ ma $f(2 (1, 1)) = 8 != 4 = 2 f(1, 1)$.
  - $e^x$: $e^0 = 1 != 0$.
  - $det$ per $n > 1$: $det(c A) = c^n det A$.
])

#esercizio([$f : RR^2 -> RR^2$, $f(x, y) = (x + 1, y)$ è lineare?],
  [No: $f(0, 0) = (1, 0) != (0, 0)$. È una traslazione, cioè una mappa affine.])

#scaletta((
  [Definizione: L1 e L2, oppure la condizione unica con le combinazioni.],
  [Conseguenza: $f(0) = 0$, necessaria e non sufficiente.],
  [Esempi: $L_A$, traccia, trasposta.],
  [Controesempi: $x^2 + y^2$, $e^x$, $det$.],
), seguito: (
  [La composizione di lineari è lineare; l’inversa di una lineare biettiva è lineare (Prop. 3.4).],
))

// ---------------- A.2 ----------------
#domanda("A.2", [Dare la definizione di nucleo e immagine di una funzione lineare.], breve: [Nucleo e immagine],
  tipo: "Definizione", guida: "§15.2", note: "Def. 3.6, Def. 3.7", tempo: "2 min")

#voce("Temi", [
  - $ker f = f^(-1)(\{0_W\}) lt.tri V$ e $Im f = f(V) lt.tri W$.
  - Per $L_A$: $ker L_A = ker A = "Sol"(A | 0)$ e $Im L_A = "Col"(A)$.
  - Rango di $f$: $rg(f) = dim Im f$.
  - Due domande diverse: chi va in $0$? chi viene raggiunto?
])

#voce("Risposta", [Il nucleo è l’insieme dei vettori di $V$ che $f$ manda in zero: è un sottospazio di $V$. L’immagine è l’insieme dei valori assunti da $f$: è un sottospazio di $W$. Per una matrice il nucleo si trova risolvendo $A x = 0$, l’immagine è lo spazio delle colonne. Il rango di $f$ è la dimensione dell’immagine.])

#enunciato[
  *Def. 3.6.* $ker(f) = {v in V : f(v) = 0_W} lt.tri V$, $Im(f) = {w in W : exists v in V, f(v) = w} lt.tri W$. \
  *Def. 3.7.* $rg(f) := dim Im(f)$.
]

#voce("Esempio", [
  Dalle note: $f : KK[t]_(<= 2) -> KK[t]_(<= 1)$, $p |-> t p'' - p'$. Con $p = a_0 + a_1 t + a_2 t^2$: $f(p) = 2 a_2 t - (a_1 + 2 a_2 t) = -a_1$. Quindi $ker f = "Span"(1, t^2)$ e $Im f = "Span"(1)$.
])

#voce("Figura", grid(columns: (auto, 1fr), column-gutter: 14pt, align: horizon,
  piano(3.8, 3.4, s: 0.6, o: (1.9, 1.7), (
    segmento((-3, 3), (3, -3), grigio, spessore: 1pt, tratteggio: "dashed"),
    segmento((-1.5, -3), (1.5, 3), blu, spessore: 1.2pt),
    scritta((-2.2, 2.2), [$ker$], colore: grigio, dx: 0.1, dy: 0.0),
    scritta((1.3, 2.6), [$Im$], colore: blu, dx: 0.12, dy: 0.0),
  )),
  text(size: 9.5pt)[Con $A = pm(1, 1; 2, 2)$ (guida §15): $ker A = "Span"((-1, 1))$ è la retta tratteggiata, $Im A = "Span"((1, 2))$ la retta blu. Tutto il piano viene schiacciato sulla retta blu.],
))

#esercizio([Nucleo e immagine di $f(x, y, z) = (x + y, y + z)$.],
  [$ker$: $x = -y$, $z = -y$, quindi $"Span"((1, -1, 1))$. $Im = "Span"((1, 0), (1, 1), (0, 1)) = RR^2$. Controllo: $1 + 2 = 3$.])

#scaletta((
  [Definizione di nucleo: vettori mandati in $0$; è un sottospazio di $V$.],
  [Definizione di immagine: valori assunti; è un sottospazio di $W$.],
  [Per le matrici: $ker A = "Sol"(A | 0)$, $Im A = "Col"(A)$.],
  [Rango di $f$ $= dim Im f$.],
  [Esempio con i polinomi.],
), seguito: (
  [Perché sono sottospazi? Lemma 3.5: immagini e controimmagini di sottospazi sono sottospazi.],
  [Legame tra le dimensioni: nullità più rango (A.8).],
))

// ---------------- A.3 ----------------
#domanda("A.3", [Data un’applicazione lineare, spiegare quando essa è suriettiva.], breve: [Criterio di suriettività],
  tipo: "Enunciato", guida: "§15.3", note: "Prop. 3.10, Teor. 3.11, Lemma 3.12", tempo: "2 min")

#voce("Temi", [
  - $f$ suriettiva $<==>$ $Im f = W$ $<==>$ $rg(f) = dim W$.
  - $Im f = "Span"(f(v_1), dots, f(v_n))$ se $v_1, dots, v_n$ generano $V$.
  - Per $L_A$: suriettiva $<==>$ $rg(A) = m$; serve $m <= n$.
])

#voce("Risposta", [Una funzione è suriettiva se l’immagine è tutto il codominio. Per una mappa lineare l’immagine è un sottospazio di $W$, quindi basta confrontare le dimensioni: $f$ è suriettiva se e solo se $dim Im f = dim W$. In pratica $Im f$ è generata dalle immagini di una base, e conto quante sono indipendenti.])

#enunciato[
  *Prop. 3.10.* Se $V = "Span"(v_1, dots, v_n)$, allora $Im(f) = "Span"(f(v_1), dots, f(v_n))$. \
  *Teor. 3.11.* $f$ è suriettiva se e solo se $rg(f) = dim W$.
]

#voce("Dimostrazione", [
  + $f$ suriettiva $<==>$ $Im f = W$.
  + $Im f lt.tri W$, quindi per il Teor. 2.16: $Im f = W$ $<==>$ $dim Im f = dim W$.
])

#voce("Esempio", [$L_A$ con $A = pm(1, 0, 2; 0, 1, 1) in cal(M)(2, 3)$: $rg(A) = 2 = dim RR^2$, suriettiva. Una mappa $RR^2 -> RR^3$ non è mai suriettiva: $rg <= 2 < 3$.])

#esercizio([$h : RR[t]_(<= 2) -> RR^2$, $h(p) = (p(1), p(-1))$ è suriettiva?],
  [$h(1) = (1, 1)$, $h(t) = (1, -1)$ sono indipendenti: $rg(h) = 2 = dim RR^2$, suriettiva.])

#scaletta((
  [Suriettiva $<==>$ $Im f = W$.],
  [$Im f$ è un sottospazio: basta $dim Im f = dim W$.],
  [$Im f$ = span delle immagini di una base.],
  [Per matrici: $rg(A) = m$, serve $m <= n$.],
), seguito: (
  [Le suriettive conservano i generatori (Lemma 3.12, A.5).],
))

// ---------------- A.4 ----------------
#domanda("A.4", [Data un’applicazione lineare, spiegare quando essa è iniettiva.], breve: [Criterio di iniettività],
  tipo: "Enunciato e dimostrazione", guida: "§15.3", note: "Teor. 3.13", tempo: "2–3 min")

#voce("Temi", [
  - $f$ iniettiva $<==>$ $ker f = \{0_V\}$.
  - Dimostrazione con $f(v_1) - f(v_2) = f(v_1 - v_2)$.
  - Per $L_A$: iniettiva $<==>$ $rg(A) = n$; serve $n <= m$.
])

#voce("Risposta", [Per una mappa lineare basta controllare un solo punto: $f$ è iniettiva se e solo se l’unico vettore mandato in zero è lo zero. Se $f(v_1) = f(v_2)$, per linearità $f(v_1 - v_2) = 0$, quindi $v_1 - v_2$ sta nel nucleo. Se il nucleo è banale, $v_1 = v_2$.])

#enunciato[*Teor. 3.13.* $f in Hom(V, W)$ è iniettiva se e solo se $ker(f) = \{0_V\}$.]

#voce("Dimostrazione", [
  + ($=>$) Se $v in ker f$: $f(v) = 0 = f(0_V)$, quindi per iniettività $v = 0_V$.
  + ($<==$) Se $f(v_1) = f(v_2)$: $f(v_1 - v_2) = 0$, quindi $v_1 - v_2 in ker f = \{0\}$ e $v_1 = v_2$.
])

#voce("Esempio", [$L_B$ con $B = pm(1, 2; 3, 4; 5, 6) in cal(M)(3, 2)$: $dim ker = 2 - rg(B) = 0$, iniettiva. Con $D = pm(1, 2; 2, 4; 3, 6)$: $rg(D) = 1$, $dim ker = 1$, non iniettiva.])

#esercizio([$f : RR^3 -> RR^2$ può essere iniettiva?],
  [No: $dim ker f = 3 - rg(f) >= 3 - 2 = 1$.])

#scaletta((
  [Enunciato: iniettiva $<==>$ $ker f = \{0\}$.],
  [($=>$) $f(v) = f(0)$.],
  [($<==$) $f(v_1 - v_2) = 0$.],
  [Per matrici: $rg(A) = n$, serve $n <= m$.],
), seguito: (
  [Le iniettive conservano l’indipendenza (Prop. 3.14, A.6).],
))

// ---------------- A.5 ----------------
#domanda("A.5", [Provare o smentire che l’immagine di un sistema di generatori attraverso un’applicazione lineare rimane un sistema di generatori.], breve: [Immagine di generatori],
  tipo: "Dimostrazione e controesempio", guida: "§15.3", note: "Prop. 3.10, Lemma 3.12", tempo: "2 min")

#voce("Temi", [
  - Le immagini di generatori di $V$ generano sempre $Im f$.
  - Generano $W$ solo se $f$ è suriettiva.
  - Controesempio: l’inclusione $RR^2 -> RR^3$.
])

#voce("Risposta", [Dipende da cosa devono generare. Le immagini di un insieme di generatori di $V$ generano sempre l’immagine di $f$: ogni $f(v)$ è combinazione delle $f(v_i)$ con gli stessi coefficienti. Generano tutto $W$ se e solo se $f$ è suriettiva. Quindi l’affermazione è falsa in generale.])

#enunciato[*Prop. 3.10 e Lemma 3.12.* Se $V = "Span"(v_1, dots, v_n)$, allora $"Span"(f(v_1), dots, f(v_n)) = Im f$; in particolare generano $W$ se e solo se $f$ è suriettiva.]

#voce("Dimostrazione", [
  + Se $w = f(v)$ e $v = sum lambda_i v_i$, allora $w = sum lambda_i f(v_i)$.
  + Quindi $Im f subset.eq "Span"(f(v_i))$; l’altra inclusione è ovvia.
])

#voce("Esempio", [Controesempio: $f(x, y) = (x, y, 0)$, $RR^2 -> RR^3$. $e_1, e_2$ generano $RR^2$, ma $(1, 0, 0), (0, 1, 0)$ non generano $RR^3$.])

#esercizio([Per $f = $ proiezione $(x, y) |-> (x, 0)$, le immagini di $e_1, e_2$ generano il codominio $RR^2$?],
  [No: $(1, 0)$ e $(0, 0)$ generano solo l’asse $x$, che è $Im f$.])

#scaletta((
  [Risposta: generano $Im f$, non sempre $W$.],
  [Dimostrazione con le combinazioni.],
  [Generano $W$ $<==>$ $f$ suriettiva.],
  [Controesempio $RR^2 -> RR^3$.],
), seguito: (
  [L’analogo per l’indipendenza: A.6.],
))

// ---------------- A.6 ----------------
#domanda("A.6", [Provare o smentire che l’immagine di un insieme linearmente indipendente attraverso un’applicazione lineare rimane un insieme linearmente indipendente.], breve: [Immagine di indipendenti],
  tipo: "Dimostrazione e controesempio", guida: "§15.3", note: "Prop. 3.14", tempo: "2 min")

#voce("Temi", [
  - Falso in generale: la mappa nulla manda tutto in $0$.
  - Vero se $f$ è iniettiva (Prop. 3.14).
  - Un isomorfismo manda basi in basi (Prop. 3.15).
])

#voce("Risposta", [In generale è falso: una proiezione o la mappa nulla manda vettori indipendenti in vettori dipendenti. Diventa vero se $f$ è iniettiva. Infatti una combinazione nulla delle immagini è l’immagine della stessa combinazione dei vettori; questa sta nel nucleo, che è banale, quindi è la combinazione nulla e i coefficienti sono tutti zero.])

#enunciato[*Prop. 3.14.* Se $f$ è iniettiva e $v_1, dots, v_n$ sono indipendenti, allora $f(v_1), dots, f(v_n)$ sono indipendenti.]

#voce("Dimostrazione", [
  + $0 = sum lambda_i f(v_i) = f(sum lambda_i v_i)$.
  + Quindi $sum lambda_i v_i in ker f = \{0\}$.
  + Per l’indipendenza dei $v_i$: $lambda_1 = dots.c = lambda_n = 0$.
])

#voce("Esempio", [Controesempio: $f(x, y) = (x, 0)$ manda $e_1, e_2$ (indipendenti) in $(1, 0), (0, 0)$, dipendenti.])

#esercizio([$f(x, y) = (x + y, x - y, x)$ manda $e_1, e_2$ in vettori indipendenti?],
  [$f(e_1) = (1, 1, 1)$, $f(e_2) = (1, -1, 0)$: non proporzionali, sì. Infatti $ker f = \{0\}$.])

#scaletta((
  [Risposta: falso in generale, controesempio la proiezione.],
  [Vero se $f$ è iniettiva.],
  [Dimostrazione: combinazione nulla nel nucleo.],
  [Conseguenza: gli isomorfismi mandano basi in basi.],
), seguito: (
  [Definizione di isomorfismo: A.7.],
))

// ---------------- A.7 ----------------
#domanda("A.7", [Dare la definizione di isomorfismo. Fornire un esempio e un controesempio.], breve: [Isomorfismo],
  tipo: "Definizione", guida: "§15.3", note: "Prop. 3.15, Prop. 3.18", tempo: "2 min")

#voce("Temi", [
  - Isomorfismo: applicazione lineare biettiva; l’inversa è lineare.
  - Manda basi in basi; serve $dim V = dim W$.
  - Se $dim V = dim W$: iniettiva $<==>$ suriettiva $<==>$ biettiva.
])

#voce("Risposta", [Un isomorfismo è un’applicazione lineare biettiva. La sua inversa è ancora lineare. Conserva generatori e indipendenza, quindi manda basi in basi, e per questo due spazi isomorfi hanno la stessa dimensione. Quando le dimensioni sono uguali basta controllare l’iniettività oppure la suriettività.])

#enunciato[
  *Prop. 3.15.* Un isomorfismo manda una base di $V$ in una base di $W$; in particolare $dim V = dim W$. \
  *Prop. 3.18.* Se $dim V = dim W$, per $f$ lineare: iniettiva $<==>$ suriettiva $<==>$ biettiva.
]

#voce("Esempio", [
  - $RR[t]_(<= 1) -> RR^2$, $a + b t |-> (a, b)$: isomorfismo.
  - $L_A$ con $A$ invertibile (Cor. 3.19).
  - Controesempio: $RR^3 -> RR^2$, $(x, y, z) |-> (x, y)$, suriettiva ma non iniettiva.
])

#esercizio([Dalle note: $g : RR[t]_(<= 3) -> cal(M)(2, 2)$ ha $ker g = "Span"(t^3)$. È un isomorfismo?],
  [No: non è iniettiva. Le dimensioni sono uguali ($4 = 4$), quindi non è neanche suriettiva: $rg(g) = 3$.])

#scaletta((
  [Definizione: lineare e biettiva.],
  [L’inversa è lineare (Prop. 3.4).],
  [Manda basi in basi: $dim V = dim W$.],
  [Con dimensioni uguali basta iniettiva o suriettiva.],
  [Esempio con i polinomi, controesempio con la proiezione.],
), seguito: (
  [Quando due spazi sono isomorfi? A.10.],
))

// ---------------- A.8 ----------------
#domanda("A.8", [Enunciare il teorema nullità più rango e darne una dimostrazione.], breve: [Teorema nullità più rango],
  tipo: "Enunciato e dimostrazione", guida: "§15.4", note: "Teor. 3.17", tempo: "4–5 min")

#voce("Temi", [
  - $dim V = dim ker f + dim Im f$.
  - Dimostrazione: base del nucleo completata a base di $V$.
  - Le immagini dei vettori aggiunti sono una base di $Im f$.
  - Conseguenze su iniettività e suriettività.
])

#voce("Risposta", [La dimensione del dominio si divide tra nucleo e immagine. Prendo una base del nucleo e la completo a una base di $V$. Le immagini dei vettori del nucleo sono zero, quindi l’immagine è generata dalle immagini dei vettori aggiunti. Resta da vedere che queste sono indipendenti: una loro combinazione nulla dà un vettore nel nucleo, e per l’indipendenza della base di $V$ tutti i coefficienti sono nulli.])

#enunciato[*Teor. 3.17.* Se $f : V -> W$ è lineare, allora $dim V = dim ker(f) + dim Im(f)$.]

#voce("Dimostrazione", [
  + Base $b_1, dots, b_p$ di $ker f$; la completo a base $b_1, dots, b_n$ di $V$.
  + $Im f = "Span"(f(b_1), dots, f(b_n)) = "Span"(f(b_(p + 1)), dots, f(b_n))$, perché $f(b_i) = 0$ per $i <= p$.
  + Se $sum_(i > p) lambda_i f(b_i) = 0$, allora $sum_(i > p) lambda_i b_i in ker f$, cioè $= sum_(i <= p) mu_i b_i$.
  + Per l’indipendenza di $b_1, dots, b_n$ tutti i coefficienti sono nulli: $dim Im f = n - p$.
])

#voce("Esempio", [$t p'' - p'$ su $KK[t]_(<= 2)$: $dim ker = 2$, $dim Im = 1$, $2 + 1 = 3 = dim KK[t]_(<= 2)$. Per $L_A$: $dim ker A = n - rg(A)$, che è Rouché-Capelli.])

#voce("Attenzione", [La somma è $dim V$, la dimensione del *dominio*, non del codominio.])

#esercizio([Esiste $f : RR^4 -> RR^2$ lineare e iniettiva?],
  [No: $dim ker f = 4 - dim Im f >= 4 - 2 = 2$.])

#scaletta((
  [Enunciato: $dim V = dim ker f + dim Im f$.],
  [Base del nucleo completata a base di $V$.],
  [Le immagini dei vettori aggiunti generano $Im f$.],
  [Sono indipendenti: combinazione nulla $=>$ vettore nel nucleo.],
  [Conseguenze: $dim V < dim W$ $=>$ non suriettiva; $dim V > dim W$ $=>$ non iniettiva.],
), seguito: (
  [Caso $dim V = dim W$: iniettiva $<==>$ suriettiva (Prop. 3.18).],
))

// ---------------- A.9 ----------------
#domanda("A.9", [Enunciare il teorema di interpolazione e spiegare come ottenere l’estensione lineare.], breve: [Teorema di interpolazione],
  tipo: "Enunciato", guida: "§15.5", note: "Teor. 3.20", tempo: "3 min")

#voce("Temi", [
  - Data una base $v_1, dots, v_n$ di $V$ e vettori qualsiasi $w_1, dots, w_n$ di $W$: esiste un’unica $f$ lineare con $f(v_i) = w_i$.
  - Costruzione: $f(sum lambda_i v_i) = sum lambda_i w_i$, con le coordinate.
  - Unicità: due mappe uguali su una base sono uguali.
])

#voce("Risposta", [Una mappa lineare è determinata dai valori su una base, e questi valori si possono scegliere liberamente. Per costruirla scrivo ogni $v$ nelle coordinate della base, $v = sum lambda_i v_i$, e pongo $f(v) = sum lambda_i w_i$: è ben definita perché le coordinate sono uniche, ed è lineare perché le coordinate lo sono. Se $g$ fa lo stesso sui $v_i$, per linearità coincide con $f$ ovunque.])

#enunciato[*Teor. 3.20.* Sia $cal(B) = \{v_1, dots, v_n\}$ base di $V$ e siano $w_1, dots, w_n in W$. Esiste un’unica $f in Hom(V, W)$ con $f(v_i) = w_i$ per ogni $i$.]

#voce("Esempio", [
  Dalla guida §15.5: base $(1, 0), (1, 1)$, $f(1, 0) = (1, 2)$, $f(1, 1) = (3, -1)$. Per $f(2, 5)$: $(2, 5) = -3 (1, 0) + 5 (1, 1)$, quindi $f(2, 5) = -3 (1, 2) + 5 (3, -1) = (12, -11)$.
])

#voce("Attenzione", [Errore tipico: usare $2$ e $5$ come coefficienti sulle immagini, $2 (1, 2) + 5 (3, -1) = (17, 1)$. Prima vanno calcolate le coordinate nella base data.])

#esercizio([Con gli stessi dati, trova la matrice di $f$ nella base canonica.],
  [$e_1 = (1, 0)$ dà $f(e_1) = (1, 2)$; $e_2 = (1, 1) - (1, 0)$ dà $f(e_2) = (3, -1) - (1, 2) = (2, -3)$. $A = pm(1, 2; 2, -3)$; controllo $A (2, 5)^T = (12, -11)$.])

#scaletta((
  [Enunciato: valori su una base scelti liberamente, mappa unica.],
  [Costruzione con le coordinate: $f(sum lambda_i v_i) = sum lambda_i w_i$.],
  [Linearità dalle coordinate; unicità per linearità.],
  [Esempio $f(2, 5) = (12, -11)$ e l’errore tipico.],
), seguito: (
  [Conseguenza: ogni $f : KK^n -> KK^m$ è $L_A$, con colonne $f(e_j)$ (Lemma 3.21).],
))

// ---------------- A.10 ----------------
#domanda("A.10", [Mostrare che due spazi vettoriali sono isomorfi se e solo se hanno la stessa dimensione.], breve: [Isomorfi se e solo se stessa dimensione],
  tipo: "Dimostrazione", guida: "§15", note: "Teor. 3.22, Cor. 3.23", tempo: "3 min")

#voce("Temi", [
  - ($=>$) un isomorfismo manda basi in basi.
  - ($<==$) ogni $V$ di dimensione $n$ è isomorfo a $KK^n$ (Teor. 3.22).
  - Composizione di isomorfismi.
])

#voce("Risposta", [Se esiste un isomorfismo, manda una base di $V$ in una base di $W$, quindi le dimensioni coincidono. Viceversa, se $dim V = dim W = n$, entrambi sono isomorfi a $KK^n$: fissata una base, mando $b_j$ in $e_j$. Componendo il primo isomorfismo con l’inverso del secondo ottengo un isomorfismo $V -> W$.])

#enunciato[
  *Teor. 3.22.* Se $dim V = n$, esiste un isomorfismo $V -> KK^n$. \
  *Cor. 3.23.* $V tilde.eq W$ se e solo se $dim V = dim W$.
]

#voce("Dimostrazione", [
  + ($=>$) Prop. 3.15: l’isomorfismo manda una base in una base.
  + Teor. 3.22: con una base $b_1, dots, b_n$ definisco $f(b_j) = e_j$ (interpolazione). $Im f = "Span"(e_j) = KK^n$, suriettiva, e con dimensioni uguali biettiva.
  + ($<==$) $f : V -> KK^n$ e $g : W -> KK^n$ isomorfismi: $g^(-1) compose f : V -> W$ è un isomorfismo.
])

#voce("Esempio", [$RR[t]_(<= 3)$ e $cal(M)_RR (2, 2)$ hanno dimensione $4$: sono isomorfi, per esempio con $a_0 + a_1 t + a_2 t^2 + a_3 t^3 |-> pm(a_0, a_1; a_2, a_3)$.])

#esercizio([$RR^3$ e $RR[t]_(<= 3)$ sono isomorfi?],
  [No: $dim RR^3 = 3$ e $dim RR[t]_(<= 3) = 4$.])

#scaletta((
  [Enunciato: isomorfi $<==>$ stessa dimensione.],
  [($=>$) basi in basi.],
  [Isomorfismo con $KK^n$ tramite una base.],
  [($<==$) composizione $g^(-1) compose f$.],
  [Esempio: polinomi di grado $<= 3$ e matrici $2 times 2$.],
), seguito: (
  [L’isomorfismo con $KK^n$ è la mappa delle coordinate (A.11).],
))

// ---------------- A.11 ----------------
#domanda("A.11", [Dare la definizione di coordinate rispetto a una base e definire l’isomorfismo delle coordinate e la mappa di parametrizzazione.], breve: [Coordinate e parametrizzazione],
  tipo: "Definizione", guida: "§15.6", note: "Def. 2.12, Def. 3.24", tempo: "2 min")

#voce("Temi", [
  - Coordinate $(v)_cal(B)$ (S.12).
  - $X_cal(B) : V -> KK^n$, $b_i |-> e_i$: mappa delle coordinate.
  - $P_cal(B) : KK^n -> V$, $e_i |-> b_i$: parametrizzazione, $P_cal(B) = X_cal(B)^(-1)$.
  - Dizionario tra $V$ e $KK^n$.
])

#voce("Risposta", [Fissata una base, ogni vettore ha coordinate uniche. La mappa che a $v$ associa le sue coordinate è lineare e biettiva: è l’isomorfismo delle coordinate $X_cal(B)$, definito per interpolazione da $b_i |-> e_i$. La sua inversa $P_cal(B)$ manda un vettore di coefficienti nella combinazione corrispondente dei $b_i$: parametrizza $V$. Con queste due mappe ogni problema su $V$ diventa un problema su $KK^n$.])

#enunciato[*Def. 3.24.* Sia $cal(B) = \{b_1, dots, b_n\}$ base di $V$. $X_cal(B) : V -> KK^n$, $b_i |-> e_i$, è la mappa delle coordinate: $X_cal(B) (v) = (v)_cal(B)$. $P_cal(B) : KK^n -> V$, $e_i |-> b_i$, è la mappa di parametrizzazione: $P_cal(B) (alpha) = alpha_1 b_1 + dots.c + alpha_n b_n$. Vale $P_cal(B) = X_cal(B)^(-1)$.]

#voce("Esempio", [In $RR[t]_(<= 2)$ con $cal(B) = (1, t, t^2)$: $X_cal(B) (3 - t + 2 t^2) = (3, -1, 2)^T$ e $P_cal(B) ((1, 0, 5)^T) = 1 + 5 t^2$.])

#esercizio([Con $cal(B) = ((1, 1), (1, -1))$ in $RR^2$, calcola $X_cal(B) (4, 2)$.],
  [$(4, 2) = 3 (1, 1) + 1 (1, -1)$: $X_cal(B) (4, 2) = (3, 1)^T$.])

#scaletta((
  [Coordinate rispetto a una base, uniche.],
  [$X_cal(B)$: $v |-> (v)_cal(B)$, isomorfismo $b_i |-> e_i$.],
  [$P_cal(B)$: $e_i |-> b_i$, inversa di $X_cal(B)$.],
  [Uso: tradurre problemi su $V$ in problemi su $KK^n$.],
), seguito: (
  [Matrice rappresentativa: $X_cal(C) compose f compose P_cal(B) = L_A$ (A.12).],
))

// ---------------- A.12 ----------------
#domanda("A.12", [Dare la definizione di matrice rappresentativa di un’applicazione lineare rispetto a due basi e spiegarne il significato.], breve: [Matrice rappresentativa],
  tipo: "Definizione", guida: "§15.6", note: "Def. 3.25, Prop. 3.26", tempo: "3 min")

#voce("Temi", [
  - $M_cal(B)^cal(C) (f)$: la colonna $j$ sono le coordinate in $cal(C)$ di $f(b_j)$.
  - $M_cal(B)^cal(C) (f) dot (v)_cal(B) = (f(v))_cal(C)$.
  - $X_cal(C) compose f compose P_cal(B) = L_A$.
  - $ker$ e $Im$ si leggono dalla matrice; $rg(f) = rg(A)$.
])

#voce("Risposta", [Fissate una base $cal(B)$ del dominio e una base $cal(C)$ del codominio, la matrice rappresentativa ha per colonna $j$ le coordinate di $f(b_j)$ nella base $cal(C)$. Moltiplicata per le coordinate di $v$ dà le coordinate di $f(v)$. È il dizionario che trasforma una mappa tra spazi astratti in una matrice: nucleo, immagine e rango si calcolano sulla matrice.])

#enunciato[
  *Def. 3.25.* $M_cal(B)^cal(C) (f) in cal(M)_KK (m, n)$ è la matrice la cui colonna $j$ è $(f(b_j))_cal(C)$. \
  *Prop. 3.26.* $M_cal(B)^cal(C) (f) dot (v)_cal(B) = (f(v))_cal(C)$; inoltre $v in ker f <==> (v)_cal(B) in ker A$ e $rg(f) = rg(A)$.
]

#voce("Esempio", [$D : RR[t]_(<= 2) -> RR[t]_(<= 1)$, $p |-> p'$, basi $(1, t, t^2)$ e $(1, t)$: $D(1) = 0$, $D(t) = 1$, $D(t^2) = 2t$, quindi $M = pm(0, 1, 0; 0, 0, 2)$.])

#voce("Attenzione", [Si scrivono le coordinate in *colonna*, una colonna per ogni vettore della base del dominio. La matrice dipende dalle basi scelte.])

#esercizio([Matrice di $f(x, y) = (x + y, x - y)$ rispetto a $cal(B) = cal(C) = ((1, 1), (1, -1))$.],
  [$f(1, 1) = (2, 0) = 1 (1, 1) + 1 (1, -1)$; $f(1, -1) = (0, 2) = 1 (1, 1) - 1 (1, -1)$. $M = pm(1, 1; 1, -1)$.])

#scaletta((
  [Definizione: colonna $j$ $= (f(b_j))_cal(C)$.],
  [Formula $A (v)_cal(B) = (f(v))_cal(C)$.],
  [Significato: $X_cal(C) compose f compose P_cal(B) = L_A$, dizionario con $KK^n$.],
  [Nucleo, immagine e rango dalla matrice.],
  [Esempio con la derivata.],
), seguito: (
  [Composizione: prodotto delle matrici (A.13).],
  [Cambio di base: A.15.],
))

// ---------------- A.13 ----------------
#domanda("A.13", [Spiegare il legame tra la composizione di due applicazioni lineari e le loro matrici rappresentative.], breve: [Composizione e prodotto di matrici],
  tipo: "Enunciato", guida: "§15.6", note: "Prop. 3.28", tempo: "2 min")

#voce("Temi", [
  - $M_cal(B)^cal(D) (g compose f) = M_cal(C)^cal(D) (g) dot M_cal(B)^cal(C) (f)$.
  - Caso speciale: $L_A compose L_B = L_(A B)$.
  - Inversa: $M_cal(C)^cal(B) (f^(-1)) = M_cal(B)^cal(C) (f)^(-1)$.
  - È il motivo della definizione del prodotto righe per colonne.
])

#voce("Risposta", [Comporre due applicazioni lineari corrisponde a moltiplicare le loro matrici, nell’ordine della composizione: prima $f$ poi $g$ dà $M(g) M(f)$. Sulle coordinate: $M(f)$ trasforma le coordinate di $v$ in quelle di $f(v)$, e $M(g)$ quelle di $f(v)$ in quelle di $g(f(v))$. Per questo il prodotto righe per colonne è definito così. Di conseguenza la matrice dell’inversa è l’inversa della matrice.])

#enunciato[
  *Prop. 3.28.* 1) $M_cal(B)^cal(D) (g compose f) = M_cal(C)^cal(D) (g) dot M_cal(B)^cal(C) (f)$. 2) Se $f$ è invertibile, $M_cal(C)^cal(B) (f^(-1)) = (M_cal(B)^cal(C) (f))^(-1)$.
]

#voce("Esempio", [$L_A compose L_B (v) = A (B v) = (A B) v$. Rotazione di $90°$ due volte: $pm(0, -1; 1, 0)^2 = pm(-1, 0; 0, -1)$, rotazione di $180°$.])

#voce("Attenzione", [L’ordine conta: $g compose f$ corrisponde a $M(g) M(f)$, con la matrice della mappa applicata per prima a destra.])

#esercizio([$f$ = simmetria rispetto all’asse $x$, $g$ = rotazione di $90°$. Matrice di $g compose f$?],
  [$pm(0, -1; 1, 0) pm(1, 0; 0, -1) = pm(0, 1; 1, 0)$: la simmetria rispetto a $y = x$.])

#scaletta((
  [Enunciato: composizione $<->$ prodotto, nell’ordine giusto.],
  [Motivo sulle coordinate.],
  [Caso $L_A compose L_B = L_(A B)$.],
  [Inversa: matrice inversa.],
), seguito: (
  [Il cambio di base è un caso particolare con $id$ (A.15).],
))

// ---------------- A.14 ----------------
#domanda("A.14", [Descrivere lo spazio vettoriale delle applicazioni lineari fra due spazi vettoriali. Dare la dimensione di questo spazio.], breve: [Lo spazio $Hom(V, W)$],
  tipo: "Definizione ed enunciato", guida: "§15", note: "Def. 3.8, Lemma 3.9, Fatto 3.27", tempo: "2 min")

#voce("Temi", [
  - Operazioni puntuali: $(f + g)(v) = f(v) + g(v)$, $(lambda f)(v) = lambda f(v)$.
  - $Hom(V, W)$ è sottospazio dello spazio di tutte le funzioni.
  - $f |-> M_cal(B)^cal(C) (f)$ è un isomorfismo con $cal(M)_KK (m, n)$.
  - $dim Hom(V, W) = m n = dim V dot dim W$.
])

#voce("Risposta", [Le funzioni da $V$ a $W$ si sommano e si moltiplicano per scalari punto per punto, e le lineari formano un sottospazio, $Hom(V, W)$. Fissate due basi, ad ogni mappa associo la sua matrice: questa corrispondenza è lineare e biettiva, perché una mappa è determinata dalle immagini della base (interpolazione). Quindi $Hom(V, W)$ è isomorfo a $cal(M)_KK (m, n)$ e ha dimensione $m n$.])

#enunciato[
  *Def. 3.8, Lemma 3.9.* $Hom(V, W) = {f : V -> W "lineare"}$ è un sottospazio di $cal(F)(V, W)$; $End(V) := Hom(V, V)$. \
  *Fatto 3.27.* $Hom(V, W) -> cal(M)_KK (m, n)$, $f |-> M_cal(B)^cal(C) (f)$, è un isomorfismo; $dim Hom(V, W) = m n$.
]

#voce("Esempio", [$Hom(RR^2, RR) tilde.eq cal(M)(1, 2)$: le mappe $(x, y) |-> a x + b y$, dimensione $2$. $End(RR^2) tilde.eq cal(M)(2, 2)$, dimensione $4$.])

#esercizio([Qual è la dimensione di $Hom(RR[t]_(<= 2), RR^3)$?],
  [$dim RR[t]_(<= 2) dot dim RR^3 = 3 dot 3 = 9$.])

#scaletta((
  [Operazioni puntuali sulle funzioni.],
  [Le lineari sono un sottospazio: $Hom(V, W)$.],
  [Isomorfismo con le matrici tramite due basi.],
  [Dimensione $m n$.],
), seguito: (
  [Perché è biettiva? Interpolazione: la matrice determina $f$ e ogni matrice viene da una $f$.],
))

// ---------------- A.15 ----------------
#domanda("A.15", [Dare la definizione di matrice di cambio di base e spiegarne il significato. Fornire un esempio.], breve: [Matrice di cambio di base],
  tipo: "Definizione", guida: "§15.7", note: "Def. 3.29, Prop. 3.28", tempo: "3 min")

#voce("Temi", [
  - $M_cal(B)^cal(B') (id_V)$: colonne = coordinate dei vettori di $cal(B)$ in $cal(B')$.
  - $(v)_cal(B') = M_cal(B)^cal(B') (id) dot (v)_cal(B)$.
  - $M_cal(B')^cal(B) (id) = M_cal(B)^cal(B') (id)^(-1)$.
  - Formula per gli endomorfismi: $M_cal(B')^cal(B') (f) = P^(-1) M_cal(B)^cal(B) (f) P$.
])

#voce("Risposta", [La matrice di cambio di base è la matrice rappresentativa dell’identità, con basi diverse nel dominio e nel codominio. Le sue colonne sono le coordinate dei vettori della vecchia base nella nuova, e moltiplicata per le vecchie coordinate di $v$ dà le nuove. Quella nell’altro verso è l’inversa. Per un endomorfismo, cambiare base dà $P^(-1) A P$.])

#enunciato[
  *Def. 3.29.* $M_cal(B)^cal(B') (id_V)$ è la matrice di cambio di base da $cal(B)$ a $cal(B')$: le colonne sono le coordinate dei vettori di $cal(B)$ rispetto a $cal(B')$, e $(v)_cal(B') = M_cal(B)^cal(B') (id_V) (v)_cal(B)$. \
  *Prop. 3.28.3.* $M_cal(B')^cal(B') (f) = M_cal(B')^cal(B) (id)^(-1) dot M_cal(B)^cal(B) (f) dot M_cal(B')^cal(B) (id)$.
]

#voce("Esempio", [
  Dalle note: in $RR^2$, $cal(B) = (e_1, e_2)$, $cal(B') = (e_1 - 2 e_2, 2 e_1 - 3 e_2)$.
  $ M_cal(B')^cal(B) (id) = pm(1, 2; -2, -3), quad M_cal(B)^cal(B') (id) = pm(-3, -2; 2, 1). $
  Per $(v)_cal(B) = (4, -7)^T$: $(v)_cal(B') = (-12 + 14, 8 - 7)^T = (2, 1)^T$. Controllo: $2 (1, -2) + 1 (2, -3) = (4, -7)$.
])

#voce("Attenzione", [La matrice facile da scrivere è quella con le colonne dei *nuovi* vettori in coordinate *vecchie* ($M_cal(B')^cal(B)$). Quella che trasforma le vecchie coordinate nelle nuove è la sua inversa.])

#esercizio([Coordinate di $(3, 1)$ nella base $cal(B') = ((1, 1), (1, -1))$, con la matrice di cambio di base.],
  [$M_cal(B')^cal(E) = pm(1, 1; 1, -1)$, inversa $1/2 pm(1, 1; 1, -1)$. $(3, 1)_cal(B') = 1/2 (4, 2)^T = (2, 1)^T$.])

#scaletta((
  [Definizione: matrice rappresentativa di $id$ tra due basi.],
  [Colonne: vecchia base in coordinate nuove.],
  [Uso: $(v)_cal(B') = M (v)_cal(B)$; l’altra direzione è l’inversa.],
  [Esempio delle note.],
  [Endomorfismi: $P^(-1) A P$.],
), seguito: (
  [Matrici simili: A.16.],
))

// ---------------- A.16 ----------------
#domanda("A.16", [Dare la definizione di matrici simili/coniugate e spiegare alcune proprietà comuni a matrici simili. Fornire esempi e controesempi di matrici simili.], breve: [Matrici simili: proprietà],
  tipo: "Definizione", guida: "§15.7, §16", note: "Def. 3.30, Lemma 4.6", tempo: "3 min")

#voce("Temi", [
  - $A tilde B$ se $B = P^(-1) A P$ con $P$ invertibile.
  - Invarianti: rango, determinante, traccia, polinomio caratteristico, autovalori.
  - Controesempio: invarianti diversi $=>$ non simili.
  - Gli invarianti uguali non bastano.
])

#voce("Risposta", [Due matrici quadrate sono simili se una si ottiene dall’altra con $P^(-1) A P$, con $P$ invertibile. Rappresentano lo stesso endomorfismo in due basi diverse, quindi hanno le stesse proprietà intrinseche: stesso rango, stesso determinante per Binet, stessa traccia, stesso polinomio caratteristico. Se un invariante è diverso non sono simili; se gli invarianti coincidono non è detto che lo siano.])

#enunciato[
  *Def. 3.30.* $A, B in cal(M)_KK (n)$ sono simili se esiste $P$ invertibile con $B = P^(-1) A P$. \
  Proprietà: $rg(A) = rg(B)$, $det A = det B$, $tr A = tr B$, $p_A (t) = p_B (t)$ (Lemma 4.6).
]

#voce("Esempio", [
  - Simili: $A = pm(1, 0; 3, 4)$ e $D = pm(1, 0; 0, 4)$, con $P = pm(1, 0; -1, 1)$: $P^(-1) A P = D$.
  - Non simili: $I_2$ e $pm(1, 1; 0, 1)$. Stessi $det$, $tr$, $p(t)$, ma $P^(-1) I P = I$ per ogni $P$.
  - Non simili: $pm(1, 0; 0, 2)$ e $pm(1, 0; 0, 3)$, determinanti $2$ e $3$.
])

#esercizio([$pm(2, 1; 0, 2)$ e $pm(2, 0; 0, 2)$ sono simili?],
  [No: la seconda è $2 I$, simile solo a se stessa. La prima non è $2 I$.])

#scaletta((
  [Definizione: $B = P^(-1) A P$.],
  [Significato: stesso endomorfismo in basi diverse.],
  [Invarianti: rango, $det$, $tr$, polinomio caratteristico.],
  [Esempio con una diagonalizzazione, controesempio $I$ e $pm(1, 1; 0, 1)$.],
), seguito: (
  [Perché la traccia è invariante? $tr(A B) = tr(B A)$.],
  [Il determinante: A.17.],
))

// ---------------- A.17 ----------------
#domanda("A.17", [Spiegare come varia il determinante di una matrice rispetto al coniugio.], breve: [Determinante e coniugio],
  tipo: "Spiegare", guida: "§5, §15.7", note: "Teor. 1.24, Def. 3.30", tempo: "1–2 min")

#voce("Temi", [
  - $det(P^(-1) A P) = det A$: non varia.
  - Dimostrazione con Binet e $det(P^(-1)) = 1 \/ det P$.
  - Conseguenza: il determinante di un endomorfismo è ben definito.
])

#voce("Risposta", [Il determinante non cambia per coniugio. Per Binet $det(P^(-1) A P) = det(P^(-1)) det(A) det(P)$, e $det(P^(-1)) = 1 \/ det(P)$, quindi i due fattori si cancellano. Di conseguenza il determinante di un endomorfismo non dipende dalla base in cui lo scrivo.])

#voce("Dimostrazione", [
  + Binet: $det(P^(-1) A P) = det(P^(-1)) dot det(A) dot det(P)$.
  + Cor. 1.25: $det(P^(-1)) = 1 \/ det(P)$.
  + Quindi $det(P^(-1) A P) = det(A)$.
])

#voce("Esempio", [$A = pm(1, 0; 3, 4)$, $det A = 4$; la sua forma diagonale $D = pm(1, 0; 0, 4)$ ha $det D = 4$.])

#esercizio([$det(A) = 5$ e $B = P^(-1) A^2 P$. Quanto vale $det B$?],
  [$det B = det(A^2) = 5^2 = 25$.])

#scaletta((
  [Risultato: invariante per coniugio.],
  [Binet e determinante dell’inversa.],
  [Conseguenza: $det f$ per un endomorfismo è ben definito.],
  [Esempio numerico.],
), seguito: (
  [Vale lo stesso per traccia e polinomio caratteristico (Lemma 4.6).],
))

// ---------------- A.18 ----------------
#domanda("A.18", [Dare la definizione di matrici simili. Spiegare come si lega tale concetto alla rappresentazione in forma di matrice di un endomorfismo.], breve: [Matrici simili ed endomorfismi],
  tipo: "Definizione", guida: "§15.7", note: "Def. 3.30, Prop. 3.28", tempo: "2 min")

#voce("Temi", [
  - Definizione: vedi A.16.
  - Formula del cambio di base per $f in End(V)$: $M_cal(B')(f) = P^(-1) M_cal(B)(f) P$, $P = M_cal(B')^cal(B) (id)$.
  - Due matrici sono simili $<==>$ rappresentano lo stesso endomorfismo in due basi.
])

#voce("Risposta", [Per un endomorfismo uso la stessa base in partenza e in arrivo. Se cambio base, la matrice cambia secondo $P^(-1) A P$, dove $P$ ha per colonne i vettori della nuova base nelle coordinate vecchie. Quindi tutte le matrici dello stesso endomorfismo sono simili fra loro; viceversa, se $B = P^(-1) A P$, le colonne di $P$ sono una base in cui $L_A$ ha matrice $B$.])

#enunciato[Se $f in End(V)$, $A = M_cal(B)^cal(B) (f)$ e $P = M_cal(B')^cal(B) (id_V)$, allora $M_cal(B')^cal(B') (f) = P^(-1) A P$. Due matrici sono simili se e solo se rappresentano lo stesso endomorfismo rispetto a due basi.]

#voce("Esempio", [$f = L_A$ con $A = pm(1, 0; 3, 4)$ e la base di autovettori $(1, -1), (0, 1)$: $P = pm(1, 0; -1, 1)$ e $P^(-1) A P = pm(1, 0; 0, 4)$. Nella nuova base $f$ allunga solo gli assi.])

#voce("Attenzione", [Per le applicazioni $V -> W$ con basi diverse si usa $Q^(-1) A P$, con due matrici di cambio di base diverse: la similitudine è propria degli endomorfismi.])

#esercizio([Scrivi la matrice di $f(x, y) = (y, x)$ nella base $((1, 1), (1, -1))$.],
  [$f(1, 1) = (1, 1)$, $f(1, -1) = (-1, 1) = -(1, -1)$: matrice $pm(1, 0; 0, -1)$, simile a $pm(0, 1; 1, 0)$.])

#scaletta((
  [Definizione di matrici simili.],
  [Endomorfismo: stessa base in partenza e in arrivo.],
  [Cambio di base: $P^(-1) A P$, colonne di $P$ = nuova base.],
  [Simili $<==>$ stesso endomorfismo in basi diverse.],
  [Esempio: la base di autovettori.],
), seguito: (
  [Scegliere la base migliore: diagonalizzazione (sezione D).],
))
