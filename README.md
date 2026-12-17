# GAL 2026/27: materiale di studio

Materiale per **Geometria e Algebra Lineare (082747)**, Politecnico di Milano, A.A. 2026/27, primo semestre.
Corso di Ingegneria dell'Automazione, Elettrica, Elettronica e Informatica, docente Davide Frapporti.

Contiene il materiale del corso, i temi d'esame degli anni passati e il materiale scritto da noi: una guida ragionata, esercizi svolti passo per passo, video e laboratori interattivi, e un'app per fare i conti con i passaggi.

## Da dove partire

| Se vuoi… | Apri |
|---|---|
| Studiare la teoria capendo il perché | [`guide/GAL_Guida_Ragionata_Completa.pdf`](guide/GAL_Guida_Ragionata_Completa.pdf) (81 pagine, aggiornata al 5 dicembre 2026) |
| Fare esercizi svolti passo per passo | [`esercizi/GAL_Esercizi_Guidati.pdf`](esercizi/GAL_Esercizi_Guidati.pdf): 129 esercizi; 1–80 per il primo midterm, 81–129 per il secondo |
| Riconoscere il tipo di un esercizio e sapere teoria, formule e passi | [`esercizi/GAL_Scaletta_Generale.pdf`](esercizi/GAL_Scaletta_Generale.pdf): mappa «oggetto + domanda → scheda», strumenti trasversali (rango, vettori come colonne di $P$, coordinate), 23 schede generali senza conti numerici, formulario e checklist (31 pagine) |
| Vedere come il docente svolge gli esercizi dei fogli | [`corso/esercitazioni_svolte/`](corso/esercitazioni_svolte/): le 11 esercitazioni scritte a mano (25 settembre – 9 dicembre 2026) |
| Fare esercizi da solo, con le soluzioni alla fine | [`esercizi/GAL_Eserciziario_fino_applicazioni_lineari.pdf`](esercizi/GAL_Eserciziario_fino_applicazioni_lineari.pdf) (47 esercizi) |
| Simulare l'esame | [`esami/`](esami/): il 2025-26 ha anche le soluzioni |
| Preparare l'orale | [`orale/GAL_Domande_Orale.pdf`](orale/GAL_Domande_Orale.pdf): le 128 domande della [lista del docente](corso/Lista_possibili_domande_orale.pdf), ognuna con risposta, enunciato, esempio, esercizio e scaletta (160 pagine) |
| Leggere le note del corso più recenti | [`riassunti/versioni/GAL_2026-12-13.pdf`](riassunti/versioni/GAL_2026-12-13.pdf) (126 pagine) |
| Vedere gli argomenti muoversi (video e laboratori) | [`animazioni/index.html`](animazioni/index.html): sistemi e Gauss (§04), determinante (§05), applicazioni lineari (§15), autovalori (§16), spazi euclidei (§17), coniche e quadriche (§19), ripasso con voce dei §14–16 |
| Fare i conti su qualunque vettore o matrice, con passaggi e disegni | [`app_studio/`](app_studio/): programma con 40 operazioni per Windows, macOS e Linux (vedi [Scaricare e usare il materiale](#scaricare-e-usare-il-materiale)) |

## Scaricare e usare il materiale

### 1. Scaricare la cartella

Vale per Windows, macOS e Linux.

- **Senza installare niente:** sulla pagina GitHub del repository, pulsante verde **Code** → **Download ZIP**. Poi estrai lo ZIP (su Windows: tasto destro → *Estrai tutto*; su macOS basta il doppio clic). Il materiale occupa circa 80 MB, di cui 50 MB di video.
- **Con git**, per avere poi gli aggiornamenti con `git pull`:

```bash
git clone https://github.com/marcotrulli/GAL26-27.git
```

- **Un solo file:** aprilo su GitHub e usa il pulsante *Download raw file* (la freccia in alto a destra).

### 2. Aprire PDF, pagine interattive e video

Non serve installare niente:

| Tipo di file | Come si apre |
|---|---|
| `.pdf` (guide, esercizi, orale, esami) | Con qualunque lettore PDF o con il browser |
| `.html` in `animazioni/` | Doppio clic: si apre nel browser e funziona anche offline (senza internet cambiano solo i font). Si parte da `animazioni/index.html` |
| `.mp4` nelle sottocartelle di `animazioni/` | Con il lettore video del sistema; se non parte, con [VLC](https://www.videolan.org/vlc/) |

### 3. Usare l'app di studio (`app_studio/`)

Serve **Python 3.10 o più recente**. Alla prima apertura l'app crea la cartella `app_studio/.venv` e scarica PySide6, sympy, matplotlib e numpy: servono internet, circa 500 MB di spazio e qualche minuto. Dalla seconda volta parte subito, anche offline.

**Windows**

1. Installa Python da [python.org/downloads](https://www.python.org/downloads/). Nella prima schermata dell'installatore spunta **Add python.exe to PATH**.
2. Apri la cartella `app_studio` e fai doppio clic su **`avvia.bat`**.

Se Windows mostra «Windows ha protetto il PC», clicca *Ulteriori informazioni* → *Esegui comunque*.

**macOS**

1. Installa Python da [python.org/downloads](https://www.python.org/downloads/) (oppure, con Homebrew, `brew install python`).
2. Apri la cartella `app_studio` e fai doppio clic su **`avvia.command`**. La prima volta macOS può bloccarlo: tasto destro sul file → *Apri* → *Apri*.

In alternativa, da Terminale nella cartella `app_studio`:

```bash
./avvia.sh
```

**Linux**

1. Python c'è quasi sempre. Su Debian e Ubuntu serve anche il modulo venv:

```bash
sudo apt install python3 python3-venv
```

Su Fedora basta `sudo dnf install python3` (di solito è già presente).

2. Dalla cartella `app_studio`:

```bash
./avvia.sh
```

**Se qualcosa va storto**

- *Python non trovato*: reinstallalo e, su Windows, controlla la casella *Add python.exe to PATH*.
- *L'installazione si interrompe*: cancella la cartella `app_studio/.venv` e riavvia; ripartirà da capo.
- *Errore su `xcb` (Linux)*: installa le librerie grafiche di Qt, per esempio `sudo apt install libxcb-cursor0`.

### 4. Rigenerare video e PDF (facoltativo)

Serve solo a chi modifica i sorgenti.

| Strumento | Windows | macOS | Linux |
|---|---|---|---|
| [Typst](https://typst.app) per i PDF | `winget install Typst.Typst` | `brew install typst` | `cargo install typst-cli` oppure il pacchetto della distribuzione |
| ffmpeg per i video | `winget install Gyan.FFmpeg` | `brew install ffmpeg` | `sudo apt install ffmpeg` / `sudo dnf install ffmpeg` |
| numpy e matplotlib per gli script dei video | `py -m pip install numpy matplotlib` | `python3 -m pip install numpy matplotlib` | `python3 -m pip install numpy matplotlib` |

I comandi per ricompilare i PDF sono nella sezione [Ricompilare i PDF](#ricompilare-i-pdf); quelli dei video in [`animazioni/README.md`](animazioni/README.md).

## Struttura

```
gal/
├── guide/              guide scritte da noi (PDF)
├── esercizi/           esercizi svolti (PDF) e loro sorgenti
├── esami/              temi d'esame 2021-22 … 2025-26
├── corso/              materiale del docente: info, regole, domande d'orale, fogli, note vecchie
├── orale/              le 128 domande d'orale con risposte e scalette (PDF) e sorgenti Typst
├── animazioni/         video e laboratori interattivi, una sottocartella per argomento (index.html li elenca)
│   ├── 04_sistemi_gauss/  05_determinante/  15_applicazioni_lineari/  16_autovalori/
│   └── 17_spazi_euclidei/  19_coniche_quadriche/  recap_14_16/
├── app_studio/         programma Python con 40 operazioni: conti esatti, passaggi e grafici animati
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
- `GAL_Scaletta_Generale.pdf`: scaletta generale per lo scritto, 31 pagine, senza conti numerici. Apre con una mappa che dal tipo di oggetto e dalla domanda porta alla scheda giusta, poi sei strumenti trasversali (rango, vettori come colonne di una matrice $P$, coordinate, equivalenze per le matrici quadrate, struttura delle soluzioni, formule di dimensione). Seguono 23 schede (dalla 4 alla 26), ognuna con «Lo riconosci se», «Teoria minima», «Scaletta», «Controllo finale» ed «Errori tipici». Chiude con formulario e checklist. Ricavata da fogli 1–11, esercitazioni 1–11, quiz 1–6 e temi d'esame 2021–2026.
- `GAL_Eserciziario_fino_applicazioni_lineari.pdf`: 47 esercizi a risposta aperta, con soluzioni ragionate alla fine.
- `sorgenti/`: i file [Typst](https://typst.app) dei PDF qui sopra e di `guide/GAL_Polinomi_in_algebra_lineare.pdf`.
  - `esercizi_guidati.typ` è il file principale degli esercizi guidati; include `guidati_parte1.typ` (1–80) e `guidati_parte2.typ` (81–129), con le funzioni comuni in `guidati_comune.typ`.
  - `verifica_esercizi_guidati.py` ricontrolla con sympy i risultati degli esercizi 1–129 (98 controlli).

### `esami/` (del docente e del Politecnico)

61 temi d'esame, cioè prove in itinere e appelli.
- `2021-22_altro_docente` … `2024-25_altro_docente`: Parte A e Parte B, senza soluzioni. In quegli anni il corso aveva un altro docente.
- `2026-27`: prova in itinere del 30 ottobre 2026 (V1, V2 e soluzioni).
- `2025-26_con_soluzioni`: versioni V1 e V2 e la cartella `Soluzioni/` con 6 svolgimenti.

### `corso/` (del docente)

- `Informazioni_generali_GAL.pdf`: orari, aule, docenti, modalità d'esame.
- `Regole_prova_scritta.pdf`: regole della prova scritta.
- `Lista_possibili_domande_orale.pdf`: 5 pagine di possibili domande per l'orale, divise per argomento. Il docente avverte che la lista non le comprende tutte.
- `fogli_esercizi/`: fogli 01–11 delle esercitazioni, senza soluzioni.
- `quiz/`: i 6 quiz del corso (esercizi «dimostrare o confutare» e domande a risposta multipla).
- `esercitazioni_svolte/`: le 11 esercitazioni svolte a mano (scansioni PDF, 25 settembre – 9 dicembre 2026), che correggono esercizi dei fogli 2–11.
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

### `app_studio/` (scritto da noi)

Programma Python per fare i conti con i passaggi scritti come all'esame e un grafico animato in ℝ² e ℝ³. Si inseriscono vettori (`n_v` componenti) e matrici (`m` × `n`); le caselle accettano `2`, `-1/3`, `0,5`, `sqrt(2)` e parametri come `a`.

- 40 operazioni in 8 gruppi: vettori, matrici e sistemi, applicazioni lineari (§15), autovalori (§16), spazi euclidei (§17), rette e piani (§02, §14), sottospazi e Grassmann (§07–§10), coniche e quadriche (§19).
- Risultati esatti (sympy), errori tipici in rosso, studio dei parametri, esportazione di grafico e passaggi in PDF o PNG.
- Avvio, elenco completo delle operazioni e note per chi modifica il codice: [`app_studio/README.md`](app_studio/README.md).

### `animazioni/` (scritte da noi)

Una sottocartella per argomento, con video (`.mp4`), pagina interattiva (`.html`) e lo script che genera il video. L'elenco completo, con durate e contenuti, è in [`animazioni/README.md`](animazioni/README.md); la pagina [`animazioni/index.html`](animazioni/index.html) apre tutto con un clic.

| Cartella | Argomento |
|---|---|
| `04_sistemi_gauss/` | sistemi lineari, mosse di Gauss, Rouché-Capelli, parametro |
| `05_determinante/` | determinante: area con segno, Laplace, Gauss, Binet |
| `15_applicazioni_lineari/` | applicazioni lineari, nucleo, immagine, rango |
| `16_autovalori/` | autovalori, autovettori, diagonalizzazione |
| `17_spazi_euclidei/` | prodotto scalare, proiezioni, Gram-Schmidt, teorema spettrale, forme quadratiche |
| `19_coniche_quadriche/` | coniche e quadriche, forma canonica, galleria 3D |
| `recap_14_16/` | ripasso con voce dei §14–16 (7 minuti e mezzo) |

[`ISTRUZIONI_ANIMAZIONI.md`](animazioni/ISTRUZIONI_ANIMAZIONI.md) contiene le regole di stile per crearne altre.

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
typst compile --root . esercizi/sorgenti/scaletta_generale.typ esercizi/GAL_Scaletta_Generale.pdf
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

> Leggi `animazioni/ISTRUZIONI_ANIMAZIONI.md` e gli esempi in `animazioni/16_autovalori/`.
> Crea video e pagina interattiva su «sottospazi affini» (§14 della guida), con gli stessi colori e la stessa struttura.

L'agente crea la cartella `animazioni/14_sottospazi_affini/` con `video_<argomento>.py`, `<argomento>.mp4` e `<argomento>.html`.
Va aggiunta anche ad `animazioni/README.md`, ad `animazioni/index.html` e alla tabella qui sopra.

## Avvertenze

- Le note, i fogli e i temi d'esame sono del docente e del Politecnico di Milano. Sono qui solo per studio: i diritti restano agli autori.
- Il materiale scritto da noi può contenere errori. In caso di dubbio valgono le note del corso.
- Segnalazioni e correzioni sono benvenute come issue o pull request.
