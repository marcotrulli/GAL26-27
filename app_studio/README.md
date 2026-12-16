# App di studio GAL

Programma per fare i conti di Geometria e Algebra Lineare **con i passaggi scritti come all'esame** e un **grafico animato** in ℝ² e ℝ³. Funziona su Windows, macOS e Linux.

## Avvio

Serve Python 3.10 o più recente. La prima volta l'app crea `.venv` in questa cartella e installa PySide6, sympy, matplotlib e numpy (circa 500 MB, qualche minuto, serve internet). Poi parte subito, anche offline.

| Sistema | Come si apre |
|---|---|
| Windows | doppio clic su `avvia.bat` |
| macOS | doppio clic su `avvia.command` (la prima volta: tasto destro → *Apri*) |
| Linux | `./avvia.sh` da terminale |

Istruzioni dettagliate e soluzioni ai problemi più comuni: sezione *Scaricare e usare il materiale* del [README principale](../README.md#scaricare-e-usare-il-materiale).

## Come si usa

1. **Oggetti** (colonna a sinistra): con «+ Vettore» scegli `n_v` e scrivi le componenti, con «+ Matrice» scegli `m` e `n`. Le caselle accettano `2`, `-1/3`, `0,5`, `sqrt(2)` (o `√2`) e parametri come `a`.
2. **Operazione** (barra in alto): scegli l'operazione e gli oggetti. Se le dimensioni non vanno bene, l'app lo dice.
3. **Grafico**: «▶ Anima» e lo slider `t` ripetono l'animazione; il 3D si ruota col mouse. Da 4 dimensioni in su restano solo i conti.
4. **Passaggi**: risultato esatto e passaggi; in rosso gli errori tipici. «Esporta PDF/PNG» salva grafico e passaggi.

Nella lista ci sono già gli esempi della guida (per esempio `E` del §16, `F`, `Pb`, `Pc` del §15, `G`, `Bs`, `Sy` del §17).

## Le 40 operazioni

| Gruppo | Operazioni |
|---|---|
| Vettori | somma, multiplo, combinazione lineare, prodotto scalare, norma, angolo, proiezione, prodotto vettoriale |
| Matrici | somma, multiplo, trasposta, matrice per vettore, prodotto riga per colonna, determinante (Laplace), inversa (Gauss-Jordan), Gauss e rango, sistemi con Rouché-Capelli |
| Applicazioni lineari (§15) | nucleo, immagine e rango; matrice nelle basi B e C; cambio di base P⁻¹AP |
| Autovalori (§16) | autovalori e autospazi; diagonalizzazione con P e D; con un parametro trova e studia i valori speciali |
| Spazi euclidei (§17) | Gram-Schmidt, proiezione su un sottospazio, prodotto scalare con matrice di Gram, teorema spettrale, forme quadratiche da matrice o da polinomio (Cartesio e minori di nord-ovest) |
| Rette e piani (§02, §14) | retta per un punto con direzione, piano per tre punti, distanza punto-piano e punto-retta, posizione di due rette |
| Sottospazi (§07–§10) | indipendenza e base delle colonne, equazioni cartesiane di uno Span, coordinate in una base, somma e intersezione con Grassmann |
| Coniche e quadriche (§19) | da equazione in ℝ² o ℝ³ o dalla matrice completa A': centro, c', asse e vertice, forma canonica metrica e affine, nome, simmetrie |

## Per chi modifica il codice

- `studio/calcoli.py`: oggetti, lettura delle caselle, operazioni di base e l'elenco `OPERAZIONI`.
- `studio/applicazioni.py`, `autovalori.py`, `euclidei.py`, `geometria.py`, `quadriche.py`: un modulo per capitolo.
- `studio/grafica.py`: le scene animate (una funzione `scena_<tipo>` per tipo).
- `studio/lavagna.py`: disegna i passaggi; ogni parola e formula viene rasterizzata una volta sola e poi riusata.
- `studio/finestra.py`: l'interfaccia; calcoli e passaggi girano in un processo separato (con `STUDIO_SINCRONO=1` restano nella finestra, utile per i test).
- `test_calcoli.py`: 66 test con gli esempi della guida. Si lanciano con `.venv/bin/python -m pytest test_calcoli.py` (Windows: `.venv\Scripts\python -m pytest test_calcoli.py`).
- [`CONTEXT.md`](CONTEXT.md): glossario dei termini usati nell'app.
- A ogni push GitHub prova l'app su Windows, macOS e Linux (`.github/workflows/app_studio.yml`).
