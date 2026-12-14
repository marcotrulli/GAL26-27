// Esercizi guidati di GAL, parte 2: dal n. 81 al n. 129 (programma del secondo midterm).
// Continua «80 esercizi ragionati per il primo midterm» con lo stesso schema:
// consegna, prima idea, soluzione passo per passo, controllo, regola da ricordare.
// Si compila dalla cartella gal:  typst compile --root . esercizi/esercizi_guidati_parte2.typ
// Tutti i conti sono verificati con sympy (script in esercizi/verifica_parte2.py).
#import "../guida_sorgente/stile.typ": *
#show: stile
#set document(title: "GAL – Esercizi guidati, parte 2 (secondo midterm)")

// Fascia rigata a destra per gli appunti, come nella parte 1.
#set page(
  margin: (left: 2cm, right: 5.2cm, top: 2.6cm, bottom: 2.4cm),
  background: context {
    if counter(page).get().first() > 1 {
      place(top + right, dx: -0.6cm, dy: 2.6cm, block(width: 4cm, height: 100% - 5cm, {
        text(size: 7pt, weight: "bold", fill: rgb("#8a94a3"), tracking: 0.6pt)[APPUNTI / PASSAGGI]
        v(4pt)
        for i in range(44) {
          line(length: 100%, stroke: 0.35pt + rgb("#d9dee6"))
          v(0.5cm - 0.35pt)
        }
      }))
    }
  },
)

#let pm(..x) = math.display(math.mat(delim: "(", ..x))
#let rg = math.op("rg")
#let Span = math.op("Span")
#let Im = math.op("Im")
#let tr = math.op("tr")
#let ma = math.op("m.a.")
#let mg = math.op("m.g.")

#let idea(corpo) = block(width: 100%, breakable: true, above: 0.7em, below: 0.7em, fill: rgb("#eaf4f6"),
  stroke: (left: 2pt + verde), inset: (x: 9pt, y: 6pt))[#text(weight: "bold", fill: verde)[Prima idea.] #corpo]
#let es(n, titolo, consegna, idea-testo, ..passi) = {
  // le righe con matrici alte si allargano invece di sovrapporsi alla riga sopra
  set text(top-edge: "bounds", bottom-edge: "bounds")
  set par(leading: 0.5em, justify: false)
  block(above: 1.4em, below: 0.4em, sticky: true,
    text(size: 11.5pt, weight: "bold", fill: blu)[Esercizio #n. #titolo])
  block(above: 0.4em, below: 0.4em)[*Consegna.* #consegna]
  idea(idea-testo)
  block(above: 0.6em, below: 0.3em, sticky: true, text(weight: "bold")[Soluzione passo per passo])
  enum(..passi.pos())
}
#let controllo(c) = [#text(fill: verde, weight: "bold")[Controllo:] #c]
#let regola(c) = [#text(fill: ocra, weight: "bold")[Regola da ricordare:] #c]
#let errore(c) = [#text(fill: rosso, weight: "bold")[Errore tipico:] #c]
#let ris(x) = box(stroke: 0.6pt + blu, inset: (x: 3pt, y: 2pt), outset: (y: 1pt), x)

#parte("GAL • Esercizi guidati, parte 2", "Secondo midterm")

// ---------- Copertina ----------
#page(header: none, footer: none, margin: (x: 2.2cm, y: 2.4cm))[
  #v(2cm)
  #text(size: 9pt, weight: "bold", fill: verde, tracking: 0.5pt)[ESERCIZIARIO GUIDATO • GAL 2026/27 • PARTE 2]
  #v(1.2cm)
  #text(size: 30pt, weight: "bold", fill: blu)[Esercizi 81–129]
  #v(0.2cm)
  #text(size: 14pt)[Il programma del secondo midterm, passo per passo]
  #v(1.2cm)
  #riquadro("semplici", titolo: "Come usarlo")[
    È il seguito di _80 esercizi ragionati per il primo midterm_: la numerazione continua da 81. Ogni esercizio ha
    - una *consegna*;
    - una *prima idea*, che insegna a riconoscere il metodo prima di fare conti;
    - lo *svolgimento numerato*, un *controllo* e una *regola da ricordare*.
    La fascia rigata a destra serve per annotare passaggi, errori o un secondo procedimento.
  ]
  #v(0.6cm)
  *Argomenti:* sottospazi affini (2.7); applicazioni lineari, matrice rappresentativa e cambio di base (cap. 3); autovalori e diagonalizzazione (cap. 4); prodotti scalari, Gram-Schmidt, proiezioni, prodotto vettoriale, distanze, matrici ortogonali, teorema spettrale e forme quadratiche (cap. 5); quadriche a centro (cap. 6). Gli esercizi 126–129 sono dimostrazioni brevi prese dalla lista delle domande per l'orale.

  *Convenzioni delle note:* il polinomio caratteristico è $p_A (t) = det(t I - A)$; una quadrica si scrive $x^T A x + 2 b^T x + c = 0$; la segnatura è la terna $(r, s, t)$ con $r$ autovalori positivi, $s$ negativi, $t$ nulli.
  #v(1fr)
  #line(length: 100%, stroke: 0.5pt)
  #set text(size: 8pt)
  Fonti: note del corso (D. Frapporti, versione del 13 dicembre 2026), temi d'esame 2025/26 e lista di possibili domande per l'orale. Gli esercizi sono originali, costruiti per mettere in evidenza un metodo; non sono riproduzioni delle soluzioni ufficiali. Ogni risultato numerico è stato verificato con sympy.
]

#outline(title: [Indice], depth: 1, indent: auto)
#pagebreak()

= La procedura del secondo midterm

#riquadro("metodo", titolo: "Quattro domande da farsi sempre")[
  + *Che oggetto ho?* Un endomorfismo $V -> V$ (allora autovalori), una mappa $V -> W$ (allora nucleo e immagine), una matrice simmetrica (allora teorema spettrale, forme quadratiche, quadriche).
  + *In che base lavoro?* La matrice dipende dalla base: $M_C^B (f)$ ha come colonne le coordinate in $C$ delle immagini dei vettori di $B$.
  + *Quale numero decide?* Il rango (nucleo e immagine), il polinomio caratteristico (autovalori), le molteplicità (diagonalizzabilità), i segni degli autovalori (segnatura).
  + *Come controllo?* $A v = lambda v$ sugli autovettori trovati; $P^T P = I$ per le matrici ortogonali; $P^2 = P$ per le proiezioni; il centro deve annullare la parte lineare.
]
#riquadro("esame", titolo: "Segnali d'allarme")[
  - Un autovettore non è mai il vettore nullo; un autospazio ha sempre dimensione almeno 1.
  - $1 <= mg(lambda) <= ma(lambda)$. Se un autovalore è semplice, non serve controllare nulla.
  - Una matrice reale simmetrica è *sempre* diagonalizzabile, anche con autovalori ripetuti.
  - Gram-Schmidt dà vettori ortogonali; per l'ortonormalità bisogna ancora dividere per la norma.
]

// =====================================================================
= Sottospazi affini (note §2.7)

#es("81", "Retta e tre piani", [
  Sia $r$ la retta per $A = (1, 0, 2)$ e $B = (3, 1, 1)$. Stabilisci la posizione di $r$ rispetto ai piani $pi_1: x - y + z = 3$, $pi_2: x + y + z = 1$, $pi_3: x - y + z = 0$.
], [Scrivi $r$ in forma parametrica e sostituisci nella cartesiana del piano: ottieni un'equazione in $s$. Tre esiti possibili: identità (contenuta), una soluzione (incidente), nessuna soluzione (parallela e disgiunta).],
  [*Direzione e parametrica.* $B - A = (2, 1, -1)$, quindi $r: (x, y, z) = (1 + 2s, s, 2 - s)$.],
  [*Piano $pi_1$.* $(1 + 2s) - s + (2 - s) = 3$ diventa $3 = 3$, vero per ogni $s$: #ris[$r subset pi_1$].],
  [*Piano $pi_2$.* $(1 + 2s) + s + (2 - s) = 3 + 2s = 1$ dà $s = -1$: #ris[$r inter pi_2 = {(-1, -1, 3)}$].],
  [*Piano $pi_3$.* Il primo membro vale sempre $3$, mai $0$: #ris[$r$ è parallela a $pi_3$ e disgiunta].],
  controllo[la direzione $(2, 1, -1)$ è ortogonale al vettore normale $(1, -1, 1)$ di $pi_1$ e $pi_3$: $2 - 1 - 1 = 0$. Per questo con quei due piani non c'è un solo punto di intersezione.],
  regola[retta parametrica dentro piano cartesiano: il coefficiente di $s$ dice se c'è un'unica intersezione (coefficiente $!= 0$) o no.],
)

#es("82", "Rette sghembe", [
  Siano $r: (1, 0, 2) + s (2, 1, -1)$ e $r': (0, 1, 0) + u (1, 0, 1)$. Stabilisci la loro posizione reciproca.
], [Due rette in $RR^3$ sono parallele, incidenti o sghembe. Prima guarda le direzioni, poi cerca un punto comune.],
  [*Direzioni.* $(2, 1, -1)$ e $(1, 0, 1)$ non sono proporzionali (la seconda componente è $1$ contro $0$): le rette non sono parallele.],
  [*Punto comune?* Uguaglio le coordinate: $1 + 2s = u$, $s = 1$, $2 - s = u$.],
  [*Risolvo.* Dalla seconda $s = 1$; dalla terza $u = 1$; la prima diventa $3 = 1$, falso.],
  [*Conclusione.* Non parallele e senza punti comuni: #ris[$r$ e $r'$ sono sghembe].],
  controllo[le rette sghembe non stanno in un piano comune. Infatti il vettore $(0, 1, 0) - (1, 0, 2) = (-1, 1, -2)$ non è combinazione delle due direzioni (lo rivedrai nell'esercizio 112: il prodotto misto vale $-2 != 0$).],
  regola[in $RR^3$ «non parallele» non vuol dire «incidenti»: va sempre risolto il sistema.],
)

#es("83", "Soluzioni come sottospazio affine", [
  Descrivi l'insieme delle soluzioni di $x + y - z = 2$, $2x + y + z = 3$ come $p + ker A$ e dinne la dimensione.
], [Teorema di struttura: soluzioni $=$ una soluzione particolare $+$ tutte le soluzioni dell'omogeneo. È un sottospazio affine con giacitura $ker A$.],
  [*Gauss.* $R_2 -> R_2 - 2 R_1$ dà $-y + 3z = -1$, cioè $y = 1 + 3z$; poi $x = 2 - y + z = 1 - 2z$.],
  [*Soluzione generale.* $(x, y, z) = (1, 1, 0) + z (-2, 3, 1)$.],
  [*Lettura.* $p = (1, 1, 0)$ e #ris[$ker A = Span((-2, 3, 1))$]: è una retta affine, di dimensione $1 = 3 - rg A$.],
  controllo[$p$: $1 + 1 - 0 = 2$ e $2 + 1 + 0 = 3$. Direzione: $-2 + 3 - 1 = 0$ e $-4 + 3 + 1 = 0$.],
  regola[un insieme di soluzioni con termine noto $b != 0$ non contiene l'origine: è affine, non un sottospazio vettoriale.],
)

// =====================================================================
= Applicazioni lineari (note cap. 3)

#es("84", "È lineare?", [
  Quali tra $f(x, y) = (x + y, x y)$, $g(x, y) = (x - 2y, 3x, 0)$, $h(x, y) = (x + 1, y)$ sono lineari?
], [Prima il test veloce $f(0) = 0$, che però è solo necessario. Poi cerca termini non di primo grado: prodotti, potenze, costanti.],
  [*$h$.* $h(0, 0) = (1, 0) != 0$: #ris[$h$ non è lineare].],
  [*$f$.* $f(0) = 0$, ma il termine $x y$ è di secondo grado. Controesempio: $f(2 dot (1, 1)) = (4, 4)$ mentre $2 f(1, 1) = (4, 2)$. #ris[$f$ non è lineare].],
  [*$g$.* Ogni componente è combinazione lineare di $x, y$: $g(v) = pm(1, -2; 3, 0; 0, 0) v$. #ris[$g$ è lineare].],
  controllo[una mappa della forma $v |-> A v$ è sempre lineare: $A(lambda u + mu v) = lambda A u + mu A v$.],
  regola[per dire «no» basta un controesempio numerico; per dire «sì» serve scrivere la matrice o verificare la definizione in generale.],
)

#es("85", "Nucleo, immagine e nullità più rango", [
  Sia $f: RR^3 -> RR^3$, $f(x, y, z) = (x + y, y + z, x + 2y + z)$. Trova basi di $ker f$ e $Im f$ e un'equazione cartesiana di $Im f$.
], [Scrivi la matrice: le colonne sono $f(e_1), f(e_2), f(e_3)$. Il nucleo si trova risolvendo $A x = 0$, l'immagine leggendo le colonne pivot della matrice *originale*.],
  [*Matrice.* $A = pm(1, 1, 0; 0, 1, 1; 1, 2, 1)$. La terza riga è la somma delle prime due, quindi $rg A = 2$.],
  [*Nucleo.* $x + y = 0$ e $y + z = 0$: $y = -x$, $z = x$. #ris[$ker f = Span((1, -1, 1))$], dimensione 1.],
  [*Immagine.* Le prime due colonne $(1, 0, 1)$ e $(1, 1, 2)$ sono indipendenti: #ris[$Im f = Span((1, 0, 1), (1, 1, 2))$].],
  [*Cartesiana.* Ogni vettore immagine soddisfa $w_3 = w_1 + w_2$ (riga 3 $=$ riga 1 $+$ riga 2): #ris[$Im f: w_1 + w_2 - w_3 = 0$].],
  controllo[nullità più rango: $1 + 2 = 3 = dim RR^3$. E $f(1, -1, 1) = (0, 0, 0)$.],
  regola[una relazione tra le *righe* di $A$ dà un'equazione cartesiana dell'immagine.],
)

#es("86", "Iniettività con un parametro", [
  Sia $f_k: RR^3 -> RR^3$ con matrice $A_k = pm(1, 0, k; 0, 1, 1; k, 1, 2)$. Per quali $k$ è iniettiva? Per i $k$ esclusi trova il nucleo.
], [Per un endomorfismo di $RR^n$: iniettiva $<=>$ suriettiva $<=>$ $det != 0$. Il determinante dà subito i valori critici.],
  [*Determinante* (sviluppo sulla prima riga). $det A_k = 1 dot (2 - 1) - 0 + k (0 - k) = 1 - k^2$.],
  [*Valori critici.* $1 - k^2 = 0 <=> k = plus.minus 1$. Quindi #ris[$f_k$ è biettiva per $k != plus.minus 1$].],
  [*$k = 1$.* $x + z = 0$, $y + z = 0$: #ris[$ker f_1 = Span((-1, -1, 1))$].],
  [*$k = -1$.* $x - z = 0$, $y + z = 0$: #ris[$ker f_(-1) = Span((1, -1, 1))$].],
  controllo[$A_1 (-1, -1, 1)^T = (-1 + 1, -1 + 1, -1 - 1 + 2) = (0, 0, 0)$.],
  regola[per i valori critici il rango scende (qui a 2), quindi $dim ker = 3 - 2 = 1$: un solo vettore di base, non di più.],
)

#es("87", "Interpolazione: dalla base alla matrice canonica", [
  Sia $f: RR^2 -> RR^2$ lineare con $f(1, 1) = (3, 1)$ e $f(1, -1) = (1, -1)$. Trova la matrice canonica di $f$ e $f(2, 5)$.
], [Una mappa lineare è determinata dai valori su una base. Per la matrice canonica servono $f(e_1)$ e $f(e_2)$: scrivi $e_1$, $e_2$ come combinazioni di $(1, 1)$ e $(1, -1)$.],
  [*Coordinate.* $e_1 = 1/2 (1, 1) + 1/2 (1, -1)$ ed $e_2 = 1/2 (1, 1) - 1/2 (1, -1)$.],
  [*Immagini.* $f(e_1) = 1/2 (3, 1) + 1/2 (1, -1) = (2, 0)$; $f(e_2) = 1/2 (3, 1) - 1/2 (1, -1) = (1, 1)$.],
  [*Matrice.* #ris[$A = pm(2, 1; 0, 1)$], quindi $f(x, y) = (2x + y, y)$ e #ris[$f(2, 5) = (9, 5)$].],
  controllo[$A (1, 1)^T = (3, 1)$ e $A (1, -1)^T = (1, -1)$. Con le matrici: $A = W B^(-1)$, dove $B$ ha colonne $(1, 1), (1, -1)$ e $W$ le immagini.],
  errore[mettere $f(1, 1)$ e $f(1, -1)$ come colonne di $A$. Le colonne della matrice canonica sono le immagini di $e_1$ ed $e_2$, non di una base qualsiasi.],
)

#es("88", "Esiste una mappa lineare così?", [
  Esiste $f: RR^2 -> RR^2$ lineare con $f(1, 2) = (1, 0)$ e $f(2, 4) = (2, 1)$? E con $f(1, 2) = (1, 0)$ e $f(0, 1) = (0, 1)$?
], [Se i vettori di partenza sono dipendenti, le immagini devono rispettare la stessa relazione. Se formano una base, la mappa esiste ed è unica.],
  [*Primo caso.* $(2, 4) = 2 (1, 2)$, quindi per linearità $f(2, 4) = 2 f(1, 2) = (2, 0) != (2, 1)$: #ris[non esiste].],
  [*Secondo caso.* $(1, 2)$ e $(0, 1)$ sono indipendenti, quindi formano una base di $RR^2$: #ris[esiste ed è unica].],
  [*La matrice.* $e_1 = (1, 2) - 2 (0, 1)$, quindi $f(e_1) = (1, 0) - 2 (0, 1) = (1, -2)$; $f(e_2) = (0, 1)$. $A = pm(1, 0; -2, 1)$.],
  controllo[$A (1, 2)^T = (1, -2 + 2) = (1, 0)$.],
  regola[condizioni su vettori dipendenti: verifica la coerenza. Condizioni su una base: esistenza e unicità garantite (teorema di interpolazione).],
)

#es("89", "Matrice rappresentativa in basi non canoniche", [
  Sia $f: RR^3 -> RR^2$, $f(x, y, z) = (x + y, y - z)$, con $B = ((1, 0, 0), (1, 1, 0), (1, 1, 1))$ e $C = ((1, 1), (0, 1))$. Calcola $M_C^B (f)$.
], [Colonna $j$ = coordinate in $C$ di $f(b_j)$. Tre immagini, poi tre sistemi piccoli. Le coordinate in $C$ di $(a, b)$ sono $(a, b - a)$.],
  [*Immagini.* $f(1, 0, 0) = (1, 0)$, $f(1, 1, 0) = (2, 1)$, $f(1, 1, 1) = (2, 0)$.],
  [*Coordinate in $C$.* $(1, 0) = 1 (1, 1) - 1 (0, 1)$; $(2, 1) = 2 (1, 1) - 1 (0, 1)$; $(2, 0) = 2 (1, 1) - 2 (0, 1)$.],
  [*Matrice.* #ris[$M_C^B (f) = pm(1, 2, 2; -1, -1, -2)$].],
  controllo[con le matrici: $M_C^B (f) = C^(-1) A B$, con $A = pm(1, 1, 0; 0, 1, -1)$ canonica. Il rango è 2, come quello di $A$: il cambio di base non cambia il rango.],
  regola[«in base $C$» riguarda solo l'arrivo; «da base $B$» riguarda solo i vettori che metti dentro $f$.],
)

#es("90", "Cambio di base che diagonalizza", [
  Sia $f$ con matrice canonica $A = pm(4, -2; 1, 1)$ e sia $B = ((2, 1), (1, 1))$. Calcola $M_B (f)$.
], [$M_B (f) = P^(-1) A P$, dove $P$ ha come colonne i vettori di $B$. Prima di invertire, prova a calcolare $A b_1$ e $A b_2$: magari sono multipli.],
  [*Immagini.* $A (2, 1)^T = (8 - 2, 2 + 1) = (6, 3) = 3 (2, 1)$; $A (1, 1)^T = (2, 2) = 2 (1, 1)$.],
  [*Coordinate.* $f(b_1) = 3 b_1 + 0 b_2$ e $f(b_2) = 0 b_1 + 2 b_2$.],
  [*Matrice.* #ris[$M_B (f) = pm(3, 0; 0, 2)$].],
  controllo[traccia e determinante non cambiano: $tr A = 5 = 3 + 2$ e $det A = 4 + 2 = 6 = 3 dot 2$.],
  regola[se i vettori di base sono autovettori, la matrice nella nuova base è diagonale. È il cuore della diagonalizzazione.],
)

#es("91", "La derivata sui polinomi", [
  Sia $D: RR[x]_(<= 2) -> RR[x]_(<= 2)$, $D(p) = p'$. Scrivi la matrice nella base $(1, x, x^2)$, trova nucleo e immagine e stabilisci se $D$ è diagonalizzabile.
], [Un polinomio diventa il vettore delle sue coordinate. Colonna $j$ = coordinate di $D$ applicata al $j$-esimo vettore di base.],
  [*Immagini.* $D(1) = 0$, $D(x) = 1$, $D(x^2) = 2x$. Quindi $M = pm(0, 1, 0; 0, 0, 2; 0, 0, 0)$.],
  [*Nucleo e immagine.* $rg M = 2$. #ris[$ker D = Span(1)$] (le costanti) e #ris[$Im D = Span(1, x) = RR[x]_(<= 1)$].],
  [*Autovalori.* $M$ è triangolare: $p_M (t) = t^3$, unico autovalore $0$ con $ma(0) = 3$.],
  [*Diagonalizzabile?* $mg(0) = dim ker D = 1 < 3$: #ris[non diagonalizzabile].],
  controllo[$1 + 2 = 3 = dim RR[x]_(<= 2)$. E se fosse diagonalizzabile con unico autovalore 0 sarebbe la mappa nulla, mentre $D(x) = 1 != 0$.],
  regola[matrice triangolare: gli autovalori sono sulla diagonale, ma la diagonalizzabilità va controllata con le molteplicità geometriche.],
)

#es("92", "Una mappa sulle matrici", [
  Sia $f: M_2 (RR) -> M_2 (RR)$, $f(X) = X + X^T$. Trova nucleo e immagine e verifica nullità più rango.
], [Lavora direttamente con $X = pm(a, b; c, d)$: $f(X) = pm(2a, b + c; b + c, 2d)$.],
  [*Nucleo.* $2a = 0$, $b + c = 0$, $2d = 0$: $X = pm(0, b; -b, 0)$. #ris[$ker f = Span(pm(0, 1; -1, 0))$], le antisimmetriche, dimensione 1.],
  [*Immagine.* $f(X)$ è sempre simmetrica, e ogni simmetrica $S$ si ottiene: $f(S slash 2) = S$. #ris[$Im f = $ matrici simmetriche], dimensione 3.],
  controllo[$1 + 3 = 4 = dim M_2 (RR)$.],
  regola[nelle mappe tra spazi di matrici o polinomi, cerca prima la proprietà che le immagini hanno (qui: simmetria), poi verifica che le ottieni tutte.],
)

// =====================================================================
= Autovalori e diagonalizzazione (note cap. 4)

#es("93", "Autovalori di una 2 × 2", [
  Trova autovalori e autovettori di $A = pm(1, 2; 3, 2)$.
], [Per una $2 times 2$: $p_A (t) = t^2 - (tr A) t + det A$. Poi, per ogni $lambda$, risolvi $(A - lambda I) v = 0$.],
  [*Polinomio.* $tr A = 3$, $det A = 2 - 6 = -4$: $p_A (t) = t^2 - 3t - 4 = (t - 4)(t + 1)$.],
  [*$lambda = 4$.* $A - 4I = pm(-3, 2; 3, -2)$: $-3x + 2y = 0$, #ris[$V_4 = Span((2, 3))$].],
  [*$lambda = -1$.* $A + I = pm(2, 2; 3, 3)$: $x + y = 0$, #ris[$V_(-1) = Span((1, -1))$].],
  controllo[$A (2, 3)^T = (8, 12) = 4 (2, 3)$ e $A (1, -1)^T = (-1, 1)$.],
  regola[$A - lambda I$ deve avere determinante zero: se Gauss ti dà solo la soluzione nulla, hai sbagliato $lambda$.],
)

#es("94", "Diagonalizzare una 3 × 3", [
  Diagonalizza $A = pm(4, 0, 1; 2, 3, 2; 1, 0, 4)$: trova $P$ invertibile e $D$ diagonale con $P^(-1) A P = D$.
], [La seconda colonna ha un solo elemento non nullo, sulla diagonale: sviluppa il determinante lungo quella colonna.],
  [*Polinomio.* Lungo la colonna 2: $p_A (t) = (t - 3) [(t - 4)^2 - 1] = (t - 3)^2 (t - 5)$.],
  [*$lambda = 3$, $ma = 2$.* $A - 3I = pm(1, 0, 1; 2, 0, 2; 1, 0, 1)$ ha rango 1, quindi $mg(3) = 2$. Base: $(0, 1, 0)$, $(1, 0, -1)$.],
  [*$lambda = 5$.* $A - 5I = pm(-1, 0, 1; 2, -2, 2; 1, 0, -1)$: $x = z$, $y = 2x$. Base: $(1, 2, 1)$.],
  [*Risultato.* #ris[$P = pm(0, 1, 1; 1, 0, 2; 0, -1, 1)$, $D = "diag"(3, 3, 5)$].],
  controllo[$A (1, 2, 1)^T = (5, 10, 5)$. E $tr A = 11 = 3 + 3 + 5$.],
  regola[l'ordine delle colonne di $P$ deve essere lo stesso degli autovalori in $D$.],
)

#es("95", "Quando non si diagonalizza", [
  Stabilisci se $A = pm(2, 1, 1; 1, 2, 1; 0, 0, 3)$ è diagonalizzabile.
], [Serve controllare solo gli autovalori multipli: per quelli semplici $mg = ma = 1$ sempre.],
  [*Polinomio.* Lungo la riga 3: $p_A (t) = (t - 3) [(t - 2)^2 - 1] = (t - 3)^2 (t - 1)$.],
  [*Autovalore semplice.* $lambda = 1$: nessun controllo necessario.],
  [*Autovalore doppio.* $A - 3I = pm(-1, 1, 1; 1, -1, 1; 0, 0, 0)$. Le prime due righe sono indipendenti: $rg = 2$, quindi $mg(3) = 3 - 2 = 1$.],
  [*Conclusione.* $mg(3) = 1 < 2 = ma(3)$: #ris[$A$ non è diagonalizzabile].],
  controllo[$V_3 = Span((1, 1, 0))$: risolvendo $-x + y + z = 0$, $x - y + z = 0$ si ottiene $z = 0$, $x = y$. Un solo vettore.],
  errore[concludere «non diagonalizzabile» solo perché c'è un autovalore doppio. Conta solo il confronto tra $mg$ e $ma$ (vedi l'esercizio 94).],
)

#es("96", "Diagonalizzabilità al variare di k", [
  Per quali $k in RR$ è diagonalizzabile $A_k = pm(1, 1, 0; 0, k, 0; 0, 0, 2)$?
], [Triangolare: autovalori $1, k, 2$. Se sono distinti è diagonalizzabile. I casi da studiare a parte sono quelli in cui $k$ coincide con 1 o con 2.],
  [*Caso generale.* Per $k != 1, 2$ gli autovalori sono distinti: #ris[diagonalizzabile].],
  [*$k = 1$.* Autovalore 1 doppio. $A_1 - I = pm(0, 1, 0; 0, 0, 0; 0, 0, 1)$ ha rango 2: $mg(1) = 1 < 2$. #ris[Non diagonalizzabile].],
  [*$k = 2$.* Autovalore 2 doppio. $A_2 - 2I = pm(-1, 1, 0; 0, 0, 0; 0, 0, 0)$ ha rango 1: $mg(2) = 2$. #ris[Diagonalizzabile].],
  [*Risposta.* #ris[$A_k$ è diagonalizzabile se e solo se $k != 1$].],
  controllo[per $k = 2$ gli autovettori di 2 sono $(1, 1, 0)$ e $(0, 0, 1)$, e quello di 1 è $(1, 0, 0)$: tre vettori indipendenti.],
  regola[con un parametro: prima il caso «tutti distinti», poi un sottocaso per ogni coincidenza.],
)

#es("97", "Nessun autovalore reale", [
  Mostra che la rotazione di $pi slash 2$, $R = pm(0, -1; 1, 0)$, non ha autovalori reali. Che cosa significa geometricamente?
], [Un autovettore reale è una direzione che la mappa non cambia. Una rotazione di $90 degree$ cambia tutte le direzioni.],
  [*Polinomio.* $p_R (t) = t^2 - 0 dot t + 1 = t^2 + 1$.],
  [*Radici.* $t^2 + 1$ non ha radici reali, quindi #ris[$R$ non ha autovalori reali] e non è diagonalizzabile su $RR$.],
  [*Geometria.* Ogni vettore non nullo $v$ viene ruotato di $90 degree$, quindi $R v$ non è mai multiplo di $v$.],
  controllo[su $CC$ gli autovalori sono $plus.minus i$. Il campo conta.],
  regola[in un esercizio su $RR$, se il discriminante è negativo la matrice non è diagonalizzabile, senza altri conti.],
)

#es("98", "Potenze con la diagonalizzazione", [
  Sia $A = pm(1, 2; 2, 1)$. Trova una formula per $A^n$.
], [Se $A = P D P^(-1)$ allora $A^n = P D^n P^(-1)$, e $D^n$ si calcola elevando la diagonale.],
  [*Autovalori.* $p_A (t) = t^2 - 2t - 3 = (t - 3)(t + 1)$. Autovettori: $(1, 1)$ per 3, $(1, -1)$ per $-1$.],
  [*Matrici.* $P = pm(1, 1; 1, -1)$, $P^(-1) = 1/2 pm(1, 1; 1, -1)$, $D^n = "diag"(3^n, (-1)^n)$.],
  [*Prodotto.* #ris[$A^n = 1/2 pm(3^n + (-1)^n, 3^n - (-1)^n; 3^n - (-1)^n, 3^n + (-1)^n)$].],
  controllo[$n = 1$: $1/2 pm(2, 4; 4, 2) = A$. Per $n = 3$ la formula dà $pm(13, 14; 14, 13)$, uguale ad $A dot A dot A$.],
  regola[controlla sempre una formula per $A^n$ con $n = 1$ e $n = 0$ (deve dare $I$).],
)

#es("99", "Simili o no?", [
  (a) $pm(2, 1; 0, 2)$ e $pm(2, 0; 0, 2)$ sono simili? (b) $pm(1, 1; 0, 3)$ e $pm(3, 0; 2, 1)$ sono simili?
], [Stesso polinomio caratteristico è necessario ma non basta. Se entrambe sono diagonalizzabili con gli stessi autovalori, sono simili alla stessa diagonale.],
  [*(a)* Stesso polinomio $(t - 2)^2$. Ma $2I$ è simile solo a sé stessa: $P^(-1) (2I) P = 2I$. Poiché $pm(2, 1; 0, 2) != 2I$, #ris[non sono simili].],
  [*(b)* Entrambe triangolari con autovalori distinti $1, 3$: entrambe diagonalizzabili e simili a $"diag"(1, 3)$. #ris[Sono simili] (la similitudine è transitiva).],
  controllo[in (a) la prima ha $mg(2) = 1$, la seconda $mg(2) = 2$: matrici simili hanno le stesse molteplicità geometriche.],
  regola[invarianti per similitudine: polinomio caratteristico, traccia, determinante, rango, molteplicità geometriche.],
)

#es("100", "Costruire una matrice dagli autovettori", [
  Trova la matrice $A$ con $A (1, 1)^T = 2 (1, 1)^T$ e $A (1, 2)^T = -(1, 2)^T$.
], [È il percorso al contrario: conosci $P$ e $D$, calcola $A = P D P^(-1)$.],
  [*Dati.* $P = pm(1, 1; 1, 2)$, $D = "diag"(2, -1)$, $det P = 1$, $P^(-1) = pm(2, -1; -1, 1)$.],
  [*$P D$.* $pm(2, -1; 2, -2)$.],
  [*Prodotto.* $A = pm(2, -1; 2, -2) pm(2, -1; -1, 1) = $ #ris[$pm(5, -3; 6, -4)$].],
  controllo[$A (1, 1)^T = (2, 2)$ e $A (1, 2)^T = (-1, -2)$. $tr A = 1 = 2 + (-1)$.],
  regola[$A = P D P^(-1)$, non $P^(-1) D P$: le colonne di $P$ sono gli autovettori.],
)

#es("101", "La trasposta come endomorfismo", [
  Sia $T: M_2 (RR) -> M_2 (RR)$, $T(X) = X^T$. Trova autovalori e autospazi. $T$ è diagonalizzabile?
], [$T(T(X)) = X$, quindi se $T(X) = lambda X$ allora $X = lambda^2 X$ e $lambda = plus.minus 1$.],
  [*$lambda = 1$.* $X^T = X$: le matrici simmetriche, #ris[$V_1$ di dimensione 3] (base $E_(11), E_(22), E_(12) + E_(21)$).],
  [*$lambda = -1$.* $X^T = -X$: le antisimmetriche, #ris[$V_(-1) = Span(E_(12) - E_(21))$].],
  [*Diagonalizzabile.* $3 + 1 = 4 = dim M_2 (RR)$: #ris[sì].],
  controllo[nella base canonica la matrice di $T$ scambia le coordinate 2 e 3: $p(t) = (t - 1)^3 (t + 1)$.],
  regola[se $f^2 = "id"$, gli unici autovalori possibili sono $plus.minus 1$. Lo stesso ragionamento vale per $f^2 = f$ (autovalori 0 e 1).],
)

#es("102", "Matrice compagna", [
  Scrivi la matrice compagna $C$ di $p(t) = t^3 - 6t^2 + 11t - 6$, verifica che $p_C = p$ e trova un autovettore per ogni autovalore.
], [Note, Def. 4.16: uni sotto la diagonale, ultima colonna $(-a_0, -a_1, -a_2)$. Le radici di $p$ si trovano provando i divisori di 6.],
  [*Matrice.* $a_0 = -6$, $a_1 = 11$, $a_2 = -6$: $C = pm(0, 0, 6; 1, 0, -11; 0, 1, 6)$.],
  [*Radici.* $p(1) = 0$, poi Ruffini: $p(t) = (t - 1)(t - 2)(t - 3)$. Tre autovalori distinti: #ris[$C$ è diagonalizzabile].],
  [*Autovettori.* $(C - lambda I) v = 0$ dà #ris[$(6, -5, 1)$ per 1, $(3, -4, 1)$ per 2, $(2, -3, 1)$ per 3].],
  controllo[$C (6, -5, 1)^T = (0 + 0 + 6, 6 + 0 - 11, -5 + 6) = (6, -5, 1)$, quindi è autovettore di 1.],
  regola[ogni polinomio monico è il polinomio caratteristico di qualche matrice: la sua compagna (Prop. 4.17).],
)

// =====================================================================
= Prodotti scalari e ortogonalità (note §5.1–5.4)

#es("103", "Quando è un prodotto scalare?", [
  Per quali $k$ la forma $chevron.l v, w chevron.r = v^T pm(1, 1; 1, k) w$ è un prodotto scalare su $RR^2$?
], [Serve una matrice simmetrica e definita positiva. Per una $2 times 2$ simmetrica: $a_(11) > 0$ e $det > 0$.],
  [*Simmetria.* La matrice è simmetrica per ogni $k$.],
  [*Positività.* $a_(11) = 1 > 0$ e $det = k - 1$.],
  [*Risposta.* #ris[prodotto scalare se e solo se $k > 1$].],
  controllo[per $k = 1$: $v = (1, -1)$ dà $chevron.l v, v chevron.r = 1 - 2 + 1 = 0$ con $v != 0$, quindi non è definita positiva.],
  regola[per escludere un valore di confine cerca un $v != 0$ con $chevron.l v, v chevron.r <= 0$.],
)

#es("104", "Norme, angolo, distanza", [
  In $RR^3$ standard, con $v = (1, 1, 0)$ e $w = (1, 0, 1)$, calcola $norm(v)$, $norm(w)$, l'angolo tra $v$ e $w$ e $d(v, w)$.
], [$cos theta = chevron.l v, w chevron.r slash (norm(v) norm(w))$; la distanza è la norma della differenza.],
  [*Norme.* $norm(v) = norm(w) = sqrt(2)$.],
  [*Angolo.* $chevron.l v, w chevron.r = 1$, quindi $cos theta = 1 slash 2$ e #ris[$theta = pi slash 3$].],
  [*Distanza.* $v - w = (0, 1, -1)$, #ris[$d(v, w) = sqrt(2)$].],
  controllo[i lati $norm(v), norm(w), d(v, w)$ sono tutti $sqrt(2)$: triangolo equilatero, angoli di $60 degree$.],
  regola[l'angolo tra vettori sta in $[0, pi]$: dal coseno si ricava senza ambiguità.],
)

#es("105", "Gram-Schmidt in R⁴", [
  Trova una base ortonormale di $W = Span((1, 1, 0, 0), (1, 0, 1, 0), (0, 1, 1, 1))$.
], [$u_k = v_k - sum_(j < k) (chevron.l v_k, u_j chevron.r) / (chevron.l u_j, u_j chevron.r) u_j$. Normalizza solo alla fine: le frazioni restano più semplici.],
  [*$u_1$.* $u_1 = (1, 1, 0, 0)$, $norm(u_1)^2 = 2$.],
  [*$u_2$.* $chevron.l v_2, u_1 chevron.r = 1$, quindi $u_2 = (1, 0, 1, 0) - 1/2 (1, 1, 0, 0) = (1/2, -1/2, 1, 0)$; uso $2 u_2 = (1, -1, 2, 0)$, con norma al quadrato 6.],
  [*$u_3$.* $chevron.l v_3, u_1 chevron.r = 1$ e $chevron.l v_3, (1, -1, 2, 0) chevron.r = 1$: $u_3 = (0, 1, 1, 1) - 1/2 (1, 1, 0, 0) - 1/6 (1, -1, 2, 0) = (-2/3, 2/3, 2/3, 1)$. Uso $(-2, 2, 2, 3)$, con norma al quadrato 21.],
  [*Base ortonormale.* #ris[$1/sqrt(2) (1, 1, 0, 0)$, $1/sqrt(6) (1, -1, 2, 0)$, $1/sqrt(21) (-2, 2, 2, 3)$].],
  controllo[prodotti a due a due: $1 - 1 = 0$; $-2 + 2 = 0$; $-2 - 2 + 4 = 0$.],
  regola[moltiplicare un $u_k$ per una costante non nulla non rovina l'ortogonalità: usalo per togliere le frazioni.],
)

#es("106", "Complemento ortogonale da una cartesiana", [
  Sia $W = {x in RR^4 : x_1 + x_2 + x_3 + x_4 = 0, x_1 - x_4 = 0}$. Trova basi di $W$ e $W^perp$.
], [Le righe di un sistema cartesiano sono vettori ortogonali a $W$. Se sono indipendenti, sono già una base di $W^perp$.],
  [*$W^perp$.* $(1, 1, 1, 1)$ e $(1, 0, 0, -1)$ sono indipendenti: #ris[$W^perp = Span((1, 1, 1, 1), (1, 0, 0, -1))$].],
  [*$W$.* Dalla seconda $x_4 = x_1$, dalla prima $x_2 = -2x_1 - x_3$. #ris[$W = Span((0, -1, 1, 0), (1, -2, 0, 1))$].],
  controllo[$dim W + dim W^perp = 2 + 2 = 4$, e ogni vettore di $W$ ha prodotto nullo con le due righe.],
  regola[da cartesiana a $W^perp$: leggi i coefficienti. Da parametrica a $W^perp$: risolvi un sistema con i generatori come righe.],
)

#es("107", "Proiezione e distanza da un piano", [
  Sia $W: x + y + z = 0$ in $RR^3$ e $v = (1, 2, 3)$. Scrivi $v = w + w'$ con $w in W$, $w' in W^perp$, e calcola $d(v, W)$.
], [$W^perp$ è una retta, generata da $n = (1, 1, 1)$: proiettare su una retta è un solo prodotto scalare. Poi $w = v - w'$.],
  [*Proiezione su $W^perp$.* $w' = (chevron.l v, n chevron.r) / (chevron.l n, n chevron.r) n = 6/3 (1, 1, 1) = (2, 2, 2)$.],
  [*Proiezione su $W$.* $w = v - w' = (-1, 0, 1)$.],
  [*Risultato.* #ris[$v = (-1, 0, 1) + (2, 2, 2)$] e #ris[$d(v, W) = norm(w') = 2 sqrt(3)$].],
  controllo[$w in W$: $-1 + 0 + 1 = 0$. E $chevron.l w, w' chevron.r = -2 + 0 + 2 = 0$.],
  regola[proietta sul più piccolo tra $W$ e $W^perp$, poi ottieni l'altra proiezione per differenza.],
)

#es("108", "La matrice della proiezione", [
  Trova la matrice $P_W$ della proiezione ortogonale sul piano $W: x + y + z = 0$ e verifica le sue proprietà.
], [$P_W = I - P_(W^perp)$ e, per la retta generata da $n$, $P_(W^perp) = (n n^T) / (n^T n)$.],
  [*Calcolo.* $n n^T$ è la matrice di tutti 1, quindi #ris[$P_W = I - 1/3 pm(1, 1, 1; 1, 1, 1; 1, 1, 1) = 1/3 pm(2, -1, -1; -1, 2, -1; -1, -1, 2)$].],
  [*Proprietà.* $P_W^T = P_W$ (simmetrica) e $P_W^2 = P_W$ (proiettare due volte non cambia nulla).],
  [*Autovalori.* $1$ su $W$ (dimensione 2) e $0$ su $W^perp$: $P_W$ è simile a $"diag"(1, 1, 0)$.],
  controllo[$P_W (1, 2, 3)^T = 1/3 (2 - 2 - 3, -1 + 4 - 3, -1 - 2 + 6) = (-1, 0, 1)$, come nell'esercizio 107.],
  regola[una proiezione ortogonale è simmetrica, idempotente, con autovalori solo 0 e 1, e $rg P_W = dim W$.],
)

#es("109", "Gram-Schmidt con un prodotto scalare diverso", [
  Su $RR^2$ con $chevron.l v, w chevron.r = v^T G w$, $G = pm(2, 1; 1, 1)$, ortonormalizza la base canonica.
], [La formula di Gram-Schmidt è la stessa, ma ogni prodotto scalare va calcolato con $G$: $chevron.l e_i, e_j chevron.r = G_(i j)$.],
  [*$u_1$.* $u_1 = e_1$, $chevron.l e_1, e_1 chevron.r = 2$.],
  [*$u_2$.* $chevron.l e_2, e_1 chevron.r = 1$, quindi $u_2 = e_2 - 1/2 e_1 = (-1/2, 1)$.],
  [*Norme.* $chevron.l u_2, u_2 chevron.r = 2 dot 1/4 + 2 dot (-1/2) dot 1 + 1 = 1/2$.],
  [*Base ortonormale.* #ris[$1/sqrt(2) (1, 0)$ e $sqrt(2) (-1/2, 1) = (-1/sqrt(2), sqrt(2))$].],
  controllo[$chevron.l e_1, u_2 chevron.r = (1, 0) G (-1/2, 1)^T = 2 dot (-1/2) + 1 = 0$. Rispetto al prodotto standard, invece, $e_1$ e $u_2$ non sono ortogonali.],
  errore[usare il prodotto scalare standard «per abitudine». L'ortogonalità dipende dal prodotto scalare scelto.],
)

#es("110", "Prodotto vettoriale", [
  Calcola $v times w$ per $v = (1, 2, 0)$ e $w = (0, 1, 3)$, l'area del parallelogramma che generano e il piano per l'origine che li contiene.
], [Determinante «misto» con $e_1, e_2, e_3$ nella prima colonna (note, Def. 5.26). Il risultato è ortogonale a entrambi.],
  [*Calcolo.* $v times w = (2 dot 3 - 0 dot 1, 0 dot 0 - 1 dot 3, 1 dot 1 - 2 dot 0) = $ #ris[$(6, -3, 1)$].],
  [*Area.* #ris[$norm(v times w) = sqrt(36 + 9 + 1) = sqrt(46)$].],
  [*Piano.* Normale $(6, -3, 1)$: #ris[$6x - 3y + z = 0$].],
  controllo[$chevron.l (6, -3, 1), v chevron.r = 6 - 6 = 0$ e $chevron.l (6, -3, 1), w chevron.r = -3 + 3 = 0$.],
  regola[$v times w = - w times v$: scambiare l'ordine cambia il segno, ma non l'area né il piano.],
)

// =====================================================================
= Distanze, matrici ortogonali, isometrie (note §5.5–5.6)

#es("111", "Distanza punto-piano e punto-retta", [
  (a) Distanza di $P = (1, 2, 3)$ da $pi: x + 2y + 2z = 1$. (b) Distanza di $Q = (1, 1, 1)$ dalla retta $r = Span((1, 2, 2))$.
], [(a) Formula $|a x_0 + b y_0 + c z_0 - d| slash norm((a, b, c))$. (b) Proietta $Q$ sulla direzione: il resto è il vettore perpendicolare.],
  [*(a)* $|1 + 4 + 6 - 1| slash sqrt(1 + 4 + 4) = 10 slash 3$: #ris[$d(P, pi) = 10 slash 3$].],
  [*(b) Piede.* $H = (chevron.l Q, d chevron.r) / (chevron.l d, d chevron.r) d = 5/9 (1, 2, 2)$.],
  [*(b) Distanza.* $Q - H = (4/9, -1/9, -1/9)$, norma $sqrt(18) slash 9$: #ris[$d(Q, r) = sqrt(2) slash 3$].],
  controllo[$Q - H$ è ortogonale a $d$: $4 - 2 - 2 = 0$.],
  regola[per una distanza basta sempre trovare un vettore perpendicolare all'oggetto e misurarne la norma.],
)

#es("112", "Distanza tra rette sghembe", [
  Calcola la distanza tra le rette sghembe dell'esercizio 82.
], [La direzione perpendicolare a entrambe è $n = d_1 times d_2$. La distanza è la proiezione su $n$ di un vettore che unisce le due rette.],
  [*Normale comune.* $n = (2, 1, -1) times (1, 0, 1) = (1, -3, -1)$, $norm(n) = sqrt(11)$.],
  [*Vettore di collegamento.* $(0, 1, 0) - (1, 0, 2) = (-1, 1, -2)$, con prodotto $-1 - 3 + 2 = -2$ con $n$.],
  [*Distanza.* #ris[$d(r, r') = 2 slash sqrt(11)$].],
  controllo[se le rette fossero incidenti, il prodotto con $n$ sarebbe 0. Qui vale $-2 != 0$: conferma che sono sghembe.],
  regola[distanza tra sghembe $= |chevron.l P' - P, d_1 times d_2 chevron.r| slash norm(d_1 times d_2)$.],
)

#es("113", "Riconoscere una matrice ortogonale", [
  Sia $Q = 1/3 pm(1, 2, 2; 2, 1, -2; 2, -2, 1)$. Verifica che è ortogonale e descrivi l'isometria che rappresenta.
], [Ortogonale $<=>$ colonne ortonormali. $Q$ è anche simmetrica, quindi $Q^2 = Q^T Q = I$: autovalori $plus.minus 1$.],
  [*Colonne.* Norme: $(1 + 4 + 4) slash 9 = 1$. Prodotti: $(2 + 2 - 4) slash 9 = 0$, $(2 - 4 + 2) slash 9 = 0$, $(4 - 2 - 2) slash 9 = 0$. #ris[$Q$ è ortogonale].],
  [*Determinante e autovalori.* $det Q = -1$ e $p_Q (t) = (t - 1)^2 (t + 1)$.],
  [*Autospazi.* $V_1 = Span((1, 1, 0), (1, 0, 1))$, cioè il piano $-x + y + z = 0$; $V_(-1) = Span((-1, 1, 1))$.],
  [*Isometria.* Fissa un piano e inverte la sua normale: #ris[è la riflessione rispetto al piano $-x + y + z = 0$].],
  controllo[$Q (-1, 1, 1)^T = 1/3 (-1 + 2 + 2, -2 + 1 - 2, -2 - 2 + 1) = (1, -1, -1)$.],
  regola[ortogonale con $det = -1$ in $RR^3$: contiene una riflessione. Con $det = 1$: rotazione.],
)

#es("114", "Matrice di una riflessione", [
  Scrivi la matrice $S$ della riflessione rispetto al piano $W: x + y + z = 0$ e calcola $S (1, 2, 3)^T$.
], [Riflettere significa tenere la componente in $W$ e cambiare segno a quella in $W^perp$: $S = P_W - P_(W^perp) = I - 2 (n n^T) / (n^T n)$.],
  [*Matrice.* #ris[$S = I - 2/3 pm(1, 1, 1; 1, 1, 1; 1, 1, 1) = 1/3 pm(1, -2, -2; -2, 1, -2; -2, -2, 1)$].],
  [*Immagine.* Dall'esercizio 107, $(1, 2, 3) = (-1, 0, 1) + (2, 2, 2)$, quindi #ris[$S (1, 2, 3)^T = (-1, 0, 1) - (2, 2, 2) = (-3, -2, -1)$].],
  controllo[$S^T S = I$, $det S = -1$, e $norm((1, 2, 3)) = norm((-3, -2, -1)) = sqrt(14)$: la lunghezza si conserva.],
  regola[$P_W$, $P_(W^perp)$ e $S$ si ottengono tutte dalla sola $n n^T slash n^T n$.],
)

// =====================================================================
= Teorema spettrale (note §5.6.3)

#es("115", "Diagonalizzazione ortogonale 2 × 2", [
  Trova $P$ ortogonale con $P^T A P$ diagonale, per $A = pm(3, 1; 1, 3)$.
], [Simmetrica: autovettori di autovalori distinti sono già ortogonali, quindi basta normalizzarli.],
  [*Autovalori.* $p_A (t) = t^2 - 6t + 8 = (t - 4)(t - 2)$.],
  [*Autovettori.* $(1, 1)$ per 4, $(1, -1)$ per 2: ortogonali.],
  [*Risultato.* #ris[$P = 1/sqrt(2) pm(1, 1; 1, -1)$, $P^T A P = "diag"(4, 2)$].],
  controllo[$P^T P = 1/2 pm(2, 0; 0, 2) = I$.],
  regola[per una simmetrica $P^(-1) = P^T$: non serve invertire.],
)

#es("116", "Autovalore doppio: Gram-Schmidt nell'autospazio", [
  Diagonalizza ortogonalmente $A = pm(2, 1, 1; 1, 2, 1; 1, 1, 2)$.
], [$A = I + J$, con $J$ la matrice di tutti 1. $J$ ha autovalori 3 (su $(1, 1, 1)$) e 0 (sul piano $x + y + z = 0$).],
  [*Autovalori.* $p_A (t) = (t - 4)(t - 1)^2$.],
  [*$lambda = 4$.* $V_4 = Span((1, 1, 1))$, normalizzato $1/sqrt(3) (1, 1, 1)$.],
  [*$lambda = 1$.* $V_1: x + y + z = 0$, base $(1, -1, 0)$, $(1, 0, -1)$, *non ortogonali*.],
  [*Gram-Schmidt in $V_1$.* $(1, 0, -1) - 1/2 (1, -1, 0) = (1/2, 1/2, -1)$, cioè $(1, 1, -2)$.],
  [*Risultato.* #ris[$P = (1/sqrt(2) (1, -1, 0) | 1/sqrt(6) (1, 1, -2) | 1/sqrt(3) (1, 1, 1))$, $P^T A P = "diag"(1, 1, 4)$].],
  controllo[$(1, 1, -2)$ sta ancora in $V_1$ ($1 + 1 - 2 = 0$) ed è ortogonale a $(1, -1, 0)$ e a $(1, 1, 1)$.],
  errore[applicare Gram-Schmidt mescolando vettori di autospazi diversi: si perdono gli autovettori. Va fatto autospazio per autospazio.],
)

#es("117", "Decomposizione spettrale", [
  Scrivi la matrice $A$ dell'esercizio 116 come $A = sum_lambda lambda P_lambda$, dove $P_lambda$ è la proiezione ortogonale sull'autospazio $V_lambda$.
], [$P_4$ proietta sulla retta $(1, 1, 1)$; $P_1 = I - P_4$ perché $V_1 = V_4^perp$.],
  [*$P_4$.* $P_4 = 1/3 J$ (tutti gli elementi uguali a $1 slash 3$).],
  [*$P_1$.* $P_1 = I - 1/3 J$.],
  [*Somma.* #ris[$A = 4 dot 1/3 J + 1 dot (I - 1/3 J) = I + J$].],
  controllo[$P_4 P_1 = 1/3 J - 1/9 J^2 = 1/3 J - 1/3 J = 0$, perché $J^2 = 3J$: le proiezioni su autospazi ortogonali si annullano a vicenda.],
  regola[$P_lambda = sum b b^T slash norm(b)^2$ su una base ortogonale di $V_lambda$, e $sum_lambda P_lambda = I$.],
)

// =====================================================================
= Forme quadratiche (note §5.7)

#es("118", "Segnatura dagli autovalori", [
  Trova la segnatura di $q(x, y, z) = 2 x y + 2 y z + 2 x z$.
], [Matrice simmetrica: sulla diagonale i coefficienti dei quadrati, fuori diagonale *metà* dei coefficienti misti.],
  [*Matrice.* $A = pm(0, 1, 1; 1, 0, 1; 1, 1, 0) = J - I$.],
  [*Autovalori.* Quelli di $J$ (3, 0, 0) meno 1: $2, -1, -1$.],
  [*Segnatura.* #ris[$(1, 2, 0)$]: la forma è #ris[indefinita].],
  controllo[$q(1, 1, 0) = 2 > 0$ e $q(1, -1, 0) = -2 < 0$.],
  errore[scrivere 2 fuori diagonale per il termine $2 x y$. Il coefficiente va diviso tra le posizioni $(1, 2)$ e $(2, 1)$.],
)

#es("119", "Criterio di Cartesio", [
  Senza calcolare gli autovalori, trova la segnatura di $A = pm(2, 1, 0; 1, 2, 1; 0, 1, 2)$.
], [$A$ è simmetrica, quindi le radici di $p_A$ sono tutte reali. Cartesio: numero di radici positive $=$ numero di cambi di segno dei coefficienti.],
  [*Polinomio.* $p_A (t) = t^3 - 6t^2 + 10t - 4$.],
  [*Segni.* $+, -, +, -$: tre cambi. Quindi tre radici positive, e nessuna nulla perché $p_A (0) = -4 != 0$.],
  [*Segnatura.* #ris[$(3, 0, 0)$]: #ris[definita positiva].],
  controllo[gli autovalori sono $2$ e $2 plus.minus sqrt(2)$, tutti positivi.],
  regola[Cartesio funziona solo se tutte le radici sono reali, cioè con matrici simmetriche.],
)

#es("120", "Minori di nord-ovest con parametro", [
  Per quali $k$ la forma con matrice $A_k = pm(1, 1, 0; 1, k, 1; 0, 1, 1)$ è definita positiva?
], [Note, Prop. 5.58: definita positiva $<=>$ tutti i minori di nord-ovest positivi.],
  [*Minori.* $Delta_1 = 1$, $Delta_2 = k - 1$, $Delta_3 = det A_k = (k - 1) - 1 = k - 2$.],
  [*Condizioni.* $k > 1$ e $k > 2$.],
  [*Risposta.* #ris[definita positiva se e solo se $k > 2$].],
  controllo[per $k = 2$ gli autovalori sono $0, 1, 3$: semidefinita, non definita. Per $k = 0$ sono $-1, 1, 2$: indefinita.],
  regola[il criterio dei minori dice solo «definita positiva sì o no». Per la segnatura completa usa autovalori o Cartesio.],
)

#es("121", "Forma canonica con un cambio ortonormale", [
  Scrivi $q(x, y) = 5x^2 + 4 x y + 2 y^2$ in coordinate in cui non compare il termine misto.
], [Teorema spettrale: nella base ortonormale di autovettori, $q = lambda_1 u^2 + lambda_2 v^2$.],
  [*Matrice.* $A = pm(5, 2; 2, 2)$, $p_A (t) = t^2 - 7t + 6 = (t - 6)(t - 1)$.],
  [*Autovettori.* $(2, 1)$ per 6, $(1, -2)$ per 1. Base ortonormale: $1/sqrt(5) (2, 1)$, $1/sqrt(5) (1, -2)$.],
  [*Forma.* Con $(x, y) = u dot 1/sqrt(5) (2, 1) + v dot 1/sqrt(5) (1, -2)$: #ris[$q = 6u^2 + v^2$], segnatura $(2, 0, 0)$.],
  controllo[$u = 1$, $v = 0$ dà $(x, y) = (2, 1) slash sqrt(5)$ e $q = (20 + 8 + 2) slash 5 = 6$.],
  regola[la forma canonica metrica ha come coefficienti gli autovalori; quella di Sylvester ha solo $plus.minus 1$ e 0.],
)

// =====================================================================
= Quadriche (note cap. 6)

#es("122", "Una conica a centro", [
  Classifica metricamente la conica $C: 5x^2 + 4 x y + 2 y^2 - 10 x - 4 y - 1 = 0$.
], [Scrivi $x^T A x + 2 b^T x + c = 0$. Il centro risolve $A x = -b$; traslando nel centro sparisce la parte lineare.],
  [*Dati.* $A = pm(5, 2; 2, 2)$, $b = (-5, -2)$ (metà dei coefficienti lineari), $c = -1$.],
  [*Centro.* $A x = (5, 2)$ dà #ris[$v_0 = (1, 0)$], unico perché $det A = 6 != 0$.],
  [*Nuova costante.* $q(v_0) = 5 - 10 - 1 = -6$. Traslando: $y^T A y - 6 = 0$.],
  [*Rotazione.* Dall'esercizio 121: $6u^2 + v^2 = 6$, cioè #ris[$u^2 + v^2 slash 6 = 1$: un'ellisse] con semiassi $1$ e $sqrt(6)$.],
  controllo[la matrice completa $pm(-1, -5, -2; -5, 5, 2; -2, 2, 2)$ ha determinante $-36 != 0$: la conica non è degenere.],
  regola[a centro: costante nuova $= q(v_0)$. Non serve espandere $(x + 1)^2$ a mano.],
)

#es("123", "Una conica senza centro", [
  Mostra che $C: x^2 + 4 x y + 4 y^2 - 6 x + 2 = 0$ non ha centro e non è degenere. Che conica è?
], [Se $det A = 0$ il sistema dei centri può essere impossibile: allora la conica non ha centro.],
  [*Dati.* $A = pm(1, 2; 2, 4)$, $b = (-3, 0)$, $c = 2$, e $det A = 0$.],
  [*Centri.* $x + 2y = 3$ e $2x + 4y = 0$: il primo membro della seconda è il doppio di quello della prima, ma $0 != 6$. #ris[Nessun centro].],
  [*Non degenere.* La matrice completa $pm(2, -3, 0; -3, 1, 2; 0, 2, 4)$ ha determinante $-36 != 0$.],
  [*Tipo.* Non degenere, senza centro, con $rg A = 1$: #ris[è una parabola].],
  controllo[la parte quadratica è $(x + 2y)^2$, un quadrato perfetto: è il segno tipico della parabola.],
  regola[conica non degenere: $det A > 0$ ellisse (eventualmente senza punti reali), $det A < 0$ iperbole, $det A = 0$ parabola.],
)

#es("124", "Una quadrica in R³", [
  Classifica $Q: x^2 + y^2 - z^2 + 2x - 4y + 2 = 0$.
], [Matrice diagonale: completa i quadrati, oppure risolvi $A x = -b$ e calcola $q(v_0)$. Il risultato è lo stesso.],
  [*Centro.* $A = "diag"(1, 1, -1)$, $b = (1, -2, 0)$: #ris[$v_0 = (-1, 2, 0)$].],
  [*Costante.* $q(v_0) = 1 + 4 - 0 - 2 - 8 + 2 = -3$.],
  [*Forma canonica metrica.* $x'^2 + y'^2 - z'^2 = 3$, cioè $(x'^2 + y'^2 - z'^2) slash 3 = 1$.],
  [*Tipo.* Segnatura $(2, 1, 0)$ e costante positiva a destra: #ris[iperboloide a una falda]. Le note lo chiamano anche iperboloide iperbolico.],
  controllo[sezione $z' = 0$: circonferenza $x'^2 + y'^2 = 3$, non vuota. Sezione $x' = 0$: iperbole $y'^2 - z'^2 = 3$.],
  regola[con forma $lambda_1 x^2 + lambda_2 y^2 + lambda_3 z^2 = 1$: tre positivi ellissoide, due positivi iperboloide a una falda, uno positivo iperboloide a due falde.],
)

#es("125", "Infiniti centri: un cilindro", [
  Classifica $Q: x^2 + 2 y^2 - 4 y = 0$ in $RR^3$.
], [Manca la $z$: $A$ ha un autovalore nullo e il sistema dei centri può avere infinite soluzioni.],
  [*Centri.* $A = "diag"(1, 2, 0)$, $b = (0, -2, 0)$: $x = 0$, $2y = 2$, $z$ libera. #ris[I centri formano la retta $x = 0, y = 1$].],
  [*Completo il quadrato.* $x^2 + 2 (y - 1)^2 = 2$.],
  [*Tipo.* La sezione con $z$ costante è un'ellisse uguale per ogni $z$: #ris[cilindro ellittico] con asse la retta dei centri.],
  controllo[il punto $(sqrt(2), 1, 5)$ verifica: $2 + 2 - 4 = 0$. E così per ogni $z$.],
  regola[una variabile assente significa un cilindro sopra la conica nelle altre variabili.],
)

// =====================================================================
= Dimostrazioni brevi per l'orale

#riquadro("semplici", titolo: "Come sono costruiti")[
  Sono quattro domande tipiche della lista per l'orale. Lo schema resta lo stesso: la «prima idea» dice da dove partire, i passi sono le righe della dimostrazione.
]

#es("126", "Il nucleo e l'iniettività", [
  Sia $f: V -> W$ lineare. Dimostra che $ker f$ è un sottospazio di $V$ e che $f$ è iniettiva se e solo se $ker f = {0}$.
], [Sottospazio: contiene 0 ed è chiuso per combinazioni. Per l'iniettività usa $f(u) = f(v) <=> f(u - v) = 0$.],
  [*$0 in ker f$.* $f(0) = f(0 + 0) = 2 f(0)$, quindi $f(0) = 0$.],
  [*Chiusura.* Se $f(u) = f(v) = 0$ allora $f(lambda u + mu v) = lambda f(u) + mu f(v) = 0$.],
  [*($=>$)* Se $f$ è iniettiva e $f(v) = 0 = f(0)$, allora $v = 0$.],
  [*($<=$)* Se $ker f = {0}$ e $f(u) = f(v)$, allora $f(u - v) = 0$, quindi $u - v = 0$.],
  regola[«iniettiva» si verifica su un solo vettore, lo zero: è la linearità che lo permette.],
)

#es("127", "Autovettori di autovalori distinti", [
  Siano $v_1, v_2$ autovettori di $f$ con autovalori $lambda_1 != lambda_2$. Dimostra che sono linearmente indipendenti.
], [Parti da una combinazione nulla, applica $f$ e confronta con la stessa combinazione moltiplicata per $lambda_1$.],
  [*Ipotesi.* $a v_1 + b v_2 = 0$.],
  [*Applico $f$.* $a lambda_1 v_1 + b lambda_2 v_2 = 0$.],
  [*Moltiplico l'ipotesi per $lambda_1$ e sottraggo.* $b (lambda_2 - lambda_1) v_2 = 0$.],
  [*Conclusione.* $lambda_2 != lambda_1$ e $v_2 != 0$ danno $b = 0$; allora $a v_1 = 0$ e $a = 0$.],
  regola[per questo $n$ autovalori distinti in dimensione $n$ bastano per diagonalizzare.],
)

#es("128", "Simmetrica: autospazi ortogonali", [
  Sia $A$ reale simmetrica, $A v = lambda v$ e $A w = mu w$ con $lambda != mu$. Dimostra che $v perp w$.
], [Calcola $v^T A w$ in due modi, spostando $A$ da una parte o dall'altra grazie a $A^T = A$.],
  [*Primo modo.* $v^T A w = v^T (mu w) = mu (v^T w)$.],
  [*Secondo modo.* $v^T A w = (A^T v)^T w = (A v)^T w = lambda (v^T w)$.],
  [*Confronto.* $(lambda - mu) v^T w = 0$ e $lambda != mu$, quindi $v^T w = 0$.],
  regola[è il motivo per cui nel teorema spettrale Gram-Schmidt serve solo *dentro* ciascun autospazio (esercizio 116).],
)

#es("129", "Le proiezioni ortogonali", [
  Sia $P_W$ la proiezione ortogonale su $W subset RR^n$. Dimostra che $P_W^2 = P_W$, che $ker P_W = W^perp$ e $Im P_W = W$, e che $P_W$ è diagonalizzabile.
], [Ogni $v$ si scrive in modo unico come $w + w'$ con $w in W$, $w' in W^perp$, e $P_W (v) = w$.],
  [*Idempotenza.* $P_W (v) = w in W$ e $P_W (w) = w$, quindi $P_W (P_W (v)) = P_W (v)$.],
  [*Nucleo.* $P_W (v) = 0 <=> w = 0 <=> v in W^perp$.],
  [*Immagine.* Le immagini stanno in $W$, e ogni $w in W$ è immagine di sé stesso.],
  [*Autospazi.* $W = V_1$ e $W^perp = V_0$, con $dim W + dim W^perp = n$: una base di autovettori.],
  regola[è esattamente il ragionamento chiesto nell'Esercizio 2, punti iii–iv, della prova in itinere del 20/01/2026.],
)
