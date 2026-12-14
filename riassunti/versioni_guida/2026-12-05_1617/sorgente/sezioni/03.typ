#import "../stile.typ": *

= Matrici: il linguaggio dei calcoli (1.1)

== Campi e matrici

Un *campo* $KK$ è un insieme di numeri in cui si possono fare addizione, sottrazione, moltiplicazione e divisione per elementi non nulli, rispettando le usuali regole. I casi principali delle note sono $QQ, RR, CC$. Gli interi $ZZ$ non sono un campo: per esempio $2$ non ha inverso moltiplicativo intero. Le note riportano anche il campo ${0, 1}$, dove $1 + 1 = 0$: è un esempio di campo finito.

Una matrice è una tabella di numeri:

$ A = mat(1, 2, 0; -1, 3, 4) in M_(2 times 3)(RR). $

$A$ ha *due righe, tre colonne*. Il coefficiente $a_(2,3) = 4$ è sulla seconda riga e terza colonna. Le *matrici quadrate* hanno tante righe quante colonne.

== Operazioni: quando si possono fare?

*Somma:* soltanto fra matrici della _stessa dimensione_, entrata per entrata. *Prodotto per scalare:* moltiplichi ogni entrata per il numero. *Trasposta* $A^T$: scambi righe e colonne.

$ mat(1, 2; 3, 4)^T = mat(1, 3; 2, 4), quad quad mat(1, 2, 3; 4, 5, 6)^T = mat(1, 4; 2, 5; 3, 6). $

== Prodotto di matrici: righe per colonne

Se $A$ è $m times p$ e $B$ è $p times n$, allora $A B$ esiste ed è $m times n$:

$ #cornice($(m times #text(fill: verde)[$p$]) (#text(fill: verde)[$p$] times n) arrow.long (m times n), quad #text(fill: verde)[$(A B)_(i j) = sum_(k=1)^p a_(i k) b_(k j)$].$) $

In pratica: prendi una _riga di $A$_ e una _colonna di $B$_, moltiplica le componenti corrispondenti, somma i risultati.

*Esempio.* Calcola il prodotto:

$ mat(1, 2, -1; 0, 3, 1) mat(2, 0; 1, -2; 3, 4) = mat(1 dot 2 + 2 dot 1 - 1 dot 3, 1 dot 0 + 2(-2) - 4; 0 dot 2 + 3 dot 1 + 1 dot 3, 0 dot 0 + 3(-2) + 1 dot 4) = #cornice($mat(1, -8; 6, -2)$). $

#riquadro("esame")[
  $A B$ e $B A$ in generale *non coincidono*, e uno dei due potrebbe non esistere. Non puoi dunque cambiare l'ordine: $(A + B)^2 = A^2 + A B + B A + B^2$, non necessariamente $A^2 + 2 A B + B^2$. Inoltre $A B = 0$ non implica che $A = 0$ o $B = 0$.
]

== Matrice identità e regole essenziali

La *matrice identità* $I_n$ ha uno sulla diagonale e zero altrove, e si comporta come l'1 dei numeri:

$ I_3 = mat(1, 0, 0; 0, 1, 0; 0, 0, 1), quad quad A I_n = A, quad I_m A = A quad (A in M_(m times n)). $

Proprietà da conoscere: $(A B)C = A(B C)$; $A(B + C) = A B + A C$; $(A B)^T = B^T A^T$ _(ordine invertito)_. Queste regole valgono soltanto quando i prodotti sono ben definiti.

#titoletto[Dimostrazione breve: trasposta del prodotto]

Se $A$ è $m times p$ e $B$ è $p times n$, per ogni posizione $(i, j)$:

$ [(A B)^T]_(i j) = (A B)_(j i) = sum_(k=1)^p a_(j k) b_(k i) = sum_(k=1)^p (B^T)_(i k) (A^T)_(k j) = [B^T A^T]_(i j). $

#perche[ti evita errori nei prodotti che contengono trasposte. Se si inverte $A B$, anche l'ordine delle trasposte si inverte.]
