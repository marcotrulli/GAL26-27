// Funzioni comuni al PDF «Domande per l'orale».
// Stile sobrio e compatto: solo blu per titoli e codici, grigio per etichette e filetti.
// Ogni domanda è una scaletta di voci: a sinistra l'etichetta, a destra il contenuto.
#import "../../guida_sorgente/stile.typ": blu, cornice

#let grigio = rgb("#6b7685")
#let filetto = rgb("#d9dee6")
#let pm(..x) = math.display(math.mat(delim: "(", ..x))
#let Span = math.op("Span")
#let tr = math.op("tr")
#let rg = math.op("rg")
#let Bil = math.op("Bil")
#let End = math.op("End")
#let ma = math.op("ma")
#let mg = math.op("mg")
#let id = math.op("id")
#let ip(a, b) = $lr(chevron.l #a, #b chevron.r)$

#let stile-orale(titolo-pagina: "", doc) = {
  set document(title: "GAL – Domande per l'orale")
  set page(
    paper: "a4",
    margin: (left: 2cm, right: 4.2cm, top: 2.3cm, bottom: 2.2cm),
    header: context {
      if counter(page).get().first() > 1 {
        set text(size: 8pt, fill: grigio)
        grid(columns: (1fr, auto), [GAL • Domande per l’orale], titolo-pagina)
        v(-5pt)
        line(length: 100%, stroke: 0.4pt + filetto)
      }
    },
    footer: context {
      if counter(page).get().first() > 1 { align(center, text(size: 8.5pt, fill: grigio, counter(page).display())) }
    },
    // fascia stretta a destra con righe per gli appunti
    background: context {
      if counter(page).get().first() > 1 {
        place(top + right, dx: -0.6cm, dy: 2.3cm, block(width: 3cm, height: 100% - 4.5cm, {
          text(size: 6pt, fill: grigio, tracking: 0.6pt)[APPUNTI]
          v(2pt)
          for i in range(46) {
            line(length: 100%, stroke: 0.3pt + filetto)
            v(0.5cm - 0.3pt)
          }
        }))
      }
    },
  )
  // le righe con matrici alte si allargano invece di sovrapporsi alla riga sopra
  set text(font: "Libertinus Serif", size: 10.5pt, lang: "it", top-edge: "bounds", bottom-edge: "bounds")
  set par(justify: false, leading: 0.62em, spacing: 0.9em)
  set list(indent: 0pt, body-indent: 0.5em, spacing: 0.6em, marker: text(fill: grigio)[•])
  set enum(indent: 0pt, body-indent: 0.5em, spacing: 0.6em)
  show math.equation.where(block: true): set block(spacing: 0.6em)
  show heading.where(level: 1): it => {
    v(0.6em)
    block(text(size: 15pt, weight: "bold", fill: blu, it.body))
    v(0.2em)
  }
  doc
}

// Intestazione di una domanda: codice e testo del docente su una riga, riferimenti sotto in grigio.
// Ogni domanda inizia su una pagina nuova (tranne la prima dopo il titolo di sezione).
#let primo-dopo-sezione = state("primo-dopo-sezione", false)
// Domanda corrente e raccolta di tutte le scalette, per l'appendice finale.
#let corrente = state("domanda-corrente", ("", ""))
#let tutte-scalette = state("tutte-scalette", ())
#let domanda(codice, testo, breve: none, guida: none, note: none, tipo: none, tempo: none) = {
  context if primo-dopo-sezione.get() { v(1.5em) } else { pagebreak(weak: true) }
  primo-dopo-sezione.update(false)
  corrente.update((codice, if breve == none { testo } else { breve }))
  block(width: 100%, sticky: true, above: 0pt, below: 1em, {
    line(length: 100%, stroke: 0.8pt + blu)
    v(5pt)
    grid(columns: (auto, 1fr), column-gutter: 10pt, align: (left + top, left + top),
      text(size: 13pt, weight: "bold", fill: blu, codice),
      text(size: 11.5pt, style: "italic")[«#testo»])
    v(3pt)
    let rif = ()
    if tipo != none { rif.push(tipo) }
    if guida != none { rif.push([guida #guida]) }
    if note != none { rif.push([note: #note]) }
    if tempo != none { rif.push(tempo) }
    text(size: 8.5pt, fill: grigio, rif.join([ · ]))
  })
  place(hide(heading(level: 2, numbering: none, outlined: false, bookmarked: true)[#codice · #testo]))
}

// Una voce della scaletta: etichetta a sinistra, contenuto a destra.
// L'etichetta si scrive con l'iniziale maiuscola («Temi») e viene resa in maiuscoletto.
#let voce(etichetta, corpo, colore: grigio, spazio: 1.1em) = block(width: 100%, breakable: true, above: spazio, below: spazio,
  grid(columns: (2.6cm, 1fr), column-gutter: 10pt,
    text(size: 9.5pt, weight: "bold", fill: colore, tracking: 0.3pt, hyphenate: false, smallcaps(etichetta)),
    corpo))

// Enunciato: unico riquadro, con un filetto sottile.
#let enunciato(corpo) = voce("Enunciato", block(width: 100%, inset: (x: 8pt, y: 7pt),
  stroke: (left: 1.2pt + blu), corpo))

// Esercizio: consegna e soluzione separate da un filetto tratteggiato.
#let esercizio(consegna, soluzione) = voce("Esercizio", [
  #consegna
  #block(above: 0.7em, below: 0.6em, line(length: 100%, stroke: (paint: filetto, dash: "dashed", thickness: 0.5pt)))
  #text(size: 9.5pt)[_Soluzione._ #soluzione]
])

// Scaletta finale per l'orale, numerata e in grassetto: è la traccia del discorso.
// seguito: lista di domande di approfondimento probabili.
#let scaletta(passi, seguito: ()) = {
  context {
    let (c, t) = corrente.get()
    tutte-scalette.update(a => a + ((c, t, passi),))
  }
  voce("Scaletta", colore: blu, {
  set enum(spacing: 0.75em)
  enum(numbering: n => text(fill: blu, weight: "bold")[#n.], ..passi.map(p => strong(p)))
  if seguito.len() > 0 {
    v(0.5em)
    text(size: 9.5pt, style: "italic", fill: grigio)[Se il prof incalza]
    v(0.2em)
    set text(size: 9.5pt)
    list(..seguito)
  }
  })
}

// Appendice: tutte le scalette raccolte durante il documento.
#let appendice-scalette() = {
  pagebreak()
  text(size: 10pt, weight: "bold", fill: grigio, tracking: 0.3pt, smallcaps[Appendice])
  heading(level: 1, numbering: none)[Scalette rapide]
  text(size: 9.5pt, fill: grigio)[Solo le scalette, nell’ordine del documento, per il ripasso dell’ultima ora.]
  context for (c, t, passi) in tutte-scalette.final() {
    block(width: 100%, breakable: false, above: 1.1em, below: 1.1em, [
      #text(weight: "bold", fill: blu)[#c] #h(4pt) #text(weight: "bold")[#t]
      #v(0.15em)
      #set enum(spacing: 0.45em)
      #set text(size: 9.5pt)
      #enum(numbering: n => text(fill: blu, weight: "bold")[#n.], ..passi.map(p => strong(p)))
    ])
  }
}

// ---------- figure: piano con frecce, disegnato con le primitive di Typst ----------
#let piano(larg, alt, s: 1, o: (1, 1), elementi) = {
  let P(x, y) = ((o.at(0) + x * s) * 1cm, (alt - o.at(1) - y * s) * 1cm)
  box(width: larg * 1cm, height: alt * 1cm, clip: true, {
    for k in range(-12, 13) {
      place(line(start: P(k, -12), end: P(k, 12), stroke: 0.25pt + rgb("#e6e9ee")))
      place(line(start: P(-12, k), end: P(12, k), stroke: 0.25pt + rgb("#e6e9ee")))
    }
    place(line(start: P(-12, 0), end: P(12, 0), stroke: 0.5pt + grigio))
    place(line(start: P(0, -12), end: P(0, 12), stroke: 0.5pt + grigio))
    for e in elementi { e(P) }
  })
}
#let freccia(a, b, colore, spessore: 1.2pt, tratteggio: none) = P => {
  let (ax, ay) = P(..a)
  let (bx, by) = P(..b)
  let dx = (bx - ax) / 1cm
  let dy = (by - ay) / 1cm
  let L = calc.sqrt(dx * dx + dy * dy)
  let (ux, uy) = (dx / L, dy / L)
  let h = 0.22
  let base = (bx - ux * h * 1cm, by - uy * h * 1cm)
  let n = (-uy * h * 0.45 * 1cm, ux * h * 0.45 * 1cm)
  let st = if tratteggio == none { spessore + colore } else { (paint: colore, thickness: spessore, dash: tratteggio) }
  place(line(start: (ax, ay), end: (base.at(0) + ux * 0.05cm, base.at(1) + uy * 0.05cm), stroke: st))
  place(polygon(fill: colore, (bx, by), (base.at(0) + n.at(0), base.at(1) + n.at(1)),
    (base.at(0) - n.at(0), base.at(1) - n.at(1))))
}
#let segmento(a, b, colore, spessore: 0.7pt, tratteggio: none) = P => {
  place(line(start: P(..a), end: P(..b), stroke: (paint: colore, thickness: spessore, dash: tratteggio)))
}
#let scritta(p, corpo, colore: black, dx: 0.1, dy: 0.1) = P => {
  let (x, y) = P(..p)
  place(dx: x + dx * 1cm, dy: y - dy * 1cm - 0.35cm, text(size: 9pt, fill: colore, corpo))
}
#let angolo-retto(p, d1, d2, colore, s: 0.2) = P => {
  let n1 = calc.sqrt(d1.at(0) * d1.at(0) + d1.at(1) * d1.at(1))
  let n2 = calc.sqrt(d2.at(0) * d2.at(0) + d2.at(1) * d2.at(1))
  let a = (p.at(0) + d1.at(0) / n1 * s, p.at(1) + d1.at(1) / n1 * s)
  let c = (p.at(0) + d2.at(0) / n2 * s, p.at(1) + d2.at(1) / n2 * s)
  let b = (a.at(0) + d2.at(0) / n2 * s, a.at(1) + d2.at(1) / n2 * s)
  place(line(start: P(..a), end: P(..b), stroke: 0.7pt + colore))
  place(line(start: P(..b), end: P(..c), stroke: 0.7pt + colore))
}

// Titolo di sezione del programma, senza pagina dedicata.
#let sezione(lettera, titolo, descrizione) = {
  pagebreak(weak: true)
  text(size: 10pt, weight: "bold", fill: grigio, tracking: 0.3pt, smallcaps[Sezione #lettera])
  heading(level: 1, numbering: none, titolo)
  text(size: 9.5pt, fill: grigio, descrizione)
  primo-dopo-sezione.update(true)
}
