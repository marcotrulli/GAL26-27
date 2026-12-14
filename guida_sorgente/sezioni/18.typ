#import "../stile.typ": *

= Come collegare tutta GAL: la strategia di studio

== Lo schema che permette di capire quale tecnica usare

Il vantaggio di aver studiato la prima parte non è soltanto conoscere le matrici: è possedere una _lingua comune_ per risolvere quasi tutti i nuovi esercizi. La tabella mostra dove torna ogni strumento.

#table(
  columns: (1fr, 2fr),
  align: left,
  stroke: none,
  inset: (x: 5pt, y: 2.5pt),
  table.hline(),
  [*Domanda della consegna*], [*Tecnica corretta*],
  table.hline(stroke: 0.5pt),
  [Affini: trovare punti in comune], [Uguaglia le equazioni parametriche oppure usa Gauss sul sistema cartesiano.],
  [Affini: verificare parallelismo], [Confronta giaciture, vettori direttori e ranghi.],
  [Una funzione è lineare?], [Verifica $f(lambda u + mu v) = lambda f(u) + mu f(v)$.],
  [Calcolare il nucleo], [Risolvi $f(v) = 0$; se c’è una matrice, usa $A x = 0$.],
  [Calcolare l’immagine], [Applica $f$ a una base e trova la base dello span ottenuto.],
  [Iniettività o suriettività], [$ker(f) = {0}$ oppure $"rg"(f) = dim W$.],
  [Matrice rappresentativa], [Applica $f$ ai vettori della base in ingresso e trova le coordinate in uscita.],
  [Cambio di base], [Per endomorfismi $P^(-1) A P$; per forme bilineari $P^T G P$.],
  [Autovalori], [Risolvi $det(t I - A) = 0$.],
  [Autovettori], [Risolvi $ker(lambda I - A)$ separatamente per ogni autovalore.],
  [Diagonalizzazione], [Controlla $m_g = m_a$ e forma $P$ con autovettori indipendenti.],
  [Prodotto scalare non standard], [Usa $⟨v, w⟩ = x^T G y$.],
  [Costruire base ortonormale], [Applica Gram-Schmidt e normalizza.],
  [Proiezione / migliore approssimazione], [Proietta su una base ortogonale e verifica il resto in $W^perp$.],
  [Distanza punto-piano], [Numeratore $|a^T P - b|$, denominatore $norm(a)$.],
  [Matrice ortogonale], [Controlla $Q^T Q = I$.],
  [Vettore ortogonale a due vettori di $RR^3$], [Prodotto vettoriale $v times w$ (determinante misto); controlla che sia ortogonale a entrambi.],
  [Matrice simmetrica: diagonalizzare], [Teorema spettrale: trova autospazi, Gram-Schmidt _dentro_ ogni autospazio, normalizza, costruisci $P$.],
  [Matrice simmetrica come somma di proiezioni], [Decomposizione spettrale: $A = sum_j lambda_j P_(V_(lambda_j))$, con $P_(V_(lambda_j)) = sum_i b_i b_i^T \/ norm(b_i)^2$.],
  [Matrice di una forma quadratica], [Quadrati sulla diagonale, _metà_ del coefficiente dei termini misti fuori diagonale.],
  [Segnatura / classificazione], [Segni degli autovalori: Cartesio su $p_A$, cioè $(V, n - d - V, d)$; in $RR^2$ bastano $det$ e traccia.],
  [È un prodotto scalare? (definita positiva)], [Minori di nord-ovest: tutti i $det(attach(A, tl: s)) > 0$.],
  [Quadrica: ha un centro?], [Risolvi $A x = -b$ (Rouché-Capelli); se sì, $c' = b^T v_0 + c$.],
  [Quadrica senza centro: forma canonica], [Proietta $b$ su $ker A$: $b' = pi_(ker A) (b)$, poi usa $norm(b')$.],
  [Quadrica: forma affine e nome], [Segnatura di $A$ e segno di $c'$, poi cerca la riga nelle tabelle della sezione 19.],
  [Asse, vertice, simmetrie], [Asse: $A^2 x = -A b$; vertice: asse $inter Q$; simmetrie dagli autovettori di $A$.],
  table.hline(),
)

== Come non confondere quattro matrici importanti

#table(
  columns: (1fr, 2fr),
  align: left,
  stroke: none,
  inset: (x: 5pt, y: 2.5pt),
  table.hline(),
  [*Oggetto*], [*Formula che lo governa*],
  table.hline(stroke: 0.5pt),
  [Matrice di una mappa lineare], [$[f(v)]_cal(C) = A [v]_cal(B)$],
  [Matrice di cambio base], [$[v]_cal(C) = T_(cal(C) <- cal(B)) [v]_cal(B)$],
  [Matrice di endomorfismo in nuova base], [$A' = P^(-1) A P$ (similitudine)],
  [Matrice di Gram in nuova base], [$G' = P^T G P$ (congruenza)],
  table.hline(),
)

#riquadro("errore")[
  Le due formule $P^(-1) A P$ e $P^T G P$ hanno un aspetto simile, ma _non si possono scambiare_. Per evitare errori, chiediti sempre se stai rappresentando *una funzione lineare* oppure *un prodotto tra due vettori*.
]

== Cinque esercizi finali: applicare i collegamenti

#riquadro("esempio", titolo: [Problema A: rango, nucleo, iniettività e suriettività])[
  Studia $f : RR^3 -> RR^2$, $f(x, y, z) = (x - z, y - z)^T$. *Procedimento 1.* Scrivo la matrice canonica:
  $ A = mat(1, 0, -1; 0, 1, -1). $
  *Procedimento 2.* Ci sono due pivot evidenti nelle prime due colonne, dunque $"rg"(A) = 2$. Il codominio è $RR^2$, quindi $f$ è suriettiva. \
  *Procedimento 3.* Per il nucleo imposto $x - z = 0$, $y - z = 0$, cioè $x = y = z = t$:
  $ ker(f) = "Span"(vec(1, 1, 1)). $
  *Procedimento 4.* La dimensione del nucleo è $1$, quindi $f$ non è iniettiva. \
  *Controllo:* $dim ker(f) + "rg"(f) = 1 + 2 = 3$, la dimensione del dominio.
]

#riquadro("esempio", titolo: [Problema B: da sottospazio affine a distanza])[
  Sia $S = {(x, y, z)^T in RR^3 : x + y + z = 1}$ e $P = (2, 2, 2)^T$. Trova $dim S$ e $d(P, S)$. *Procedimento 1.* Una sola equazione cartesiana indipendente in tre variabili definisce un piano affine, perciò $dim S = 3 - 1 = 2$. \
  *Procedimento 2.* La giacitura è $S_0 = {x + y + z = 0}$ e il normale è $n = (1, 1, 1)^T$. \
  *Procedimento 3.* Applico la formula della distanza:
  $ d(P, S) = (|(2 + 2 + 2) - 1|) / sqrt(1 + 1 + 1) = #cornice($5 / sqrt(3)$);. $
  *Controllo:* Un punto del piano è $(1, 0, 0)^T$, dunque l’insieme non passa per l’origine, come richiesto dalla forma non omogenea.
]

#riquadro("esempio", titolo: [Problema C: matrice rappresentativa e autovalori])[
  Sia $f : RR^2 -> RR^2$ tale che
  $ f vec(1, 0) = vec(2, 0), quad quad f vec(0, 1) = vec(1, 3). $
  *Procedimento 1.* La base data è canonica, quindi la matrice è $A = mat(2, 1; 0, 3)$. \
  *Procedimento 2.* Il polinomio caratteristico è
  $ p_A (t) = det mat(t - 2, -1; 0, t - 3) = (t - 2)(t - 3). $
  *Procedimento 3.* Poiché gli autovalori sono distinti, $A$ è diagonalizzabile su $RR$. \
  *Procedimento 4.* Risolvendo i nuclei ottengo $V_2 = "Span"((1, 0)^T)$ e $V_3 = "Span"((1, 1)^T)$, quindi
  $ P = mat(1, 1; 0, 1), quad quad D = mat(2, 0; 0, 3), quad quad A P = P D. $
  Questo esempio mostra perché _conoscere la funzione sui vettori di una base basta per costruire tutti i calcoli successivi._
]

#riquadro("esempio", titolo: [Problema D: prodotto scalare non standard e ortogonalità])[
  In $RR^2$ considera il prodotto scalare con matrice di Gram $G = mat(1, 1; 1, 2)$, e $v = (1, -1)^T$. Trova un vettore non nullo ortogonale a $v$. *Procedimento 1.* Pongo $w = (x, y)^T$ e imposto $⟨v, w⟩ = 0$:
  $ 0 & = mat(1, -1) mat(1, 1; 1, 2) vec(x, y) \
      & = mat(0, -1) vec(x, y) = -y. $
  *Procedimento 2.* Ottengo $y = 0$ e $x$ libero: i vettori ortogonali a $v$ formano $"Span"((1, 0)^T)$. \
  *Controllo:* $⟨(1, -1), (1, 0)⟩ = 0$. Con il prodotto standard non sarebbe vero: questo è il motivo per cui non devi dimenticare $G$.
]

#riquadro("esempio", titolo: [Problema E: distinguere diagonalizzazione da diagonalizzazione ortogonale])[
  Consideriamo due matrici:
  $ A = mat(2, 1; 0, 3), quad quad B = mat(2, 1; 1, 2). $
  *Procedimento 1.* Per $A$, il polinomio caratteristico è $(t - 2)(t - 3)$. Quindi è diagonalizzabile. Ma $A^T != A$: non può essere _ortogonalmente_ diagonalizzabile per il teorema spettrale. \
  *Procedimento 2.* Per $B$ osservo immediatamente $B^T = B$, quindi è ortogonalmente diagonalizzabile. Le radici del suo polinomio sono
  $ det(t I - B) = (t - 2)^2 - 1 = (t - 1)(t - 3). $
  *Procedimento 3.* Posso scegliere autovettori ortogonali $(1, -1)^T$ per $lambda = 1$ e $(1, 1)^T$ per $lambda = 3$. Normalizzandoli:
  $ Q = 1 / sqrt(2) mat(1, 1; -1, 1), quad D = "diag"(1, 3), quad #cornice($Q^T B Q = D$);. $
]

#teorema[
  *Lezione:* una matrice diagonalizzabile non deve essere per forza simmetrica; per la diagonalizzazione con una _matrice ortogonale_, invece, la simmetria è caratterizzante.
]

== Formulario essenziale della parte nuova

#riquadro("formula")[
  $ S "affine" & : S = P + W, quad quad dim S = dim W. \
    ker(f) & : {v : f(v) = 0}, quad "Im"(f) = {f(v) : v in V}. \
    "Nullità+rango" & : dim ker(f) + dim "Im"(f) = dim V. \
    "Iniettività" & : ker(f) = {0}. \
    "Suriettività" & : "rg"(f) = dim W quad (f : V -> W). \
    "Matrice rep." & : [f(v)]_cal(C) = M_(cal(C) <- cal(B))(f) [v]_cal(B). \
    "Cambio base" & : A' = P^(-1) A P, quad quad G' = P^T G P. \
    "Autovalori" & : p_A (t) = det(t I - A), quad p_A (lambda) = 0. \
    "Autospazio" & : V_lambda = ker(lambda I - A). \
    "Diagonalizzazione" & : P^(-1) A P = D. \
    "Prodotto scalare" & : ⟨v, w⟩ = x^T G y. \
    "Norma" & : norm(v) = sqrt(⟨v, v⟩). \
    "Proiezione" & : pi_W (v) = sum_i (⟨v, b_i⟩) / norm(b_i)^2 b_i. \
    "Ortogonali" & : W plus.o W^perp = V. \
    "Matrice ortogonale" & : Q^T Q = I. \
    "Prodotto vettoriale" & : v times w perp v\, w, quad norm(v times w) = norm(v) norm(w) sin theta, quad v times w = -w times v. \
    "Teorema spettrale" & : A = A^T <==> Q^T A Q = D "per" Q "ortogonale". \
    "Autospazi distinti" & : A = A^T, thin lambda != mu ==> V_lambda perp V_mu. \
    "Decomp. spettrale" & : f = sum_j lambda_j pi_(V_(lambda_j)). \
    "Forma quadratica" & : q(v) = f(v, v) = x^T A x, quad f(v, w) = (q(v + w) - q(v) - q(w)) / 2. \
    "Sylvester" & : M_cal(B) (f) = I_(r,s,t), quad (r, s, t) = "segni degli autovalori, invariante". \
    "Cartesio" & : r = V, quad t = d, quad s = n - d - V. \
    "Nord-ovest" & : "def. pos." <==> det(attach(A, tl: s)) > 0 thick forall s. \
    "Quadrica" & : x^T A x + 2 b^T x + c = 0, quad "degenere" <==> det(A') = 0. \
    "Centri" & : A x = -b, quad c' = b^T v_0 + c. \
    "Forma metrica (centro)" & : sum lambda_i z_i^2 = 0 thick (c' = 0), quad sum (lambda_i \/ c') z_i^2 + 1 = 0 thick (c' != 0). \
    "Forma metrica (no centro)" & : sum lambda_i z_i^2 + 2 norm(b') z_(p+1) = 0, quad b' = pi_(ker A) (b). \
    "Asse" & : A^2 x = -A b. $
]

== Nota sui confini del materiale

Questa seconda parte segue le sezioni *2.7–6.4* delle note aggiornate, cioè fino alla fine del capitolo 6 _Quadriche e loro classificazione_, trattato nella sezione successiva. Include i complementi che compaiono nel documento: fasci di piani, matrice compagna, prodotto vettoriale, distanze affini e metodo dei minori di nord-ovest.

Nella versione delle note del 5 dicembre 2026 (123 pagine) l’ultima sezione è la *6.4, Nomenclatura di coniche e quadriche in $RR^3$*, e le note stesse dicono che con le simmetrie delle quadriche si concludono. La guida copre quindi tutto il materiale delle note.

*Suggerimento di ripasso:* prima di affrontare gli esercizi nuovi, verifica di saper rifare Gauss e trovare una base di un nucleo dalla parte I. Sono gli strumenti che si ripresentano nel calcolo di immagini, autospazi, complementi ortogonali e cambi di base.