#import "../stile.typ": *

= Come riconoscere il metodo giusto durante il midterm

Il problema più fastidioso spesso non è fare un conto, ma capire _quale_ conto serve. Questa tabella funziona come una guida rapida.

#table(
  columns: (1fr, 1.2fr),
  stroke: none,
  table.hline(),
  [*Testo dell’esercizio*], [*Come parti*],
  table.hline(stroke: 0.5pt),
  [“Risolvi il sistema”], [Forma $(A | b)$; MEG; sostituzione e parametri liberi.],
  [“Discuti al variare di $lambda$”], [MEG simbolico senza dividere per espressioni che possono annullarsi; separa i casi.],
  [“Trova il rango”], [MEG su $A$, conta i pivot.],
  [“Calcola il determinante”], [Laplace sulla riga/colonna ricca di zeri oppure MEG con fattori correttivi.],
  [“La matrice è invertibile?”], [Quadrata? $det A != 0$ oppure $"rg" A = n$.],
  [“Trova l’inversa”], [$(A | I_n) stretch(arrow.r)^"Gauss-Jordan" (I_n | A^(-1))$.],
  [“I vettori sono LI?”], [Metti i vettori come colonne; risolvi $A lambda = 0$; controlla i pivot.],
  [“Trova base e dimensione dello span”], [Colonne = generatori; MEG; prendi le colonne pivot _originali_.],
  [“$v in "Span"(...)$?”], [Risolvi $A lambda = v$, confronta $"rg" A$ e $"rg"(A | v)$.],
  [“Converti cartesiane in parametriche”], [Risolvi il sistema omogeneo; parametri sulle variabili libere.],
  [“Converti parametriche in cartesiane”], [Esplicita e elimina i parametri, oppure imponi $"rg"(A | x) = "rg" A$.],
  [“Trova $U inter W$”], [Sistema di tutti i vincoli, o vettore generico di uno dentro le equazioni dell’altro.],
  [“Trova $U + W$”], [Unisci i generatori; MEG per eliminare i ridondanti.],
  [“La somma è diretta?”], [Verifica $U inter W = {0}$, oppure usa Grassmann.],
  table.hline(),
)

== Una scelta intelligente: det o Gauss?

Per una matrice quadrata di cui vuoi conoscere soltanto _invertibilità_, il determinante è spesso rapido. Se invece hai bisogno di _rango, soluzioni, parametri, basi_, il MEG fornisce tutto insieme. Quando il compito chiede esplicitamente il MEG, usalo anche per il determinante, annotando le variazioni dovute alle operazioni di riga.

== Cinque errori che costano punti

+ *Dimenticare la colonna* $bold(b)$*.* Per un sistema devi ridurre $(A | b)$, ma per il rango della matrice dei coefficienti devi contare i pivot _in_ $A$.
+ *Dividere per* $bold(lambda - 2)$ *senza discutere* $bold(lambda = 2)$*.* Quando compare un parametro, il valore che annulla il pivot è spesso il caso essenziale.
+ *Usare le colonne della matrice ridotta per una base di* $"Col"(A)$*.* Sono gli _indici_ delle colonne pivot che vanno applicati ad $A$ originale.
+ *Confondere lo span con la somma dei singoli vettori.* $U + W$ nasce dall’_unione di tutti i generatori_ dei due spazi.
+ *Contare i vettori scritti anziché quelli indipendenti.* La dimensione è il numero di vettori in una _base_, cioè il rango dei generatori, non il numero iniziale di colonne.
