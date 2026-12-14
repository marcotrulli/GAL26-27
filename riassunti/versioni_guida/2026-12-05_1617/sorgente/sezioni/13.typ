#import "../stile.typ": *

= Formulario ragionato: una pagina da ripassare prima della prova

#teorema[
  *MEG, rango, soluzioni* \
  $"rg"(A) = \# "pivot"$; $"rg"(A) <= min(m, n)$; $A x = b$ compatibile $<==> "rg"(A) = "rg"(A | b)$. Se è compatibile, parametri liberi $= n - "rg"(A)$. Sempre $dim ker(A) = n - "rg"(A)$. \
  *Inversa e determinante* \
  Per $A in M_n (KK)$: $A$ invertibile $<==> "rg"(A) = n <==> det A != 0$. $(A B)^(-1) = B^(-1) A^(-1)$; $det(A B) = det A det B$; $det(lambda A) = lambda^n det A$. \
  *Span, indipendenza e basi* \
  $b in "Span"(v_1, ..., v_k) <==> A lambda = b$ compatibile, con $A = (v_1 | dots.c | v_k)$. I vettori sono LI $<==> "rg"(A) = k$. $dim "Span"(v_1, ..., v_k) = "rg"(A)$. \
  *Equazioni e dimensione* \
  Un sottospazio di $KK^n$ di dimensione $r$ ha $r$ parametri indipendenti e può essere descritto con $n - r$ equazioni cartesiane indipendenti. \
  *Intersezione e somma* \
  $U + W = "Span"("generatori di" U "e di" W)$. \
  $dim(U + W) = dim U + dim W - dim(U inter W)$. \
  $U ⊕ W <==> U inter W = {0} <==> dim(U + W) = dim U + dim W$.
]

#heading(level: 2, numbering: none)[Tre controlli finali prima di consegnare]

+ *Sostituisci i risultati.* Un vettore trovato per intersezione deve soddisfare tutte le equazioni; una soluzione di sistema deve soddisfare tutte le righe iniziali.
+ *Conta le dimensioni.* Non puoi trovare quattro vettori LI in $RR^3$, né una base di $RR^4$ con due vettori. Non puoi trovare $dim(U + W) > dim V$.
+ *Controlla l’uso dei parametri.* Ogni variabile libera porta un parametro indipendente, e il numero di parametri deve coincidere con la dimensione prevista.

#heading(numbering: none)[Nota finale sulle fonti e sul perimetro]

Questa guida riformula, seleziona e collega le definizioni, i metodi e i risultati delle _Note del corso Geometria e Algebra Lineare_ di Davide Frapporti (2026-2027), dall’Introduzione alla § 2.6.1 inclusa. Ho sviluppato anche esempi nuovi per rendere immediato l’uso delle formule. Ho segnalato esplicitamente il refuso di segno che compare nell’esempio di intersezione della pagina 41 del testo originale. Non sono trattati i sottospazi affini della § 2.7, né le applicazioni lineari del capitolo 3. Le priorità suggerite riflettono l’utilità dei contenuti per gli esercizi, non un programma ufficiale o una previsione delle domande del midterm.
