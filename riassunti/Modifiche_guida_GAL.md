# Modifiche alla guida – GAL


## Prova del 22/11/2026 — pagine 91, 99, 101–102 (nel PDF: 94, 102, 104–105)

- **`sezioni/17.typ`, «Prodotto vettoriale in ℝ³»** (ora «complemento 5.4»): ho riscritto la sottosezione partendo dalla Definizione 5.26. Contiene:
  - il «determinante misto», sviluppato solo lungo la prima colonna, e la forma esplicita;
  - la formula ‖v‖‖w‖ sin θ · n con la regola della mano destra;
  - un metodo per calcolarlo senza sbagliare i segni;
  - i due esempi delle note, ciascuno con la verifica;
  - le 4 proprietà (ortogonalità, area, dipendenza lineare, bilineare e alternante);
  - un avviso sul fatto che non è associativo, con l'esempio e₁, e₂ delle note;
  - una nota d'esame sul vettore normale a un piano e sul duale di Hodge, che le note dichiarano di non trattare.
- **`sezioni/17.typ`, «Endomorfismi simmetrici e teorema spettrale»**:
  - ho aggiunto l'enunciato del Teorema 5.44 e la sua versione per le matrici (P è ortogonale perché cambia base tra due basi ortonormali, Lemma 5.32);
  - ho aggiunto la dimostrazione della direzione facile tramite la trasposta di PDPᵀ;
  - ho aggiunto un titoletto «La procedura delle note per costruire P e D» (Passi 0–2 e risultato, con la spiegazione del perché i controlli non possono fallire);
  - ho trasformato la vecchia dimostrazione nel Lemma 5.45, scritto con f come nelle note;
  - ho aggiunto un avviso: Gram-Schmidt si applica autospazio per autospazio e poi bisogna normalizzare.
- **`sezioni/17.typ`, «Diagonalizzazione ortogonale completa»**: ho aggiunto l'esempio delle note con autovalore 3 doppio, dove Gram-Schmidt serve davvero dentro V₃, con P e PᵀAP = diag(0,3,3).
  - La matrice A non compare nelle pagine nuove (è definita nella pagina precedente delle note): l'ho ricostruita da A = PDPᵀ. Conviene controllarla sulle note.
  - **Refuso nelle note**: il terzo vettore della base ortonormale (e l'ultima entrata di P) deve avere segno **−** (−√2/√3). L'ho segnalato in un riquadro apposito.
- **`sezioni/17.typ`, «La decomposizione spettrale»**: ho aggiunto la scomposizione v = w₁+…+w_k fatta nelle note e l'enunciato del Teorema 5.46. Ci sono poi un metodo per scrivere la decomposizione, con P = Σ bbᵀ/‖b‖² e le verifiche, e l'esempio delle note calcolato direttamente con la base ortogonale {b₁, b₂, b₃}. Il vecchio esempio (P₋₂ = I − P₄) resta come scorciatoia.
- **`sezioni/18.typ`**:
  - **tabella della strategia**: 2 righe nuove (prodotto vettoriale, decomposizione spettrale) e la riga sul teorema spettrale precisata;
  - **formulario**: righe nuove su prodotto vettoriale, ortogonalità degli autospazi distinti e decomposizione spettrale;
  - **nota sui confini**: aggiunto che la 5.6.3 ora si chiude con il Lemma 5.45 e il Teorema 5.46;
  - **data a piè di pagina**: portata al 22/11/2026.
- **`guida.typ`**: ho aggiornato al 22 novembre 2026 la data «aggiornate al …» in copertina e quella nella riga «Fonte». Non c'erano segnaposto in maiuscolo da compilare.
- **Non ho compilato la guida**: qui non posso eseguire comandi, quindi la sintassi Typst non è stata verificata. Conviene lanciare `typst compile guida.typ`.


## Aggiornamento del 28/11/2026 — pagine 2, 101–108 (nel PDF: 3, 104–111)

- **`sezioni/17.typ`, titolo**: ora è «… proiezioni e forme quadratiche (cap. 5)», perché il capitolo delle note si chiama *Spazi euclidei e forme quadratiche*.
- **`sezioni/17.typ`, otto sottosezioni nuove in fondo (sezione 5.7 delle note)**:
  - *Forme quadratiche: lo stesso vettore messo due volte*: definizione 5.47, proprietà, formula di polarizzazione con dimostrazione, esempi delle note. C'è un riquadro sul **refuso** delle note: scrivono $q_f(\lambda v)=\lambda^2 v$, ma è $\lambda^2 q_f(v)$.
  - *Dal polinomio omogeneo alla matrice, e ritorno*: $q = x^T A x$, metodo per leggere la matrice dimezzando i termini misti, esempio in $RR^3$, errore tipico.
  - *Il segno di una forma quadratica (5.7.1)*: definizione 5.48 ed esempi.
  - *Segnatura e forma canonica di Sylvester (5.7.2)*: $I_{r,s,t}$, teorema 5.50 con la dimostrazione delle note (teorema spettrale e poi divisione per $\sqrt{|\lambda_i|}$), esempio $4x_1x_2+x_3^2$ con la base $\mathcal B$ calcolata e verificata, definizioni 5.51–5.52.
  - *La legge di inerzia di Sylvester*: teorema 5.53 con la dimostrazione passo per passo, corollario 5.54, tabella segnatura → segno, metodo per classificare.
  - *Forme quadratiche di $RR^2$*: proposizione 5.55, criterio con traccia e determinante dimostrato, un esempio. Riquadro «Attenzione all'esame» sul controesempio in dimensione 3.
  - *Il criterio di Cartesio (5.7.3)*: teorema 5.56, formula $(r,s,t)=(V,\,n-d-V,\,d)$, metodo, esempi delle note, esercizio con parametro $k$. C'è un riquadro sul **refuso**: il termine noto è $3-4k$, non $4k-3$. Per questo nelle note i casi $(1,2,0)$ e $(2,1,0)$ sono scambiati. La conclusione resta la stessa: la forma non è definita positiva per nessun $k$.
  - *Metodo dei minori di nord-ovest (complemento 5.7.4)*: definizione 5.57, proposizione 5.58, esempi delle note, riquadro su quale strumento scegliere.
- **Pagina 101** (decomposizione spettrale): la guida la spiegava già, non ho toccato nulla. **Pagina 3** è solo l'indice delle note.
- **`sezioni/18.typ`**:
  - tre righe nuove nella tabella della strategia (matrice di una forma quadratica, segnatura, «è un prodotto scalare?»);
  - quattro righe nuove nel formulario (forma quadratica e polarizzazione, Sylvester, Cartesio, nord-ovest);
  - nota sui confini aggiornata: ora la guida arriva fino alla 5.7.4, e coniche e quadriche non sono ancora nelle note;
  - data nel piè di pagina finale: 28/11/2026.
- **`guida.typ`**: data «aggiornate al» e riga «Fonte» portate al 28 novembre 2026; nella copertina, la descrizione della Parte II ora include «forme quadratiche». Non c'erano segnaposto in maiuscolo da compilare.
- **Da controllare**: non ho potuto compilare con Typst, quindi la sintassi non è verificata. Il punto più delicato sono le `underbrace` con le virgole precedute da barra rovescia nella definizione di $I_{r,s,t}$.


## Aggiornamento del 05/12/2026 — pagine 2, 109–123 (nel PDF: 3, 112–126)

- **`sezioni/19.typ` (nuovo file)**: copre il capitolo 6, «Coniche e quadriche: classificazione e simmetrie», in 11 sottosezioni:
  - quadrica e matrice completa;
  - quadriche degeneri;
  - classificazione metrica e affine;
  - centro di simmetria, con la dimostrazione della (6.1);
  - quadriche a centro (Definizioni 6.5 e 6.6);
  - asse e vertice, con il Lemma 6.7 dimostrato;
  - quadriche senza centro (Definizioni 6.10 e 6.11);
  - sintesi della procedura (6.2.3);
  - simmetrie;
  - quadriche di rotazione;
  - le due tabelle di nomenclatura, con una scaletta d'esame.
- **Refusi segnalati in `19.typ`**: sono 6 riquadri.
  - Pag. 110: l'entrata $a_{22}$ vale 2.
  - Pag. 115: $c' = -5/2$.
  - Pag. 118: rango 1, quindi $\|b'\| = 2\sqrt{3}$ e la forma metrica è $2z_1^2 + 4\sqrt{3}z_2 = 0$.
  - Pag. 119: il termine noto di $p_A$ è $+3$.
  - Pag. 120: la riflessione rispetto alla retta dei centri è $(3-y, 3-x, 3-z)$.
  - Pagg. 122–123: tre errori nelle tabelle.
- **`guida.typ`**:
  - la data di copertina e quella della riga «Fonte» diventano 5 dicembre 2026;
  - la descrizione della Parte II aggiunge coniche e quadriche;
  - `#include "sezioni/19.typ"` sta sopra la riga NUOVE-SEZIONI.
- **`sezioni/18.typ`**:
  - la tabella della strategia ha 4 righe nuove: centro, $b'$, forma affine, asse/vertice/simmetrie;
  - il formulario ha 5 righe nuove sulle quadriche;
  - la nota sui confini ora dice che la guida copre le sezioni 2.7–6.4, cioè tutte le note;
  - la riga «Fine della guida» passa alla fine di `19.typ`, con data 05/12/2026.

La guida non è stata compilata con `typst compile`, quindi la sintassi di `19.typ` non è verificata. Le parti più a rischio sono le matrici con `augment`.
