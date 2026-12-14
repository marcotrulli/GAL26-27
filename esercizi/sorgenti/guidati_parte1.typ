// Esercizi guidati, parte 1: esercizi 1–80 (programma del primo midterm, fino a Grassmann).
// Ricostruiti in Typst dal PDF «80 esercizi ragionati per il primo midterm», con i conti ricontrollati.
#import "../../guida_sorgente/stile.typ": *
#import "guidati_comune.typ": *

= La procedura che userai in quasi tutta GAL

#riquadro("metodo", titolo: "Cinque passi")[
  + *Traduci la domanda in un oggetto.* Per i sistemi usa $(A | b)$; per span e basi metti i vettori come colonne; per un sottospazio dato con vincoli scrivi un sistema omogeneo.
  + *Applica Gauss.* Cerca un pivot non nullo, annulla le entrate sotto, ripeti spostandoti a destra. Attenzione ai parametri: se dividi per $lambda - 2$, separa prima il caso $lambda = 2$.
  + *Leggi i pivot.* Numero di pivot $= rg A$. Su $(A | b)$ un pivot nell'ultima colonna significa sistema impossibile. Altrimenti il numero di parametri è $n - rg A$.
  + *Interpreta.* Per una base delle colonne scegli gli indici pivot, ma prendi le colonne della matrice *originale*. Per una base delle righe puoi usare le righe non nulle a scala.
  + *Verifica.* Rimetti la soluzione nel sistema iniziale; controlla che i vettori proposti stiano nello spazio; ricontrolla segni e fattori del determinante.
]
#riquadro("esame", titolo: "Segnali d'allarme")[
  - Un sistema omogeneo non può essere impossibile.
  - Un sottospazio contiene sempre $0$.
  - Tre vettori di $RR^2$ non possono essere indipendenti.
  - In $RR^n$ ogni base ha esattamente $n$ vettori.
]
_Simboli:_ $Span(v_1, dots, v_r)$ è l'insieme delle combinazioni lineari; $rg A$ è il rango; $ker A = {x : A x = 0}$ è il nucleo; $dim W$ è la dimensione. Tutti gli scalari sono reali.

// =====================================================================
= Fondamentali: i primi 10 esercizi

#es("1", "Operazioni fra vettori", [
  Dati $v = (1, 2, -1)^T$ e $w = (3, -2, 4)^T$, calcola $v + w$ e $2v - w$.
], [Se vedi somme o multipli di vettori, lavora coordinata per coordinata. Il segno meno davanti a un vettore cambia tutte le componenti.],
  [*Somma.* $v + w = (1 + 3, 2 - 2, -1 + 4)^T = $ #ris[$(4, 0, 3)^T$].],
  [*Doppio del primo.* $2v = (2, 4, -2)^T$.],
  [*Sottrazione.* $2v - w = (2 - 3, 4 - (-2), -2 - 4)^T = $ #ris[$(-1, 6, -6)^T$].],
  controllo[la seconda componente è $6$, non $2$: sottrarre $-2$ significa aggiungere $2$.],
  regola[calcolare prima $2v$ e poi sottrarre $w$ riduce gli errori di segno.],
)

#es("2", "Una retta nel piano", [
  Trova forma parametrica e cartesiana della retta per $P = (2, 3)$ con direzione $v = (1, 2)$.
], [Punto $+$ un parametro per la direzione; poi elimina il parametro.],
  [*Parametrica.* $(x, y) = (2, 3) + t (1, 2)$, cioè $x = 2 + t$, $y = 3 + 2t$.],
  [*Isola il parametro.* Dalla prima equazione $t = x - 2$.],
  [*Sostituisci.* $y = 3 + 2(x - 2) = 2x - 1$, quindi #ris[$2x - y = 1$].],
  controllo[$P$ soddisfa $2 dot 2 - 3 = 1$; la direzione $(1, 2)$ soddisfa l'equazione omogenea $2 dot 1 - 2 = 0$.],
  regola[la forma parametrica costruisce i punti; quella cartesiana impone un vincolo.],
)

#es("3", [Retta da due punti in $RR^3$], [
  Trova la retta per $A = (1, 2, 3)$ e $B = (2, 1, 0)$ in forma parametrica e cartesiana.
], [La direzione è già data: $B - A$. In $RR^3$ una retta richiede due vincoli indipendenti.],
  [*Direzione.* $B - A = (1, -1, -3)$.],
  [*Parametrica.* #ris[$(x, y, z) = (1, 2, 3) + t (1, -1, -3)$], cioè $x = 1 + t$, $y = 2 - t$, $z = 3 - 3t$.],
  [*Elimina $t$.* Da $t = x - 1$: $y = 3 - x$ e $z = 6 - 3x$, cioè #ris[$x + y = 3$, $3x + z = 6$].],
  controllo[sostituendo $B = (2, 1, 0)$: $2 + 1 = 3$ e $6 + 0 = 6$.],
  regola[con due punti dati, sottrai le coordinate e usa uno dei due come punto iniziale.],
)

#es("4", "Piano da tre punti", [
  Con $A = (0, 1, 1)$, $B = (1, 0, 1)$, $C = (1, 1, 0)$ trova il piano e stabilisci se $P = (1, 2, -1)$ e $Q = (0, 2, -1)$ vi appartengono.
], [Tre punti non allineati danno due direzioni. Per la cartesiana elimina i parametri, oppure cerca una combinazione delle coordinate che resta costante.],
  [*Direzioni.* $B - A = (1, -1, 0)$ e $C - A = (1, 0, -1)$, non proporzionali.],
  [*Parametrica.* $(x, y, z) = (0, 1, 1) + s (1, -1, 0) + t (1, 0, -1)$, cioè $x = s + t$, $y = 1 - s$, $z = 1 - t$.],
  [*Elimina i parametri.* Sommando: $x + y + z = 2$. Quindi #ris[$x + y + z = 2$].],
  [*Testa i punti.* $P$: $1 + 2 - 1 = 2$, #ris[$P$ appartiene]. $Q$: $0 + 2 - 1 = 1 != 2$, #ris[$Q$ no].],
  controllo[anche $A$, $B$, $C$ hanno somma delle coordinate $2$.],
  regola[per testare l'appartenenza conviene quasi sempre la cartesiana.],
)

#es("5", "Compatibilità delle dimensioni", [
  Siano $A in M_(2 times 3)(RR)$, $B in M_(3 times 2)(RR)$, $C in M_(2 times 3)(RR)$. Quali tra $A + C$, $A B$, $B A$, $A C$, $A^T$ esistono? Che dimensioni hanno?
], [Prima di calcolare qualunque prodotto, scrivi solo le dimensioni.],
  [*Somma.* $A + C$ esiste: entrambe $2 times 3$, risultato $2 times 3$.],
  [*Prodotti.* $A B$: $(2 times 3)(3 times 2) -> 2 times 2$. $B A$: $(3 times 2)(2 times 3) -> 3 times 3$.],
  [*Prodotto impossibile.* $A C$: $(2 times 3)(2 times 3)$ non esiste, perché $3 != 2$.],
  [*Trasposta.* $A^T$ esiste sempre ed è $3 times 2$.],
  controllo[$A B$ ha $4$ entrate e $B A$ ne ha $9$: non possono essere la stessa matrice.],
  regola[dimensioni interne uguali; le dimensioni esterne sono quelle del risultato.],
)

#es("6", [Perché $A B != B A$], [
  Date $A = pm(1, 2; 3, 4)$ e $B = pm(2, 0; -1, 1)$, calcola entrambi i prodotti.
], [Non moltiplicare casella per casella: ogni entrata è il prodotto di una riga per una colonna.],
  [*$A B$.* $pm(1 dot 2 + 2(-1), 1 dot 0 + 2 dot 1; 3 dot 2 + 4(-1), 3 dot 0 + 4 dot 1) = $ #ris[$pm(0, 2; 2, 4)$].],
  [*$B A$.* $pm(2 dot 1 + 0 dot 3, 2 dot 2 + 0 dot 4; -1 dot 1 + 1 dot 3, -1 dot 2 + 1 dot 4) = $ #ris[$pm(2, 4; 2, 2)$].],
  controllo[l'entrata $(1, 1)$ vale $0$ nel primo prodotto e $2$ nel secondo: $A B != B A$.],
  regola[il prodotto di matrici non è commutativo: cambiare l'ordine è spesso un errore grave.],
)

#es("7", "Prodotto rettangolare", [
  Calcola $A B$ per $A = pm(1, 2, -1; 0, 1, 3)$ e $B = pm(2, 1; 1, 0; 0, -2)$.
], [Una $2 times 3$ per una $3 times 2$ dà una $2 times 2$: quattro entrate da calcolare.],
  [*Riga 1, colonna 1.* $1 dot 2 + 2 dot 1 + (-1) dot 0 = 4$.],
  [*Riga 1, colonna 2.* $1 dot 1 + 2 dot 0 + (-1)(-2) = 3$.],
  [*Riga 2, colonna 1.* $0 dot 2 + 1 dot 1 + 3 dot 0 = 1$.],
  [*Riga 2, colonna 2.* $0 dot 1 + 1 dot 0 + 3 (-2) = -6$. Dunque #ris[$A B = pm(4, 3; 1, -6)$].],
  controllo[quattro prodotti riga per colonna, risultato $2 times 2$.],
  regola[con matrici rettangolari il controllo delle dimensioni vale quanto il calcolo.],
)

#es("8", "Trasporre un prodotto", [
  Con le matrici dell'esercizio 7 determina $(A B)^T$ e spiega quale prodotto delle trasposte gli è uguale.
], [La trasposizione scambia righe e colonne; in un prodotto inverte anche l'ordine.],
  [*Dal risultato.* $A B = pm(4, 3; 1, -6)$, quindi #ris[$(A B)^T = pm(4, 1; 3, -6)$].],
  [*Dimensioni.* $B^T$ è $2 times 3$, $A^T$ è $3 times 2$: $B^T A^T$ è $2 times 2$.],
  [*Proprietà.* #ris[$(A B)^T = B^T A^T$]. L'ordine $A^T B^T$ qui non funziona nemmeno: $(3 times 2)(2 times 3)$ dà una $3 times 3$.],
  controllo[la prima colonna di $(A B)^T$ è la prima riga di $A B$ scritta in verticale.],
  regola[trasposta del prodotto $=$ prodotto delle trasposte in ordine inverso.],
)

#es("9", "Gauss con soluzione unica", [
  Risolvi $sis(x + y = 5, 2x - y = 1)$ con il metodo di eliminazione di Gauss.
], [Scrivi la matrice completa ed elimina $x$ dalla seconda riga, invece di sostituire a caso.],
  [*Matrice completa.* $pm(augment: #2, 1, 1, 5; 2, -1, 1)$.],
  [*Elimina.* $R_2 arrow.l R_2 - 2R_1$ dà $pm(augment: #2, 1, 1, 5; 0, -3, -9)$.],
  [*Risali.* $-3y = -9$, quindi $y = 3$; poi $x = 5 - y = 2$. #ris[$Sol = {(2, 3)^T}$].],
  controllo[$2 + 3 = 5$ e $2 dot 2 - 3 = 1$.],
  regola[tanti pivot quante incognite e nessuna contraddizione: soluzione unica.],
)

#es("10", "Gauss con infinite soluzioni", [
  Risolvi $sis(x + 2y = 4, 2x + 4y = 8)$ e scrivi la soluzione come vettore fisso più parametro.
], [La seconda equazione sembra il doppio della prima: Gauss farà comparire una riga di zeri.],
  [*Elimina.* $pm(augment: #2, 1, 2, 4; 2, 4, 8) arrow.long^(R_2 - 2R_1) pm(augment: #2, 1, 2, 4; 0, 0, 0)$.],
  [*Conta i parametri.* Una variabile pivot ($x$) e una libera: $y = t$, $t in RR$.],
  [*Isola $x$.* $x = 4 - 2t$, quindi #ris[$Sol = {(4, 0)^T + t (-2, 1)^T : t in RR}$].],
  controllo[per ogni $t$: $(4 - 2t) + 2t = 4$ e $2(4 - 2t) + 4t = 8$.],
  regola[una riga $0 = 0$ non è un problema: indica un vincolo ridondante e di solito un parametro libero.],
)

// =====================================================================
= Gauss, rango, sistemi e matrici inverse (11–26)

#es("11", "Tre incognite, tre pivot", [
  Risolvi $sis(x + y + z = 6, 2x + y + 3z = 13, x - y + z = 2)$ usando solo operazioni sulle righe.
], [Elimina $x$ dalle righe 2 e 3, poi $y$ dalla riga 3.],
  [*Matrice.* $pm(augment: #3, 1, 1, 1, 6; 2, 1, 3, 13; 1, -1, 1, 2)$.],
  [*Primo pivot.* $R_2 arrow.l R_2 - 2R_1$, $R_3 arrow.l R_3 - R_1$: $pm(augment: #3, 1, 1, 1, 6; 0, -1, 1, 1; 0, -2, 0, -4)$.],
  [*Secondo pivot.* $R_3 arrow.l R_3 - 2R_2$: $pm(augment: #3, 1, 1, 1, 6; 0, -1, 1, 1; 0, 0, -2, -6)$.],
  [*Risali.* $z = 3$; $-y + 3 = 1$ dà $y = 2$; $x + 2 + 3 = 6$ dà $x = 1$. #ris[$(1, 2, 3)^T$].],
  controllo[$2 dot 1 + 2 + 3 dot 3 = 13$ e $1 - 2 + 3 = 2$.],
  regola[le operazioni di Gauss non cambiano le soluzioni, ma mostrano in che ordine calcolare le variabili.],
)

#es("12", "Sistema con un parametro libero", [
  Risolvi $sis(x + y + z = 4, 2x + 3y + 4z = 11)$ e descrivi tutte le soluzioni.
], [Due equazioni e tre incognite: probabilmente un parametro libero, ma prima controlla rango e compatibilità.],
  [*Elimina.* $pm(augment: #3, 1, 1, 1, 4; 2, 3, 4, 11) arrow.long^(R_2 - 2R_1) pm(augment: #3, 1, 1, 1, 4; 0, 1, 2, 3)$.],
  [*Pivot.* Colonne 1 e 2; la colonna 3 è libera: $z = t$.],
  [*Risali.* $y = 3 - 2t$; $x + (3 - 2t) + t = 4$ dà $x = 1 + t$.],
  [*In forma vettoriale.* #ris[$Sol = (1, 3, 0)^T + Span((1, -2, 1)^T)$].],
  controllo[$(1 + t) + (3 - 2t) + t = 4$ e $2(1 + t) + 3(3 - 2t) + 4t = 11$.],
  regola[nelle soluzioni parametriche separa sempre il vettore particolare dalle direzioni.],
)

#es("13", "Due parametri liberi", [
  Risolvi $sis(x + y + z + w = 2, 2x + 2y + 3z + 3w = 5)$ e di' quanti parametri servono.
], [Il numero di variabili libere è (incognite) $-$ (rango), non il numero di righe.],
  [*Riduci.* $R_2 arrow.l R_2 - 2R_1$: $pm(augment: #4, 1, 1, 1, 1, 2; 0, 0, 1, 1, 1)$.],
  [*Pivot.* Colonne 1 e 3, rango 2: servono $4 - 2 = 2$ parametri.],
  [*Variabili libere.* $y = s$, $w = t$: $z = 1 - t$ e $x = 2 - s - (1 - t) - t = 1 - s$.],
  [*Risultato.* #ris[$(x, y, z, w)^T = (1, 0, 1, 0)^T + s (-1, 1, 0, 0)^T + t (0, 0, -1, 1)^T$].],
  controllo[seconda equazione: $2(x + y) + 3(z + w) = 2 dot 1 + 3 dot 1 = 5$.],
  regola[le variabili libere sono quelle delle colonne senza pivot, non le ultime per abitudine.],
)

#es("14", "Riconoscere un sistema impossibile", [
  Quante soluzioni ha $sis(x + y = 1, 2x + 2y = 3)$? Rispondi senza cercare $x, y$.
], [Se i coefficienti sono proporzionali, confronta anche i termini noti.],
  [*Matrice completa.* $pm(augment: #2, 1, 1, 1; 2, 2, 3)$.],
  [*Elimina.* $R_2 arrow.l R_2 - 2R_1$ dà $pm(augment: #2, 1, 1, 1; 0, 0, 1)$.],
  [*Interpreta.* L'ultima riga dice $0 = 1$: assurdo.],
  controllo[$rg A = 1$ ma $rg(A | b) = 2$: #ris[$Sol = emptyset$].],
  regola[un pivot nell'ultima colonna della completa significa nessuna soluzione, qualunque sia il numero di incognite.],
)

#es("15", "Rango e nucleo di una matrice", [
  Per $A = pm(1, 2, 3; 2, 4, 6; 1, 1, 1)$ trova $rg A$ e tutte le soluzioni di $A x = 0$.
], [Rango e nucleo escono dalla stessa riduzione a scala.],
  [*Prima colonna.* $R_2 arrow.l R_2 - 2R_1$, $R_3 arrow.l R_3 - R_1$: $pm(1, 2, 3; 0, 0, 0; 0, -1, -2)$.],
  [*Riordina.* $pm(1, 2, 3; 0, -1, -2; 0, 0, 0)$: due pivot, #ris[$rg A = 2$].],
  [*Omogeneo.* $-y - 2z = 0$ dà $y = -2z$; $x + 2(-2z) + 3z = 0$ dà $x = z$.],
  [*Parametrizza.* #ris[$ker A = Span((1, -2, 1)^T)$], di dimensione $1 = 3 - 2$.],
  controllo[$A (1, -2, 1)^T = (1 - 4 + 3, 2 - 8 + 6, 1 - 2 + 1)^T = 0$.],
  regola[il nucleo non si legge dalle colonne: si risolve $A x = 0$, una variabile per colonna.],
)

#es("16", [Nucleo in $RR^4$], [
  Trova una base di $ker A$ per $A = pm(1, 1, 0, 1; 0, 1, 1, 0)$.
], [La matrice è già a scala con pivot nelle colonne 1 e 2: le colonne 3 e 4 danno i parametri.],
  [*Equazioni.* $x_1 + x_2 + x_4 = 0$ e $x_2 + x_3 = 0$.],
  [*Liberi.* $x_3 = s$, $x_4 = t$; la seconda dà $x_2 = -s$.],
  [*Calcola $x_1$.* $x_1 = -x_2 - x_4 = s - t$.],
  [*Separa.* $(s - t, -s, s, t)^T = s (1, -1, 1, 0)^T + t (-1, 0, 0, 1)^T$, quindi #ris[base ${(1, -1, 1, 0)^T, (-1, 0, 0, 1)^T}$].],
  controllo[entrambi i vettori soddisfano $A v = 0$. Sono indipendenti: nelle coordinate 3 e 4 hanno $(1, 0)$ e $(0, 1)$.],
  regola[$dim ker A = 4 - rg A = 2$: la base è data dai vettori che moltiplicano $s$ e $t$.],
)

#es("17", "Rouché-Capelli con due termini noti", [
  Per $A = pm(1, 1; 2, 2; 1, -1)$ discuti $A x = b$ con $b = (2, 4, 0)^T$ e con $b = (2, 5, 0)^T$.
], [Stessa matrice dei coefficienti, termini noti diversi: rango di $A$ e nucleo non cambiano, la compatibilità può cambiare.],
  [*Rango di $A$.* Le righe $(1, 1)$ e $(1, -1)$ sono indipendenti: $rg A = 2$.],
  [*Primo termine noto.* $x + y = 2$, la seconda è il doppio della prima, $x - y = 0$: #ris[$x = y = 1$, soluzione unica].],
  [*Secondo termine noto.* $x + y = 2$ e $2(x + y) = 5$: dalla prima si avrebbe $4$, non $5$. #ris[Nessuna soluzione].],
  controllo[nel primo caso $rg(A | b) = 2$. Nel secondo $R_2 - 2R_1$ dà la riga $0 = 1$, quindi $rg(A | b) = 3$.],
  regola[in $A x = b$ conta il confronto tra $rg A$ e $rg(A | b)$: il solo rango di $A$ non basta.],
)

#es("18", [Inversa di una $2 times 2$ con Gauss-Jordan], [
  Trova l'inversa di $A = pm(1, 2; 3, 4)$ senza usare la formula a memoria.
], [Affianca l'identità: le operazioni che portano $A$ in $I$ portano $I$ in $A^(-1)$.],
  [*Matrice aumentata.* $pm(augment: #2, 1, 2, 1, 0; 3, 4, 0, 1)$.],
  [*Sotto il primo pivot.* $R_2 arrow.l R_2 - 3R_1$: $pm(augment: #2, 1, 2, 1, 0; 0, -2, -3, 1)$.],
  [*Normalizza.* $R_2 arrow.l -1/2 R_2$: $pm(augment: #2, 1, 2, 1, 0; 0, 1, 3/2, -1/2)$.],
  [*Sopra il pivot.* $R_1 arrow.l R_1 - 2R_2$: $pm(augment: #2, 1, 0, -2, 1; 0, 1, 3/2, -1/2)$, quindi #ris[$A^(-1) = pm(-2, 1; 3/2, -1/2)$].],
  controllo[prima riga di $A A^(-1)$: $-2 + 3 = 1$ e $1 - 1 = 0$. Seconda: $-6 + 6 = 0$ e $3 - 2 = 1$.],
  regola[con $(A | I) -> (I | A^(-1))$ non serve una formula diversa per ogni dimensione.],
)

#es("19", [Inversa di una $3 times 3$ triangolare], [
  Calcola l'inversa di $A = pm(1, 1, 0; 0, 1, 2; 0, 0, 1)$ con Gauss-Jordan.
], [Triangolare superiore con diagonale non nulla: è invertibile. Lavora dal basso verso l'alto per annullare sopra i pivot.],
  [*Imposta.* $pm(augment: #3, 1, 1, 0, 1, 0, 0; 0, 1, 2, 0, 1, 0; 0, 0, 1, 0, 0, 1)$.],
  [*Terza colonna.* $R_2 arrow.l R_2 - 2R_3$: $R_2 = (0, 1, 0 | 0, 1, -2)$.],
  [*Seconda colonna.* $R_1 arrow.l R_1 - R_2$: $R_1 = (1, 0, 0 | 1, -1, 2)$.],
  [*Leggi la destra.* #ris[$A^(-1) = pm(1, -1, 2; 0, 1, -2; 0, 0, 1)$].],
  controllo[la prima riga di $A A^(-1)$ è la somma delle prime due righe dell'inversa: $(1, 0, 0)$. La seconda è riga 2 più due volte riga 3: $(0, 1, 0)$.],
  regola[in Gauss-Jordan ogni operazione va applicata a tutta la riga, compresa la parte a destra della barra.],
)

#es("20", "Perché una matrice non è invertibile", [
  Studia $A = pm(1, 2; 2, 4)$: imposta $(A | I_2)$ e spiega perché non puoi arrivare a $(I_2 | B)$.
], [Basta che una riga dei coefficienti diventi nulla per vedere che il rango non è massimo.],
  [*Inizia.* $pm(augment: #2, 1, 2, 1, 0; 2, 4, 0, 1)$.],
  [*Elimina.* $R_2 arrow.l R_2 - 2R_1$: $pm(augment: #2, 1, 2, 1, 0; 0, 0, -2, 1)$.],
  [*Interpreta.* A sinistra manca il secondo pivot: $rg A = 1 < 2$, quindi #ris[$A$ non è invertibile].],
  controllo[la seconda riga di $A$ è il doppio della prima e $det A = 4 - 4 = 0$.],
  regola[se il rango della parte sinistra è minore dell'ordine, Gauss-Jordan si ferma: l'inversa non esiste.],
)

#es("21", "Parametro: soluzione unica o infinite", [
  Risolvi al variare di $lambda in RR$: $sis(x + y = 2, x + lambda y = 2)$.
], [Non dividere subito per $lambda - 1$: quando quel fattore è zero la risposta può cambiare del tutto.],
  [*Sottrai.* $R_2 arrow.l R_2 - R_1$ dà $(lambda - 1) y = 0$.],
  [*$lambda != 1$.* $y = 0$, $x = 2$: #ris[soluzione unica $(2, 0)^T$].],
  [*$lambda = 1$.* Resta $x + y = 2$; con $y = t$: #ris[$(x, y)^T = (2, 0)^T + t (-1, 1)^T$].],
  controllo[per $lambda != 1$, $rg A = 2$; per $lambda = 1$, $rg A = 1 = rg(A | b)$.],
  regola[con un parametro la prima domanda è: per quali valori un pivot si annulla?],
)

#es("22", "Parametro: unica o impossibile", [
  Risolvi al variare di $lambda$: $sis(x + y = 2, x + lambda y = 3)$. Confronta con l'esercizio 21.
], [Stessa matrice dei coefficienti, termine noto diverso: ora il caso critico può essere impossibile.],
  [*Elimina.* $R_2 arrow.l R_2 - R_1$ dà $(lambda - 1) y = 1$.],
  [*$lambda != 1$.* $y = 1/(lambda - 1)$ e $x = 2 - 1/(lambda - 1)$: #ris[soluzione unica].],
  [*$lambda = 1$.* $0 dot y = 1$: #ris[nessuna soluzione].],
  controllo[qui per $lambda = 1$ si ha $rg A = 1$ e $rg(A | b) = 2$. Nell'esercizio 21 erano uguali e le soluzioni erano infinite.],
  regola[un pivot nullo da solo non dice quante soluzioni ci sono: guarda anche la colonna dei termini noti.],
)

#es("23", "Due valori eccezionali del parametro", [
  Discuti $sis(x + y = 1, (lambda - 1) y + z = 1, (lambda + 2) z = lambda + 2)$.
], [La matrice è triangolare: i pivot che possono annullarsi suggeriscono i casi $lambda = 1$ e $lambda = -2$.],
  [*$lambda != 1, -2$.* Dall'ultima $z = 1$; la seconda dà $(lambda - 1) y = 0$, quindi $y = 0$; poi $x = 1$. #ris[Soluzione unica $(1, 0, 1)^T$].],
  [*$lambda = 1$.* L'ultima dà $3z = 3$, $z = 1$; la seconda diventa $z = 1$, ridondante. Con $y = t$: #ris[$Sol = (1, 0, 1)^T + Span((-1, 1, 0)^T)$].],
  [*$lambda = -2$.* L'ultima diventa $0 = 0$. Con $z = t$: $-3y + t = 1$, quindi $y = (t - 1)/3$ e $x = 1 - y = (4 - t)/3$.],
  [*In forma vettoriale.* #ris[$Sol = (4/3, -1/3, 0)^T + t (-1/3, 1/3, 1)^T$].],
  controllo[per $lambda = -2$: $x + y = 1$ e $-3y + z = 1$ valgono per ogni $t$; l'ultima è automatica.],
  regola[se più pivot dipendono dal parametro, separa ogni zero prima di dividere: i casi eccezionali possono comportarsi in modo diverso.],
)

#es("24", "Parametro nella colonna dei termini noti", [
  Studia $sis(x + y = 1, 2x + 2y = lambda)$ e, quando esiste, scrivi la soluzione generale.
], [Il rango dei coefficienti è fisso; il termine noto può diventare compatibile solo per un valore del parametro.],
  [*Elimina.* $R_2 arrow.l R_2 - 2R_1$: $pm(augment: #2, 1, 1, 1; 0, 0, lambda - 2)$.],
  [*$lambda != 2$.* La seconda riga chiede $0 = lambda - 2 != 0$: #ris[impossibile].],
  [*$lambda = 2$.* Resta $x + y = 1$: #ris[$Sol = (1, 0)^T + Span((-1, 1)^T)$].],
  controllo[$lambda = 2$ è proprio il doppio del primo termine noto.],
  regola[con parametri si può avere nessuna soluzione per quasi tutti i valori e infinite per uno solo.],
)

#es("25", "Potenze di una matrice nilpotente", [
  Per $N = pm(0, 1, 0, 0; 0, 0, 1, 0; 0, 0, 0, 1; 0, 0, 0, 0)$ calcola $N^2$, $N^3$, $N^4$ e $N^2026$.
], [Prima di pensare a 2026 moltiplicazioni cerca una struttura: gli 1 sopra la diagonale «salgono» a ogni potenza.],
  [*$N^2$.* Restano 1 solo nelle posizioni $(1, 3)$ e $(2, 4)$: $N^2 = pm(0, 0, 1, 0; 0, 0, 0, 1; 0, 0, 0, 0; 0, 0, 0, 0)$.],
  [*$N^3$.* Resta solo la posizione $(1, 4)$: $N^3 = pm(0, 0, 0, 1; 0, 0, 0, 0; 0, 0, 0, 0; 0, 0, 0, 0)$.],
  [*$N^4$.* $N^4 = N^3 N = 0$: l'unico 1 di $N^3$ è nella colonna 4 e la riga 4 di $N$ è nulla.],
  [*Conclusione.* Per $k >= 4$, $N^k = N^4 N^(k - 4) = 0$: #ris[$N^2026 = 0$].],
  controllo[$N != 0$ ma una sua potenza è zero: questa proprietà si chiama nilpotenza.],
  regola[per esponenti grandi calcola le prime potenze e cerca uno schema che puoi giustificare.],
)

#es("26", "Ricostruire una matrice da due immagini", [
  Trova $X in M_2(RR)$ con $X (1, 1)^T = (3, 4)^T$ e $X (1, -1)^T = (1, 2)^T$.
], [Una matrice agisce per colonne: con $X = (c_1 | c_2)$ si ha $X (1, 1)^T = c_1 + c_2$.],
  [*Equazioni.* $c_1 + c_2 = (3, 4)^T$ e $c_1 - c_2 = (1, 2)^T$.],
  [*Somma.* $2c_1 = (4, 6)^T$, quindi $c_1 = (2, 3)^T$.],
  [*Sottrai.* $2c_2 = (2, 2)^T$, quindi $c_2 = (1, 1)^T$.],
  [*Matrice.* #ris[$X = pm(2, 1; 3, 1)$].],
  controllo[$X (1, 1)^T = (3, 4)^T$ e $X (1, -1)^T = (1, 2)^T$.],
  regola[se conosci l'azione su combinazioni dei vettori canonici, ricostruisci le colonne con un piccolo sistema.],
)

// =====================================================================
= Determinanti: scegliere il calcolo più intelligente (27–36)

#es("27", [Determinante $2 times 2$], [
  Calcola $det A$ per $A = pm(3, 2; 5, 4)$ e decidi se $A$ è invertibile.
], [Per ordine 2 la formula è $a d - b c$.],
  [*Entrate.* $a = 3$, $b = 2$, $c = 5$, $d = 4$.],
  [*Formula.* $det A = 3 dot 4 - 2 dot 5 = $ #ris[$2$].],
  [*Conclusione.* $det A != 0$: #ris[$A$ è invertibile] e ha rango 2.],
  controllo[le colonne $(3, 5)^T$ e $(2, 4)^T$ non sono proporzionali, quindi sono indipendenti.],
  regola[per una matrice quadrata: $det A != 0 <=> rg A = n <=> A$ invertibile.],
)

#es("28", [Determinante $3 times 3$ con Gauss], [
  Calcola $det A$ per $A = pm(1, 2, 3; 2, 5, 8; 1, 0, 1)$ usando Gauss.
], [Le mosse $R_i arrow.l R_i + k R_j$ non cambiano il determinante. Punta a una triangolare.],
  [*Primo pivot.* $R_2 arrow.l R_2 - 2R_1$, $R_3 arrow.l R_3 - R_1$: $pm(1, 2, 3; 0, 1, 2; 0, -2, -2)$.],
  [*Secondo pivot.* $R_3 arrow.l R_3 + 2R_2$: $U = pm(1, 2, 3; 0, 1, 2; 0, 0, 2)$.],
  [*Diagonale.* $det U = 1 dot 1 dot 2 = 2$, senza fattori correttivi: #ris[$det A = 2$].],
  controllo[se avessi scambiato due righe avresti dovuto cambiare il segno.],
  regola[Gauss è spesso il metodo più rapido per il determinante, se tieni traccia delle operazioni usate.],
)

#es("29", "Laplace lungo la colonna con più zeri", [
  Calcola $det pm(4, 0, 3; 1, 2, 0; 7, 3, 0)$ con lo sviluppo di Laplace.
], [La terza colonna ha un solo elemento non nullo: lo sviluppo ha un solo termine.],
  [*Segno.* Per l'entrata $(1, 3)$ il segno è $(-1)^(1 + 3) = +1$.],
  [*Minore.* Togli riga 1 e colonna 3: resta $pm(1, 2; 7, 3)$.],
  [*Calcolo.* $det A = 3 det pm(1, 2; 7, 3) = 3 (3 - 14) = $ #ris[$-33$].],
  controllo[gli altri due elementi della colonna 3 sono zero: nessun altro addendo.],
  regola[per Laplace scegli la riga o colonna con più zeri, non per forza la prima.],
)

#es("30", [Determinante di una triangolare $4 times 4$], [
  Calcola $det pm(2, 1, 0, 0; 0, -3, 2, 0; 0, 0, 1, 4; 0, 0, 0, 5)$.
], [La matrice è già triangolare: Gauss o Laplace sarebbero lavoro inutile.],
  [*Struttura.* Tutte le entrate sotto la diagonale sono zero.],
  [*Diagonale.* $det A = 2 dot (-3) dot 1 dot 5 = $ #ris[$-30$].],
  [*Interpretazione.* $det A != 0$: rango 4, matrice invertibile.],
  controllo[il segno negativo viene dall'unico elemento negativo della diagonale.],
  regola[per una triangolare il determinante è il prodotto delle entrate diagonali.],
)

#es("31", "Determinante con parametro al quadrato", [
  Per $A_lambda = pm(lambda, 1; 1, lambda)$ trova i valori di $lambda$ per cui non è invertibile.
], [Un determinante con parametro è un polinomio: i suoi zeri sono i candidati in cui il rango cala.],
  [*Calcolo.* $det A_lambda = lambda^2 - 1$.],
  [*Fattorizza.* $lambda^2 - 1 = (lambda - 1)(lambda + 1)$.],
  [*Conclusione.* #ris[$A_lambda$ non è invertibile per $lambda = plus.minus 1$]; per ogni altro $lambda$ lo è.],
  controllo[per $lambda = 1$ le righe sono uguali; per $lambda = -1$ la seconda è l'opposto della prima.],
  regola[fattorizza prima di discutere i casi.],
)

#es("32", "Rango dal determinante con due parametri critici", [
  Per $A_lambda = pm(1, 1, 0; 0, lambda, 2; 0, 0, lambda - 2)$ trova per quali $lambda$ il rango è 3, e quanto vale negli altri casi.
], [È già triangolare: non serve lo sviluppo completo.],
  [*Determinante.* $det A_lambda = lambda (lambda - 2)$.],
  [*Caso generale.* Per $lambda in.not {0, 2}$: #ris[$rg A_lambda = 3$].],
  [*$lambda = 0$.* $A_0 = pm(1, 1, 0; 0, 0, 2; 0, 0, -2)$: la terza riga è l'opposto della seconda, #ris[rango 2].],
  [*$lambda = 2$.* $A_2 = pm(1, 1, 0; 0, 2, 2; 0, 0, 0)$: due pivot, #ris[rango 2].],
  controllo[in entrambi i casi speciali c'è un minore $2 times 2$ non nullo, quindi il rango non scende a 1.],
  regola[$det A = 0$ dice solo che $rg A < n$; per sapere quanto è sceso servono Gauss o i minori.],
)

#es("33", "Proprietà dei determinanti senza matrici esplicite", [
  Sia $A in M_3(RR)$ con $det A = 2$. Calcola $det(A^(-1))$, $det(A^2)$, $det(A^T A)$, $det(3A)$.
], [Con il solo $det A$ si usano Binet, la trasposta e la regola dello scalare: non serve inventare una matrice.],
  [*Inversa.* $det A != 0$, quindi $A^(-1)$ esiste e #ris[$det(A^(-1)) = 1/2$].],
  [*Quadrato.* #ris[$det(A^2) = 2 dot 2 = 4$].],
  [*Trasposta per matrice.* #ris[$det(A^T A) = det A^T det A = 4$].],
  [*Scalare.* #ris[$det(3A) = 3^3 det A = 54$].],
  controllo[$det(3A) != 3 det A$: il fattore 3 moltiplica tutte e tre le righe.],
  regola[$det(A B) = det A det B$, $det A^T = det A$, $det(c A) = c^n det A$.],
)

#es("34", "Tenere conto di uno scambio di righe", [
  Calcola $det A$ per $A = pm(0, 1, 2; 2, 0, 3; 1, 1, 1)$ con Gauss, correggendo il segno.
], [Il primo pivot è zero: scambia due righe e scrivi subito il fattore $-1$.],
  [*Scambio.* $B = pm(2, 0, 3; 0, 1, 2; 1, 1, 1)$ e $det A = -det B$.],
  [*Primo pivot.* $R_3 arrow.l R_3 - 1/2 R_1$: $pm(2, 0, 3; 0, 1, 2; 0, 1, -1/2)$.],
  [*Secondo pivot.* $R_3 arrow.l R_3 - R_2$: $U = pm(2, 0, 3; 0, 1, 2; 0, 0, -5/2)$.],
  [*Diagonale.* $det U = 2 dot 1 dot (-5/2) = -5$, quindi #ris[$det A = 5$].],
  controllo[con Laplace sulla prima riga: $-1 dot (2 - 3) + 2 dot (2 - 0) = 1 + 4 = 5$.],
  regola[annota il segno nel momento dello scambio, non alla fine.],
)

#es("35", "Più valori eccezionali dal determinante", [
  Per $B_lambda = pm(1, lambda, 1; 0, lambda - 1, 1; 0, 0, lambda + 2)$ trova i valori che la rendono non invertibile.
], [La struttura triangolare mostra già i fattori.],
  [*Diagonale.* $det B_lambda = (lambda - 1)(lambda + 2)$.],
  [*Zeri.* $det B_lambda = 0 <=> lambda = 1$ oppure $lambda = -2$.],
  [*Conclusione.* #ris[Non invertibile per $lambda = 1, -2$]; per gli altri valori rango 3.],
  controllo[i valori eccezionali sono quelli che annullano un elemento della diagonale.],
  regola[se la matrice è già triangolare, guarda la diagonale prima di fare qualunque operazione.],
)

#es("36", [Determinante $4 times 4$ con Laplace], [
  Calcola $det A$ per $A = pm(1, 0, 2, 0; 2, 0, 1, 0; 0, 3, 1, 0; 1, 0, 0, 2)$.
], [L'ultima colonna ha un solo elemento non nullo: Laplace riduce subito a una $3 times 3$.],
  [*Quarta colonna.* Unico termine in $(4, 4)$, segno $+$: $det A = 2 det pm(1, 0, 2; 2, 0, 1; 0, 3, 1)$.],
  [*Seconda colonna.* Unico termine: il 3 in posizione $(3, 2)$, segno $(-1)^(3 + 2) = -1$.],
  [*Riduci.* $det A = 2 dot (-3) det pm(1, 2; 2, 1) = (-6)(1 - 4) = $ #ris[$18$].],
  controllo[due sviluppi lungo colonne quasi nulle lasciano un solo determinante $2 times 2$.],
  regola[nelle matrici grandi scegli la strada che sfrutta più zeri.],
)

// =====================================================================
= Sottospazi, span, basi e coordinate (37–56)

#es("37", "Dimostrare che un insieme è un sottospazio", [
  $W = {(x, y, z) in RR^3 : x + y - z = 0}$ è un sottospazio? Trova una base.
], [Un'equazione lineare omogenea garantisce chiusura per somma e per multipli. Poi risolvi l'equazione per la base.],
  [*Zero.* $(0, 0, 0)$ soddisfa l'equazione.],
  [*Somma.* Se $u, v in W$: $(u_1 + v_1) + (u_2 + v_2) - (u_3 + v_3) = 0 + 0 = 0$.],
  [*Multipli.* $c u_1 + c u_2 - c u_3 = c (u_1 + u_2 - u_3) = 0$. Quindi #ris[$W$ è un sottospazio].],
  [*Base.* $y = s$, $z = t$, $x = -s + t$: #ris[$W = Span((-1, 1, 0)^T, (1, 0, 1)^T)$, $dim W = 2$].],
  controllo[entrambi i generatori soddisfano l'equazione e sono indipendenti (guarda seconda e terza componente).],
  regola[un sistema lineare omogeneo definisce sempre un sottospazio.],
)

#es("38", "Un insieme che non contiene lo zero", [
  $S = {(x, y, z) in RR^3 : x + y + z = 2}$ è un sottospazio?
], [Il controllo più veloce: $0 in S$?],
  [*Origine.* Per $(0, 0, 0)$ il primo membro vale $0$.],
  [*Confronto.* Serve $x + y + z = 2$, quindi $(0, 0, 0) in.not S$.],
  [*Conclusione.* #ris[$S$ non è un sottospazio].],
  controllo[$(2, 0, 0) in S$, ma $0 dot (2, 0, 0) = (0, 0, 0) in.not S$: manca la chiusura per multipli.],
  regola[se manca lo zero, l'insieme non è un sottospazio.],
)

#es("39", "Zero presente, ma chiusura falsa", [
  $S = {(x, y) in RR^2 : x y = 0}$ è un sottospazio?
], [Lo zero non basta: cerca due vettori di $S$ la cui somma esce da $S$.],
  [*Zero.* $(0, 0)$ soddisfa $0 dot 0 = 0$.],
  [*Due vettori.* $u = (1, 0)$ e $v = (0, 1)$ stanno in $S$.],
  [*Somma.* $u + v = (1, 1)$ e $1 dot 1 != 0$: #ris[$S$ non è un sottospazio].],
  controllo[basta un controesempio per negare la chiusura rispetto alla somma.],
  regola[per dire «non è un sottospazio» basta una coppia di vettori che rompe una proprietà.],
)

#es("40", "Sottospazio descritto con parametri", [
  $W = {(3a, a + 2b, a - b) : a, b in RR}$: dimostra che è un sottospazio e trova base e dimensione.
], [Componenti lineari nei parametri: raccogli i coefficienti e leggi uno span.],
  [*Raccogli.* $(3a, a + 2b, a - b) = a (3, 1, 1) + b (0, 2, -1)$.],
  [*Struttura.* $W = Span((3, 1, 1)^T, (0, 2, -1)^T)$, e ogni span è un sottospazio.],
  [*Indipendenza.* $alpha (3, 1, 1) + beta (0, 2, -1) = 0$: la prima coordinata dà $alpha = 0$, poi la seconda $beta = 0$.],
  [*Conclusione.* I due vettori sono una base: #ris[$dim W = 2$].],
  controllo[due parametri e due direzioni indipendenti: la dimensione è 2.],
  regola[una forma parametrica dà generatori; vanno controllati per eliminare quelli ridondanti.],
)

#es("41", "Sottospazio di polinomi: valutazione", [
  In $V = RR[t]_(<= 3)$ trova base e dimensione di $W = {p in V : p(2) = 0}$.
], [$p(2) = 0$ se e solo se $p$ ha il fattore $(t - 2)$. In alternativa traduci il vincolo sui coefficienti.],
  [*Coefficienti.* $p(t) = a + b t + c t^2 + d t^3$: il vincolo è $a + 2b + 4c + 8d = 0$, una sola equazione.],
  [*Fattore.* Per il teorema del resto $p(2) = 0 <=> p(t) = (t - 2) q(t)$ con $deg q <= 2$.],
  [*Espandi.* Con $q = alpha + beta t + gamma t^2$: $p = alpha (t - 2) + beta (t^2 - 2t) + gamma (t^3 - 2t^2)$.],
  [*Base.* #ris[${t - 2, t^2 - 2t, t^3 - 2t^2}$, $dim W = 3$].],
  controllo[ogni polinomio della base si annulla in 2; hanno gradi diversi, quindi sono indipendenti. E $4 - 1 = 3$.],
  regola[con i polinomi scegli tra coefficienti e fattorizzazione la strada più corta.],
)

#es("42", "Base delle matrici simmetriche", [
  Trova una base e la dimensione di $S = {A in M_2(RR) : A = A^T}$.
], [Scrivi una matrice generica, imponi il vincolo e conta i coefficienti rimasti liberi.],
  [*Generica.* $A = pm(a, b; c, d)$; $A = A^T$ impone $b = c$.],
  [*Scomponi.* $pm(a, b; b, d) = a pm(1, 0; 0, 0) + b pm(0, 1; 1, 0) + d pm(0, 0; 0, 1)$.],
  [*Indipendenza.* Se la combinazione è nulla, le entrate $(1, 1)$, $(1, 2)$, $(2, 2)$ danno $a = b = d = 0$.],
  [*Conclusione.* Le tre matrici sono una base: #ris[$dim S = 3$].],
  controllo[una simmetrica $2 times 2$ è determinata da tre numeri: due sulla diagonale e uno fuori.],
  regola[contare i parametri liberi dopo i vincoli è il modo più naturale per trovare la dimensione.],
)

#es("43", "Le matrici invertibili non sono un sottospazio", [
  $G = {A in M_2(RR) : det A != 0}$ è un sottospazio di $M_2(RR)$?
], [«Invertibile» non garantisce chiusura: prova subito lo zero.],
  [*Matrice nulla.* $det O = 0$, quindi $O in.not G$.],
  [*Conclusione.* #ris[$G$ non è un sottospazio]: manca lo zero.],
  [*Seconda prova.* $I_2 in G$ e $-I_2 in G$, ma $I_2 + (-I_2) = O in.not G$.],
  controllo[due motivi indipendenti: manca lo zero e manca la chiusura per somma.],
  regola[un insieme di matrici interessante non è per forza chiuso per combinazioni lineari.],
)

#es("44", "Appartenenza a uno span", [
  Siano $v_1 = (1, 1, 0)^T$, $v_2 = (1, 0, 1)^T$, $b = (3, 1, 2)^T$. $b in Span(v_1, v_2)$? Trova i coefficienti.
], [Scrivi $s v_1 + t v_2 = b$: è un sistema con $v_1$, $v_2$ come colonne.],
  [*Sistema.* $(s + t, s, t) = (3, 1, 2)$.],
  [*Equazioni facili.* Dalla seconda coordinata $s = 1$, dalla terza $t = 2$.],
  [*Equazione rimasta.* $s + t = 3$: vera.],
  [*Conclusione.* #ris[$b = v_1 + 2 v_2 in Span(v_1, v_2)$].],
  controllo[$v_1 + 2v_2 = (1, 1, 0) + (2, 0, 2) = (3, 1, 2)$.],
  regola[per sapere se un vettore sta in uno span risolvi un sistema.],
)

#es("45", "Non appartenenza allo span", [
  Con gli stessi $v_1$, $v_2$, stabilisci se $b = (0, 1, 1)^T$ sta nel loro span.
], [Stesso procedimento: decide la compatibilità.],
  [*Combinazione.* $(s + t, s, t) = (0, 1, 1)$.],
  [*Coefficienti.* Dalla seconda $s = 1$, dalla terza $t = 1$.],
  [*Prima equazione.* Servirebbe $s + t = 0$, ma $1 + 1 = 2$: contraddizione.],
  controllo[il sistema $pm(1, 1; 1, 0; 0, 1) pm(s; t) = pm(0; 1; 1)$ è incompatibile: #ris[$b in.not Span(v_1, v_2)$].],
  regola[anche se due equazioni fissano i parametri, vanno controllate tutte le altre.],
)

#es("46", "Riconoscere una relazione di dipendenza", [
  $v_1 = (1, 0, 1)^T$, $v_2 = (0, 1, 1)^T$, $v_3 = (1, 1, 2)^T$ sono indipendenti?
], [Prima del determinante, controlla se un vettore è la somma degli altri.],
  [*Somma.* $v_1 + v_2 = (1, 1, 2)^T = v_3$.],
  [*Relazione.* $v_1 + v_2 - v_3 = 0$ con coefficienti non tutti nulli: #ris[dipendenti].],
  [*Base dello span.* $v_1, v_2$ sono indipendenti, quindi #ris[$Span(v_1, v_2, v_3) = Span(v_1, v_2)$], dimensione 2.],
  controllo[la matrice con i tre vettori come colonne ha rango 2: la terza colonna è la somma delle prime due.],
  regola[una relazione $alpha_1 v_1 + dots + alpha_n v_n = 0$ non banale dimostra la dipendenza.],
)

#es("47", "Estrarre una base da uno spazio generato", [
  Sia $A = pm(1, 0, 1, 2; 0, 1, 1, 1; 1, 1, 2, 3)$ e $W = Col A$. Trova una base e $dim W$.
], [Gauss dice quali colonne sono pivot; nella risposta prendi le colonne della matrice originale.],
  [*Elimina.* $R_3 arrow.l R_3 - R_1 - R_2$: $U = pm(1, 0, 1, 2; 0, 1, 1, 1; 0, 0, 0, 0)$.],
  [*Pivot.* Colonne 1 e 2: $rg A = 2$.],
  [*Colonne originali.* $c_1 = (1, 0, 1)^T$, $c_2 = (0, 1, 1)^T$.],
  [*Risposta.* #ris[base ${c_1, c_2}$, $dim W = 2$].],
  controllo[$c_3 = c_1 + c_2$ e $c_4 = 2c_1 + c_2$: tutte le colonne stanno nello span.],
  regola[le colonne pivot si leggono nella matrice iniziale; quelle della ridotta in generale generano un altro spazio.],
)

#es("48", [Tre vettori che formano una base di $RR^3$], [
  $v_1 = (1, 1, 0)^T$, $v_2 = (0, 1, 1)^T$, $v_3 = (1, 0, 1)^T$ formano una base di $RR^3$?
], [Tre vettori di $RR^3$ sono una base se e solo se la matrice che li ha come colonne ha determinante non nullo.],
  [*Matrice.* $A = (v_1 | v_2 | v_3) = pm(1, 0, 1; 1, 1, 0; 0, 1, 1)$.],
  [*Gauss.* $R_2 arrow.l R_2 - R_1$: $pm(1, 0, 1; 0, 1, -1; 0, 1, 1)$; poi $R_3 arrow.l R_3 - R_2$: $pm(1, 0, 1; 0, 1, -1; 0, 0, 2)$.],
  [*Determinante.* Nessuno scambio: $det A = 1 dot 1 dot 2 = 2 != 0$. #ris[Sono una base].],
  controllo[$rg A = 3$: indipendenti e generatori.],
  regola[con esattamente $n$ vettori in $RR^n$ basta dimostrare l'indipendenza oppure la generazione.],
)

#es("49", "Una base di polinomi non canonica", [
  In $RR[t]_(<= 2)$ verifica che $B = {1 + t, t + t^2, 1 + t^2}$ è una base e scrivi $p(t) = 3 + 2t + t^2$ in coordinate rispetto a $B$.
], [Tratta i coefficienti di $1, t, t^2$ come coordinate in $RR^3$.],
  [*Colonne.* La matrice è $pm(1, 0, 1; 1, 1, 0; 0, 1, 1)$, la stessa dell'esercizio 48: $det = 2 != 0$, quindi $B$ è una base.],
  [*Combinazione.* $a (1 + t) + b (t + t^2) + c (1 + t^2) = 3 + 2t + t^2$.],
  [*Coefficienti.* $a + c = 3$, $a + b = 2$, $b + c = 1$.],
  [*Risolvi.* $b = 2 - a$, $c = 3 - a$; allora $(2 - a) + (3 - a) = 1$ dà $a = 2$, $b = 0$, $c = 1$.],
  controllo[$2 (1 + t) + (1 + t^2) = 3 + 2t + t^2$: #ris[$(p)_B = (2, 0, 1)^T$].],
  regola[le coordinate in una base sono i coefficienti della combinazione, non i coefficienti canonici del polinomio.],
)

#es("50", [Base canonica delle matrici $2 times 2$], [
  Scrivi $X = pm(2, -1; 3, 4)$ nella base ${E_(11), E_(12), E_(21), E_(22)}$ di $M_2(RR)$.
], [$E_(i j)$ ha un 1 in posizione $(i, j)$ e 0 altrove: le quattro entrate diventano quattro coordinate.],
  [*Base.* $E_(11) = pm(1, 0; 0, 0)$, $E_(12) = pm(0, 1; 0, 0)$, $E_(21) = pm(0, 0; 1, 0)$, $E_(22) = pm(0, 0; 0, 1)$.],
  [*Combinazione.* $X = 2E_(11) - E_(12) + 3E_(21) + 4E_(22)$.],
  [*Coordinate.* #ris[$(X)_B = (2, -1, 3, 4)^T$].],
  controllo[sommando i quattro contributi casella per casella ritrovi $X$.],
  regola[$dim M_(m times n)(RR) = m n$: ogni entrata varia indipendentemente.],
)

#es("51", [Coordinate in una base di $RR^2$], [
  Sia $B = {(1, 2)^T, (2, 1)^T}$ e $v = (4, 5)^T$. Verifica che $B$ è una base e trova $(v)_B$.
], [Prima il determinante (è una base?), poi il sistema $a b_1 + b b_2 = v$.],
  [*Base.* $det pm(1, 2; 2, 1) = 1 - 4 = -3 != 0$.],
  [*Sistema.* $a + 2b = 4$ e $2a + b = 5$.],
  [*Risolvi.* $a = 4 - 2b$; $2(4 - 2b) + b = 5$ dà $b = 1$, $a = 2$.],
  controllo[$2 (1, 2) + (2, 1) = (4, 5)$: #ris[$(v)_B = (2, 1)^T$].],
  regola[le coordinate dipendono dalla base; il vettore resta lo stesso.],
)

#es("52", "Completare due vettori a una base", [
  Completa $v_1 = (1, 1, 0)^T$, $v_2 = (1, 0, 1)^T$ a una base di $RR^3$.
], [Cerca un terzo vettore fuori dal loro span; prova prima con i vettori canonici.],
  [*Indipendenza.* $a v_1 + b v_2 = (a + b, a, b) = 0$ impone $a = b = 0$.],
  [*Candidato.* $e_2 = (0, 1, 0)^T$: $A = (v_1 | v_2 | e_2) = pm(1, 1, 0; 1, 0, 1; 0, 1, 0)$.],
  [*Verifica.* Sulla terza colonna: $det A = (-1)^(2 + 3) det pm(1, 1; 0, 1) = -1 != 0$.],
  [*Conclusione.* #ris[${(1, 1, 0)^T, (1, 0, 1)^T, (0, 1, 0)^T}$ è una base di $RR^3$].],
  controllo[se $e_2$ fosse nello span: $(a + b, a, b) = (0, 1, 0)$ dà $a = 1$, $b = 0$, ma $a + b = 1 != 0$.],
  regola[per completare una base aggiungi vettori canonici uno alla volta e controlla che il rango cresca.],
)

#es("53", "Parametro che cambia la dimensione dello span", [
  In $RR^3$: $v_1 = (1, 0, 1)^T$, $v_2 = (0, 1, 1)^T$, $v_3 = (1, 1, lambda)^T$. Quando sono una base?
], [Matrice delle colonne e Gauss: il parametro finirà in un pivot.],
  [*Matrice.* $A_lambda = pm(1, 0, 1; 0, 1, 1; 1, 1, lambda)$.],
  [*Riduci.* $R_3 arrow.l R_3 - R_1 - R_2$: $pm(1, 0, 1; 0, 1, 1; 0, 0, lambda - 2)$.],
  [*$lambda != 2$.* Tre pivot, $det = lambda - 2 != 0$: #ris[base di $RR^3$].],
  [*$lambda = 2$.* $v_3 = v_1 + v_2$: rango 2, #ris[dipendenti], lo span ha dimensione 2.],
  controllo[$(1, 0, 1) + (0, 1, 1) = (1, 1, 2)$.],
  regola[il rango può scendere solo per i valori che annullano un pivot.],
)

#es("54", "Indipendenti ma non generatori", [
  In $RR^4$ studia $v_1 = (1, 0, 1, 0)^T$ e $v_2 = (k, 1, 0, k)^T$ al variare di $k$.
], [Due vettori non generano $RR^4$, ma possono essere indipendenti per ogni $k$.],
  [*Relazione.* $a v_1 + b v_2 = (a + b k, b, a, b k) = 0$.],
  [*Seconda coordinata.* $b = 0$.],
  [*Prima coordinata.* $a + b k = 0$ dà $a = 0$ per ogni $k$.],
  [*Conclusione.* #ris[Indipendenti per ogni $k$]: lo span ha dimensione 2, mai 4.],
  controllo[due vettori in uno spazio di dimensione 4 non possono generarlo.],
  regola[indipendenza e generazione non coincidono quando il numero di vettori è diverso da $dim V$.],
)

#es("55", "Due famiglie con lo stesso span", [
  Dimostra che $Span((1, 0)^T, (0, 1)^T) = Span((1, 1)^T, (1, -1)^T)$ in $RR^2$.
], [Mostrare che entrambe le famiglie sono basi di $RR^2$ è più rapido delle due inclusioni.],
  [*Prima famiglia.* È la base canonica: genera $RR^2$.],
  [*Seconda famiglia.* $det pm(1, 1; 1, -1) = -2 != 0$: è una base di $RR^2$.],
  [*Conclusione.* Entrambe generano $RR^2$: #ris[gli span coincidono].],
  controllo[$(1, 0) = 1/2 (1, 1) + 1/2 (1, -1)$ e $(0, 1) = 1/2 (1, 1) - 1/2 (1, -1)$.],
  regola[per l'uguaglianza di due span: base comune, confronto di dimensioni, o due inclusioni.],
)

#es("56", "Stesso piano, generatori diversi", [
  In $RR^3$ confronta $U = Span((1, 1, 0), (0, 1, 1))$ e $W = Span((1, 0, -1), (0, 1, 1))$.
], [Cerca combinazioni evidenti tra i generatori.],
  [*Relazione.* $(1, 1, 0) = (1, 0, -1) + (0, 1, 1)$.],
  [*$U subset.eq W$.* Entrambi i generatori di $U$ stanno in $W$.],
  [*$W subset.eq U$.* $(1, 0, -1) = (1, 1, 0) - (0, 1, 1)$, e $(0, 1, 1) in U$.],
  [*Conclusione.* #ris[$U = W$], un piano di dimensione 2.],
  controllo[tutti i generatori soddisfano $x - y + z = 0$: è lo stesso piano.],
  regola[cambiare i generatori non cambia per forza lo span: conta lo spazio, non la lista.],
)

// =====================================================================
= Cartesiane, parametriche, somme e Grassmann (57–71)

#es("57", [Da cartesiana a parametrica in $RR^3$], [
  Trova una base di $W = {(x, y, z) in RR^3 : x + y - z = 0}$ e la sua dimensione.
], [È un sistema omogeneo: ricava un'incognita e separa i coefficienti dei parametri.],
  [*Isola $x$.* $x = -y + z$.],
  [*Parametri.* $y = s$, $z = t$: $(x, y, z) = (-s + t, s, t)$.],
  [*Separa.* $s (-1, 1, 0) + t (1, 0, 1)$.],
  [*Base.* #ris[$W = Span((-1, 1, 0)^T, (1, 0, 1)^T)$, $dim W = 2$].],
  controllo[$3 - 1 = 2$: tre variabili, un vincolo.],
  regola[da cartesiana a parametrica: risolvi il sistema omogeneo.],
)

#es("58", [Due vincoli in $RR^4$], [
  Per $W = {(x, y, z, w) in RR^4 : x - y = 0, y + z = 0}$ trova una base e la dimensione.
], [I parametri vanno scelti tra le variabili senza pivot.],
  [*Vincoli.* $x = y$ e $z = -y$.],
  [*Parametri.* $y = s$, $w = t$: $(s, s, -s, t)$.],
  [*Separa.* $s (1, 1, -1, 0) + t (0, 0, 0, 1)$.],
  [*Risposta.* #ris[base ${(1, 1, -1, 0)^T, (0, 0, 0, 1)^T}$, $dim W = 2$].],
  controllo[i due vettori soddisfano entrambi i vincoli; la quarta coordinata li rende indipendenti.],
  regola[due vincoli indipendenti in $RR^4$ lasciano due gradi di libertà.],
)

#es("59", [Da span a cartesiana in $RR^3$], [
  Trova una forma cartesiana di $W = Span((1, 1, 0)^T, (0, 1, 1)^T)$.
], [Prendi un vettore generico $(x, y, z)$, imponi che sia combinazione dei generatori ed elimina i parametri.],
  [*Combinazione.* $s (1, 1, 0) + t (0, 1, 1) = (s, s + t, t)$.],
  [*Coordinate.* $x = s$, $y = s + t$, $z = t$.],
  [*Elimina.* $s = x$, $t = z$, quindi $y = x + z$.],
  [*Cartesiana.* #ris[$x - y + z = 0$].],
  controllo[i generatori soddisfano l'equazione; un'equazione in $RR^3$ descrive un piano, di dimensione 2.],
  regola[da parametrica a cartesiana: elimina i parametri, oppure imponi $rg(A | b) = rg A$.],
)

#es("60", [Da span a cartesiane in $RR^4$], [
  Trova equazioni cartesiane per $W = Span((1, 0, 1, 0)^T, (0, 1, 1, 1)^T)$.
], [Due direzioni indipendenti in $RR^4$ richiedono due equazioni.],
  [*Generico.* $s (1, 0, 1, 0) + t (0, 1, 1, 1) = (s, t, s + t, t)$.],
  [*Coordinate.* $x_1 = s$, $x_2 = t$, $x_3 = s + t$, $x_4 = t$.],
  [*Elimina.* $x_3 = x_1 + x_2$ e $x_4 = x_2$.],
  [*Conclusione.* #ris[$W = {x in RR^4 : x_3 - x_1 - x_2 = 0, x_4 - x_2 = 0}$].],
  controllo[due vincoli indipendenti: $dim W = 4 - 2 = 2$.],
  regola[se $dim W = r$ in $RR^n$, servono $n - r$ equazioni indipendenti.],
)

#es("61", "Spazio delle righe, delle colonne e nucleo", [
  Per $A = pm(1, 2, 3; 2, 4, 6; 0, 1, 1)$ trova basi di $Rig A$, $Col A$ e $ker A$.
], [Tre spazi diversi, una sola riduzione a scala. Non confondere righe e colonne.],
  [*Riduci.* $R_2 arrow.l R_2 - 2R_1$ e scambia le ultime due righe: $U = pm(1, 2, 3; 0, 1, 1; 0, 0, 0)$, $rg A = 2$.],
  [*Righe.* Le righe non nulle di $U$: #ris[${(1, 2, 3), (0, 1, 1)}$].],
  [*Colonne.* Pivot nelle colonne 1 e 2, prese da $A$: #ris[${(1, 2, 0)^T, (2, 4, 1)^T}$].],
  [*Nucleo.* $y + z = 0$ dà $y = -z$; $x + 2y + 3z = 0$ dà $x = -z$: #ris[$ker A = Span((-1, -1, 1)^T)$].],
  controllo[$A (-1, -1, 1)^T = 0$ e $dim ker A = 3 - 2 = 1$; la terza colonna è la somma delle prime due.],
  regola[$rg A = dim Rig A = dim Col A$, mentre $dim ker A = n - rg A$.],
)

#es("62", "Somma e intersezione con la base canonica", [
  In $RR^3$ siano $U = Span(e_1, e_2)$ e $W = Span(e_2, e_3)$. Trova basi di $U + W$ e $U inter W$.
], [Scrivi il vettore generico di ciascuno; l'intersezione richiede entrambe le forme.],
  [*Generici.* $U$: $(a, b, 0)$; $W$: $(0, c, d)$.],
  [*Intersezione.* $(a, b, 0) = (0, c, d)$ dà $a = 0$, $d = 0$, $b = c$: #ris[$U inter W = Span(e_2)$].],
  [*Somma.* $(a, b, 0) + (0, c, d) = (a, b + c, d)$ copre tutto: #ris[$U + W = RR^3$], base ${e_1, e_2, e_3}$.],
  controllo[Grassmann: $2 + 2 - 1 = 3$.],
  regola[la somma raccoglie tutte le direzioni; l'intersezione tiene solo quelle comuni.],
)

#es("63", "Intersezione di due piani", [
  Siano $U: x + y - z = 0$ e $W: x - y + z = 0$ in $RR^3$. Trova $U inter W$ e $dim(U + W)$.
], [Con due cartesiane, l'intersezione è il sistema con tutte le equazioni.],
  [*Sistema.* $sis(x + y - z = 0, x - y + z = 0)$.],
  [*Somma le equazioni.* $2x = 0$, quindi $x = 0$ e $y = z$.],
  [*Intersezione.* #ris[$U inter W = Span((0, 1, 1)^T)$].],
  [*Grassmann.* #ris[$dim(U + W) = 2 + 2 - 1 = 3$], quindi $U + W = RR^3$.],
  controllo[$0 + 1 - 1 = 0$ e $0 - 1 + 1 = 0$.],
  regola[per sottospazi cartesiani l'intersezione è un unico sistema con tutti i vincoli.],
)

#es("64", "Quando la somma è diretta", [
  In $RR^3$ siano $U = Span((1, 1, 0)^T)$ e $W = Span((0, 1, 1)^T)$. La somma è diretta?
], [La somma è diretta se e solo se $U inter W = {0}$.],
  [*Uguaglia.* $a (1, 1, 0) = b (0, 1, 1)$, cioè $(a, a, 0) = (0, b, b)$.],
  [*Coordinate.* Prima: $a = 0$; terza: $b = 0$.],
  [*Conclusione.* $U inter W = {0}$: #ris[somma diretta $U plus.o W$].],
  [*Dimensione.* $dim(U plus.o W) = 1 + 1 = 2$.],
  controllo[un vettore della somma è $(a, a + b, b)$ e soddisfa $x - y + z = 0$: è un piano, non tutto $RR^3$.],
  regola[«somma diretta» significa intersezione nulla, non somma uguale allo spazio.],
)

#es("65", [Grassmann in $RR^4$], [
  Siano $U = Span(e_1, e_2, e_3)$ e $W = Span(e_2, e_3, e_4)$. Trova dimensioni, basi di somma e intersezione; la somma è diretta?
], [In base canonica le direzioni comuni si vedono subito, ma vanno giustificate.],
  [*Generici.* $u = (a, b, c, 0)$ e $w = (0, d, e, f)$.],
  [*Intersezione.* $a = 0$, $f = 0$, $b = d$, $c = e$: #ris[$U inter W = Span(e_2, e_3)$], dimensione 2.],
  [*Somma.* Tutti e quattro i canonici compaiono: #ris[$U + W = RR^4$].],
  [*Grassmann.* $3 + 3 - 2 = 4$. #ris[Non è diretta]: l'intersezione ha dimensione 2.],
  controllo[base della somma ${e_1, e_2, e_3, e_4}$, base dell'intersezione ${e_2, e_3}$.],
  regola[Grassmann sottrae ciò che hai contato due volte.],
)

#es("66", "Dalla somma a una forma cartesiana", [
  In $RR^4$ siano $U = Span(e_1, e_2)$ e $W = Span(e_2, (0, 0, 1, 1)^T)$. Trova $U + W$, $U inter W$ e una cartesiana della somma.
], [Unisci i generatori, togli i doppioni, scrivi un vettore generico.],
  [*Generatori.* $U + W = Span(e_1, e_2, (0, 0, 1, 1))$.],
  [*Indipendenza.* Le prime tre coordinate determinano i tre coefficienti: $dim(U + W) = 3$.],
  [*Cartesiana.* Il generico è $(a, b, c, c)$: #ris[$U + W: x_3 - x_4 = 0$].],
  [*Intersezione.* #ris[$U inter W = Span(e_2)$], e $2 + 2 - 1 = 3$ è coerente.],
  controllo[$(a, b, c, c) = a e_1 + b e_2 + c (0, 0, 1, 1)$.],
  regola[per la somma di span accoda tutti i generatori e scegli una base.],
)

#es("67", "Parametro che cambia l'intersezione", [
  In $RR^3$ siano $U = Span(e_1, e_2)$ e $W_lambda = Span(e_2, e_1 + lambda e_3)$. Trova $dim(U inter W_lambda)$ al variare di $lambda$.
], [Un vettore sta in $U$ se ha terza coordinata nulla.],
  [*Generico di $W_lambda$.* $a e_2 + b (e_1 + lambda e_3) = (b, a, lambda b)$.],
  [*Condizione.* Serve $lambda b = 0$.],
  [*$lambda != 0$.* $b = 0$: #ris[$U inter W_lambda = Span(e_2)$, dimensione 1].],
  [*$lambda = 0$.* $W_0 = U$: #ris[dimensione 2].],
  controllo[Grassmann: per $lambda != 0$ la somma ha dimensione 3; per $lambda = 0$ ha dimensione 2.],
  regola[un'equazione $lambda b = 0$ va divisa nei casi $lambda = 0$ e $lambda != 0$.],
)

#es("68", "Vincoli sulla dimensione senza conoscere i vettori", [
  Siano $U, W subset.eq RR^5$ con $dim U = dim W = 3$. Qual è la dimensione minima di $U inter W$? E se $U + W = RR^5$?
], [Anche senza vettori, Grassmann vincola i numeri.],
  [*Grassmann.* $dim(U + W) = 6 - dim(U inter W)$.],
  [*Spazio ambiente.* $dim(U + W) <= 5$, quindi $6 - dim(U inter W) <= 5$.],
  [*Limite.* #ris[$dim(U inter W) >= 1$].],
  [*Se $U + W = RR^5$.* $5 = 6 - dim(U inter W)$: #ris[$dim(U inter W) = 1$].],
  controllo[con intersezione nulla la somma avrebbe dimensione 6, impossibile in $RR^5$.],
  regola[Grassmann serve anche quando l'esercizio dà solo dimensioni.],
)

#es("69", "Polinomi con condizione sulle derivate", [
  In $RR[t]_(<= 3)$ trova base e dimensione di $W = {p : p'(1) = p'(10)}$.
], [Coefficienti indeterminati: la condizione diventa un'equazione lineare.],
  [*Forma generale.* $p = a + b t + c t^2 + d t^3$, $p' = b + 2c t + 3d t^2$.],
  [*Condizione.* $b + 2c + 3d = b + 20c + 300d$, cioè $18c + 297d = 0$, ovvero $2c + 33d = 0$.],
  [*Risolvi.* $a, b, d$ liberi e $c = -33/2 d$; con $d = 2s$: $c = -33s$.],
  [*Base.* $p = a + b t + s (2t^3 - 33t^2)$: #ris[${1, t, 2t^3 - 33t^2}$, $dim W = 3$].],
  controllo[per $q = 2t^3 - 33t^2$: $q' = 6t^2 - 66t$, e $q'(1) = -60 = q'(10)$.],
  regola[una condizione sulle derivate è un'equazione lineare sui coefficienti.],
)

#es("70", "Tre condizioni sui polinomi", [
  Trova base e dimensione di $W = {p in RR[t]_(<= 3) : p(0) = p'(0) = p''(0) = 0}$.
], [Ogni valutazione in 0 seleziona un coefficiente: non serve Gauss.],
  [*Forma.* $p = a + b t + c t^2 + d t^3$.],
  [*Valuta.* $p(0) = a = 0$; $p'(0) = b = 0$.],
  [*Seconda derivata.* $p'' = 2c + 6d t$, quindi $p''(0) = 2c = 0$.],
  [*Conclusione.* $p = d t^3$: #ris[$W = Span(t^3)$, $dim W = 1$].],
  controllo[$t^3$ e le sue prime due derivate si annullano in 0.],
  regola[quattro coefficienti e tre vincoli indipendenti lasciano dimensione 1.],
)

#es("71", "Esercizio misto di livello midterm", [
  Per $A_lambda = pm(1, 1, 0; 2, 2, 0; 0, 0, lambda - 1)$ trova rango, una base di $ker A_lambda$, una base di $Col A_lambda$, e per quali $(lambda, k)$ il sistema $A_lambda x = (3, 6, k)^T$ è compatibile.
], [Una sola riduzione a scala risponde a quattro domande. Separa subito $lambda = 1$.],
  [*Riduci.* $R_2 arrow.l R_2 - 2R_1$: $pm(1, 1, 0; 0, 0, 0; 0, 0, lambda - 1)$. #ris[Rango 2 se $lambda != 1$, rango 1 se $lambda = 1$].],
  [*Nucleo, $lambda != 1$.* $x_1 + x_2 = 0$ e $x_3 = 0$: base #ris[${(1, -1, 0)^T}$].],
  [*Nucleo, $lambda = 1$.* Solo $x_1 + x_2 = 0$: base #ris[${(1, -1, 0)^T, (0, 0, 1)^T}$].],
  [*Colonne.* Per $lambda != 1$ pivot nelle colonne 1 e 3: #ris[${(1, 2, 0)^T, (0, 0, lambda - 1)^T}$]. Per $lambda = 1$: #ris[${(1, 2, 0)^T}$].],
  [*Compatibilità.* Le prime due equazioni sono compatibili ($6 = 2 dot 3$). L'ultima è $(lambda - 1) x_3 = k$: #ris[ogni $k$ se $lambda != 1$; solo $k = 0$ se $lambda = 1$].],
  controllo[per $lambda != 1$, $x = (3, 0, k/(lambda - 1))$ è una soluzione; per $lambda = 1$, $k = 0$, $x = (3, 0, 0)$.],
  regola[schema completo: Gauss → rango → pivot → nucleo e colonne → compatibilità.],
)

// =====================================================================
= Problemi combinati: livello intermedio-avanzato (72–80)

#es("72", "Quattro incognite e due pivot parametrici", [
  Risolvi al variare di $lambda$: $sis(x + y = 2, y + z = 1, (lambda - 1) z + w = 1, (lambda + 1) w = lambda + 1)$.
], [Triangolare: parti dall'ultima riga. Il coefficiente di $w$ si annulla per $lambda = -1$, quello di $z$ per $lambda = 1$.],
  [*$lambda != plus.minus 1$.* $w = 1$; poi $(lambda - 1) z = 0$, quindi $z = 0$; $y = 1$, $x = 1$. #ris[$Sol = {(1, 1, 0, 1)^T}$].],
  [*$lambda = 1$.* $2w = 2$, $w = 1$; la terza diventa $w = 1$, ripetuta. Con $z = t$: $y = 1 - t$, $x = 1 + t$. #ris[$(1, 1, 0, 1) + t (1, -1, 1, 0)$].],
  [*$lambda = -1$.* L'ultima è $0 = 0$: $w = t$. La terza: $-2z + t = 1$, quindi $z = (t - 1)/2$; poi $y = (3 - t)/2$, $x = (1 + t)/2$.],
  [*In forma vettoriale.* #ris[$(1/2, 3/2, -1/2, 0) + t (1/2, -1/2, 1/2, 1)$].],
  controllo[per $lambda = -1$ e $t = 1$ si ottiene $(1, 1, 0, 1)$, che soddisfa tutte le equazioni del caso.],
  regola[un sistema parametrico può avere più casi compatibili, ciascuno con il suo numero di parametri liberi.],
)

#es("73", "Una contraddizione per un solo valore del parametro", [
  Studia la compatibilità di $sis(x + y = 2, y + z = 1, (lambda - 1) z + w = 1, (lambda + 1) w = 2)$.
], [Come il precedente, ma ora il termine noto dell'ultima riga non si annulla con il pivot.],
  [*Ultima equazione.* Per $lambda = -1$ diventa $0 = 2$: #ris[impossibile].],
  [*$lambda != -1$.* $w = 2/(lambda + 1)$.],
  [*$lambda != plus.minus 1$.* $(lambda - 1) z = 1 - 2/(lambda + 1) = (lambda - 1)/(lambda + 1)$, quindi $z = 1/(lambda + 1)$, $y = lambda/(lambda + 1)$, $x = (lambda + 2)/(lambda + 1)$: #ris[soluzione unica].],
  [*$lambda = 1$.* $w = 1$ e la terza dice solo $w = 1$: $z = t$, $y = 1 - t$, $x = 1 + t$. #ris[Infinite soluzioni].],
  controllo[nel caso generale la terza equazione vale $(lambda - 1)/(lambda + 1) + 2/(lambda + 1) = 1$.],
  regola[i valori eccezionali non sono tutti uguali: uno può dare infinite soluzioni, un altro nessuna.],
)

#es("74", [Grassmann con descrizioni diverse in $RR^4$], [
  Sia $U = {x in RR^4 : x_3 = x_1 + x_2}$ e $W = Span((1, 0, 1, 1)^T, (0, 1, 0, 1)^T)$. Trova $U inter W$, $U + W$ e di' se la somma è diretta.
], [Uno è cartesiano, l'altro parametrico: sostituisci il generico di $W$ nell'equazione di $U$.],
  [*Dimensioni.* Un vincolo in $RR^4$: $dim U = 3$. I generatori di $W$ sono indipendenti (prime due coordinate): $dim W = 2$.],
  [*Generico di $W$.* $(a, b, a, a + b)$.],
  [*Condizione di $U$.* $a = a + b$, quindi $b = 0$: #ris[$U inter W = Span((1, 0, 1, 1)^T)$].],
  [*Grassmann.* $3 + 2 - 1 = 4$: #ris[$U + W = RR^4$], ma #ris[non diretta].],
  controllo[$(1, 0, 1, 1) in U$ perché $1 = 1 + 0$, e sta in $W$ perché è il primo generatore.],
  regola[sostituire una parametrica in una cartesiana è il modo più veloce per le intersezioni miste.],
)

#es("75", [Riconoscere una somma diretta in $RR^4$], [
  In $RR^4$ siano $U = Span((1, 0, 1, 0), (0, 1, 1, 0), (1, 1, 2, 0))$ e $W = Span((1, 0, 1, 1), (0, 1, 0, 1))$. È vero che $U plus.o W = RR^4$?
], [$U$ ha un generatore di troppo: toglilo prima di calcolare l'intersezione.],
  [*Riduci $U$.* $(1, 1, 2, 0) = (1, 0, 1, 0) + (0, 1, 1, 0)$: $dim U = 2$, generico $(a, b, a + b, 0)$.],
  [*$W$.* Generico $(c, d, c, c + d)$; $dim W = 2$.],
  [*Intersezione.* $a = c$, $b = d$, $a + b = c$, $c + d = 0$: la terza dà $b = 0$, la quarta $a = 0$.],
  [*Conclusione.* $U inter W = {0}$ e $2 + 2 = 4$: #ris[$U plus.o W = RR^4$].],
  controllo[quattro direzioni indipendenti in dimensione 4 formano una base.],
  regola[in un esercizio sulla somma, togli prima i generatori ridondanti.],
)

#es("76", "Polinomio con radice doppia", [
  Trova base e dimensione di $W = {p in RR[t]_(<= 3) : p(1) = 0, p'(1) = 0}$.
], [Le due condizioni dicono che $t = 1$ è radice almeno doppia.],
  [*Radice doppia.* $p(1) = p'(1) = 0$ significa che $(t - 1)^2$ divide $p$.],
  [*Grado.* Il fattore rimasto ha grado $<= 1$: $p = (t - 1)^2 (a + b t)$.],
  [*Span.* #ris[$W = Span((t - 1)^2, t (t - 1)^2)$].],
  [*Indipendenza.* Gradi 2 e 3: il coefficiente di $t^3$ dà $b = 0$, poi $a = 0$. #ris[$dim W = 2$].],
  controllo[$(t - 1)^2$ e $t (t - 1)^2$ si annullano in 1 insieme alla derivata. E $4 - 2 = 2$.],
  regola[i vincoli $p(a) = p'(a) = 0$ si traducono nel fattore $(t - a)^2$.],
)

#es("77", [Matrici antisimmetriche $4 times 4$], [
  Trova base e dimensione di $W = {A in M_4(RR) : A^T = -A}$.
], [Usa $a_(j i) = -a_(i j)$: la diagonale è nulla e basta scegliere le entrate sopra la diagonale.],
  [*Diagonale.* $a_(i i) = -a_(i i)$, quindi $a_(i i) = 0$.],
  [*Entrate libere.* Sopra la diagonale: $(1, 2), (1, 3), (1, 4), (2, 3), (2, 4), (3, 4)$, sei numeri.],
  [*Base.* Con $F_(i j) = E_(i j) - E_(j i)$ per $i < j$: #ris[${F_(12), F_(13), F_(14), F_(23), F_(24), F_(34)}$].],
  [*Perché è base.* $A = sum_(i < j) a_(i j) F_(i j)$, e la scrittura è unica: solo $F_(i j)$ ha un 1 in $(i, j)$.],
  controllo[#ris[$dim W = 6 = 4 dot 3 slash 2$]; in generale le antisimmetriche $n times n$ hanno dimensione $n(n - 1)/2$.],
  regola[con famiglie di matrici usa le simmetrie tra le entrate: la dimensione è il numero di valori liberi.],
)

#es("78", "Radice doppia del determinante, rango che scende di uno", [
  Per $A_lambda = pm(1, 1, 0, 0; 0, lambda - 1, 1, 0; 0, 0, lambda + 2, 1; 0, 0, 0, lambda - 1)$ trova i $lambda$ che la rendono non invertibile e il rango nei casi speciali.
], [Un fattore ripetuto nel determinante non dice di quanto scende il rango: serve Gauss nei casi critici.],
  [*Determinante.* Triangolare: $det A_lambda = (lambda - 1)^2 (lambda + 2)$.],
  [*Caso generale.* Per $lambda in.not {1, -2}$: #ris[$rg A_lambda = 4$].],
  [*$lambda = 1$.* Righe $(1, 1, 0, 0)$, $(0, 0, 1, 0)$, $(0, 0, 3, 1)$, $(0, 0, 0, 0)$: pivot nelle colonne 1, 3, 4, #ris[$rg A_1 = 3$].],
  [*$lambda = -2$.* Righe $(1, 1, 0, 0)$, $(0, -3, 1, 0)$, $(0, 0, 0, 1)$, $(0, 0, 0, -3)$: la quarta è $-3$ volte la terza, #ris[$rg A_(-2) = 3$].],
  controllo[nonostante il fattore $(lambda - 1)^2$, per $lambda = 1$ il rango scende da 4 a 3, non a 2.],
  regola[la molteplicità di una radice del determinante non dice da sola quanto scende il rango.],
)

#es("79", "Appartenenza allo span con parametro", [
  Siano $v_1 = (1, 1, 0)^T$, $v_2 = (0, 1, 1)^T$, $v_3 = (1, 2, lambda)^T$ e $b = (2, 4, 3)^T$. Per quali $lambda$ si ha $b in Span(v_1, v_2, v_3)$? Quando succede, trova i coefficienti.
], [Risolvi $alpha v_1 + beta v_2 + gamma v_3 = b$. Prima trova il valore di $lambda$ per cui le colonne diventano dipendenti.],
  [*Matrice.* $A_lambda = pm(1, 0, 1; 1, 1, 2; 0, 1, lambda)$; con $R_2 arrow.l R_2 - R_1$ e $R_3 arrow.l R_3 - R_2$: $pm(1, 0, 1; 0, 1, 1; 0, 0, lambda - 1)$.],
  [*$lambda != 1$.* $A_lambda$ è invertibile: genera $RR^3$ e contiene sempre $b$.],
  [*Coefficienti.* $alpha + gamma = 2$, $alpha + beta + 2gamma = 4$, $beta + lambda gamma = 3$. Dalle prime due $alpha = beta = 2 - gamma$; l'ultima dà $gamma = 1/(lambda - 1)$.],
  [*Risposta.* #ris[$alpha = beta = 2 - 1/(lambda - 1)$, $gamma = 1/(lambda - 1)$ per $lambda != 1$].],
  [*$lambda = 1$.* $v_3 = v_1 + v_2$ e lo span è il piano $x - y + z = 0$; per $b$: $2 - 4 + 3 = 1 != 0$. #ris[$b$ non appartiene].],
  controllo[per $lambda = 2$: $alpha = beta = gamma = 1$, e $v_1 + v_2 + v_3 = (2, 4, 3)$.],
  regola[prima discuti il rango dei generatori, poi risolvi l'appartenenza nei casi possibili.],
)

#es("80", "Rango, nucleo e compatibilità con due parametri", [
  Per $A_lambda = pm(1, 1, 0; 0, lambda - 2, 1; 0, 0, lambda + 1)$ e $b_h = (3, 1, h)^T$ discuti $A_lambda x = b_h$ al variare di $lambda, h in RR$.
], [Due valori annullano un pivot: $lambda = 2$ e $lambda = -1$. Nei casi critici guarda i termini noti.],
  [*$lambda in.not {2, -1}$.* Tre pivot: #ris[soluzione unica], con $z = h/(lambda + 1)$, $y = (1 - z)/(lambda - 2)$, $x = 3 - y$.],
  [*$lambda = 2$.* Le ultime due equazioni sono $z = 1$ e $3z = h$: serve $h = 3$. #ris[Se $h != 3$ nessuna soluzione; se $h = 3$ infinite], con $z = 1$, $y = t$, $x = 3 - t$.],
  [*$lambda = -1$.* L'ultima diventa $0 = h$. #ris[Se $h != 0$ impossibile; se $h = 0$ infinite]: $z = t$, $-3y + t = 1$, $y = (t - 1)/3$, $x = (10 - t)/3$.],
  controllo[in entrambi i casi critici $rg A = 2$ e, se compatibile, resta un parametro libero.],
  regola[con parametri sia in $A$ sia in $b$ chiediti: quando un pivot sparisce, cosa resta a destra?],
)

// =====================================================================
= Ripasso: quale domanda, quale metodo?

#table(
  columns: (auto, 1fr),
  stroke: 0.4pt + rgb("#8a94a3"),
  inset: 6pt,
  fill: (_, y) => if y == 0 { rgb("#eaf4f6") },
  [*Domanda del testo*], [*Primo passo concreto*],
  [«Risolvi $A x = b$»], [Metti $(A | b)$, fai Gauss, conta i pivot, ricava le libere.],
  [«Per quali $lambda$…?»], [Non dividere per espressioni con il parametro; separa ogni pivot che può annullarsi.],
  [«È invertibile?»], [Se quadrata: $det A != 0$ oppure $rg A = n$; per $A^(-1)$ usa $(A | I_n)$.],
  [«$b$ sta nello span?»], [Risolvi $(v_1 | dots | v_r) c = b$.],
  [«Sono indipendenti?»], [Risolvi $(v_1 | dots | v_r) c = 0$: solo la soluzione banale?],
  [«Base di $Col A$»], [Gauss per gli indici pivot, poi le colonne iniziali.],
  [«Base di $Rig A$»], [Le righe non nulle della ridotta a scala.],
  [«Da cartesiane a parametriche»], [Risolvi il sistema omogeneo, separa i parametri.],
  [«Da parametriche a cartesiane»], [Scrivi $x = sum t_i v_i$ ed elimina i $t_i$, oppure imponi $rg(A | x) = rg A$.],
  [«Intersezione $U inter W$»], [Metti insieme i vincoli, oppure uguaglia due combinazioni.],
  [«Somma $U + W$»], [Accoda i generatori e scegli una base.],
  [«Somma diretta?»], [Verifica $U inter W = {0}$; controlla con Grassmann.],
)

#riquadro("esame", titolo: "Tre verifiche da fare anche durante l'esame")[
  + Un sistema risolto deve soddisfare *tutte* le equazioni iniziali.
  + Una base deve essere indipendente *e* generare lo spazio.
  + Per sottospazi $U, W$ vale sempre $dim(U + W) + dim(U inter W) = dim U + dim W$.
]
