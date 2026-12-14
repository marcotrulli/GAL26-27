// Stile della «Guida ragionata» di GAL.
// Tutte le sezioni usano solo le funzioni definite qui, così l'aspetto resta uniforme.

#let blu = rgb("#1d3557")       // titoli, riquadri «Esempio svolto» e «Dimostrazione ragionata»
#let verde = rgb("#17707f")     // sottotitoli, riquadri «In parole semplici» e «Formula da conoscere»
#let rosso = rgb("#8e2f3c")     // «Attenzione all'esame»
#let ocra = rgb("#b07a1e")      // «Attenzione all'errore», «Metodo operativo»

// Intestazione di pagina: cambia tra prima e seconda parte.
#let parte-corrente = state("parte", ("GAL • Guida al primo midterm", "Dalle matrici a Grassmann"))
#let parte(sinistra, destra) = parte-corrente.update((sinistra, destra))

#let stile(doc) = {
  set document(title: "Geometria e Algebra Lineare – Guida ragionata")
  set page(
    paper: "a4",
    margin: (x: 2.2cm, top: 2.6cm, bottom: 2.4cm),
    header: context {
      if counter(page).get().first() > 1 {
        let (s, d) = parte-corrente.get()
        set text(size: 8.5pt)
        grid(columns: (1fr, auto), s, text(fill: verde, d))
        v(-4pt)
        line(length: 100%, stroke: 0.5pt + verde)
      }
    },
    footer: context {
      if counter(page).get().first() > 1 {
        align(center, text(size: 9pt, counter(page).display()))
      }
    },
  )
  set text(font: "Libertinus Serif", size: 10.5pt, lang: "it")
  set par(justify: true, leading: 0.62em, spacing: 0.9em)
  set heading(numbering: "1.1")
  show heading.where(level: 1): it => {
    v(1.2em)
    block(text(size: 14pt, weight: "bold", fill: blu, it))
    v(0.4em)
  }
  show heading.where(level: 2): it => {
    v(0.6em)
    block(text(size: 11.5pt, weight: "bold", fill: verde, it))
    v(0.15em)
  }
  show heading.where(level: 3): it => block(text(size: 10.5pt, weight: "bold", fill: blu, it))
  set enum(indent: 0.4em)
  set list(indent: 0.4em, marker: [•])
  show math.equation.where(block: true): set block(spacing: 0.9em)
  doc
}

// Riquadro con barra del titolo colorata.
// tipo: "semplici", "formula", "esempio", "dimostrazione", "metodo", "esame", "errore".
// Il titolo predefinito si può cambiare con titolo: [...].
#let _tipi = (
  semplici: ("In parole semplici", verde, rgb("#eaf4f6")),
  formula: ("Formula da conoscere", verde, rgb("#eaf4f6")),
  esempio: ("Esempio svolto", blu, white),
  dimostrazione: ("Dimostrazione ragionata", blu, rgb("#f2f5f9")),
  metodo: ("Metodo operativo", ocra, rgb("#fdf6ea")),
  esame: ("Attenzione all’esame", rosso, rgb("#fbeef0")),
  errore: ("Attenzione all’errore", ocra, rgb("#fdf6ea")),
)
#let riquadro(tipo, titolo: none, corpo) = {
  let (t, c, sfondo) = _tipi.at(tipo)
  if titolo != none { t = titolo }
  // La barra del titolo è «sticky»: non resta mai da sola in fondo alla pagina.
  block(width: 100%, sticky: true, above: 1em, below: 0pt, fill: c, inset: (x: 8pt, y: 4pt),
        radius: (top: 4pt), stroke: 0.7pt + c, text(fill: white, weight: "bold", t))
  block(width: 100%, breakable: true, above: 0pt, below: 1em, fill: sfondo,
        inset: (x: 10pt, top: 6pt, bottom: 8pt), radius: (bottom: 4pt), stroke: 0.7pt + c, corpo)
}

// Riquadro grigio senza barra, per enunciati di teoremi e note di notazione.
#let teorema(corpo) = block(
  width: 100%, breakable: true, radius: 4pt, stroke: 0.7pt + rgb("#8a94a3"), fill: rgb("#f4f5f7"),
  inset: 9pt, above: 1em, below: 1em, corpo,
)

// Formula incorniciata: #cornice($A x = b$)
#let cornice(x) = box(stroke: 0.6pt, inset: (x: 4pt, y: 3pt), outset: (y: 1pt), x)

// «Perché ci serve: …» in verde.
#let perche(corpo) = [#text(fill: verde, weight: "bold")[Perché ci serve:] #corpo]

// Schema a riquadri collegati da frecce (mappa concettuale semplice).
#let nodo(titolo, sotto, colore: rgb("#eaf4f6")) = box(
  width: 3.6cm, inset: 5pt, radius: 3pt, stroke: 0.6pt + verde, fill: colore,
  align(center, text(size: 9pt)[*#titolo* \ #sotto]),
)

// Titoletto blu non numerato dentro una sottosezione (es. «Dimostrazione breve: trasposta del prodotto»).
#let titoletto(corpo) = block(above: 1em, below: 0.6em, text(weight: "bold", fill: blu, corpo))
