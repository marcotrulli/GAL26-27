// Funzioni comuni agli esercizi guidati (parte 1 e parte 2).
// Ogni esercizio ha: consegna, prima idea, soluzione passo per passo (con controllo e regola).
#import "../../guida_sorgente/stile.typ": *

#let pm(..x) = math.display(math.mat(delim: "(", ..x))
#let sis(..x) = math.display(math.cases(..x))
#let rg = math.op("rg")
#let Span = math.op("Span")
#let Im = math.op("Im")
#let Col = math.op("Col")
#let Rig = math.op("Rig")
#let tr = math.op("tr")
#let ma = math.op("m.a.")
#let mg = math.op("m.g.")
#let Sol = math.op("Sol")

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

// Pagina che apre una parte: titolo nell'indice, senza numero di sezione.
#let apri-parte(titolo, sottotitolo, descrizione) = {
  pagebreak(weak: true)
  v(3cm)
  text(size: 9pt, weight: "bold", fill: verde, tracking: 0.5pt, upper(sottotitolo))
  v(0.3cm)
  heading(level: 1, numbering: none, outlined: true, titolo)
  v(0.5cm)
  descrizione
  pagebreak()
}
