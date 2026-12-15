# GAL 2026/27: materiale di studio

Materiale per **Geometria e Algebra Lineare (082747)**, Politecnico di Milano, A.A. 2026/27, primo semestre.
Corso di Ingegneria dell'Automazione, Elettrica, Elettronica e Informatica, docente Davide Frapporti.

Contiene il materiale del corso, i temi d'esame degli anni passati e il materiale scritto da noi: una guida ragionata, esercizi svolti passo per passo e animazioni.

## Da dove partire

| Se vuoi… | Apri |
|---|---|
| Studiare la teoria capendo il perché | [`guide/GAL_Guida_Ragionata_Completa.pdf`](guide/GAL_Guida_Ragionata_Completa.pdf) (81 pagine, aggiornata al 5 dicembre 2026) |
| Fare esercizi svolti passo per passo | [`esercizi/GAL_Esercizi_Guidati.pdf`](esercizi/GAL_Esercizi_Guidati.pdf): 129 esercizi; 1–80 per il primo midterm, 81–129 per il secondo |
| Fare esercizi da solo, con le soluzioni alla fine | [`esercizi/GAL_Eserciziario_fino_applicazioni_lineari.pdf`](esercizi/GAL_Eserciziario_fino_applicazioni_lineari.pdf) (47 esercizi) |
| Simulare l'esame | [`esami/`](esami/): il 2025-26 ha anche le soluzioni |
| Preparare l'orale | [`orale/GAL_Domande_Orale.pdf`](orale/GAL_Domande_Orale.pdf): le 128 domande della [lista del docente](corso/Lista_possibili_domande_orale.pdf), ognuna con risposta, enunciato, esempio, esercizio e scaletta (160 pagine) |
| Leggere le note del corso più recenti | [`riassunti/versioni/GAL_2026-12-13.pdf`](riassunti/versioni/GAL_2026-12-13.pdf) (126 pagine) |
| Vedere le applicazioni lineari muoversi | [`animazioni/`](animazioni/): video e pagina interattiva |
| Iniziare il §17 (spazi euclidei) | [`animazioni/spazi_euclidei.html`](animazioni/spazi_euclidei.html): mappa del capitolo, 2 laboratori e 5 esercizi grafici; video introduttivo `spazi_euclidei.mp4` |

## Struttura

```
gal/
├── guide/              guide scritte da noi (PDF)
├── esercizi/           esercizi svolti (PDF) e loro sorgenti
├── esami/              temi d'esame 2021-22 … 2025-26
├── corso/              materiale del docente: info, regole, domande d'orale, fogli, note vecchie
├── orale/              le 128 domande d'orale con risposte e scalette (PDF) e sorgenti Typst
├── animazioni/         video, pagina interattiva e istruzioni per crearne altre
├── guida_sorgente/     sorgente Typst della guida
└── riassunti/          note del corso scaricate in automatico, riassunto e registro delle modifiche
```

### `guide/` (scritte da noi)

- `GAL_Guida_Ragionata_Completa.pdf`: guida a tutto il programma, 19 sezioni. Ogni argomento ha i riquadri «In parole semplici», «Metodo operativo», «Esempio svolto» e «Attenzione all'esame».
- `GAL_Primo_Midterm_Guida.pdf`: guida dal capitolo 0 alla formula di Grassmann.
- `GAL_Polinomi_in_algebra_lineare.pdf`: tutti i punti delle note in cui compaiono i polinomi.
- `edizioni_precedenti/`: la guida aggiornata al 21 novembre 2026.

### `esercizi/` (scritti da noi)

- `GAL_Esercizi_Guidati.pdf`: 129 esercizi svolti, 54 pagine. Ogni esercizio ha consegna, prima idea, passi numerati, controllo e regola da ricordare, con una fascia rigata per gli appunti.
  - Parte 1, esercizi 1–80: dal capitolo 0 a Grassmann (primo midterm).
  - Parte 2, esercizi 81–129: sottospazi affini, applicazioni lineari, diagonalizzazione, prodotti scalari, teorema spettrale, forme quadratiche e quadriche (secondo midterm). Chiude con 4 dimostrazioni prese dalla lista per l'orale.
- `GAL_Eserciziario_fino_applicazioni_lineari.pdf`: 47 esercizi a risposta aperta, con soluzioni ragionate alla fine.
- `sorgenti/`: i file [Typst](https://typst.app) dei PDF qui sopra e di `guide/GAL_Polinomi_in_algebra_lineare.pdf`.
  - `esercizi_guidati.typ` è il file principale degli esercizi guidati; include `guidati_parte1.typ` (1–80) e `guidati_parte2.typ` (81–129), con le funzioni comuni in `guidati_comune.typ`.
  - `verifica_esercizi_guidati.py` ricontrolla con sympy i risultati degli esercizi 1–129 (98 controlli).

### `esami/` (del docente e del Politecnico)

61 temi d'esame, cioè prove in itinere e appelli.
- `2021-22_altro_docente` … `2024-25_altro_docente`: Parte A e Parte B, senza soluzioni. In quegli anni il corso aveva un altro docente.
- `2025-26_con_soluzioni`: versioni V1 e V2 e la cartella `Soluzioni/` con 6 svolgimenti.

### `corso/` (del docente)

- `Informazioni_generali_GAL.pdf`: orari, aule, docenti, modalità d'esame.
- `Regole_prova_scritta.pdf`: regole della prova scritta.
- `Lista_possibili_domande_orale.pdf`: 5 pagine di possibili domande per l'orale, divise per argomento. Il docente avverte che la lista non le comprende tutte.
- `fogli_esercizi/`: fogli 01–06 delle esercitazioni, senza soluzioni.
- `note/`: tre versioni vecchie delle note del corso (10 ottobre, 12 novembre e 21 novembre 2026).

### `riassunti/`

Cartella gestita dal programma che scarica le note da WeBeep e aggiorna la guida.
- `versioni/GAL_AAAA-MM-GG.pdf`: le note del corso scaricate in date diverse; la più recente è del 13 dicembre 2026.
- `Riassunto_GAL.md` e `Riassunto_GAL.html`: riassunto breve; la versione HTML mostra le formule con MathJax.
- `Modifiche_guida_GAL.md`: registro delle modifiche alla guida a ogni nuova versione delle note, con i refusi trovati.

### `orale/` (scritto da noi)

- `GAL_Domande_Orale.pdf`: le 128 domande della lista per l'orale, una per pagina. Ogni domanda ha le voci Temi, Risposta, Enunciato (con il numero delle note), Dimostrazione, Esempio, Figura, Esercizio e Scaletta in grassetto, più una fascia stretta per gli appunti. In fondo un'appendice raccoglie tutte le scalette.
- Fonte principale: le note del corso del 13 dicembre 2026; integrazioni dalla guida e dagli esercizi guidati.
- `sorgenti/`: file Typst. `domande_orale.typ` è il file principale, `orale_comune.typ` contiene lo stile, `sez_M.typ` … `sez_Q.typ` le sei sezioni.

### `animazioni/`

- `applicazioni_lineari.mp4`: video di circa 80 secondi su applicazioni lineari, nucleo, immagine e rango (§15 della guida).
- `applicazioni_lineari.html`: pagina interattiva. Si cambia la matrice, si trascinano i vettori e si vedono nucleo e immagine. Si apre con doppio clic, senza installare nulla.
- `video_applicazioni_lineari.py`: script che genera il video (servono `numpy`, `matplotlib` e `ffmpeg`).
- `spazi_euclidei.mp4`: video di circa 88 secondi che introduce il §17 della guida: mappa del capitolo, prodotto scalare e angolo, segno di ⟨v, w⟩, proiezione ortogonale, Gram-Schmidt, teorema spettrale e segno di una forma quadratica.
- `spazi_euclidei.html`: pagina interattiva del §17.
  - Mappa del capitolo in 5 blocchi (17.1–17.27) e collegamento con la diagonalizzazione del §16.
  - Laboratorio 1: si trascinano v e w e si vedono ⟨v, w⟩, norme, angolo, proiezione e distanza, anche con la matrice di Gram G = (1 1; 1 2).
  - Laboratorio 2: si sceglie una matrice simmetrica e si vedono le curve q = ±1, gli autovettori ortogonali, PᵀAP = D e la classificazione.
  - 5 esercizi con correzione: proiezione guidata, ortogonalità da trascinare, Gram-Schmidt, matrice di una forma quadratica, quiz sul segno.
- `recap_affini_diagonalizzazione.mp4`: video con voce di circa 7 minuti e mezzo che ripassa i §14–16 (sottospazi affini, applicazioni lineari, diagonalizzazione): cose da sapere per gli esercizi e come leggere le consegne.
- `video_recap_affini_diagonalizzazione.py`: script del video con voce. La voce è generata in locale con [Piper](https://github.com/rhasspy/piper) e la voce italiana `it_IT-paola-medium`: prima `python video_recap_affini_diagonalizzazione.py audio <modello.onnx>`, poi `python video_recap_affini_diagonalizzazione.py video`. I file audio intermedi finiscono in `recap_audio/`, che non è nel repository.
- `video_spazi_euclidei.py`: script che genera il video. Con `python video_spazi_euclidei.py anteprima prova titolo:3` salva solo alcuni fotogrammi PNG.
- [`ISTRUZIONI_ANIMAZIONI.md`](animazioni/ISTRUZIONI_ANIMAZIONI.md): regole di stile delle animazioni (colori, layout, struttura delle scene, controlli finali).

### `guida_sorgente/`

Sorgente Typst della guida: `guida.typ` è il file principale, `stile.typ` contiene colori e riquadri (usati anche dagli esercizi), `sezioni/01.typ…19.typ` sono i capitoli. `controlla.py` compila una sola sezione per trovare errori.

## Ricompilare i PDF

Serve [Typst](https://typst.app). Dalla cartella `gal`:

```bash
typst compile --root guida_sorgente guida_sorgente/guida.typ guide/GAL_Guida_Ragionata_Completa.pdf
```

```bash
typst compile --root . esercizi/sorgenti/esercizi_guidati.typ esercizi/GAL_Esercizi_Guidati.pdf
```

```bash
typst compile --root . esercizi/sorgenti/eserciziario.typ esercizi/GAL_Eserciziario_fino_applicazioni_lineari.pdf
```

```bash
typst compile --root . esercizi/sorgenti/polinomi.typ guide/GAL_Polinomi_in_algebra_lineare.pdf
```

```bash
typst compile --root . orale/sorgenti/domande_orale.typ orale/GAL_Domande_Orale.pdf
```

## Creare una nuova animazione con un agente

Le istruzioni sono scritte per essere date a un agente AI così come sono.
Esempio di richiesta:

> Leggi `animazioni/ISTRUZIONI_ANIMAZIONI.md` e i due file di esempio in `animazioni/`.
> Crea video e pagina interattiva su «diagonalizzazione» (§16 della guida), con gli stessi colori e la stessa struttura.

L'agente produce `video_<argomento>.py`, `<argomento>.mp4` e `<argomento>.html`.
Se la aggiungi al repository, aggiorna anche questo README.

## Avvertenze

- Le note, i fogli e i temi d'esame sono del docente e del Politecnico di Milano. Sono qui solo per studio: i diritti restano agli autori.
- Il materiale scritto da noi può contenere errori. In caso di dubbio valgono le note del corso.
- Segnalazioni e correzioni sono benvenute come issue o pull request.
