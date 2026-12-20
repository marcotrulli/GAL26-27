# Istruzioni per creare nuove animazioni GAL

Questo file descrive lo stile delle animazioni di questa cartella.
Si può passare così com'è a un agente (Claude, ChatGPT, ecc.) insieme alla richiesta.
Esempio di richiesta:

> Leggi `animazioni/ISTRUZIONI_ANIMAZIONI.md` e gli esempi in `animazioni/16_autovalori/`.
> Crea un video e una pagina interattiva su «sottospazi affini» (§14 della guida),
> seguendo le stesse regole.

Ogni argomento ha una cartella `NN_argomento/`, dove `NN` è il numero della sezione della guida
(per esempio `16_autovalori/`). Dentro ci sono tre file:

| File | Cosa è | Esempio |
|---|---|---|
| `video_<argomento>.py` | Script Python che genera un video `.mp4` di 60–90 secondi | `16_autovalori/video_autovalori_autovettori.py` |
| `<argomento>.mp4` | Il video generato dallo script (lanciato dalla stessa cartella) | `16_autovalori/autovalori_autovettori.mp4` |
| `<argomento>.html` | Pagina interattiva, un solo file HTML senza build | `16_autovalori/autovalori_autovettori.html` |

Una nuova animazione va aggiunta anche alla tabella di `animazioni/README.md` e a una scheda di `animazioni/index.html`.

Prima di scrivere codice, l'agente deve leggere gli esempi: sono il riferimento vero, questo file li riassume.
I più completi sono `16_autovalori/`, `19_coniche_quadriche/` e `04_sistemi_gauss/`.

## 1. Contenuto

- Ogni animazione copre una sezione della Guida ragionata (`guida_sorgente/sezioni/NN.typ`) e il capitolo corrispondente delle note del corso.
- Notazione, nomi e numeri degli esempi vanno presi dalla guida e dalle note. Non si inventano definizioni nuove.
- Si lavora sul piano ℝ² (o in ℝ³ solo se serve davvero), con matrici 2×2 a numeri interi piccoli.
- Il percorso è sempre: idea intuitiva → esempio concreto → caso «che si rompe» (rango 1, det = 0, autovalore doppio…) → esercizio tipo esame → riepilogo.
- Ogni conto mostrato deve essere verificato a mano o con numpy prima di metterlo nel video.
- L'errore tipico all'esame va mostrato in modo esplicito: risultato sbagliato in grigio con «✗».
- Lingua: italiano, frasi brevi, tono da compagno di studio.

## 2. Colori

Gli stessi colori della guida Typst (`guida_sorgente/stile.typ`), con lo stesso significato.

| Nome | Hex (chiaro) | Hex (scuro, solo HTML) | Uso |
|---|---|---|---|
| BLU | `#1d3557` | `#8fb3e6` | Titoli |
| VERDE | `#17707f` | `#5cc3d1` | Formule, griglia trasformata, immagine, «In parole semplici» |
| OCRA | `#b07a1e` | `#e0b25c` | Metodo, area, determinante |
| ROSSO | `#8e2f3c` | `#e58a98` | Nucleo, errori, «Attenzione all'esame» |
| VIOLA | `#6a4c93` | `#b79be0` | Il vettore v e il risultato f(v) |
| E1 | `#c2410c` | `#ff8a4c` | Primo vettore di base e prima colonna |
| E2 | `#1d6fb8` | `#6cb4ff` | Secondo vettore di base e seconda colonna |
| GRIGIO | `#8a94a3` | | Assi, risultati sbagliati |
| Griglia fissa | `#e3e7ed` | `#232c3a` | Quadretti di sfondo |
| Testo | `#1b2433` | `#e6eaf0` | Testo normale |
| Testo secondario | `#5b6678` | `#9aa5b5` | Note, sottotitoli |

Un colore indica sempre la stessa cosa in tutte le animazioni: e₁ è sempre arancione, il nucleo è sempre rosso.

## 3. Video (`video_<argomento>.py`)

Dipendenze: `numpy`, `matplotlib`, `ffmpeg` installato nel sistema.
Comando: `python video_<argomento>.py` produce `<argomento>.mp4`.

- Formato 1280×720, 30 fps, sfondo bianco `#ffffff`, durata totale 60–90 secondi.
- Font: `DejaVu Sans` per il testo, `DejaVu Serif` per i titoli, mathtext `dejavuserif` per le formule.
- Layout fisso di ogni fotogramma:
  - a sinistra il piano cartesiano (asse `[0.02, 0.08, 0.50, 0.89]`);
  - a destra il pannello di testo (asse `[0.55, 0.08, 0.43, 0.89]`);
  - in basso un sottotitolo grigio: «GAL • <argomento> (§NN della guida, cap. N delle note)».
- Le scene si registrano con il decoratore `@scena(durata_in_secondi)`. Ogni scena è una funzione `f(fig, ax, tx, t)` che disegna il fotogramma al tempo `t`.
- Durata di una scena: 5–16 secondi. Ogni scena ha una dissolvenza di 0,35 s in apertura e in chiusura.
- Movimento: sempre con `ease(u) = 3u² − 2u³`. Le trasformazioni interpolano `M = (1 − u)·I + u·A`, così si vede la griglia che si deforma.
- Il pannello di testo usa la funzione `testo(...)`: titolo in BLU, una linea VERDE sotto, poi righe che compaiono una alla volta con il parametro `"dopo"` (secondi).
- Le frecce sono disegnate con `freccia(...)`, le etichette con `etichetta(...)` (testo in grassetto su fondo bianco semitrasparente).
- Le scomposizioni (per esempio f(v) = x·f(e₁) + y·f(e₂)) si disegnano con frecce tratteggiate, una dopo l'altra.
- Struttura tipica delle scene:
  1. titolo: piano con e₁, e₂ e il nome dell'argomento;
  2. definizione, con la formula in VERDE;
  3. esempio della guida, animato;
  4. caso degenere;
  5. teorema collegato (per esempio nullità + rango);
  6. esercizio tipo esame, con l'errore tipico;
  7. «Da ricordare»: 4–6 punti elenco e l'invito ad aprire la pagina interattiva.
- Codec: `libx264` se presente, altrimenti `libopenh264` (su Fedora c'è solo questo). Lo script lo sceglie da solo.

## 4. Pagina interattiva (`<argomento>.html`)

- Un solo file HTML, con CSS e JavaScript dentro. Nessuna libreria esterna tranne i Google Fonts.
- Font: `Crimson Pro` per i titoli e le lettere matematiche in corsivo, `Inter` per il testo, `JetBrains Mono` per i numeri.
- I colori stanno come variabili CSS su `:root` (tabella sopra). Il tema scuro si attiva con `prefers-color-scheme: dark` e con `data-theme="dark"`.
- Il disegno avviene su `<canvas>`, ridisegnato quando cambiano dimensione, tema o font.
- Struttura della pagina, dall'alto in basso:
  1. **header**: riga piccola VERDE in maiuscolo «GAL • §NN della guida • cap. N delle note», titolo, una frase introduttiva;
  2. **laboratorio**: a sinistra il canvas quadrato con il pulsante «▶ Anima», lo slider `t` da 0 a 1 e la legenda dei colori; a destra le schede «La matrice A» (input modificabili e preset) e «Cosa sta succedendo» (valori calcolati, pillole sì/no in verde e rosso, spiegazione);
  3. **tre riquadri**: «In parole semplici» (verde), «Cosa osservare» (ocra), «Attenzione all'esame» (rosso);
  4. **esercizio guidato**: canvas a sinistra e testo a destra, con pulsanti «← Indietro» e «Avanti →» e i pallini dei passi; alla fine un `<details>` «Prova tu» con la soluzione nascosta;
  5. **footer**: da dove vengono gli esempi.
- I vettori si possono trascinare con il mouse o con il dito (`pointerdown`, `pointermove`), con aggancio alla griglia di passo 0,5.
- Sotto gli 860 px di larghezza tutte le colonne diventano una sola. Margini laterali di almeno 16 px.
- I pulsanti e gli input hanno il bordo di focus in OCRA, per l'uso da tastiera.

## 5. Controlli prima di consegnare

- Lo script del video gira senza errori e il video dura 60–90 secondi.
- La pagina HTML si apre con doppio clic, funziona offline (a parte i font) e non dà errori in console.
- La pagina è leggibile sia in tema chiaro sia in tema scuro, e anche a 375 px di larghezza.
- Tutti i numeri del video e della pagina coincidono con quelli della guida.
- Il nome dei file segue lo schema `NN_argomento/video_<argomento>.py`, `<argomento>.mp4`, `<argomento>.html`, in minuscolo e con `_` al posto degli spazi.
- La nuova cartella compare in `animazioni/README.md` e in `animazioni/index.html`, e i link funzionano.

## 6. Voce (tutti i video nuovi ne hanno una)

I video nuovi parlano. La voce è `it_IT-paola-medium` di Piper, generata in locale. Setup una tantum:

```bash
python3 -m venv .venv-voce && .venv-voce/bin/pip install piper-tts numpy matplotlib
# modello in voce/it_IT-paola-medium.onnx (+ .onnx.json) da huggingface.co/rhasspy/piper-voices, cartella it/it_IT/paola/medium
```

- **Video nuovi:** si scrivono con `libreria.py` (colori, piano 2D, spazio 3D, scene). Ogni scena ha il suo testo parlato (`voce=`) e la sua durata è quella dell'audio più una pausa. Struttura: `V = Video(...)`, poi una funzione `@V.scena("chiave", "Titolo", voce="...", righe=[...])` per scena, infine `V.main()`. Esempio completo: `08_basi_rango/video_basi_rango.py`. Si lancia con `../.venv-voce/bin/python video_<argomento>.py` dalla cartella dell'argomento. Con `anteprima chiave:0.5` salva un fotogramma di prova in `anteprime/`.
- **Video già esistenti (§04, §05, §15, §16, §17, §19):** hanno `narrazione.json` con un testo per scena. `../.venv-voce/bin/python voce_comune.py NN_argomento` aggiunge la voce al video senza ridisegnarlo: l'originale muto resta in `<argomento>_muto.mp4`, le scene vengono rallentate fino a un massimo di circa 1,6 volte se la voce è più lunga.
- **Testi parlati:** frasi corte, numeri e formule scritti a parole («x più due y meno z uguale a zero»), circa 3,4 parole al secondo. Niente simboli: Piper non li legge bene.
- **Pagine interattive nuove:** si generano da `labs/lab_<argomento>.py` con `python3 labs/genera_lab.py <argomento>` (stesso stile delle altre, codice comune in `labs/lab_comune.js`, 3D con rotazione a trascinamento).
