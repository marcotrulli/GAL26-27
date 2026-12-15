// Sezione M: Matrici e sistemi lineari (note cap. 1, guida §3–5).
#import "orale_comune.typ": *

#sezione("M", [Matrici e sistemi lineari], [19 domande. Note cap. 1 (Def. 1.6 – Cor. 1.30), guida §3–5.])

// ---------------- M.1 ----------------
#domanda("M.1", [Dare la definizione di sistema lineare e fornire un esempio.], breve: [Sistema lineare],
  tipo: "Definizione", guida: "§4", note: "Def. 1.6", tempo: "1 min")

#voce("Temi", [
  - Matrice dei coefficienti $A in cal(M)_KK (m, n)$, colonna dei termini noti $b$, incognite $x$.
  - Forma compatta $A x = b$ e forma estesa con $m$ equazioni in $n$ incognite.
  - Ogni equazione è di grado 1: per questo «lineare».
])

#voce("Risposta", [Un sistema lineare è un’equazione matriciale $A x = b$: $A$ è la matrice dei coefficienti, $b$ la colonna dei termini noti, $x$ il vettore delle incognite. Scritto per righe, sono $m$ equazioni di primo grado in $n$ incognite. Si rappresenta con la matrice completa $(A | b)$.])

#enunciato[
  *Def. 1.6.* Siano $A in cal(M)_KK (m, n)$ e $b in cal(M)_KK (m, 1)$. Un sistema lineare è un’equazione della forma $A x = b$, con $x = (x_1, dots, x_n)^T$. Per esteso:
  $ cases(a_(1 1) x_1 + dots.c + a_(1 n) x_n = b_1, dots.v, a_(m 1) x_1 + dots.c + a_(m n) x_n = b_m) $
]

#voce("Esempio", [
  $ cases(x + y = 2, x - y = 0) quad <-> quad pm(1, 1; 1, -1) pm(x; y) = pm(2; 0), quad (A | b) = mat(1, 1, |, 2; 1, -1, |, 0). $
  Unica soluzione $(1, 1)$: geometricamente, due rette del piano che si incontrano in un punto.
])

#voce("Attenzione", [Un’equazione come $x y = 1$ o $x^2 + y = 0$ non è lineare. Le rette e i piani in $RR^2$ e $RR^3$ sono descritti da sistemi lineari.])

#esercizio([Scrivi la matrice completa del sistema $2x - z = 1$, $x + y + z = 0$.],
  [Le incognite sono $x, y, z$ e manca $y$ nella prima equazione: $(A | b) = mat(2, 0, -1, |, 1; 1, 1, 1, |, 0)$, con $A in cal(M)(2, 3)$.])

#scaletta((
  [Definizione: $A x = b$ con $A in cal(M)_KK (m, n)$, $b in cal(M)_KK (m, 1)$.],
  [Nomi: coefficienti, termini noti, incognite.],
  [Forma estesa: $m$ equazioni lineari in $n$ incognite.],
  [Matrice completa $(A | b)$.],
  [Esempio $2 times 2$ con unica soluzione.],
), seguito: (
  [Cos’è una soluzione? Domanda M.2.],
  [Quante soluzioni può avere? Nessuna, una o infinite (se $KK$ è infinito).],
))

// ---------------- M.2 ----------------
#domanda("M.2", [Dare la definizione di insieme delle soluzioni di un sistema lineare.], breve: [Insieme delle soluzioni],
  tipo: "Definizione", guida: "§4", note: "Def. 1.7", tempo: "1–2 min")

#voce("Temi", [
  - Soluzione: vettore colonna $s$ che soddisfa tutte le equazioni insieme.
  - $"Sol"(A | b) = {s in cal(M)_KK (n, 1) : A s = b}$.
  - Sistema risolubile se $"Sol"(A | b) != emptyset$.
  - I tre casi: nessuna, una, infinite soluzioni.
])

#voce("Risposta", [Una soluzione è un vettore colonna di $KK^n$ che soddisfa simultaneamente tutte le $m$ equazioni. L’insieme di tutte le soluzioni si indica $"Sol"(A | b)$. Il sistema è risolubile quando questo insieme non è vuoto. Le operazioni elementari sulle righe non cambiano $"Sol"(A | b)$, ed è per questo che il metodo di Gauss funziona.])

#enunciato[
  *Def. 1.7.* Una soluzione di $A x = b$ è un vettore $s = (s_1, dots, s_n)^T in cal(M)_KK (n, 1)$ le cui componenti soddisfano tutte le $m$ equazioni. L’insieme delle soluzioni è
  $ "Sol"(A | b) = {s in cal(M)_KK (n, 1) : A s = b} subset.eq cal(M)_KK (n, 1). $
  Il sistema è risolubile se $"Sol"(A | b) != emptyset$.
]

#voce("Esempio", [
  Gli esempi delle note su $RR$:
  - $x + y = 2$, $x - y = 0$: $"Sol" = {(1, 1)^T}$, una soluzione.
  - $x + y = 2$, $x + y = 1$: $"Sol" = emptyset$, perché $2 != 1$.
  - $x + y = 2$, $3x + 3y = 6$: $"Sol" = {(t, 2 - t)^T : t in RR}$, infinite.
])

#voce("Attenzione", [L’insieme delle soluzioni è un sottospazio vettoriale solo se il sistema è omogeneo ($b = 0$). Altrimenti non contiene $0$: è un sottospazio affine (domanda M.10).])

#esercizio([Descrivi $"Sol"(A | b)$ per l’equazione $0 x = b$ al variare di $b in RR$.],
  [Se $b = 0$ ogni $x in RR$ è soluzione: $"Sol" = RR$. Se $b != 0$ l’equazione è «$0 = b$», impossibile: $"Sol" = emptyset$.])

#scaletta((
  [Soluzione: $s in KK^n$ che soddisfa tutte le equazioni insieme.],
  [Definizione di $"Sol"(A | b)$ come insieme.],
  [Risolubile se l’insieme non è vuoto.],
  [I tre casi con un esempio ciascuno.],
  [Le operazioni elementari non cambiano $"Sol"(A | b)$.],
), seguito: (
  [Come si decide quale caso? Rouché-Capelli (M.9).],
  [Che forma ha l’insieme? Teorema di struttura (M.10).],
))

// ---------------- M.3 ----------------
#domanda("M.3", [Spiegare la scrittura matriciale di un sistema lineare.], breve: [Scrittura matriciale],
  tipo: "Spiegare", guida: "§3–4", note: "Def. 1.6", tempo: "1–2 min")

#voce("Temi", [
  - Prodotto righe per colonne: la riga $i$ di $A$ per $x$ dà il primo membro dell’equazione $i$.
  - $A x = b$ come uguaglianza tra vettori colonna di $KK^m$.
  - Lettura per colonne: $A x = x_1 c_1 + dots.c + x_n c_n$.
  - Matrice completa $(A | b)$.
])

#voce("Risposta", [Il prodotto righe per colonne di $A in cal(M)(m, n)$ per $x in cal(M)(n, 1)$ dà un vettore di $m$ componenti, e la componente $i$ è esattamente $a_(i 1) x_1 + dots.c + a_(i n) x_n$. Quindi le $m$ equazioni diventano una sola uguaglianza tra vettori, $A x = b$. Letto per colonne, $A x$ è una combinazione lineare delle colonne di $A$: risolvere il sistema vuol dire scrivere $b$ come combinazione delle colonne.])

#voce("Esempio", [
  $ cases(x + 2y = 5, 3x + 4y = 6) <-> pm(1, 2; 3, 4) pm(x; y) = pm(5; 6) <-> x pm(1; 3) + y pm(2; 4) = pm(5; 6). $
])

#voce("Attenzione", [Le dimensioni devono essere compatibili: $A$ ha tante colonne quante incognite e tante righe quante equazioni.])

#esercizio([Il sistema $A x = b$ con $A = pm(1, 2; 2, 4)$ e $b = (1, 3)^T$ ha soluzioni? Usa la lettura per colonne.],
  [Le colonne $(1, 2)$ e $(2, 4)$ sono parallele, quindi le combinazioni stanno sulla retta $"Span"((1, 2))$. $(1, 3)$ non è su quella retta: nessuna soluzione.])

#scaletta((
  [Prodotto righe per colonne: la riga $i$ di $A x$ è il primo membro dell’equazione $i$.],
  [Le $m$ equazioni diventano $A x = b$.],
  [Lettura per colonne: $A x = x_1 c_1 + dots.c + x_n c_n$.],
  [Matrice completa $(A | b)$, che usa Gauss.],
  [Esempio $2 times 2$ nelle tre scritture.],
), seguito: (
  [Quando esiste una soluzione? Se $b$ è combinazione delle colonne, cioè $rg(A) = rg(A | b)$ (M.9).],
))

// ---------------- M.4 ----------------
#domanda("M.4", [Dare la definizione di matrice a scala. Fornire un esempio e un controesempio.], breve: [Matrice a scala],
  tipo: "Definizione", guida: "§4", note: "Def. 1.8, 1.9", tempo: "1 min")

#voce("Temi", [
  - Ogni riga non nulla inizia con più zeri della precedente.
  - Le righe nulle stanno in fondo.
  - Pivot: primo elemento non nullo di ogni riga non nulla.
  - Un sistema a scala si risolve all’indietro.
])

#enunciato[
  *Def. 1.8.* $A in cal(M)_KK (m, n)$ è a scala se ogni riga non nulla inizia con più zeri della riga precedente e tutte le righe nulle stanno sotto le righe non nulle. \
  *Def. 1.9.* In una matrice a scala, il primo elemento non nullo di ogni riga non nulla si chiama pivot.
]

#voce("Esempio", [
  $ U = pm(1, 2, 3; 0, 0, 4; 0, 0, 0) quad "è a scala: pivot" 1 "e" 4. quad quad pm(0, 1; 1, 0) quad "non è a scala." $
  La seconda non è a scala perché la riga 2 inizia con meno zeri della riga 1. Anche l’identità e la matrice nulla sono a scala.
])

#voce("Attenzione", [I pivot si spostano verso destra scendendo, ma non per forza di una colonna alla volta: in $U$ il secondo pivot salta dalla colonna 1 alla colonna 3.])

#esercizio([$pm(2, 1, 0; 0, 0, 0; 0, 3, 1)$ è a scala? Se no, rendila a scala.],
  [No: la riga nulla sta sopra una riga non nulla. Scambiando $R_2 <-> R_3$ si ottiene $pm(2, 1, 0; 0, 3, 1; 0, 0, 0)$, a scala con pivot $2$ e $3$.])

#scaletta((
  [Condizione 1: ogni riga non nulla inizia con più zeri della precedente.],
  [Condizione 2: le righe nulle stanno in fondo.],
  [Pivot: primo elemento non nullo di ogni riga.],
  [Esempio con due pivot, controesempio $pm(0, 1; 1, 0)$.],
  [Perché conta: un sistema a scala si risolve per sostituzione all’indietro.],
), seguito: (
  [Come si arriva a una matrice a scala? Metodo di Gauss (M.7).],
  [Cos’è il rango? Il numero di pivot (M.5).],
))

// ---------------- M.5 ----------------
#domanda("M.5", [Dare la definizione di rango di una matrice a scala. Fare un esempio.], breve: [Rango],
  tipo: "Definizione", guida: "§4", note: "Def. 1.11", tempo: "1–2 min")

#voce("Temi", [
  - Rango di una matrice a scala: numero dei pivot, cioè delle righe non nulle.
  - Rango di una matrice qualsiasi: rango di una sua riduzione a scala.
  - Non dipende dalla riduzione scelta; $0 <= rg(A) <= min{m, n}$.
])

#voce("Risposta", [Per una matrice a scala il rango è il numero di pivot, che coincide con il numero di righe non nulle. Per una matrice qualsiasi si riduce a scala con Gauss e si contano i pivot. Le riduzioni possibili sono tante, ma il numero di pivot è sempre lo stesso: le operazioni elementari conservano il rango. Più avanti il rango sarà anche la dimensione dello spazio delle colonne (S.17).])

#enunciato[
  *Def. 1.11.* Sia $A in cal(M)_KK (m, n)$ e sia $U$ una sua riduzione a scala. Il rango di $A$, $rg(A)$, è il numero di pivot di $U$. Vale $0 <= rg(A) <= min{m, n}$.
]

#voce("Esempio", [
  Dalle note: $pm(1, 2, 3; 2, 4, 6)$ si riduce a $pm(1, 2, 3; 0, 0, 0)$, rango $1$. $pm(1, 2, 3; 4, 5, 6)$ si riduce a $pm(1, 2, 3; 0, -3, -6)$, rango $2$. La matrice nulla ha rango $0$, l’identità $I_n$ ha rango $n$.
])

#voce("Attenzione", [Il rango si legge solo dopo la riduzione a scala: $pm(1, 2; 2, 4)$ ha due righe non nulle ma rango $1$.])

#esercizio([Calcola $rg pm(1, 1, 2; 2, 2, 4; 1, 0, 1)$.],
  [$R_2 -> R_2 - 2 R_1$ annulla la riga 2; $R_3 -> R_3 - R_1$ dà $(0, -1, -1)$. Scambio $R_2 <-> R_3$: due pivot, quindi $rg = 2$.])

#scaletta((
  [Matrice a scala: rango $=$ numero di pivot $=$ righe non nulle.],
  [Matrice qualsiasi: si riduce a scala e si contano i pivot.],
  [Non dipende dalla riduzione; le operazioni elementari lo conservano.],
  [Limiti: $0 <= rg(A) <= min{m, n}$.],
  [Esempio con rango $1$ e rango $2$.],
), seguito: (
  [A cosa serve? Rouché-Capelli (M.9), invertibilità (M.12), dimensione di $"Col"(A)$ (S.17).],
))

// ---------------- M.6 ----------------
#domanda("M.6", [Dare la definizione delle operazioni elementari sulle righe e fornire un esempio per ciascuna operazione.], breve: [Operazioni elementari],
  tipo: "Definizione", guida: "§4", note: "§1.2", tempo: "1–2 min")

#voce("Temi", [
  - Scambio $R_i <-> R_j$; moltiplicazione $R_i -> k R_i$ con $k != 0$; somma $R_i -> R_i + k R_j$ con $i != j$.
  - Non cambiano l’insieme delle soluzioni del sistema.
  - Sono invertibili; conservano il rango.
])

#voce("Risposta", [Le operazioni elementari sulle righe sono tre: scambiare due righe, moltiplicare una riga per uno scalare non nullo, sommare a una riga un multiplo di un’altra. Sulle equazioni corrispondono a operazioni che non cambiano le soluzioni, quindi $"Sol"(A | b) = "Sol"(U | b')$. Ognuna si può annullare con un’operazione dello stesso tipo.])

#enunciato[
  Sia $A in cal(M)_KK (m, n)$ con righe $R_1, dots, R_m$. Le operazioni elementari sono:
  + $R_i <-> R_j$ (scambio di due righe);
  + $R_i -> k R_i$ con $k in KK$, $k != 0$;
  + $R_i -> R_i + k R_j$ con $k in KK$ e $i != j$.
  Se $(U | b')$ si ottiene da $(A | b)$ con operazioni elementari, allora $"Sol"(A | b) = "Sol"(U | b')$.
]

#voce("Esempio", [
  Su $A = pm(1, 2; 3, 4)$:
  $ R_1 <-> R_2: pm(3, 4; 1, 2), quad R_2 -> 2 R_2: pm(1, 2; 6, 8), quad R_2 -> R_2 - 3 R_1: pm(1, 2; 0, -2). $
])

#voce("Attenzione", [$k = 0$ nella seconda operazione è vietato: cancellerebbe un’equazione e cambierebbe le soluzioni. Effetto sul determinante: $-1$, $times k$, invariato (M.18).])

#esercizio([Quale operazione annulla $R_2 -> R_2 - 3 R_1$?],
  [$R_2 -> R_2 + 3 R_1$: riporta la riga 2 a quella di partenza, perché $R_1$ non è cambiata.])

#scaletta((
  [Le tre operazioni: scambio, moltiplicazione per $k != 0$, somma di un multiplo di un’altra riga.],
  [Un esempio per ciascuna su $pm(1, 2; 3, 4)$.],
  [Non cambiano le soluzioni: $"Sol"(A | b) = "Sol"(U | b')$.],
  [Sono invertibili e conservano il rango.],
), seguito: (
  [Cosa fanno al determinante? Domanda M.18.],
  [A cosa servono? Gauss (M.7) e Gauss-Jordan (M.8).],
))

// ---------------- M.7 ----------------
#domanda("M.7", [Descrivere il metodo di riduzione di Gauss.], breve: [Metodo di Gauss],
  tipo: "Algoritmo", guida: "§4", note: "§1.2 (MEG)", tempo: "3 min")

#voce("Temi", [
  - Input: $A in cal(M)_KK (m, n)$. Output: $U$ a scala, ottenuta con operazioni elementari.
  - I passi: prima colonna non nulla, pivot in alto, zeri sotto il pivot, si ripete sulla sottomatrice.
  - Termina dopo al più $m$ iterazioni; l’output non è unico.
  - Uso: risolvere sistemi, calcolare il rango.
])

#voce("Risposta", [Il metodo di Gauss porta una matrice in forma a scala ripulendo le colonne da sinistra a destra. Si prende la prima colonna non nulla, si porta in alto una riga con un elemento non nullo, e con $R_l -> R_l - (b_(l j) \/ b_(1 j)) R_1$ si annullano gli elementi sotto. Poi si ripete sulla sottomatrice senza la prima riga. Applicato a $(A | b)$ dà un sistema a scala equivalente, che si risolve all’indietro.])

#enunciato[
  *MEG (note §1.2).* Passo 1: se $A$ è a scala, l’output è $U = A$. Passo 2: sia $j$ la prima colonna non nulla e $a_(i j) != 0$; scambio $R_1 <-> R_i$. Passo 3: per ogni $l != 1$ con $b_(l j) != 0$ applico $R_l -> R_l - (b_(l j))/(b_(1 j)) R_1$. Passo 4: riparto dalla sottomatrice senza la prima riga.
]

#voce("Esempio", [
  $ mat(1, 1, 1, |, 6; 2, 1, -1, |, 1; 1, -1, 1, |, 2) ->^(R_2 - 2 R_1 \ R_3 - R_1) mat(1, 1, 1, |, 6; 0, -1, -3, |, -11; 0, -2, 0, |, -4) ->^(R_3 - 2 R_2) mat(1, 1, 1, |, 6; 0, -1, -3, |, -11; 0, 0, 6, |, 18). $
  All’indietro: $z = 3$, poi $-y - 9 = -11$ dà $y = 2$, poi $x = 6 - 2 - 3 = 1$.
])

#voce("Attenzione", [Si annullano solo gli elementi *sotto* il pivot. Ripulire anche sopra è Gauss-Jordan (M.8). Controllo finale: sostituire la soluzione nel sistema di partenza.])

#esercizio([Riduci a scala $pm(0, 2, 4; 1, 1, 1; 2, 4, 6)$ e trova il rango.],
  [$R_1 <-> R_2$: $pm(1, 1, 1; 0, 2, 4; 2, 4, 6)$; $R_3 -> R_3 - 2 R_1$: $(0, 2, 4)$; $R_3 -> R_3 - R_2$: riga nulla. Rango $2$.])

#scaletta((
  [Input e output: da $A$ a $U$ a scala con operazioni elementari.],
  [Passo: prima colonna non nulla, pivot in alto con uno scambio.],
  [Zeri sotto il pivot con $R_l -> R_l - (b_(l j) \/ b_(1 j)) R_1$.],
  [Si ripete sulla sottomatrice; termina in al più $m$ passi.],
  [Esempio $3 times 3$ e risoluzione all’indietro.],
), seguito: (
  [L’output è unico? No, ma il numero di pivot sì (M.5).],
  [Differenza con Gauss-Jordan? M.8.],
))

// ---------------- M.8 ----------------
#domanda("M.8", [Descrivere l’algoritmo di Gauss-Jordan.], breve: [Algoritmo di Gauss-Jordan],
  tipo: "Algoritmo", guida: "§4", note: "§1.2", tempo: "2–3 min")

#voce("Temi", [
  - Dopo Gauss: pivot uguali a $1$ e zeri anche sopra i pivot, da destra verso sinistra.
  - Forma a scala ridotta: ogni pivot vale $1$ ed è l’unico elemento non nullo della sua colonna.
  - Si leggono subito le variabili dipendenti in funzione di quelle libere.
  - Uso: soluzioni dei sistemi, calcolo dell’inversa (M.13).
])

#voce("Risposta", [Gauss-Jordan parte dalla forma a scala data da Gauss. Divido ogni riga per il suo pivot, così i pivot valgono $1$. Poi, partendo dall’ultimo pivot e andando verso sinistra, annullo gli elementi sopra ogni pivot con lo stesso tipo di mossa del passo 3. Il risultato è la forma a scala ridotta, da cui la soluzione si legge senza sostituzioni.])

#voce("Esempio", [
  Continuo l’esempio di M.7:
  $ mat(1, 1, 1, |, 6; 0, -1, -3, |, -11; 0, 0, 6, |, 18) ->^(R_2 dot (-1) \ R_3 \/ 6) mat(1, 1, 1, |, 6; 0, 1, 3, |, 11; 0, 0, 1, |, 3) ->^(R_2 - 3 R_3 \ R_1 - R_3) mat(1, 1, 0, |, 3; 0, 1, 0, |, 2; 0, 0, 1, |, 3) ->^(R_1 - R_2) mat(1, 0, 0, |, 1; 0, 1, 0, |, 2; 0, 0, 1, |, 3). $
  Soluzione letta direttamente: $(1, 2, 3)$.
])

#voce("Attenzione", [Con variabili libere la forma ridotta non diventa l’identità: le colonne senza pivot restano, e le variabili corrispondenti sono i parametri (Def. 1.10).])

#esercizio([Porta in forma ridotta $mat(1, 2, |, 4; 0, 1, |, 1)$.],
  [$R_1 -> R_1 - 2 R_2$ dà $mat(1, 0, |, 2; 0, 1, |, 1)$: soluzione $(2, 1)$.])

#scaletta((
  [Si parte dalla forma a scala di Gauss.],
  [Pivot uguali a $1$ dividendo ogni riga per il suo pivot.],
  [Zeri sopra i pivot, da destra verso sinistra.],
  [Forma a scala ridotta: la soluzione si legge subito.],
  [Applicazione: inversa con $(A | I) -> (I | A^(-1))$.],
), seguito: (
  [E se ci sono variabili libere? Le variabili dipendenti si scrivono in funzione di quelle libere (Def. 1.10).],
))

// ---------------- M.9 ----------------
#domanda("M.9", [Enunciare il teorema di Rouché-Capelli e spiegarne la validità.], breve: [Rouché-Capelli],
  tipo: "Enunciato", guida: "§4", note: "Teor. 1.12", tempo: "3 min")

#voce("Temi", [
  - Risolubile $<==>$ $rg(A) = rg(A | b)$.
  - Se $rg = r$: soluzioni con $n - r$ parametri liberi.
  - Unica soluzione $<==>$ $rg(A) = rg(A | b) = n$.
  - Perché vale: dopo Gauss, una riga «$0 = 1$» compare solo se il rango aumenta.
])

#voce("Risposta", [Riduco $(A | b)$ a scala. Ci sono due casi: o tutti i pivot stanno nella parte $A$, oppure c’è un pivot nell’ultima colonna. Nel secondo caso quella riga dice «$0 = $ numero non nullo» e il sistema è impossibile, e proprio in quel caso $rg(A | b) = rg(A) + 1$. Nel primo caso risolvo per sostituzione: le $r$ variabili dei pivot dipendono dalle altre $n - r$, che restano libere.])

#enunciato[
  *Teor. 1.12 (Rouché-Capelli).* Sia $A x = b$ con $A in cal(M)_KK (m, n)$. Allora:
  + $A x = b$ è risolubile se e solo se $rg(A) = rg(A | b)$;
  + se $rg(A) = rg(A | b) = r$, esistono $v, w_1, dots, w_(n - r)$ con $"Sol"(A | b) = {v + t_1 w_1 + dots.c + t_(n - r) w_(n - r) : t_i in KK}$;
  + $A x = b$ ha un’unica soluzione se e solo se $rg(A) = rg(A | b) = n$.
]

#voce("Dimostrazione", [
  + Gauss su $(A | b)$ dà $(U | b')$ a scala con le stesse soluzioni.
  + Caso pivot nell’ultima colonna: la riga $r + 1$ è «$0 = 1$», nessuna soluzione, e $rg(A) < rg(A | b)$.
  + Caso pivot tutti in $U$: $rg(A) = rg(A | b) = r$, nessuna riga impossibile; le $r$ variabili dei pivot si ricavano all’indietro in funzione delle $n - r$ libere.
  + Unicità: nessun parametro libero, cioè $n - r = 0$.
])

#voce("Esempio", [
  $x + y = 1$, $2x + 2y = k$: $A = pm(1, 1; 2, 2)$ ha rango $1$. $(A | b) -> mat(1, 1, |, 1; 0, 0, |, k - 2)$: se $k = 2$ il rango resta $1$ e ci sono $infinity^1$ soluzioni; se $k != 2$ sale a $2$ e il sistema è impossibile.
])

#esercizio([Un sistema con $3$ equazioni e $5$ incognite può avere un’unica soluzione?],
  [No (Lemma 1.15): servirebbe $rg(A) = 5$, ma $rg(A) <= min{3, 5} = 3$.])

#scaletta((
  [Enunciato: risolubile $<==>$ $rg(A) = rg(A | b)$.],
  [Numero di parametri: $n - r$; soluzione unica $<==>$ $r = n$.],
  [Perché: Gauss su $(A | b)$, due casi per l’ultimo pivot.],
  [Pivot in fondo $=>$ riga «$0 = 1$» e rango che sale.],
  [Esempio con parametro $k$.],
), seguito: (
  [Conseguenza: con $m < n$ mai soluzione unica (Lemma 1.15).],
  [Che struttura ha l’insieme delle soluzioni? M.10.],
))

// ---------------- M.10 ----------------
#domanda("M.10", [Enunciare il teorema di struttura per le soluzioni di un sistema lineare.], breve: [Teorema di struttura],
  tipo: "Enunciato", guida: "§4, §14", note: "Teor. 1.14", tempo: "2 min")

#voce("Temi", [
  - Sistema omogeneo associato $A x = 0$, sempre risolubile.
  - $"Sol"(A | b) = v_P + "Sol"(A | 0)$, con $v_P$ soluzione particolare.
  - Dimostrazione in due righe con la linearità del prodotto.
  - Lettura geometrica: sottospazio affine con giacitura $ker A$.
])

#voce("Risposta", [Se il sistema è risolubile, tutte le soluzioni si ottengono sommando a una soluzione particolare $v_P$ tutte le soluzioni del sistema omogeneo associato. La parte con i parametri dipende solo da $A$; la colonna $b$ sposta soltanto l’insieme. Geometricamente $"Sol"(A | b)$ è il traslato del sottospazio $"Sol"(A | 0)$.])

#enunciato[
  *Teor. 1.14.* Sia $A x = b$ risolubile e sia $v_P in "Sol"(A | b)$. Allora
  $ "Sol"(A | b) = v_P + "Sol"(A | 0) = {v_P + v_0 : v_0 in "Sol"(A | 0)}. $
]

#voce("Dimostrazione", [
  + Se $v_0 in "Sol"(A | 0)$: $A(v_P + v_0) = b + 0 = b$.
  + Se $v in "Sol"(A | b)$: $A(v - v_P) = b - b = 0$, quindi $v = v_P + (v - v_P)$ con $v - v_P in "Sol"(A | 0)$.
])

#voce("Esempio", [
  $x + y + z = 1$: soluzione particolare $v_P = (1, 0, 0)$; omogeneo $x + y + z = 0$ con soluzioni $"Span"((-1, 1, 0), (-1, 0, 1))$. Quindi $"Sol" = (1, 0, 0) + "Span"((-1, 1, 0), (-1, 0, 1))$: un piano che non passa per l’origine.
])

#voce("Attenzione", [La soluzione particolare non è unica: qualsiasi soluzione va bene, l’insieme che si ottiene è lo stesso.])

#esercizio([Le soluzioni di $x - y = 3$ formano un sottospazio vettoriale di $RR^2$?],
  [No: $(0, 0)$ non è soluzione. Sono $(3, 0) + "Span"((1, 1))$, una retta affine parallela a $x = y$.])

#scaletta((
  [Sistema omogeneo associato $A x = 0$: sempre risolubile.],
  [Enunciato: $"Sol"(A | b) = v_P + "Sol"(A | 0)$.],
  [Dimostrazione: le due inclusioni con la linearità.],
  [La parte parametrica dipende solo da $A$.],
  [Esempio: piano $x + y + z = 1$.],
), seguito: (
  [Che cos’è $"Sol"(A | 0)$? Il nucleo di $A$, un sottospazio (S.18).],
  [Che cos’è $"Sol"(A | b)$? Un sottospazio affine (S.25).],
))

// ---------------- M.11 ----------------
#domanda("M.11", [Enunciare e dimostrare il teorema di Cramer.], breve: [Teorema di Cramer],
  tipo: "Enunciato e dimostrazione", guida: "§4–5", note: "Teor. 1.16", tempo: "3–4 min")

#voce("Temi", [
  - Matrice quadrata $A in cal(M)_KK (n)$.
  - $rg(A) = n$ $<==>$ $A x = b$ ha un’unica soluzione per un $b$ $<==>$ per ogni $b$.
  - Dimostrazione con Rouché-Capelli e con i pivot sulla diagonale.
  - Test pratico: basta controllare $A x = 0$.
])

#voce("Risposta", [Nelle note il teorema di Cramer dice che una matrice quadrata ha rango massimo esattamente quando il sistema $A x = b$ ha una sola soluzione, e che basta verificarlo per un $b$ per averlo per tutti. Il motivo: se $rg(A) = n$ i pivot stanno tutti sulla diagonale e nessuna riga può diventare «$0 = 1$», qualunque sia $b$.])

#enunciato[
  *Teor. 1.16 (Cramer).* Sia $A in cal(M)_KK (n)$. Allora $rg(A) = n$ se e solo se $A x = b$ ha un’unica soluzione per un (e quindi per ogni) $b in cal(M)_KK (n, 1)$.
]

#voce("Dimostrazione", [
  + ($=>$) Sia $rg(A) = n$ e $b$ qualsiasi. Gauss su $(A | b)$ dà $(U | b')$ con $U$ quadrata di rango $n$: i pivot sono sulla diagonale.
  + Allora l’ultima colonna non ha pivot: $rg(A | b) = rg(A) = n$, e per Rouché-Capelli la soluzione è unica.
  + ($<==$) Se per un $b$ la soluzione è unica, Rouché-Capelli punto 3 dà $rg(A | b) = rg(A) = n$.
])

#voce("Esempio", [$A = pm(2, 1; 1, 1)$: $A x = 0$ ha solo $x = 0$, quindi $rg(A) = 2$ e $A x = b$ ha una sola soluzione per ogni $b$. Con $A = pm(1, 2; 2, 4)$ invece $A x = 0$ ha $(2, -1)$: rango $1$.])

#voce("Attenzione", [In altri testi «Cramer» indica la regola $x_i = det(A_i) \/ det(A)$. Nelle note del corso è l’enunciato sul rango: conviene dire questo, e citare la regola solo se il prof la chiede.])

#esercizio([Per quali $k$ il sistema $x + k y = 1$, $k x + y = 1$ ha un’unica soluzione?],
  [Serve $rg pm(1, k; k, 1) = 2$, cioè $det = 1 - k^2 != 0$: $k != plus.minus 1$.])

#scaletta((
  [Enunciato: $A$ quadrata, $rg(A) = n$ $<==>$ soluzione unica per un $b$ $<==>$ per ogni $b$.],
  [($=>$) Gauss: pivot sulla diagonale, nessuna riga «$0 = 1$».],
  [Rouché-Capelli punto 3: soluzione unica.],
  [($<==$) Rouché-Capelli al contrario.],
  [Test pratico: basta $b = 0$.],
), seguito: (
  [Legame con l’invertibilità: Teor. 1.18 (M.12).],
  [La regola con i determinanti: $x_i = det(A_i) \/ det(A)$, con $A_i$ = $A$ con la colonna $i$ sostituita da $b$.],
))

// ---------------- M.12 ----------------
#domanda("M.12", [Dare la definizione di matrice invertibile. Fornire un esempio e un controesempio.], breve: [Matrice invertibile],
  tipo: "Definizione", guida: "§3, §5", note: "Def. 1.17, Teor. 1.18", tempo: "2 min")

#voce("Temi", [
  - $A$ quadrata, esiste $B$ con $A B = B A = I_n$; l’inversa è unica.
  - Caratterizzazioni: $rg(A) = n$, soluzione unica di $A x = b$, $det A != 0$.
  - $(A B)^(-1) = B^(-1) A^(-1)$, $(A^T)^(-1) = (A^(-1))^T$.
])

#voce("Risposta", [Una matrice quadrata è invertibile se esiste $B$ con $A B = B A = I_n$; questa $B$ è unica e si chiama $A^(-1)$. Il Teorema 1.18 dice che sono equivalenti: $A$ invertibile, $rg(A) = n$, $A x = b$ ha soluzione unica per ogni $b$; il Teorema 1.28 aggiunge $det A != 0$. Una matrice non quadrata non è mai invertibile.])

#enunciato[
  *Def. 1.17.* $A in cal(M)_KK (n)$ è invertibile se esiste $B in cal(M)_KK (n)$ con $A B = B A = I_n$. \
  *Teor. 1.18.* Sono equivalenti: (1) $A$ è invertibile; (2) $rg(A) = n$; (3) per ogni $b$, $A x = b$ ha un’unica soluzione.
]

#voce("Esempio", [
  $ A = pm(2, 1; 1, 1), quad A^(-1) = pm(1, -1; -1, 2): quad pm(2, 1; 1, 1) pm(1, -1; -1, 2) = pm(1, 0; 0, 1). $
  Controesempio: $pm(1, 2; 2, 4)$ ha rango $1$, quindi non è invertibile.
])

#voce("Attenzione", [Per le matrici quadrate basta controllare $A B = I_n$: l’altra uguaglianza segue (dimostrazione del Teor. 1.18). Per le non quadrate l’inversa non esiste.])

#esercizio([Dimostra che $(A B)^(-1) = B^(-1) A^(-1)$.],
  [$(A B)(B^(-1) A^(-1)) = A (B B^(-1)) A^(-1) = A A^(-1) = I_n$, e allo stesso modo nell’altro ordine (Prop. 1.19).])

#scaletta((
  [Definizione: $A B = B A = I_n$, $A$ quadrata; l’inversa è unica.],
  [Equivalenze: $rg(A) = n$, soluzione unica, $det A != 0$.],
  [Esempio $pm(2, 1; 1, 1)$ con verifica.],
  [Controesempio $pm(1, 2; 2, 4)$, rango $1$.],
  [Proprietà: $(A B)^(-1) = B^(-1) A^(-1)$.],
), seguito: (
  [Come si calcola l’inversa? Gauss-Jordan su $(A | I_n)$ (M.13).],
))

// ---------------- M.13 ----------------
#domanda("M.13", [Dare la definizione di matrice invertibile e descrivere l’algoritmo di Gauss-Jordan per il calcolo dell’inversa.], breve: [Inversa con Gauss-Jordan],
  tipo: "Definizione e algoritmo", guida: "§5", note: "Def. 1.17, Teor. 1.18", tempo: "3 min")

#voce("Temi", [
  - Definizione: vedi M.12.
  - $A X = I_n$ sono $n$ sistemi con la stessa matrice $A$: le colonne di $X$.
  - Si risolvono insieme: $(A | I_n) ->$ Gauss-Jordan.
  - Due esiti: $(I_n | B)$ con $B = A^(-1)$, oppure una riga nulla a sinistra e $A$ non invertibile.
])

#voce("Risposta", [Cercare $X$ con $A X = I_n$ vuol dire risolvere $n$ sistemi $A x = e_i$, uno per colonna. Hanno tutti la matrice $A$, quindi li risolvo insieme scrivendo $(A | I_n)$ e applicando Gauss-Jordan. Se a sinistra arrivo all’identità, a destra leggo $A^(-1)$. Se a sinistra compare una riga nulla, $rg(A) < n$ e $A$ non è invertibile.])

#voce("Esempio", [
  $ mat(2, 1, |, 1, 0; 1, 1, |, 0, 1) ->^(R_1 <-> R_2) mat(1, 1, |, 0, 1; 2, 1, |, 1, 0) ->^(R_2 - 2 R_1) mat(1, 1, |, 0, 1; 0, -1, |, 1, -2) ->^(-R_2 \ R_1 - R_2) mat(1, 0, |, 1, -1; 0, 1, |, -1, 2). $
  Quindi $A^(-1) = pm(1, -1; -1, 2)$.
])

#voce("Attenzione", [Le operazioni si fanno sulle righe intere, comprese le colonne di destra. Controllo obbligatorio alla fine: $A A^(-1) = I_n$.])

#esercizio([Applica l’algoritmo a $M = pm(1, 2; 2, 4)$.],
  [$R_2 -> R_2 - 2 R_1$ dà $mat(1, 2, |, 1, 0; 0, 0, |, -2, 1)$: riga nulla a sinistra, $rg(M) = 1$, $M$ non è invertibile.])

#scaletta((
  [Definizione di invertibile (M.12).],
  [$A X = I_n$ sono $n$ sistemi con la stessa matrice.],
  [Li risolvo insieme: $(A | I_n)$ con Gauss-Jordan.],
  [Esito $(I_n | B)$: $B = A^(-1)$. Esito con riga nulla: non invertibile.],
  [Esempio $2 times 2$ e verifica $A A^(-1) = I$.],
), seguito: (
  [Perché basta $A X = I$? Per matrici quadrate implica $X A = I$ (Teor. 1.18).],
  [Formula per $2 times 2$: $pm(a, b; c, d)^(-1) = 1/(a d - b c) pm(d, -b; -c, a)$.],
))

// ---------------- M.14 ----------------
#domanda("M.14", [Dare la definizione di determinante di una matrice quadrata e calcolare il determinante di una matrice a scelta di ordine 3.], breve: [Determinante],
  tipo: "Definizione e calcolo", guida: "§5", note: "Def. 1.20, Fatto 1.21", tempo: "3 min")

#voce("Temi", [
  - Definizione ricorsiva: $n = 1$ e sviluppo di Laplace per $n >= 2$.
  - Non dipende dalla riga scelta; si può sviluppare anche per colonne.
  - Conviene la riga o colonna con più zeri.
  - Significato: area o volume con segno.
])

#voce("Risposta", [Il determinante è definito per ricorsione: per $n = 1$ è l’unico elemento; per $n >= 2$ si sviluppa lungo una riga con la formula di Laplace, usando i determinanti delle sottomatrici $(n - 1) times (n - 1)$ con i segni $(-1)^(i + j)$. Il risultato non dipende dalla riga scelta e vale anche per colonne. Geometricamente, in $RR^2$ è l’area con segno del parallelogramma delle colonne.])

#enunciato[
  *Def. 1.20.* $det : cal(M)_KK (n) -> KK$ è definito da $det(a) = a$ per $n = 1$, e per $n >= 2$, fissata una riga $i$:
  $ det(A) = sum_(j = 1)^n (-1)^(i + j) a_(i j) det(hat(A)_(i j)), $
  dove $hat(A)_(i j)$ è $A$ senza la riga $i$ e la colonna $j$. *Fatto 1.21:* il valore non dipende dalla riga, e $det(A) = det(A^T)$.
]

#voce("Esempio", [
  Sviluppo lungo la prima riga:
  $ det pm(1, 2, 0; 3, 1, 2; 0, 1, 1) = 1 dot det pm(1, 2; 1, 1) - 2 dot det pm(3, 2; 0, 1) + 0 = 1 dot (-1) - 2 dot 3 = -7. $
  Controllo con Sarrus: $1 + 0 + 0 - 0 - 6 - 2 = -7$.
])

#voce("Figura", grid(columns: (auto, 1fr), column-gutter: 14pt, align: horizon,
  piano(4, 3.3, s: 0.75, o: (0.6, 0.5), (
    segmento((2, 1), (3, 4), grigio, tratteggio: "dashed"),
    segmento((1, 3), (3, 4), grigio, tratteggio: "dashed"),
    freccia((0, 0), (2, 1), blu),
    freccia((0, 0), (1, 3), black),
    scritta((2, 1), [$c_1$], colore: blu, dx: 0.05, dy: -0.05),
    scritta((1, 3), [$c_2$], dx: -0.4, dy: 0.0),
  )),
  text(size: 9.5pt)[Le colonne $c_1 = (2, 1)$ e $c_2 = (1, 3)$ formano un parallelogramma di area $det pm(2, 1; 1, 3) = 6 - 1 = 5$. Il segno è $+$ perché da $c_1$ a $c_2$ si ruota in senso antiorario.],
))

#voce("Attenzione", [Sarrus vale solo per $3 times 3$. Il segno di ogni termine è $(-1)^(i + j)$: a scacchiera, con $+$ in alto a sinistra.])

#esercizio([Calcola $det pm(2, 0, 0; 5, 3, 0; 1, 4, -1)$.],
  [È triangolare inferiore: il determinante è il prodotto della diagonale, $2 dot 3 dot (-1) = -6$ (Lemma 1.23).])

#scaletta((
  [Definizione ricorsiva: $n = 1$, poi Laplace lungo una riga.],
  [Segni $(-1)^(i + j)$ e sottomatrici $hat(A)_(i j)$.],
  [Non dipende dalla riga; vale per colonne perché $det A = det A^T$.],
  [Esempio $3 times 3$ lungo la riga con più zeri, controllo con Sarrus.],
  [Significato: area o volume con segno.],
), seguito: (
  [Matrici triangolari: prodotto della diagonale (Lemma 1.23).],
  [A cosa serve? $det A != 0$ $<==>$ $A$ invertibile (M.19).],
))

// ---------------- M.15 ----------------
#domanda("M.15", [Spiegare la relazione tra il determinante di una matrice e della sua trasposta.], breve: [Determinante della trasposta],
  tipo: "Spiegare", guida: "§5", note: "Fatto 1.21 ii)", tempo: "1–2 min")

#voce("Temi", [
  - $det(A^T) = det(A)$.
  - Conseguenza: Laplace si può fare lungo le colonne.
  - Conseguenza: ogni proprietà vera per le righe vale per le colonne, e viceversa.
])

#voce("Risposta", [Il determinante di una matrice è uguale a quello della sua trasposta. Trasporre scambia righe e colonne, quindi lo sviluppo di Laplace lungo la riga $i$ di $A^T$ è lo sviluppo lungo la colonna $i$ di $A$. Per questo il determinante si può sviluppare anche per colonne, e le proprietà dimostrate sulle colonne (Fatto 1.26) valgono anche sulle righe (Prop. 1.27).])

#enunciato[*Fatto 1.21 ii).* Per ogni $A in cal(M)_KK (n)$ vale $det(A^T) = det(A)$.]

#voce("Esempio", [
  $ det pm(1, 2; 3, 4) = 4 - 6 = -2, quad det pm(1, 3; 2, 4) = 4 - 6 = -2. $
  Per $2 times 2$ si vede subito: $a d - b c$ non cambia scambiando $b$ e $c$.
])

#voce("Attenzione", [Le note enunciano questo fatto senza dimostrarlo. Non confondere con $det(A^(-1)) = 1 \/ det(A)$ (M.16).])

#esercizio([Se $A in cal(M)_RR (3)$ è antisimmetrica ($A^T = -A$), quanto vale $det A$?],
  [$det A = det(A^T) = det(-A) = (-1)^3 det A = -det A$, quindi $det A = 0$.])

#scaletta((
  [Enunciato: $det(A^T) = det(A)$.],
  [Verifica $2 times 2$: $a d - b c$ è simmetrica in $b, c$.],
  [Conseguenza: Laplace anche per colonne.],
  [Conseguenza: righe e colonne hanno le stesse proprietà.],
), seguito: (
  [Esempio d’uso: le antisimmetriche di ordine dispari hanno $det = 0$.],
))

// ---------------- M.16 ----------------
#domanda("M.16", [Spiegare la relazione tra il determinante di una matrice e della sua inversa.], breve: [Determinante dell’inversa],
  tipo: "Spiegare", guida: "§5", note: "Cor. 1.25", tempo: "1–2 min")

#voce("Temi", [
  - $det(A^(-1)) = 1 \/ det(A)$.
  - Dimostrazione con Binet e $det(I_n) = 1$.
  - Conseguenza: se $A$ è invertibile, $det A != 0$.
])

#voce("Risposta", [Se $A$ è invertibile, il determinante dell’inversa è il reciproco del determinante di $A$. Si dimostra con la formula di Binet: $1 = det(I_n) = det(A A^(-1)) = det(A) det(A^(-1))$. In particolare $det A$ non può essere $0$.])

#enunciato[*Cor. 1.25.* Se $A in cal(M)_KK (n)$ è invertibile, allora $det(A^(-1)) = 1 \/ det(A)$.]

#voce("Dimostrazione", [
  + $det(I_n) = 1$ (matrice diagonale, Lemma 1.23).
  + Binet: $1 = det(A A^(-1)) = det(A) dot det(A^(-1))$.
  + Quindi $det A != 0$ e $det(A^(-1)) = 1 \/ det(A)$.
])

#voce("Esempio", [$A = pm(2, 1; 1, 1)$, $det A = 1$; $A^(-1) = pm(1, -1; -1, 2)$, $det A^(-1) = 2 - 1 = 1$. Con $B = pm(2, 0; 0, 4)$: $det B = 8$ e $det B^(-1) = 1\/2 dot 1\/4 = 1\/8$.])

#esercizio([Dalle note: $det A = -2$, $det B = -3$ con $A, B in cal(M)_QQ (3)$. Calcola $det(2 A^(-1) B)$.],
  [$det(2 A^(-1) B) = 2^3 dot (-1\/2) dot (-3) = 8 dot 3\/2 = 12$.])

#scaletta((
  [Enunciato: $det(A^(-1)) = 1 \/ det(A)$.],
  [Dimostrazione: $1 = det(I_n) = det(A) det(A^(-1))$, per Binet.],
  [Conseguenza: $A$ invertibile $=>$ $det A != 0$.],
  [Esempio numerico.],
), seguito: (
  [Vale anche il viceversa? Sì: $det A != 0$ $=>$ invertibile (M.19).],
))

// ---------------- M.17 ----------------
#domanda("M.17", [Enunciare la formula di Binet e spiegarne le conseguenze sull’invertibilità.], breve: [Formula di Binet],
  tipo: "Enunciato", guida: "§5", note: "Teor. 1.24, Cor. 1.25", tempo: "2–3 min")

#voce("Temi", [
  - $det(A B) = det(A) det(B)$ per $A, B$ quadrate dello stesso ordine.
  - $det(A^(-1)) = 1 \/ det(A)$.
  - $A B$ invertibile $<==>$ $A$ e $B$ invertibili.
  - Matrici simili hanno lo stesso determinante (A.17).
])

#voce("Risposta", [La formula di Binet dice che il determinante del prodotto è il prodotto dei determinanti. Le conseguenze sull’invertibilità: dal prodotto $A A^(-1) = I$ segue $det(A^(-1)) = 1 \/ det A$ e quindi $det A != 0$; inoltre $det(A B) != 0$ se e solo se entrambi i fattori hanno determinante non nullo, cioè $A B$ è invertibile se e solo se lo sono $A$ e $B$.])

#enunciato[
  *Teor. 1.24 (Binet).* Per ogni $A, B in cal(M)_KK (n)$: $det(A B) = det(A) dot det(B)$.
]

#voce("Esempio", [
  $A = pm(1, 2; 3, 4)$, $det A = -2$; $B = pm(2, 0; 1, 1)$, $det B = 2$. $A B = pm(4, 2; 10, 4)$ e $det(A B) = 16 - 20 = -4 = (-2) dot 2$.
])

#voce("Attenzione", [Per la somma non vale: $det(A + B) != det A + det B$ in generale. Esempio: $det(I_2 + I_2) = 4$ ma $det I_2 + det I_2 = 2$.])

#esercizio([Dimostra che $det(P^(-1) A P) = det A$.],
  [Binet: $det(P^(-1)) det(A) det(P) = (1\/det P) det A det P = det A$.])

#scaletta((
  [Enunciato: $det(A B) = det A det B$.],
  [Conseguenza 1: $det(A^(-1)) = 1 \/ det A$, quindi $det A != 0$.],
  [Conseguenza 2: $A B$ invertibile $<==>$ $A$ e $B$ invertibili.],
  [Conseguenza 3: $det(P^(-1) A P) = det A$.],
  [Esempio numerico e il controesempio per la somma.],
), seguito: (
  [Si dimostra a lezione? Le note lo enunciano senza dimostrazione.],
))

// ---------------- M.18 ----------------
#domanda("M.18", [Spiegare come varia il determinante di una matrice rispetto alle operazioni elementari sulle righe.], breve: [Determinante e operazioni elementari],
  tipo: "Spiegare", guida: "§5", note: "Fatto 1.26, Prop. 1.27", tempo: "3 min")

#voce("Temi", [
  - Scambio di righe: il determinante cambia segno.
  - $R_i -> k R_i$: il determinante si moltiplica per $k$.
  - $R_i -> R_i + k R_j$: il determinante non cambia.
  - Perché: multilinearità e alternanza (Fatto 1.26), e $det A = det A^T$.
])

#voce("Risposta", [Il determinante è multilineare e alternante sulle colonne, e per $det A = det A^T$ anche sulle righe. Da qui le tre regole: lo scambio cambia il segno, moltiplicare una riga per $k$ moltiplica il determinante per $k$, sommare a una riga un multiplo di un’altra non lo cambia. Questo permette di calcolare il determinante riducendo a scala e moltiplicando i pivot.])

#enunciato[
  *Prop. 1.27.* Per $A in cal(M)_KK (n)$: $R_i <-> R_j$ ($i != j$) dà $det B = -det A$; $R_i -> k R_i$ dà $det B = k det A$; $R_i -> R_i + k R_j$ dà $det B = det A$.
]

#voce("Dimostrazione", [
  + Scambio: per alternanza $0 = det(dots, c_i + c_j, dots, c_i + c_j, dots)$; sviluppando con la multilinearità restano $det(dots, c_i, dots, c_j, dots) + det(dots, c_j, dots, c_i, dots) = 0$.
  + Moltiplicazione: è la multilinearità, Fatto 1.26 1.b).
  + Somma: $det(dots, c_i + k c_j, dots, c_j, dots) = det A + k det(dots, c_j, dots, c_j, dots) = det A + 0$.
])

#voce("Esempio", [
  $ det pm(0, 2; 3, 4) ->^(R_1 <-> R_2) det pm(3, 4; 0, 2) = 6, quad "quindi" quad det pm(0, 2; 3, 4) = -6. $
])

#voce("Attenzione", [Conseguenza: $det(lambda A) = lambda^n det A$, perché si moltiplicano tutte le $n$ righe. Errore tipico: scrivere $lambda det A$.])

#esercizio([Calcola $det pm(1, 2, 3; 2, 5, 7; 1, 3, 5)$ riducendo a scala.],
  [$R_2 - 2 R_1$ e $R_3 - R_1$ danno $pm(1, 2, 3; 0, 1, 1; 0, 1, 2)$; $R_3 - R_2$ dà $pm(1, 2, 3; 0, 1, 1; 0, 0, 1)$. Nessuno scambio né moltiplicazione: $det = 1 dot 1 dot 1 = 1$.])

#scaletta((
  [Le tre regole: scambio $-1$, moltiplicazione $times k$, somma invariato.],
  [Origine: multilinearità e alternanza sulle colonne (Fatto 1.26).],
  [Passaggio alle righe con $det A = det A^T$.],
  [Dimostrazione della regola dello scambio.],
  [Uso: determinante via riduzione a scala.],
), seguito: (
  [Quanto vale $det(lambda A)$? $lambda^n det A$.],
))

// ---------------- M.19 ----------------
#domanda("M.19", [Spiegare il legame fra il determinante e invertibilità di una matrice.], breve: [Determinante e invertibilità],
  tipo: "Enunciato e dimostrazione", guida: "§5", note: "Teor. 1.28", tempo: "3 min")

#voce("Temi", [
  - $A$ invertibile $<==>$ $det A != 0$ $<==>$ $rg(A) = n$ $<==>$ $A x = b$ ha soluzione unica per ogni $b$.
  - ($=>$) da Binet; ($<==$) dalla riduzione a scala.
  - Uso pratico: un test con un solo numero.
])

#voce("Risposta", [Una matrice quadrata è invertibile se e solo se il suo determinante è diverso da zero. Una direzione viene da Binet: $det(A) det(A^(-1)) = 1$. Per l’altra riduco $A$ a scala: le operazioni elementari moltiplicano il determinante per costanti non nulle, quindi $det U != 0$; $U$ è triangolare, quindi i suoi elementi diagonali sono tutti non nulli, ci sono $n$ pivot e $rg(A) = n$.])

#enunciato[
  *Teor. 1.28.* Per $A in cal(M)_KK (n)$ sono equivalenti: (1) $A$ invertibile; (2) $rg(A) = n$; (3) $A x = b$ ha un’unica soluzione per ogni $b$; (4) $det(A) != 0$.
]

#voce("Dimostrazione", [
  + Per il Teor. 1.18 basta (1) $<==>$ (4).
  + (1) $=>$ (4): $det(A) det(A^(-1)) = det(I_n) = 1$, quindi $det A != 0$.
  + (4) $=>$ (1): Gauss porta $A$ in $U$ con $det U = c det A$, $c != 0$. $U$ è triangolare: $0 != det U = u_(1 1) dots.c u_(n n)$.
  + Quindi tutti gli $u_(i i) != 0$: $n$ pivot, $rg(A) = n$, e $A$ è invertibile.
])

#voce("Esempio", [$det pm(1, 2; 2, 4) = 0$: non invertibile, rango $1$. $det pm(2, 1; 1, 1) = 1$: invertibile.])

#esercizio([Per quali $k$ la matrice $pm(1, 0, k; 0, 1, 0; k, 0, 1)$ è invertibile?],
  [Sviluppo lungo la riga 2: $det = 1 dot det pm(1, k; k, 1) = 1 - k^2$. Invertibile per $k != plus.minus 1$.])

#scaletta((
  [Enunciato: invertibile $<==>$ $det != 0$, insieme a rango e soluzioni (Teor. 1.28).],
  [($=>$) Binet: $det A det A^(-1) = 1$.],
  [($<==$) Gauss: $det U = c det A != 0$, $U$ triangolare.],
  [Diagonale tutta non nulla: $n$ pivot, rango $n$.],
  [Esempio con parametro $k$.],
), seguito: (
  [E per matrici non quadrate? Il determinante non è definito; il rango si legge con gli orlati (Teor. 1.29).],
))
