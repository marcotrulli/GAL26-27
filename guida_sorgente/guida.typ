// Guida ragionata di GAL: file principale.
// Si compila con: typst compile guida.typ  (oppure lo fa il programma Appunti WeBeep)
#import "stile.typ": *
#show: stile

// ---------- Copertina ----------
#page(header: none, footer: none)[
  #v(2.5cm)
  #text(size: 9pt, weight: "bold", fill: verde, tracking: 0.5pt)[GUIDA ALLO STUDIO • GAL 2026/27 • EDIZIONE AGGIORNATA]
  #v(2cm)
  #text(size: 28pt, weight: "bold", fill: blu)[Geometria e \ Algebra Lineare]
  #v(0.6cm)
  #text(size: 13pt)[Capire la teoria. Saper fare gli esercizi.]
  #v(2cm)
  #block(width: 100%, inset: 10pt, radius: 4pt, stroke: 0.7pt + verde, fill: rgb("#eaf4f6"))[
    // AGGIORNA-DATA: il programma aggiorna la data qui sotto a ogni nuova versione delle note.
    *Tutti gli argomenti delle note aggiornate al 5 dicembre 2026* \
    #set text(size: 9.5pt)
    *Parte I:* Vettori, matrici, sistemi, determinanti, spazi vettoriali, basi e Grassmann. \
    *Parte II:* Sottospazi affini, applicazioni lineari, autovalori e diagonalizzazione, spazi euclidei, proiezioni, isometrie, teorema spettrale, forme quadratiche, coniche e quadriche.
  ]
  #v(1.5cm)
  *La filosofia della dispensa*

  Ogni idea viene introdotta con una spiegazione intuitiva, poi una formula precisa, e infine un esempio o una dimostrazione commentata. Quando compare un metodo di calcolo, il testo indica anche _quando conviene usarlo_ e _come verificarne il risultato_.
  #v(1fr)
  #line(length: 100%, stroke: 0.5pt)
  #set text(size: 8pt)
  Fonte: Davide Frapporti, _Note del corso Geometria e Algebra Lineare_, Politecnico di Milano, a.a. 2026/27, versione delle note del 5 dicembre 2026. Rielaborazione autonoma per lo studio. Non è una comunicazione ufficiale sul programma dell’esame.
]

// ---------- Indice ----------
#parte("GAL • Guida al primo midterm", "Dalle matrici a Grassmann")
#outline(title: [Indice], depth: 2, indent: auto)
#pagebreak()

// ---------- Parte I ----------
#include "sezioni/01.typ"
#include "sezioni/02.typ"
#include "sezioni/03.typ"
#include "sezioni/04.typ"
#include "sezioni/05.typ"
#include "sezioni/06.typ"
#include "sezioni/07.typ"
#include "sezioni/08.typ"
#include "sezioni/09.typ"
#include "sezioni/10.typ"
#include "sezioni/11.typ"
#include "sezioni/12.typ"
#include "sezioni/13.typ"

// ---------- Parte II ----------
#pagebreak()
#parte("GAL • Guida ragionata completa", "Dalla geometria al teorema spettrale")
#v(1.5cm)
#text(size: 9pt, weight: "bold", fill: verde, tracking: 0.5pt)[PARTE II • MATERIALE NUOVO DELLE NOTE]
#v(0.5cm)
#text(size: 22pt, weight: "bold", fill: blu)[Dai sottospazi affini \ al teorema spettrale]
#v(0.3cm)
#text(size: 12pt)[Teoria spiegata, formule, dimostrazioni, esempi e metodi]
#v(0.8cm)
#riquadro("semplici")[
  La parte che hai già studiato rimane invariata nelle pagine precedenti. Adesso ritroviamo gli stessi strumenti (matrici, rango, Gauss, basi e dimensioni) dentro problemi nuovi. La grande idea è: rappresentare ogni oggetto mediante coordinate, trasformare le domande in sistemi o matrici, poi interpretare correttamente i risultati.
]
#pagebreak()

#include "sezioni/14.typ"
#include "sezioni/15.typ"
#include "sezioni/16.typ"
#include "sezioni/17.typ"
#include "sezioni/19.typ"
#include "sezioni/18.typ"
// NUOVE-SEZIONI: le sezioni aggiunte con gli aggiornamenti delle note vanno incluse qui sopra.
