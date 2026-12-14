# Riassunti – GAL


---

## Aggiornamento del 21/11/2026 — pagine 91, 99, 101–102 (nel PDF: 94, 102, 104–105)

### Prodotto vettoriale in $\mathbb{R}^3$ (§5.4)

**Definizione 5.26.** Siano $\mathbf v=(v_1,v_2,v_3)^T$ e $\mathbf w=(w_1,w_2,w_3)^T\in\mathbb{R}^3$, e sia $\{\mathbf e_1,\mathbf e_2,\mathbf e_3\}$ la base canonica. Il **prodotto vettoriale** (o prodotto esterno) è il vettore definito dal "determinante misto":
$$
\mathbf v\times\mathbf w=\det\begin{pmatrix}\mathbf e_1 & v_1 & w_1\\ \mathbf e_2 & v_2 & w_2\\ \mathbf e_3 & v_3 & w_3\end{pmatrix}
=\left(\det\begin{pmatrix}v_2&w_2\\v_3&w_3\end{pmatrix},\ -\det\begin{pmatrix}v_1&w_1\\v_3&w_3\end{pmatrix},\ \det\begin{pmatrix}v_1&w_1\\v_2&w_2\end{pmatrix}\right)^T
$$
Il determinante si sviluppa **solo lungo la prima colonna**.

**Esempi.**
$$
\begin{pmatrix}1\\1\\0\end{pmatrix}\times\begin{pmatrix}0\\2\\2\end{pmatrix}=\begin{pmatrix}2\\-2\\2\end{pmatrix},\qquad
\begin{pmatrix}1\\2\\3\end{pmatrix}\times\begin{pmatrix}4\\5\\6\end{pmatrix}=\begin{pmatrix}12-15\\-(6-12)\\5-8\end{pmatrix}=\begin{pmatrix}-3\\6\\-3\end{pmatrix}
$$

**Osservazioni.**
- Se $\mathbf v=\mathbf 0$ oppure $\mathbf w=\mathbf 0$, allora $\mathbf v\times\mathbf w=\mathbf 0$.
- Se $\mathbf v,\mathbf w\neq\mathbf 0$:
$$\mathbf v\times\mathbf w=\|\mathbf v\|\,\|\mathbf w\|\sin(\theta_{\mathbf v,\mathbf w})\,\mathbf n,$$
dove $\theta_{\mathbf v,\mathbf w}\in[0,\pi]$ (quindi $\sin\theta\ge 0$) e $\mathbf n$ è il versore ortogonale a $\mathbf v$ e $\mathbf w$ dato dalla regola della mano destra ($\mathbf v$ = pollice, $\mathbf w$ = indice, $\mathbf n$ = medio).

**Proprietà.** Per $\mathbf v,\mathbf w\in\mathbb{R}^3$:
1. $\mathbf v\times\mathbf w$ è ortogonale sia a $\mathbf v$ sia a $\mathbf w$, quindi a $\operatorname{Span}(\mathbf v,\mathbf w)$.
2. $\|\mathbf v\times\mathbf w\|=\|\mathbf v\|\,\|\mathbf w\|\sin\theta$ è l'area del parallelogramma di vertici $\mathbf 0,\mathbf v,\mathbf w,\mathbf v+\mathbf w$.
3. $\mathbf v\times\mathbf w=\mathbf 0 \iff \mathbf v,\mathbf w$ sono linearmente dipendenti.
4. La funzione $(\mathbf v,\mathbf w)\mapsto\mathbf v\times\mathbf w$ da $\mathbb{R}^3\times\mathbb{R}^3$ a $\mathbb{R}^3$ è **bilineare** (lineare in ciascun argomento) e **alternante**: $\mathbf v\times\mathbf w=-\,\mathbf w\times\mathbf v$.

**Attenzione: il prodotto vettoriale non è associativo.**
$$\mathbf e_1\times(\mathbf e_2\times\mathbf e_2)=\mathbf e_1\times\mathbf 0=\mathbf 0,\qquad(\mathbf e_1\times\mathbf e_2)\times\mathbf e_2=\mathbf e_3\times\mathbf e_2=-\mathbf e_1.$$

*Cenno:* in uno spazio euclideo di dimensione $n$ la formula si generalizza a un'operazione $(n-1)$-aria multilineare alternante $*:V^{n-1}\to V$, il **duale di Hodge**, che non fa parte del programma.

---

### Teorema spettrale

**Teorema 5.44 (Teorema spettrale).** Siano $(V,\langle\cdot,\cdot\rangle)$ uno spazio euclideo e $f\in\operatorname{End}(V)$. Allora
$$f \text{ è simmetrico} \iff f \text{ è ortogonalmente diagonalizzabile.}$$

**Versione per matrici.** $A\in\mathcal M_{\mathbb R}(n)$ è **ortogonalmente diagonalizzabile** se esiste una base ortogonale di $\mathbb{R}^n$ (rispetto al prodotto scalare standard) fatta di autovettori di $A$.
- Normalizzando questa base si ottiene una base ortonormale $\mathcal C$, anch'essa di autovettori.
- La matrice di cambio di base $P=\mathcal M^{\mathcal C}_{\mathcal E}(\mathrm{id})$ è **ortogonale**, perché cambia base tra due basi ortonormali (Lemma 5.32).
- Quindi:
$$D=P^{-1}AP=P^TAP\quad\Longleftrightarrow\quad A=PDP^T,\quad P \text{ ortogonale},\ D \text{ diagonale}.$$

**Una matrice ortogonalmente diagonalizzabile è simmetrica:**
$$A^T=(PDP^T)^T=(P^T)^T D^T P^T=PDP^T=A.$$
Il teorema spettrale dà anche il viceversa:
$$A \text{ è ortogonalmente diagonalizzabile} \iff A=A^T.$$

**Lemma 5.45.** Sia $f$ un endomorfismo simmetrico di uno spazio euclideo. Se $\mathbf v\in V_\lambda$ e $\mathbf w\in V_\mu$ sono autovettori con $\lambda\neq\mu$, allora $\langle\mathbf v,\mathbf w\rangle=0$.

*Dimostrazione.* Da una parte $\langle\mathbf v,f(\mathbf w)\rangle=\mu\langle\mathbf v,\mathbf w\rangle$. Dall'altra, per la simmetria di $f$, $\langle\mathbf v,f(\mathbf w)\rangle=\langle f(\mathbf v),\mathbf w\rangle=\lambda\langle\mathbf v,\mathbf w\rangle$. Quindi $(\lambda-\mu)\langle\mathbf v,\mathbf w\rangle=0$, e poiché $\lambda\neq\mu$ si ha $\langle\mathbf v,\mathbf w\rangle=0$. $\square$

---

### Metodo: diagonalizzazione ortogonale di una matrice simmetrica

**Input:** un endomorfismo simmetrico $f:V\to V$, con $\dim V=n$.

- **Passo 0.** Scegli una base $\mathcal B$ e scrivi $A=\mathcal M^{\mathcal B}_{\mathcal B}(f)$.
- **Passo 1.** Calcola $p_A(t)=\det(tI_n-A)$ e trova gli autovalori $\lambda_1,\dots,\lambda_r$.
- **Passo 2.** Per ogni $\lambda_i$ trova una base $\mathcal B_{\lambda_i}$ dell'autospazio $V_{\lambda_i}$.
  - I controlli della diagonalizzazione classica sono sempre superati, perché $A$ è diagonalizzabile per il teorema spettrale:
    - si trovano sempre $n$ radici reali, contate con molteplicità;
    - per ogni autovalore la molteplicità geometrica è uguale a quella algebrica.
- **Output classico.** $\mathcal B=\mathcal B_{\lambda_1}\cup\dots\cup\mathcal B_{\lambda_r}$ è una base di autovettori, ma in generale **non è ortogonale**.
- **Come renderla ortogonale:**
  - autovettori di autospazi **diversi** sono già ortogonali (Lemma 5.45);
  - dentro **ciascun** autospazio si applica **Gram–Schmidt**;
  - infine si **normalizza**. Le colonne di $P$ sono i vettori ottenuti, e $P^TAP=D$.

**Esempio (Gram–Schmidt in un autospazio).** $A$ ha autovalori $0$ e $3$ (doppio), con
$$V_3=\operatorname{Span}\big((1,-1,0)^T,(1,0,-1)^T\big).$$
I due generatori non sono ortogonali (il loro prodotto scalare vale $1$), quindi:
$$\mathbf c_1=\begin{pmatrix}1\\-1\\0\end{pmatrix},\qquad
\mathbf c_2=\begin{pmatrix}1\\0\\-1\end{pmatrix}-\frac{1}{2}\begin{pmatrix}1\\-1\\0\end{pmatrix}=\begin{pmatrix}1/2\\1/2\\-1\end{pmatrix}$$
Insieme all'autovettore $(1,1,1)^T$ di $V_0$, dopo la normalizzazione si ottiene
$$P=\begin{pmatrix}\frac1{\sqrt3}&\frac1{\sqrt2}&\frac1{\sqrt6}\\[2pt] \frac1{\sqrt3}&-\frac1{\sqrt2}&\frac1{\sqrt6}\\[2pt] \frac1{\sqrt3}&0&-\frac{2}{\sqrt6}\end{pmatrix},\qquad P^TAP=\begin{pmatrix}0&0&0\\0&3&0\\0&0&3\end{pmatrix}.$$

> **Nota:** nel PDF l'ultima componente del terzo vettore è scritta $+\frac{\sqrt2}{\sqrt3}$. Il segno corretto è $-\frac{\sqrt2}{\sqrt3}=-\frac{2}{\sqrt6}$, che si ottiene normalizzando $\mathbf c_2$. Con il segno $+$ il vettore non sarebbe ortogonale a $(1,1,1)^T$.

---

### Decomposizione spettrale

Se $f$ è simmetrico con autovalori $\lambda_1,\dots,\lambda_k$, ogni vettore si scompone in parti che stanno in autospazi distinti, quindi ortogonali tra loro:
$$\mathbf v=\mathbf w_1+\dots+\mathbf w_k,\qquad \mathbf w_i=\pi_{V_{\lambda_i}}(\mathbf v)\in V_{\lambda_i},$$
e di conseguenza
$$f(\mathbf v)=\lambda_1\mathbf w_1+\dots+\lambda_k\mathbf w_k.$$

**Teorema 5.46 (Decomposizione spettrale).** Siano $(V,\langle\cdot,\cdot\rangle)$ uno spazio euclideo e $f\in\operatorname{End}(V)$ simmetrico, con autovalori $\lambda_1,\dots,\lambda_k$. Sia $\pi_j$ la proiezione ortogonale sull'autospazio $V_{\lambda_j}$. Allora per ogni $\mathbf v\in V$
$$f(\mathbf v)=\sum_{j=1}^k\lambda_j\,\pi_j(\mathbf v),\qquad\text{cioè}\qquad \mathcal M^{\mathcal B}_{\mathcal B}(f)=\sum_{j=1}^k\lambda_j\,\mathcal M^{\mathcal B}_{\mathcal B}(\pi_j).$$

**Come si calcola $\mathcal M(\pi_j)$** (metodo usato nell'esempio): se $\{\mathbf b_i\}$ è una base **ortogonale** dell'autospazio,
$$\mathcal M^{\mathcal E}_{\mathcal E}(\pi_j)=\sum_i\frac{\mathbf b_i\,\mathbf b_i^T}{\|\mathbf b_i\|^2}.$$

**Esempio.** Sia
$$A=\begin{pmatrix}1&3&0\\3&1&0\\0&0&-2\end{pmatrix},\qquad V_4=\operatorname{Span}\big((1,1,0)^T\big),\qquad V_{-2}=\operatorname{Span}\big((1,-1,0)^T,(0,0,1)^T\big).$$
Allora
$$
A=4\cdot\tfrac12\begin{pmatrix}1\\1\\0\end{pmatrix}\begin{pmatrix}1&1&0\end{pmatrix}
-2\left(\tfrac12\begin{pmatrix}1\\-1\\0\end{pmatrix}\begin{pmatrix}1&-1&0\end{pmatrix}+\begin{pmatrix}0\\0\\1\end{pmatrix}\begin{pmatrix}0&0&1\end{pmatrix}\right)
$$
$$
=4\begin{pmatrix}\frac12&\frac12&0\\ \frac12&\frac12&0\\0&0&0\end{pmatrix}-2\begin{pmatrix}\frac12&-\frac12&0\\-\frac12&\frac12&0\\0&0&1\end{pmatrix}.
$$
Facendo il conto si ritrova proprio $A$.
