// GAL – Esercizi guidati 1–129, in un solo PDF.
// Parte 1 (1–80): programma del primo midterm. Parte 2 (81–129): programma del secondo midterm.
// Si compila dalla cartella gal:
//   typst compile --root . esercizi/sorgenti/esercizi_guidati.typ esercizi/GAL_Esercizi_Guidati.pdf
// I conti sono verificati con sympy: python esercizi/sorgenti/verifica_esercizi_guidati.py
#import "../../guida_sorgente/stile.typ": *
#import "guidati_comune.typ": *
#show: stile
#set document(title: "GAL – Esercizi guidati 1–129")

// Fascia rigata a destra per gli appunti.
#set page(
  margin: (left: 2cm, right: 5.2cm, top: 2.6cm, bottom: 2.4cm),
  background: context {
    if counter(page).get().first() > 1 {
      place(top + right, dx: -0.6cm, dy: 2.6cm, block(width: 4cm, height: 100% - 5cm, {
        text(size: 7pt, weight: "bold", fill: rgb("#8a94a3"), tracking: 0.6pt)[APPUNTI / PASSAGGI]
        v(4pt)
        for i in range(44) {
          line(length: 100%, stroke: 0.35pt + rgb("#d9dee6"))
          v(0.5cm - 0.35pt)
        }
      }))
    }
  },
)

// ---------- Copertina ----------
#page(header: none, footer: none, margin: (x: 2.2cm, y: 2.4cm), background: none)[
  #v(2cm)
  #text(size: 9pt, weight: "bold", fill: verde, tracking: 0.5pt)[ESERCIZIARIO GUIDATO • GAL 2026/27]
  #v(1.2cm)
  #text(size: 30pt, weight: "bold", fill: blu)[129 esercizi svolti]
  #v(0.2cm)
  #text(size: 14pt)[Non solo il risultato: come scegliere e capire il metodo]
  #v(1.2cm)
  #riquadro("semplici", titolo: "Come usarlo")[
    Ogni esercizio ha
    - una *consegna*;
    - una *prima idea*, che insegna a riconoscere il metodo prima di fare conti;
    - lo *svolgimento numerato*, un *controllo* e una *regola da ricordare*.
    La fascia rigata a destra serve per annotare passaggi, errori o un secondo procedimento. Il risultato da ricordare è nel #box(stroke: 0.6pt + blu, inset: (x: 3pt, y: 2pt))[riquadro blu].
  ]
  #v(0.6cm)
  #table(
    columns: (auto, 1fr), stroke: none, inset: (x: 0pt, y: 4pt), column-gutter: 10pt,
    [*Parte 1* \ esercizi 1–80], [Primo midterm: rette e piani, matrici, Gauss e sistemi, rango e Rouché-Capelli, inverse, determinanti, sottospazi, span, basi e coordinate, cartesiane e parametriche, somme, intersezioni e Grassmann.],
    [*Parte 2* \ esercizi 81–129], [Secondo midterm: sottospazi affini, applicazioni lineari, matrice rappresentativa e cambio di base, autovalori e diagonalizzazione, prodotti scalari, Gram-Schmidt, proiezioni, prodotto vettoriale, distanze, matrici ortogonali, teorema spettrale, forme quadratiche, quadriche. Chiude con 4 dimostrazioni per l'orale.],
  )
  #v(1fr)
  #line(length: 100%, stroke: 0.5pt)
  #set text(size: 8pt)
  Fonti: note del corso (D. Frapporti, versione del 13 dicembre 2026), fogli di esercizi 1–6 (D. Frapporti e L. Marannino), temi d'esame 2025/26 e lista di possibili domande per l'orale, a.a. 2026/27. Gli esercizi sono costruiti o variati per mettere in evidenza un metodo; non sono riproduzioni delle soluzioni ufficiali. I risultati numerici sono verificati con sympy.
]

#outline(title: [Indice], depth: 1, indent: auto)

#parte("GAL • Esercizi guidati", "Parte 1 • Primo midterm")
#apri-parte([Parte 1 — Primo midterm], [Esercizi 1–80], [
  Dal capitolo 0 alla formula di Grassmann (note, cap. 0–2, esclusa la §2.7 sui sottospazi affini).
])
#include "guidati_parte1.typ"

#parte("GAL • Esercizi guidati", "Parte 2 • Secondo midterm")
#apri-parte([Parte 2 — Secondo midterm], [Esercizi 81–129], [
  Dai sottospazi affini alle quadriche (note, §2.7 e cap. 3–6). Convenzioni delle note: il polinomio caratteristico è $p_A (t) = det(t I - A)$; una quadrica si scrive $x^T A x + 2 b^T x + c = 0$; la segnatura è la terna $(r, s, t)$ con $r$ autovalori positivi, $s$ negativi, $t$ nulli.
])
#include "guidati_parte2.typ"
