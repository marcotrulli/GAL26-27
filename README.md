# GAL 2026/27: materiale di studio

Materiale per **Geometria e Algebra Lineare (082747)**, Politecnico di Milano, A.A. 2026/27, primo semestre.
Corso di Ingegneria dell'Automazione, Elettrica, Elettronica e Informatica, docente Davide Frapporti.

Il repository contiene le note del corso, i temi d'esame degli anni passati, i fogli di esercizi e il materiale che abbiamo scritto noi: una guida ragionata, eserciziari svolti e animazioni.

## Da dove partire

| Se vuoi… | Apri |
|---|---|
| Studiare la teoria capendo il perché | [`GAL_Guida_Ragionata_Completa.pdf`](GAL_Guida_Ragionata_Completa.pdf) (81 pagine, aggiornata al 5 dicembre 2026) |
| Allenarti per il primo midterm | [`GAL_Primo_Midterm_Guida.pdf`](GAL_Primo_Midterm_Guida.pdf) e [`GAL_Primo_Midterm_80_Esercizi_Guidati.pdf`](GAL_Primo_Midterm_80_Esercizi_Guidati.pdf) |
| Avere tutti gli esercizi guidati in un file | [`GAL_Esercizi_Guidati_Completo.pdf`](GAL_Esercizi_Guidati_Completo.pdf) (esercizi 1–129, 58 pagine, con segnalibri per le due parti) |
| Allenarti per il secondo midterm | [`GAL_Esercizi_Guidati_Parte2.pdf`](GAL_Esercizi_Guidati_Parte2.pdf) (esercizi 81–129, svolti passo per passo) |
| Fare esercizi fino alle applicazioni lineari | [`GAL_Eserciziario_fino_applicazioni_lineari.pdf`](GAL_Eserciziario_fino_applicazioni_lineari.pdf) (47 esercizi con soluzioni) |
| Vedere i polinomi in tutto il programma | [`GAL_Polinomi_in_algebra_lineare.pdf`](GAL_Polinomi_in_algebra_lineare.pdf) |
| Simulare l'esame | [`esami/`](esami/): il 2025-26 ha anche le soluzioni |
| Preparare l'orale | [`esami/Lista_possibili_domande_orale.pdf`](esami/Lista_possibili_domande_orale.pdf) (domande proposte dal docente) |
| Vedere le applicazioni lineari muoversi | [`animazioni/`](animazioni/): video e pagina interattiva |

## Contenuto

### Materiale del corso (del docente)

- `Note_GAL26.pdf`, `Note_GAL26_v2.pdf`, `Note_GAL26 21_11.pdf`: note del corso in versioni successive.
- `riassunti/versioni/GAL_AAAA-MM-GG.pdf`: le note scaricate in date diverse. La più recente è `GAL_2026-12-13.pdf` (126 pagine).
- `riassunti/pagine_nuove/`: solo le pagine aggiunte nelle note tra una versione e l'altra.
- `Informazioni_generali_GAL.pdf`: orari, aule, docenti, modalità d'esame.
- `Regole_prova_scritta.pdf`: regole della prova scritta.
- `esercizi/fogli/Foglio_esercizi_01…06.pdf`: fogli di esercizi delle esercitazioni, senza soluzioni.
- `esami/`: 61 temi d'esame (prove in itinere e appelli) dal 2021-22 al 2025-26.
  - Dal 2021-22 al 2024-25 il corso aveva un altro docente. Ci sono Parte A e Parte B, senza soluzioni.
  - Il 2025-26 ha le versioni V1 e V2 e la cartella `Soluzioni/` con 6 svolgimenti.
- `esami/Lista_possibili_domande_orale.pdf`: 5 pagine di possibili domande per l'esame orale, divise per argomento. Il docente avverte che la lista non le esaurisce tutte.

### Materiale scritto da noi

- `GAL_Guida_Ragionata_Completa.pdf`: guida a tutto il programma, 19 sezioni. Ogni argomento ha i riquadri «In parole semplici», «Metodo operativo», «Esempio svolto» e «Attenzione all'esame».
- `GAL_Guida_Ragionata_Completa_v_2.pdf`: edizione precedente, aggiornata al 21 novembre 2026.
- `GAL_Primo_Midterm_Guida.pdf`: guida dal capitolo 0 alla formula di Grassmann.
- `GAL_Primo_Midterm_80_Esercizi_Guidati.pdf`: 80 esercizi svolti, con il ragionamento per scegliere il metodo.
- `GAL_Esercizi_Guidati_Completo.pdf`: parte 1 (esercizi 1–80) e parte 2 (esercizi 81–129) unite in un solo PDF. Il sorgente LaTeX della parte 1 non è disponibile, quindi le due parti mantengono la loro impaginazione.
- `GAL_Esercizi_Guidati_Parte2.pdf`: seguito dei primi 80, con gli esercizi 81–129 e lo stesso schema (consegna, prima idea, passi numerati, controllo, regola). Copre il programma del secondo midterm: sottospazi affini, applicazioni lineari, diagonalizzazione, prodotti scalari, teorema spettrale, forme quadratiche e quadriche. Chiude con 4 dimostrazioni prese dalla lista per l'orale. Ogni conto è verificato con sympy.
- `GAL_Eserciziario_fino_applicazioni_lineari.pdf`: 47 esercizi a risposta aperta, con soluzioni ragionate alla fine.
- `GAL_Polinomi_in_algebra_lineare.pdf`: tutti i punti delle note in cui compaiono i polinomi.
- `riassunti/Riassunto_GAL.md` e `Riassunto_GAL.html`: riassunto breve; la versione HTML mostra le formule con MathJax.
- `riassunti/Modifiche_guida_GAL.md`: registro delle modifiche fatte alla guida a ogni nuova versione delle note, con i refusi trovati.
- `riassunti/versioni_guida/`: copie della guida (PDF e sorgente) del 22/11, 28/11 e 5/12.

### Sorgenti

- `guida_sorgente/`: sorgente [Typst](https://typst.app) della guida.
  - `guida.typ` è il file principale, `stile.typ` contiene colori e riquadri, `sezioni/01.typ…19.typ` sono i capitoli.
  - `controlla.py` compila una sola sezione per trovare errori, e richiede il pacchetto Python `typst`.
- `esercizi/eserciziario.typ` e `esercizi/polinomi.typ`: sorgenti dell'eserciziario e della dispensa sui polinomi.
- `esercizi/esercizi_guidati_parte2.typ`: sorgente degli esercizi 81–129. Si compila con `typst compile --root . esercizi/esercizi_guidati_parte2.typ GAL_Esercizi_Guidati_Parte2.pdf`.
- `esercizi/verifica_parte2.py`: ricontrolla con sympy tutti i risultati degli esercizi 81–129 (44 controlli).

Per ricompilare la guida:

```bash
cd guida_sorgente
typst compile guida.typ ../GAL_Guida_Ragionata_Completa.pdf
```

### Animazioni

- `animazioni/applicazioni_lineari.mp4`: video di circa 80 secondi su applicazioni lineari, nucleo, immagine e rango (§15 della guida).
- `animazioni/applicazioni_lineari.html`: pagina interattiva. Si cambia la matrice, si trascinano i vettori e si vedono nucleo e immagine. Si apre con doppio clic, senza installare nulla.
- `animazioni/video_applicazioni_lineari.py`: script che genera il video (servono `numpy`, `matplotlib` e `ffmpeg`).
- [`animazioni/ISTRUZIONI_ANIMAZIONI.md`](animazioni/ISTRUZIONI_ANIMAZIONI.md): le regole di stile delle animazioni (colori, layout, struttura delle scene, controlli finali).

## Creare una nuova animazione con un agente

Le istruzioni sono scritte per essere date a un agente AI così come sono.
Esempio di richiesta:

> Leggi `animazioni/ISTRUZIONI_ANIMAZIONI.md` e i due file di esempio in `animazioni/`.
> Crea video e pagina interattiva su «diagonalizzazione» (§16 della guida), con gli stessi colori e la stessa struttura.

L'agente produce `video_<argomento>.py`, `<argomento>.mp4` e `<argomento>.html`.
Se la aggiungi al repository, aggiorna anche l'elenco qui sopra.

## Avvertenze

- Le note, i fogli e i temi d'esame sono del docente e del Politecnico di Milano. Sono qui solo per studio: i diritti restano agli autori.
- Il materiale scritto da noi può contenere errori. In caso di dubbio valgono le note del corso.
- Segnalazioni e correzioni sono benvenute come issue o pull request.
