#import "../stile.typ": *

= Equazioni cartesiane e parametriche di sottospazi (2.5)

== Due rappresentazioni dello stesso sottospazio

Per un sottospazio vettoriale $W subset.eq KK^n$ puoi utilizzare:

- *Forma cartesiana:* equazioni lineari _omogenee_ che i vettori devono rispettare. Per esempio $x - y + z = 0$.
- *Forma parametrica:* tutti i vettori ottenibili da certe direzioni, cioè uno span. Per esempio:
  $ W = "Span"((1, 1, 0)^T, (-1, 0, 1)^T). $

La seconda descrizione indica _come costruire_ un vettore; la prima indica _quali vincoli soddisfa._ In entrambi i casi stai descrivendo lo stesso insieme.

Se $dim W = r$, una descrizione minimale in $KK^n$ usa $r$ parametri indipendenti _oppure_ $n - r$ equazioni cartesiane indipendenti:

#align(center, cornice($r + (n - r) = n.$))

== Da cartesiane a parametriche

#riquadro("metodo")[
  *Procedura:* scrivi il sistema omogeneo, usa Gauss, assegna un parametro a ciascuna variabile libera, esprimi le altre, raccogli il coefficiente di ogni parametro in un vettore. Questi vettori formano una base quando provengono da una parametrizzazione senza ridondanze.
]

*Esempio.* Considera $W subset.eq RR^3$ dato da $x + 2y - z = 0$. Isola $x$:
$ x = -2y + z. quad quad "Scegli" y = s, space z = t. $
Quindi
$ (x, y, z)^T = mat(-2s + t; s; t) = s mat(-2; 1; 0) + t mat(1; 0; 1). $
In conclusione

#align(center, cornice($W = "Span"(mat(-2; 1; 0), mat(1; 0; 1)), quad quad dim W = 2.$))

*Verifica:* per $(-2, 1, 0)$, $-2 + 2 dot 1 - 0 = 0$; per $(1, 0, 1)$, $1 + 0 - 1 = 0$. Entrambi soddisfano l'equazione.

== Da parametriche a cartesiane

Se $W = "Span"(w_1, dots, w_r)$, un vettore generico $x = (x_1, dots, x_n)^T$ appartiene a $W$ se e solo se

#align(center, cornice($x = lambda_1 w_1 + dots.c + lambda_r w_r quad "per qualche scelta dei parametri."$))

Puoi seguire *due metodi equivalenti*:

+ *Eliminazione dei parametri:* scrivi le equazioni delle componenti, ricava $lambda_i$ e sostituisci fino a ottenere equazioni soltanto nelle $x_i$.
+ *Metodo del rango:* forma $A = (w_1 | dots.c | w_r)$, aggiungi la colonna generica $x$ e imponi $"rg"(A | x) = "rg"(A)$. Usando Gauss, le eventuali righe finali obbligano certe espressioni nelle $x_i$ a essere zero.

#titoletto[Esempio completo in quattro dimensioni, come nelle note]

Sia
$ W = "Span"(mat(2; -2; 1; 0), mat(1; 0; -1; 1)). $
*Passo 1:* prendi una combinazione generica:
$ mat(x_1; x_2; x_3; x_4) = s mat(2; -2; 1; 0) + t mat(1; 0; -1; 1) = mat(2s + t; -2s; s - t; t). $
*Passo 2:* da $x_2 = -2s$ e $x_4 = t$ ottieni
$ s = -x_2 / 2, quad quad t = x_4. $
Sostituisci nelle altre componenti:
$ x_1 = -x_2 + x_4, quad quad x_3 = -x_2 / 2 - x_4. $
La seconda equivale a $x_2 + 2x_3 + 2x_4 = 0$. Usandola nella prima ottieni $x_1 - 2x_3 - 3x_4 = 0$. Quindi

#align(center, cornice($W = {x in RR^4 : cases(x_1 - 2x_3 - 3x_4 = 0",", x_2 + 2x_3 + 2x_4 = 0)}.$))

Due vettori di partenza sono LI, dunque $dim W = 2$. In $RR^4$ ci aspettavamo esattamente $4 - 2 = 2$ equazioni indipendenti: controllo superato.

#riquadro("esame")[
  L'appartenenza allo span si verifica sempre con il *vettore intero*, non soltanto con una sua coordinata. Quando ricavi i parametri, devi sostituirli in _tutte_ le equazioni rimaste e controllare che non ci siano contraddizioni.
]

== Come confrontare due span diversi

Per dimostrare che $"Span"(v_1, v_2) = "Span"(w_1, w_2)$, puoi seguire due vie:

- prova che ciascuno dei $v_i$ è combinazione dei $w_j$, e viceversa;
- oppure prova $"Span"(v_1, v_2) subset.eq "Span"(w_1, w_2)$ e che i due spazi hanno la *stessa dimensione*, allora coincidono.

*Esempio.* Con $v_1 = (1, 0)^T$, $v_2 = (0, 1)^T$, $w_1 = (1, 1)^T$, $w_2 = (1, -1)^T$, entrambi gli span sono $RR^2$, perché le matrici formate dai due vettori hanno rango 2.
