// GAL – Domande per l'orale: le 128 domande della lista del docente.
// Fonte principale: note del corso (versione del 13 dicembre 2026); poi la Guida ragionata.
// Si compila dalla cartella gal:
//   typst compile --root . orale/sorgenti/domande_orale.typ orale/GAL_Domande_Orale.pdf
#import "orale_comune.typ": *
#show: stile-orale.with(titolo-pagina: "Lista del docente, A.A. 2026/27")

// ---------------- copertina e guida alla lettura ----------------
#v(0.4cm)
#text(size: 10pt, fill: grigio, tracking: 0.3pt, smallcaps[Geometria e Algebra Lineare • 082747 • A.A. 2026/27])
#v(0.3cm)
#text(size: 26pt, weight: "bold", fill: blu)[Domande per l’orale]
#v(0.2cm)
#text(size: 12pt)[Le 128 domande della lista del docente, ognuna come una scaletta da ripetere a voce.]
#v(0.4cm)
#text(size: 9.5pt, fill: grigio)[Fonte principale: le note del corso (versione del 13 dicembre 2026). I numeri di definizioni e teoremi sono quelli delle note. Integrazioni dalla Guida ragionata e dagli esercizi guidati.]

#v(0.6cm)
#text(size: 12pt, weight: "bold", fill: blu)[Come è fatta ogni domanda]
#v(0.2cm)
#voce("Intestazione", spazio: 0.6em, [Codice (lettera della sezione e numero della lista), testo esatto del docente, riferimenti a guida e note, tempo indicativo.])
#voce("Temi", spazio: 0.6em, [I concetti che il docente si aspetta di sentire.])
#voce("Risposta", spazio: 0.6em, [Il discorso da fare a voce, in poche righe.])
#voce("Enunciato", spazio: 0.6em, [Definizione o teorema preciso, con il numero delle note.])
#voce("Dimostrazione", spazio: 0.6em, [Passo per passo, solo se la domanda la chiede o il prof può chiederla.])
#voce("Esempio", spazio: 0.6em, [Un esempio piccolo da scrivere alla lavagna.])
#voce("Figura", spazio: 0.6em, [Un disegno o una tabella, quando aiuta a capire.])
#voce("Esercizio", spazio: 0.6em, [Un esercizio breve, con la soluzione sotto il filetto.])
#voce("Scaletta", colore: blu, spazio: 0.6em, [*I punti da dire in ordine, in grassetto: sono la traccia del discorso.* Sotto, le domande di approfondimento probabili.])
#v(0.3cm)
#text(size: 9.5pt, fill: grigio)[Ogni domanda inizia su una pagina nuova. Le voci che non servono vengono saltate. Quando due domande si sovrappongono, la seconda rimanda alla prima.]

#v(0.6cm)
#text(size: 12pt, weight: "bold", fill: blu)[Mappa delle 128 domande]
#v(0.3cm)
#block(breakable: false, table(columns: (auto, 1fr, auto, auto, auto), inset: (x: 6pt, y: 5pt), align: (left, left, right, left, left),
  stroke: (x, y) => if y == 0 { (bottom: 0.6pt + blu) } else if y == 7 { (top: 0.6pt + blu) } else { (bottom: 0.3pt + filetto) },
  table.header([*Codice*], [*Sezione*], [*Domande*], [*Guida*], [*Note*]),
  [M], [Matrici e sistemi lineari], [19], [§3–5], [cap. 1],
  [S], [Spazi vettoriali], [30], [§6–10, §14], [cap. 2],
  [A], [Applicazioni lineari], [18], [§15], [cap. 3],
  [D], [Endomorfismi e diagonalizzazione], [13], [§16], [cap. 4],
  [E], [Spazi euclidei e forme quadratiche], [39], [§17], [cap. 5],
  [Q], [Quadriche e loro classificazione], [9], [§19], [cap. 6],
  [], [*Totale*], [*128*], [], [],
))
#v(0.2cm)
#text(size: 9.5pt, fill: grigio)[In fondo al documento ci sono tutte le scalette insieme, per il ripasso dell’ultima ora.]

#include "sez_M.typ"
#include "sez_S.typ"
#include "sez_A.typ"
#include "sez_D.typ"
#include "sez_E.typ"
#include "sez_Q.typ"

#appendice-scalette()
