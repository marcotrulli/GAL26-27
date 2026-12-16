# Contesto: app di studio GAL

Glossario dei termini usati per l'app di studio (programma Python) e per le animazioni.

## Termini

- **Oggetto**: un dato con nome inserito dall'utente. È un vettore o una matrice.
- **Vettore**: oggetto con dimensione `n_v`; l'utente scrive `n_v = 4` e compaiono 4 caselle, per esempio v = (1, 1, 1, 1).
- **Matrice**: oggetto con dimensioni `m` righe e `n` colonne; l'utente le scrive e compare una griglia m×n.
- **Casella**: un elemento di vettore o matrice. Accetta interi, frazioni (1/3), radici (sqrt(2)) e parametri (a).
- **Operazione**: calcolo scelto dall'utente su uno o più oggetti (prodotto scalare, A·B, det A, Gauss…). Mostra risultato esatto, passaggi e, se possibile, un'animazione.
- **Vista grafica**: disegno di un oggetto o di un'operazione. In piano per ℝ², in 3D ruotabile per ℝ³; da 4 dimensioni in su non c'è, restano risultato esatto e passaggi.
- **Risultato esatto**: valore calcolato con sympy, con frazioni e radici, come all'esame.

## Da evitare

- «Elemento» per indicare un oggetto intero: si usa «oggetto»; «elemento» resta solo per la singola casella.
