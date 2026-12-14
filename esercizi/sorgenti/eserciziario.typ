// Eserciziario di GAL fino alle applicazioni lineari (§1–§15 della guida).
// Si compila dalla cartella gal:  typst compile --root . esercizi/sorgenti/eserciziario.typ
#import "../../guida_sorgente/stile.typ": *
#show: stile
#set document(title: "GAL – Eserciziario fino alle applicazioni lineari")

#let es(n, corpo) = block(above: 1.1em, below: 0.9em, breakable: true)[
  #text(weight: "bold", fill: blu)[Esercizio #n.] #corpo
]
#let sol(n, corpo) = block(above: 1.2em, below: 0.9em, breakable: true)[
  #text(weight: "bold", fill: verde)[Soluzione #n.] #corpo
]
#let pm(..x) = math.display(math.mat(delim: "(", ..x))
#let rg = math.op("rg")
#let Span = math.op("Span")
#let Im = math.op("Im")
#let tr = math.op("tr")

#parte("GAL • Eserciziario", "Fino alle applicazioni lineari")
// ---------- Copertina ----------
#page(header: none, footer: none)[
  #v(2.5cm)
  #text(size: 9pt, weight: "bold", fill: verde, tracking: 0.5pt)[GAL 2026/27 • ESERCIZI PER IL MIDTERM]
  #v(1.6cm)
  #text(size: 28pt, weight: "bold", fill: blu)[Eserciziario \ fino alle applicazioni lineari]
  #v(0.6cm)
  #text(size: 13pt)[47 esercizi a risposta aperta, con soluzioni ragionate alla fine.]
  #v(1.5cm)
  #riquadro("semplici", titolo: "Come usarlo")[
    - Gli esercizi seguono l'ordine della _Guida ragionata_: §1–§15 (matrici, sistemi, determinante, spazi vettoriali, basi, Grassmann, sottospazi affini, applicazioni lineari).
    - Come nella parte II dell'esame, *ogni risposta va motivata*: scrivi i passaggi, non solo il risultato.
    - Le soluzioni sono in fondo, nello stesso ordine. Guardale solo dopo aver provato: se ti blocchi, rileggi prima la sezione della guida indicata accanto al titolo.
    - Gli esercizi marcati #text(fill: rosso, weight: "bold", size: 8.5pt, tracking: 0.4pt)[STILE ESAME] sono più lunghi, come quelli della parte II della prova.
  ]
  #v(1fr)
  #line(length: 100%, stroke: 0.5pt)
  #set text(size: 8pt)
  Esercizi originali costruiti sugli argomenti delle note del corso (D. Frapporti, _Note del corso Geometria e Algebra Lineare_, PoliMi, a.a. 2026/27). Materiale di studio personale. Tutti i risultati numerici sono stati verificati al calcolatore.
]

#parte("GAL • Eserciziario", "Fino alle applicazioni lineari")
#outline(title: [Indice], depth: 1, indent: auto)
#pagebreak()

// =====================================================================
= Matrici e prodotto righe per colonne (guida §2)

#es("1.1")[
  Siano $A = pm(1, 2; 0, -1; 3, 1)$ e $B = pm(2, 0, 1; -1, 1, 0)$. Stabilisci quali tra $A B$, $B A$, $A + B$, $A + B^T$ sono definiti e calcolali.
]
#es("1.2")[
  Trova tutte le matrici $X in M_2(RR)$ che commutano con $J = pm(1, 1; 0, 1)$, cioè tali che $X J = J X$.
]
#es("1.3")[
  Con $J$ come sopra, calcola $J^2$ e $J^3$, intuisci una formula per $J^n$ e dimostrala per induzione su $n$.
]
#es("1.4")[
  Siano $A, B in M_n(RR)$ simmetriche. Dimostra che $A B$ è simmetrica se e solo se $A B = B A$. Trova poi due matrici simmetriche $2 times 2$ il cui prodotto non è simmetrico.
]

// =====================================================================
= Sistemi lineari, Gauss e Rouché-Capelli (guida §4)

#es("2.1")[
  Risolvi con il metodo di eliminazione di Gauss:
  $ cases(x + 2y - z = 3, 2x + y + z = 3, x - y + 3z = 1) $
]
#es("2.2")[
  Trova una base dello spazio delle soluzioni del sistema omogeneo
  $ cases(x_1 + x_2 - x_3 + x_4 = 0, 2x_1 + x_2 + x_4 = 0, 3x_1 + 2x_2 - x_3 + 2x_4 = 0) $
  e scrivi la sua dimensione.
]
#es("2.3")[#text(fill: rosso, weight: "bold", size: 8.5pt, tracking: 0.4pt)[STILE ESAME.] Al variare di $k in RR$ discuti il sistema
  $ cases(x + y + k z = 1, x + k y + z = 1, k x + y + z = 1) $
  dicendo quando ha una sola soluzione, infinite soluzioni (quante) o nessuna. Nel caso di una sola soluzione, trovala.
]
#es("2.4")[
  Al variare di $a, b in RR$ discuti il sistema
  $ cases(x + y + z = 1, x + 2y + a z = 2, 2x + 3y + (a + 1) z = b) $
  e, quando è compatibile, scrivi tutte le soluzioni. _(Attenzione: guarda bene le righe prima di calcolare determinanti.)_
]
#es("2.5")[
  Considera il sistema $display(cases(x + y + z + w = 2, x - y + z - w = 0))$.
  + Verifica che $(1, 1, 0, 0)$ è una soluzione.
  + Usando il teorema di struttura, scrivi tutte le soluzioni come «soluzione particolare + soluzioni dell'omogeneo associato».
]

// =====================================================================
= Matrice inversa e determinante (guida §4.8 e §8)

#es("3.1")[
  Calcola, se esiste, l'inversa di $A = pm(1, 2, 0; 0, 1, 1; 1, 0, 1)$ con il metodo di Gauss-Jordan su $(A | I)$. Verifica il risultato.
]
#es("3.2")[
  Calcola con il MEG il determinante di
  $ A = pm(1, 2, 0, 1; 2, 3, 1, 0; 0, 1, 2, 1; 1, 0, 1, 3). $
]
#es("3.3")[
  Sia $A_k = pm(k, 1, 1; 1, k, 1; 1, 1, k)$. Calcola $det A_k$ fattorizzato e determina $rg A_k$ al variare di $k in RR$.
]
#es("3.4")[
  Sia $A in M_3(RR)$ con $det A = 3$. Calcola $det(2A)$, $det(-A)$, $det(A^(-1))$, $det(A^T A)$ e $det(A^5)$. Motiva ogni risposta con la proprietà usata.
]
#es("3.5")[
  Determina il rango di $B_k = pm(1, k, 1, 2; 2, 1, k, 4; 1, 1, 1, 2)$ al variare di $k$, usando il teorema degli orlati.
]

// =====================================================================
= Sottospazi, span e indipendenza (guida §5 e §7)

#es("4.1")[
  Stabilisci, motivando, quali dei seguenti insiemi sono sottospazi vettoriali:
  + $U_1 = {(x, y, z) in RR^3 : x = y = z}$;
  + $U_2 = {(x, y, z) in RR^3 : x >= 0}$;
  + $U_3 = {p in RR[t]_(<= 2) : p(0) = 1}$;
  + $U_4 = {p in RR[t]_(<= 2) : p(1) = 0}$;
  + $U_5 = {A in M_2(RR) : det A = 0}$;
  + $U_6 = {A in M_2(RR) : A = A^T}$.
]
#es("4.2")[
  Siano $v_1 = (1, 0, 1)$ e $v_2 = (0, 1, 1)$. Stabilisci se $(1, 2, 3)$ e $(1, 2, 4)$ appartengono a $Span(v_1, v_2)$; quando sì, scrivi la combinazione.
]
#es("4.3")[
  Per quali $k in RR$ i vettori $(1, k, 0)$, $(0, 1, k)$, $(k, 0, 1)$ sono linearmente dipendenti? Per quel valore, scrivi una relazione di dipendenza esplicita.
]
#es("4.4")[
  Stabilisci se $1 + t$, $t + t^2$, $1 + t^2$ sono linearmente indipendenti in $RR[t]_(<= 2)$. Sono una base?
]
#es("4.5")[
  Siano $v_1, v_2, v_3$ linearmente indipendenti in uno spazio vettoriale reale $V$. Dimostra che anche $v_1 + v_2$, $v_2 + v_3$, $v_1 + v_3$ sono linearmente indipendenti.
]

// =====================================================================
= Basi, dimensione, coordinate e rango (guida §6)

#es("5.1")[
  Sia $A = pm(1, 2, 0, 1; 2, 4, 1, 3; 1, 2, 1, 2)$. Trova $rg A$, una base dello spazio delle colonne $"Col"(A)$, una base dello spazio delle righe e la dimensione di $ker A$.
]
#es("5.2")[
  Verifica che $cal(B) = ((1, 1, 0), (0, 1, 1), (1, 0, 1))$ è una base di $RR^3$ e trova le coordinate $[v]_cal(B)$ di $v = (3, 1, 2)$.
]
#es("5.3")[
  Completa ${(1, 1, 0, 0), (0, 1, 1, 0)}$ a una base di $RR^4$ usando vettori della base canonica. Giustifica perché il risultato è una base.
]
#es("5.4")[
  Trova dimensione e una base di:
  + $S = {A in M_2(RR) : A = A^T}$;
  + $T = {A in M_2(RR) : A "triangolare superiore e" tr A = 0}$.
]
#es("5.5")[
  Sia $U = {p in RR[t]_(<= 3) : p(1) = 0, space p'(0) = 0}$. Dimostra che $U$ è un sottospazio, trovane la dimensione e una base.
]

// =====================================================================
= Cartesiane, parametriche, intersezione, somma, Grassmann (guida §11–§12)

#es("6.1")[
  Sia $U = {(x, y, z, w) in RR^4 : x + y - z = 0, space x - w = 0}$. Scrivi $U$ in forma parametrica e trova una base.
]
#es("6.2")[
  Sia $W = Span((1, 0, 1, 0), (0, 1, 1, 1)) subset.eq RR^4$. Trova equazioni cartesiane di $W$.
]
#es("6.3")[#text(fill: rosso, weight: "bold", size: 8.5pt, tracking: 0.4pt)[STILE ESAME.] Con $U$ e $W$ degli esercizi 6.1 e 6.2:
  + trova una base di $U inter W$;
  + trova la dimensione e una base di $U + W$;
  + verifica la formula di Grassmann. La somma è diretta?
]
#es("6.4")[
  Siano $U = Span((1, 1, 0), (0, 1, 1))$ e $W_k = Span((1, k, 1))$ in $RR^3$. Per quali $k$ vale $RR^3 = U ⊕ W_k$? Cosa succede negli altri casi?
]
#es("6.5")[
  Dimostra con la formula di Grassmann che due piani distinti passanti per l'origine in $RR^3$ si intersecano sempre in una retta. Vale lo stesso per due sottospazi di dimensione 2 in $RR^4$?
]

// =====================================================================
= Rette e piani, sottospazi affini (guida §3 e §14)

#es("7.1")[
  Scrivi equazioni parametriche e cartesiane della retta per $A = (1, 2, 0)$ e $B = (3, 1, 1)$.
]
#es("7.2")[
  Trova l'equazione cartesiana del piano per $P = (1, 0, 0)$, $Q = (0, 1, 0)$, $R = (0, 0, 2)$.
]
#es("7.3")[
  Stabilisci la posizione reciproca delle rette
  $ r: (1, 0, 0) + t(1, 2, -1), quad quad s: (0, 1, 1) + u(1, 1, 0). $
]
#es("7.4")[
  Con $r$ e $s$ dell'esercizio 7.3, trova il piano che contiene $r$ ed è parallelo a $s$. Verifica che $s$ non è contenuta nel piano.
]
#es("7.5")[
  Al variare di $k in RR$ studia la posizione della retta $r_k : (1, 1, 0) + t(1, k, 1)$ rispetto al piano $pi : x + y - 2z = 1$. Quando sono incidenti, trova il punto di intersezione.
]
#es("7.6")[
  Trova una rappresentazione parametrica della retta intersezione dei piani $x + y + z = 1$ e $x - y = 0$.
]

// =====================================================================
= Applicazioni lineari (guida §15)

#es("8.1")[
  Stabilisci quali delle seguenti funzioni sono lineari, motivando:
  + $f : RR^2 -> RR^2$, $f(x, y) = (x + 1, y)$;
  + $g : RR^2 -> RR^2$, $g(x, y) = (x y, x)$;
  + $h : RR^3 -> RR^2$, $h(x, y, z) = (2x - z, y)$;
  + $T : RR[t]_(<= 2) -> RR$, $T(p) = p(1) + p'(0)$;
  + $D : M_2(RR) -> RR$, $D(A) = det A$.
]
#es("8.2")[
  Sia $f : RR^3 -> RR^3$, $f(x, y, z) = (x - y, y - z, z - x)$. Scrivi la matrice canonica, trova basi di $ker f$ e $Im f$, un'equazione cartesiana di $Im f$, e verifica il teorema nullità + rango.
]
#es("8.3")[
  Sia $f : RR^2 -> RR^3$ lineare con $f(1, 1) = (1, 0, 2)$ e $f(1, -1) = (3, 2, 0)$. Trova $f(x, y)$ per ogni $(x, y)$ e la matrice canonica di $f$.
]
#es("8.4")[
  + Esiste $f : RR^2 -> RR^2$ lineare con $f(1, 2) = (1, 0)$ e $f(2, 4) = (0, 1)$?
  + Esiste $g : RR^2 -> RR^2$ lineare con $g(1, 1) = (0, 0)$ e $g(2, 2) = (0, 0)$? Quante?
]
#es("8.5")[
  Senza fare calcoli, spiega perché:
  + nessuna $f : RR^4 -> RR^2$ lineare è iniettiva;
  + nessuna $g : RR^2 -> RR^3$ lineare è suriettiva;
  + una $h : RR^3 -> RR^3$ lineare è iniettiva se e solo se è suriettiva.
]
#es("8.6")[
  Sia $T : RR[t]_(<= 2) -> RR[t]_(<= 2)$, $T(p) = t dot p'(t)$. Dimostra che $T$ è lineare, trova $ker T$, $Im T$ e la matrice di $T$ rispetto alla base $(1, t, t^2)$.
]
#es("8.7")[
  Sia $f(x, y) = (x + y, x - y)$. Trova $M_(cal(C) <- cal(B))(f)$ con $cal(B) = ((1, 1), (1, 0))$ nel dominio e $cal(C) = ((1, 1), (0, 1))$ nel codominio. Controlla il risultato su $v = (2, 1)$.
]
#es("8.8")[
  Sia $tr : M_2(RR) -> RR$ la traccia. Dimostra che è lineare e suriettiva, trova una base di $ker(tr)$ e verifica nullità + rango.
]
#es("8.9")[
  Siano $f(x, y) = (x + y, y)$ e $g(x, y) = (2x, x - y)$. Calcola la matrice di $g compose f$ e quella di $f compose g$. Sono uguali?
]
#es("8.10")[
  Sia $A = pm(1, 2; 2, 4)$ e $f(v) = A v$. Trova $ker f$ e $Im f$ e disegna (a mano) le due rette. Esiste $v$ con $f(v) = (1, 1)$?
]

// =====================================================================
= Esercizi misti in stile esame (tutta la parte I e §15)

#es("9.1")[#text(fill: rosso, weight: "bold", size: 8.5pt, tracking: 0.4pt)[STILE ESAME.] In $RR^4$ siano $U_k = Span((1, 0, 1, k), (0, 1, k, 1), (1, 1, 2, 2))$ e $W = {x + y + z + w = 0}$.
  + Calcola $dim U_k$ al variare di $k$.
  + Per il valore di $k$ in cui la dimensione è minima, trova equazioni cartesiane di $U_k$.
  + Sempre per quel $k$, trova una base di $U_k inter W$ e la dimensione di $U_k + W$.
]
#es("9.2")[#text(fill: rosso, weight: "bold", size: 8.5pt, tracking: 0.4pt)[STILE ESAME.] Sia $f_k : RR^3 -> RR^3$, $f_k (v) = A_k v$, con $A_k = pm(1, 0, k; 0, 1, 1; 1, k, 2)$.
  + Per quali $k$ la mappa $f_k$ è iniettiva? E suriettiva?
  + Per il valore di $k$ in cui non è iniettiva, trova basi di $ker f_k$ e $Im f_k$.
  + Scrivi un'equazione cartesiana di $Im f_k$ e stabilisci se $(1, 1, 1) in Im f_k$.
  + Verifica il teorema nullità + rango.
]

#pagebreak()
#parte("GAL • Eserciziario", "Soluzioni")
// =====================================================================
= Soluzioni

== Matrici

#sol("1.1")[
  $A$ è $3 times 2$, $B$ è $2 times 3$: entrambi i prodotti sono definiti, $A B$ è $3 times 3$ e $B A$ è $2 times 2$.
  $ A B = pm(0, 2, 1; 1, -1, 0; 5, 1, 3), quad quad B A = pm(5, 5; -1, -3). $
  $A + B$ non è definita (dimensioni diverse); $A + B^T$ sì, perché $B^T$ è $3 times 2$:
  $ A + B^T = pm(3, 1; 0, 0; 4, 1). $
  *Controllo:* il prodotto di matrici non è commutativo; qui $A B$ e $B A$ hanno perfino dimensioni diverse.
]
#sol("1.2")[
  Pongo $X = pm(p, q; r, s)$. Allora
  $ X J = pm(p, p + q; r, r + s), quad quad J X = pm(p + r, q + s; r, s). $
  Uguagliando: $p = p + r$ dà $r = 0$; $p + q = q + s$ dà $p = s$; le altre sono automatiche. Quindi
  $ #cornice($X = pm(p, q; 0, p), quad p, q in RR.$) $
  Sono le matrici della forma $p I + q N$ con $N = pm(0, 1; 0, 0)$: un sottospazio di dimensione 2.
]
#sol("1.3")[
  $J^2 = pm(1, 2; 0, 1)$, $J^3 = pm(1, 3; 0, 1)$. Ipotesi: $J^n = pm(1, n; 0, 1)$. \
  *Base:* per $n = 1$ è vera. *Passo:* se $J^n = pm(1, n; 0, 1)$, allora
  $ J^(n+1) = J^n J = pm(1, n; 0, 1) pm(1, 1; 0, 1) = pm(1, n + 1; 0, 1). $
]
#sol("1.4")[
  Usando $(A B)^T = B^T A^T = B A$ (perché $A, B$ sono simmetriche): $A B$ è simmetrica $<==> (A B)^T = A B <==> B A = A B$. \
  Esempio: $A = pm(1, 0; 0, 2)$, $B = pm(0, 1; 1, 0)$ danno $A B = pm(0, 1; 2, 0)$, non simmetrica.
]

== Sistemi lineari

#sol("2.1")[
  Matrice completa e riduzione:
  $ pm(1, 2, -1, 3; 2, 1, 1, 3; 1, -1, 3, 1) arrow.r^(R_2 - 2R_1, \ R_3 - R_1) pm(1, 2, -1, 3; 0, -3, 3, -3; 0, -3, 4, -2) arrow.r^(R_3 - R_2) pm(1, 2, -1, 3; 0, -3, 3, -3; 0, 0, 1, 1). $
  Tre pivot: una sola soluzione. All'indietro: $z = 1$; $-3y + 3 = -3 ==> y = 2$; $x + 4 - 1 = 3 ==> x = 0$.
  $ #cornice($(x, y, z) = (0, 2, 1)$) $
  *Controllo:* $0 + 4 - 1 = 3$, $0 + 2 + 1 = 3$, $0 - 2 + 3 = 1$. ✓
]
#sol("2.2")[
  $ pm(1, 1, -1, 1; 2, 1, 0, 1; 3, 2, -1, 2) arrow.r pm(1, 1, -1, 1; 0, -1, 2, -1; 0, -1, 2, -1) arrow.r pm(1, 0, 1, 0; 0, 1, -2, 1; 0, 0, 0, 0). $
  (La terza riga era la somma delle prime due.) Rango 2, quindi $4 - 2 = 2$ variabili libere: $x_3 = s$, $x_4 = t$, con $x_1 = -s$, $x_2 = 2s - t$:
  $ "Sol" = {s pm(-1; 2; 1; 0) + t pm(0; -1; 0; 1)}, quad dim = 2. $
]
#sol("2.3")[
  $det pm(1, 1, k; 1, k, 1; k, 1, 1) = -(k - 1)^2 (k + 2)$.
  - *$k != 1, -2$:* $det != 0$, rango 3, una sola soluzione (Cramer/Rouché-Capelli). Per simmetria del sistema provo $x = y = z$: $(k + 2) x = 1$, quindi $#cornice($x = y = z = 1/(k + 2)$)$, ed è l'unica.
  - *$k = 1$:* le tre equazioni diventano $x + y + z = 1$: rango 1 = rango completa, $infinity^2$ soluzioni.
  - *$k = -2$:* sommando le tre equazioni si ottiene $0 = 3$: sistema incompatibile. (Infatti il rango dei coefficienti è 2, quello della completa è 3.)
]
#sol("2.4")[
  *Osservazione chiave:* $R_3 = R_1 + R_2$ nella matrice dei coefficienti, per ogni $a$. Quindi il determinante è sempre 0 e non serve calcolarlo. Riduco:
  $ pm(1, 1, 1, 1; 1, 2, a, 2; 2, 3, a + 1, b) arrow.r pm(1, 1, 1, 1; 0, 1, a - 1, 1; 0, 0, 0, b - 3). $
  - *$b != 3$:* l'ultima riga è $0 = b - 3 != 0$: incompatibile.
  - *$b = 3$:* rango 2 per ogni $a$ (le prime due righe non sono mai proporzionali): $infinity^1$ soluzioni. Con $z = t$: $y = 1 - (a - 1)t$, $x = 1 - y - z = (a - 2)t$:
    $ #cornice($(x, y, z) = (0, 1, 0) + t(a - 2, 1 - a, 1)$) $
  Il parametro $a$ cambia la direzione delle soluzioni, ma non il loro numero.
]
#sol("2.5")[
  + $1 + 1 + 0 + 0 = 2$ e $1 - 1 + 0 - 0 = 0$. ✓
  + Omogeneo associato: sottraendo, $2y + 2w = 0$, cioè $y = -w$; poi $x = -z$. Con $z = s$, $w = t$:
    $ #cornice($(x, y, z, w) = (1, 1, 0, 0) + s(-1, 0, 1, 0) + t(0, -1, 0, 1)$) $
  È un piano affine (dimensione 2) in $RR^4$.
]

== Inversa e determinante

#sol("3.1")[
  $det A = 1(1 - 0) - 2(0 - 1) + 0 = 3 != 0$: l'inversa esiste. Con Gauss-Jordan su $(A | I)$ si ottiene
  $ #cornice($A^(-1) = 1/3 pm(1, -2, 2; 1, 1, -1; -1, 2, 1)$) $
  *Controllo:* prima riga di $A$ per le colonne di $3A^(-1)$: $(1, 2, 0) dot (1, 1, -1) = 3$, $(1, 2, 0) dot (-2, 1, 2) = 0$, $(1, 2, 0) dot (2, -1, 1) = 0$. ✓ (Le altre righe allo stesso modo.)
]
#sol("3.2")[
  Uso $R_1$ per azzerare la prima colonna ($R_2 - 2R_1$, $R_4 - R_1$), operazioni che non cambiano il determinante:
  $ det A = det pm(1, 2, 0, 1; 0, -1, 1, -2; 0, 1, 2, 1; 0, -2, 1, 2) = det pm(-1, 1, -2; 1, 2, 1; -2, 1, 2). $
  Ancora: $R_2 + R_1$, $R_3 - 2R_1$:
  $ det pm(-1, 1, -2; 0, 3, -1; 0, -1, 6) = -1 dot (18 - 1) = #cornice($-17$). $
]
#sol("3.3")[
  Sommo tutte le colonne alla prima: ogni riga ha prima entrata $k + 2$; raccolgo e sottraggo la prima riga dalle altre:
  $ det A_k = (k + 2) det pm(1, 1, 1; 0, k - 1, 0; 0, 0, k - 1) = #cornice($(k + 2)(k - 1)^2$). $
  - $k != 1, -2$: $rg A_k = 3$.
  - $k = 1$: tutte le righe sono $(1, 1, 1)$: $rg A_1 = 1$.
  - $k = -2$: $det = 0$ ma il minore $pm(-2, 1; 1, -2)$ vale $3 != 0$: $rg A_(-2) = 2$.
]
#sol("3.4")[
  - $det(2A) = 2^3 det A = 24$ (ogni riga si moltiplica per 2: tre righe).
  - $det(-A) = (-1)^3 dot 3 = -3$.
  - $det(A^(-1)) = 1/det A = 1/3$ (Binet su $A A^(-1) = I$).
  - $det(A^T A) = det A^T dot det A = 3 dot 3 = 9$.
  - $det(A^5) = 3^5 = 243$.
]
#sol("3.5")[
  Il minore $pm(2, 1; 1, 1)$ (righe 2–3, colonne 1–2) vale $1 != 0$, quindi $rg B_k >= 2$ sempre. I suoi due orlati sono
  $ det pm(1, k, 1; 2, 1, k; 1, 1, 1) = (k - 1)(k - 2), quad quad det pm(1, k, 2; 2, 1, 4; 1, 1, 2) = 0. $
  Per il teorema degli orlati: $rg B_k = 3$ se $k != 1, 2$; $rg B_k = 2$ se $k = 1$ oppure $k = 2$.
  _(Nota: la quarta colonna è il doppio della prima, per questo il secondo orlato è sempre nullo.)_
]

== Sottospazi e indipendenza

#sol("4.1")[
  + $U_1 = Span((1, 1, 1))$: sottospazio. ✓
  + $U_2$ no: $(1, 0, 0) in U_2$ ma $-1 dot (1, 0, 0) in.not U_2$.
  + $U_3$ no: il polinomio nullo non ci sta ($0(0) = 0 != 1$).
  + $U_4$ sì: è il nucleo della mappa lineare $p |-> p(1)$. ✓
  + $U_5$ no: $pm(1, 0; 0, 0)$ e $pm(0, 0; 0, 1)$ hanno determinante 0, ma la loro somma $I$ ha determinante 1.
  + $U_6$ sì: se $A = A^T$ e $B = B^T$ allora $(lambda A + mu B)^T = lambda A + mu B$. ✓
]
#sol("4.2")[
  $alpha (1, 0, 1) + beta (0, 1, 1) = (alpha, beta, alpha + beta)$. Per $(1, 2, 3)$: $alpha = 1$, $beta = 2$, $alpha + beta = 3$ ✓, quindi $(1, 2, 3) = v_1 + 2 v_2 in Span$. Per $(1, 2, 4)$ servirebbe $1 + 2 = 4$: falso, quindi $(1, 2, 4) in.not Span(v_1, v_2)$.
]
#sol("4.3")[
  $det pm(1, k, 0; 0, 1, k; k, 0, 1) = 1 + k^3 = (k + 1)(k^2 - k + 1)$. Il secondo fattore non si annulla mai in $RR$, quindi sono dipendenti solo per $k = -1$. Con $k = -1$ i vettori sono $(1, -1, 0)$, $(0, 1, -1)$, $(-1, 0, 1)$ e la loro somma è zero:
  $ (1, -1, 0) + (0, 1, -1) + (-1, 0, 1) = 0. $
]
#sol("4.4")[
  Coordinate nella base $(1, t, t^2)$: $(1, 1, 0)$, $(0, 1, 1)$, $(1, 0, 1)$. Il determinante della matrice che le ha per colonne è $2 != 0$: sono indipendenti. Tre vettori indipendenti in uno spazio di dimensione 3: sono una base.
]
#sol("4.5")[
  Supponiamo $a(v_1 + v_2) + b(v_2 + v_3) + c(v_1 + v_3) = 0$. Raccogliendo:
  $ (a + c) v_1 + (a + b) v_2 + (b + c) v_3 = 0. $
  Per l'indipendenza di $v_1, v_2, v_3$: $a + c = 0$, $a + b = 0$, $b + c = 0$. Sommando: $2(a + b + c) = 0$, quindi $a + b + c = 0$ e da qui $b = 0$, $c = 0$, $a = 0$. ∎ \
  _(Sopra un campo dove $2 = 0$ la conclusione cadrebbe: qui serve dividere per 2.)_
]

== Basi e dimensione

#sol("5.1")[
  $ A arrow.r pm(1, 2, 0, 1; 0, 0, 1, 1; 0, 0, 0, 0). $
  Pivot nelle colonne 1 e 3: $rg A = 2$. Base di $"Col"(A)$: le colonne *originali* 1 e 3, $(1, 2, 1)$ e $(0, 1, 1)$. Base dello spazio delle righe: le righe non nulle della ridotta, $(1, 2, 0, 1)$ e $(0, 0, 1, 1)$. Infine $dim ker A = 4 - 2 = 2$.
]
#sol("5.2")[
  La matrice con colonne i vettori di $cal(B)$ ha determinante $2 != 0$: è una base. Risolvo $alpha(1, 1, 0) + beta(0, 1, 1) + gamma(1, 0, 1) = (3, 1, 2)$:
  $ cases(alpha + gamma = 3, alpha + beta = 1, beta + gamma = 2) quad ==> quad #cornice($[v]_cal(B) = (1, 0, 2)$) $
  *Controllo:* $(1, 1, 0) + 2(1, 0, 1) = (3, 1, 2)$. ✓
]
#sol("5.3")[
  Aggiungo $e_3 = (0, 0, 1, 0)$ ed $e_4 = (0, 0, 0, 1)$. La matrice con righe
  $(1, 1, 0, 0), (0, 1, 1, 0), (0, 0, 1, 0), (0, 0, 0, 1)$ è triangolare superiore con diagonale di 1: determinante 1, quindi sono 4 vettori indipendenti in $RR^4$, una base.
]
#sol("5.4")[
  + $S = {pm(a, b; b, d)}$: base $pm(1, 0; 0, 0)$, $pm(0, 1; 1, 0)$, $pm(0, 0; 0, 1)$; $dim S = 3$.
  + $T = {pm(a, b; 0, -a)}$: base $pm(1, 0; 0, -1)$, $pm(0, 1; 0, 0)$; $dim T = 2$.
]
#sol("5.5")[
  $U$ è il nucleo della mappa lineare $p |-> (p(1), p'(0))$, quindi è un sottospazio. Con $p = c_0 + c_1 t + c_2 t^2 + c_3 t^3$: $p'(0) = c_1 = 0$ e $p(1) = c_0 + c_1 + c_2 + c_3 = 0$. Quindi $c_1 = 0$, $c_0 = -c_2 - c_3$:
  $ p = c_2 (t^2 - 1) + c_3 (t^3 - 1). $
  Base $(t^2 - 1, t^3 - 1)$, $dim U = 2$. _(Controllo: $4 - 2$ condizioni indipendenti $= 2$.)_
]

== Grassmann

#sol("6.1")[
  Variabili libere $y = s$, $w = t$: $x = t$, $z = x + y = s + t$.
  $ U = {s(0, 1, 1, 0) + t(1, 0, 1, 1)}, quad "base" ((0, 1, 1, 0), (1, 0, 1, 1)), quad dim U = 2. $

]
#sol("6.2")[
  $(x, y, z, w) = alpha(1, 0, 1, 0) + beta(0, 1, 1, 1) = (alpha, beta, alpha + beta, beta)$. Eliminando i parametri:
  $ #cornice($W : quad z = x + y, quad w = y$) $
  Due equazioni indipendenti in $RR^4$: dimensione $4 - 2 = 2$. ✓
]
#sol("6.3")[
  + Un vettore di $W$ è $(alpha, beta, alpha + beta, beta)$. Imponendo le equazioni di $U$: $x + y - z = 0$ è automatica, $x - w = alpha - beta = 0$. Quindi $alpha = beta$:
    $ U inter W = Span((1, 1, 2, 1)), quad dim = 1. $
  + Grassmann: $dim(U + W) = 2 + 2 - 1 = 3$. Una base: prendo i generatori di entrambi e tengo quelli indipendenti, per esempio $(0, 1, 1, 0)$, $(1, 0, 1, 1)$, $(1, 0, 1, 0)$.
  + $2 + 2 = 3 + 1$ ✓. La somma *non* è diretta, perché l'intersezione non è ${0}$.
]
#sol("6.4")[
  $(1, k, 1) in U <==> (1, k, 1) = a(1, 1, 0) + b(0, 1, 1) = (a, a + b, b) <==> a = b = 1, space k = 2$.
  - $k != 2$: $U inter W_k = {0}$ e $dim(U + W_k) = 2 + 1 = 3$: $RR^3 = U ⊕ W_k$.
  - $k = 2$: $W_2 subset.eq U$, quindi $U + W_2 = U$ (dimensione 2): la somma non è $RR^3$.
]
#sol("6.5")[
  Due piani distinti $U != W$ per l'origine: $U + W$ contiene strettamente $U$, quindi $dim(U + W) = 3$. Per Grassmann $dim(U inter W) = 2 + 2 - 3 = 1$: una retta. \
  In $RR^4$ no: $dim(U + W)$ può valere 4, e allora $dim(U inter W) = 0$. Esempio: $U = Span(e_1, e_2)$, $W = Span(e_3, e_4)$.
]

== Rette e piani

#sol("7.1")[
  Direzione $B - A = (2, -1, 1)$: $r : (1, 2, 0) + t(2, -1, 1)$, cioè $x = 1 + 2t$, $y = 2 - t$, $z = t$. Eliminando $t = z$:
  $ #cornice($x - 2z = 1, quad y + z = 2$) $
]
#sol("7.2")[
  Cerco $a x + b y + c z = d$. Da $P$: $a = d$; da $Q$: $b = d$; da $R$: $2c = d$. Con $d = 2$: $#cornice($2x + 2y + z = 2$)$. (Controllo sui tre punti: 2, 2, 2. ✓)
]
#sol("7.3")[
  Le direzioni $(1, 2, -1)$ e $(1, 1, 0)$ non sono proporzionali: le rette non sono parallele. Cerco un punto comune:
  $ cases(1 + t = u, 2t = 1 + u, -t = 1) quad ==> quad t = -1, space u = 0, space "ma" 2t = -2 != 1. $
  Nessun punto comune e non parallele: $r$ e $s$ sono *sghembe*.
]
#sol("7.4")[
  Il piano contiene la direzione di $r$ e quella di $s$; normale $n = (1, 2, -1) times (1, 1, 0) = (1, -1, -1)$. Passa per $(1, 0, 0) in r$:
  $ #cornice($x - y - z = 1$) $
  Il punto $(0, 1, 1) in s$ dà $0 - 1 - 1 = -2 != 1$: $s$ è parallela al piano ma non contenuta (coerente con il fatto che le rette sono sghembe).
]
#sol("7.5")[
  Direzione $(1, k, 1)$, normale $(1, 1, -2)$: prodotto scalare $1 + k - 2 = k - 1$.
  - *$k != 1$:* incidenti. Il punto $(1 + t, 1 + k t, t)$ verifica $2 + (k - 1)t = 1$, quindi $t = 1/(1 - k)$ e il punto è $(1 + 1/(1-k), space 1 + k/(1-k), space 1/(1-k))$.
  - *$k = 1$:* retta parallela al piano. Il punto $(1, 1, 0)$ dà $1 + 1 - 0 = 2 != 1$: parallela e non contenuta.
]
#sol("7.6")[
  Da $x = y$ e $2x + z = 1$: pongo $x = t$, quindi $y = t$, $z = 1 - 2t$:
  $ #cornice($r : (0, 0, 1) + t(1, 1, -2)$) $
  _(Controllo: la direzione è perpendicolare a entrambe le normali, $(1, 1, 1)$ e $(1, -1, 0)$.)_
]

== Applicazioni lineari

#sol("8.1")[
  + No: $f(0, 0) = (1, 0) != 0$.
  + No: $g(2(1, 1)) = (4, 2)$ ma $2 g(1, 1) = (2, 2)$.
  + Sì: è $v |-> A v$ con $A = pm(2, 0, -1; 0, 1, 0)$.
  + Sì: valutazioni e derivata sono lineari, quindi lo è la loro somma.
  + No: $det(2I) = 4 != 2 det I$.
]
#sol("8.2")[
  $A = pm(1, -1, 0; 0, 1, -1; -1, 0, 1)$. Nucleo: $x = y = z$, quindi $ker f = Span((1, 1, 1))$, dimensione 1. \
  Immagine: ogni colonna ha somma delle componenti 0, e due colonne sono indipendenti, quindi
  $ Im f = {x + y + z = 0} = Span((1, 0, -1), (-1, 1, 0)), quad rg f = 2. $
  Nullità + rango: $1 + 2 = 3 = dim RR^3$. ✓
]
#sol("8.3")[
  Scrivo $(x, y) = a(1, 1) + b(1, -1)$: $a = (x + y)/2$, $b = (x - y)/2$. Per linearità
  $ f(x, y) = (x + y)/2 (1, 0, 2) + (x - y)/2 (3, 2, 0) = #cornice($(2x - y, space x - y, space x + y)$). $
  Matrice canonica $pm(2, -1; 1, -1; 1, 1)$. *Controllo:* $f(1, 1) = (1, 0, 2)$, $f(1, -1) = (3, 2, 0)$. ✓
]
#sol("8.4")[
  + No: $(2, 4) = 2(1, 2)$, quindi per linearità $f(2, 4) = 2f(1, 2) = (2, 0) != (0, 1)$.
  + Sì, e sono infinite: le condizioni sono compatibili ($g(2, 2) = 2g(1, 1) = 0$), ma fissano $g$ solo su $Span((1, 1))$. Per il teorema di interpolazione basta scegliere liberamente $g(1, 0) in RR^2$: ogni scelta dà una $g$ diversa.
]
#sol("8.5")[
  + $dim ker f = 4 - rg f >= 4 - 2 = 2 > 0$: il nucleo non è ${0}$.
  + $rg g = 2 - dim ker g <= 2 < 3$: l'immagine non può essere tutto $RR^3$.
  + $dim ker h + rg h = 3$: $ker h = {0} <==> rg h = 3 <==> Im h = RR^3$.
]
#sol("8.6")[
  Linearità: $T(lambda p + mu q) = t(lambda p' + mu q') = lambda T(p) + mu T(q)$. \
  $T(a + b t + c t^2) = t(b + 2c t) = b t + 2c t^2$. Quindi $ker T = {b = c = 0} = Span(1)$ (le costanti) e $Im T = Span(t, t^2)$. Matrice:
  $ T(1) = 0, space T(t) = t, space T(t^2) = 2t^2 quad ==> quad #cornice($pm(0, 0, 0; 0, 1, 0; 0, 0, 2)$) $
  Controllo: $1 + 2 = 3 = dim RR[t]_(<= 2)$. ✓
]
#sol("8.7")[
  Immagini della base del dominio: $f(1, 1) = (2, 0)$, $f(1, 0) = (1, 1)$. Coordinate in $cal(C)$: $(p, q) = alpha(1, 1) + beta(0, 1)$ dà $alpha = p$, $beta = q - p$. Quindi $[(2, 0)]_cal(C) = (2, -2)$ e $[(1, 1)]_cal(C) = (1, 0)$:
  $ #cornice($M_(cal(C) <- cal(B))(f) = pm(2, 1; -2, 0)$) $
  *Controllo* con $v = (2, 1) = 1 dot (1, 1) + 1 dot (1, 0)$, cioè $[v]_cal(B) = (1, 1)$: $M [v]_cal(B) = (3, -2)$, che in $cal(C)$ è $3(1, 1) - 2(0, 1) = (3, 1)$. Direttamente: $f(2, 1) = (3, 1)$. ✓
]
#sol("8.8")[
  $tr(lambda A + mu B) = lambda tr A + mu tr B$; è suriettiva perché $tr pm(c, 0; 0, 0) = c$. \
  $ker(tr) = {pm(a, b; c, -a)}$, base $pm(1, 0; 0, -1)$, $pm(0, 1; 0, 0)$, $pm(0, 0; 1, 0)$. Nullità + rango: $3 + 1 = 4 = dim M_2(RR)$. ✓
]
#sol("8.9")[
  $M(f) = pm(1, 1; 0, 1)$, $M(g) = pm(2, 0; 1, -1)$. Attenzione all'ordine: $M(g compose f) = M(g) M(f)$.
  $ M(g compose f) = pm(2, 2; 1, 0), quad quad M(f compose g) = M(f) M(g) = pm(3, -1; 1, -1). $
  Sono diverse: la composizione non è commutativa. *Controllo:* $(g compose f)(x, y) = g(x + y, y) = (2x + 2y, x)$. ✓
]
#sol("8.10")[
  Le colonne sono proporzionali: $rg A = 1$. $ker f$: $x + 2y = 0$, quindi $ker f = Span((-2, 1))$. $Im f = Span((1, 2))$, la retta $y = 2x$. \
  $(1, 1)$ non sta su $y = 2x$: nessun $v$ verifica $f(v) = (1, 1)$ (il sistema $A v = (1, 1)$ è incompatibile).
]

== Misti

#sol("9.1")[
  + Con la matrice che ha i tre vettori come righe, i minori $3 times 3$ valgono $1 - k$, $1 - k$, $-(k - 1)^2$, $-(k - 1)^2$. Sono tutti nulli solo per $k = 1$. Quindi $dim U_k = 3$ per $k != 1$, e $dim U_1 = 2$ (infatti $(1, 1, 2, 2) = (1, 0, 1, 1) + (0, 1, 1, 1)$).
  + $U_1 = Span((1, 0, 1, 1), (0, 1, 1, 1)) = {(a, b, a + b, a + b)}$:
    $ U_1 : quad z = x + y, quad w = x + y. $
  + Su $U_1$: $x + y + z + w = 3(a + b) = 0$, cioè $b = -a$. Quindi $U_1 inter W = Span((1, -1, 0, 0))$, dimensione 1, e per Grassmann $dim(U_1 + W) = 2 + 3 - 1 = 4$: $U_1 + W = RR^4$.
]
#sol("9.2")[
  + $det A_k = 1(2 - k) - 0 + k(0 - 1) = 2 - 2k$. Per $k != 1$: rango 3, $f_k$ iniettiva e suriettiva (biettiva). Per $k = 1$ né l'una né l'altra.
  + $A_1 = pm(1, 0, 1; 0, 1, 1; 1, 1, 2)$, con $R_3 = R_1 + R_2$. Nucleo: $x + z = 0$, $y + z = 0$:
    $ ker f_1 = Span((-1, -1, 1)). $
    Immagine: le prime due colonne sono indipendenti e la terza è la loro somma: $Im f_1 = Span((1, 0, 1), (0, 1, 1))$.
  + $(x, y, z) = a(1, 0, 1) + b(0, 1, 1) = (a, b, a + b)$: $Im f_1 : z = x + y$. Per $(1, 1, 1)$: $1 != 1 + 1$, quindi $(1, 1, 1) in.not Im f_1$.
  + $dim ker f_1 + dim Im f_1 = 1 + 2 = 3 = dim RR^3$. ✓
]
