# Animazioni

Video e pagine interattive, una cartella per argomento. Il numero davanti al nome è il paragrafo della [guida ragionata](../guide/GAL_Guida_Ragionata_Completa.pdf).
Per vedere tutto in una volta apri **[`index.html`](index.html)** con doppio clic: è una pagina con i link a ogni laboratorio.

| Cartella | Argomento | Video | Pagina interattiva |
|---|---|---|---|
| [`04_sistemi_gauss/`](04_sistemi_gauss/) | Sistemi lineari, mosse di Gauss, Rouché-Capelli, parametro | `sistemi_gauss.mp4` (71 s) | `sistemi_gauss.html`: rette che ruotano a ogni passo di Gauss, 6 sistemi, esercizio con λ |
| [`05_determinante/`](05_determinante/) | Determinante: area con segno, Laplace, Gauss, Binet | `determinante.mp4` (89 s) | `determinante.html`: colonne da trascinare, mosse di riga e il loro effetto, esercizio con λ |
| [`15_applicazioni_lineari/`](15_applicazioni_lineari/) | Applicazioni lineari, nucleo, immagine, rango | `applicazioni_lineari.mp4` (80 s) | `applicazioni_lineari.html`: matrice modificabile, vettori da trascinare |
| [`16_autovalori/`](16_autovalori/) | Autovalori, autovettori, diagonalizzazione | `autovalori_autovettori.mp4` (90 s) | `autovalori_autovettori.html`: 7 matrici, v che gira, esercizio con parametro |
| [`17_spazi_euclidei/`](17_spazi_euclidei/) | Prodotto scalare, proiezioni, Gram-Schmidt, teorema spettrale, forme quadratiche | `spazi_euclidei.mp4` (88 s) | `spazi_euclidei.html`: 2 laboratori e 5 esercizi con correzione |
| [`19_coniche_quadriche/`](19_coniche_quadriche/) | Coniche e quadriche: centro, rotazione, forma canonica | `coniche_quadriche.mp4` (90 s) | `coniche_quadriche.html`: conica che si raddrizza, 10 esempi, galleria 3D delle quadriche |
| [`recap_14_16/`](recap_14_16/) | Ripasso con voce dei §14–16 | `recap_affini_diagonalizzazione.mp4` (7 min e mezzo) | — |

Ogni cartella contiene anche `video_<argomento>.py`, lo script che genera il video.

## Come si usano

- **Pagine `.html`:** doppio clic, si aprono nel browser. Funzionano anche offline (senza internet cambiano solo i font).
- **Video `.mp4`:** con il lettore video del sistema o con [VLC](https://www.videolan.org/vlc/).
- **Rigenerare un video:** dalla cartella dell'argomento, `python video_<argomento>.py` (servono `numpy`, `matplotlib` e `ffmpeg`). Con `python video_<argomento>.py anteprima prova scena:secondi` salva solo qualche fotogramma PNG.
- **Video con voce (`recap_14_16/`):** la voce è generata in locale con [Piper](https://github.com/rhasspy/piper) e la voce italiana `it_IT-paola-medium`: prima `python video_recap_affini_diagonalizzazione.py audio <modello.onnx>`, poi `python video_recap_affini_diagonalizzazione.py video`. I file audio intermedi finiscono in `recap_14_16/recap_audio/`, che non è nel repository.

## Creare una nuova animazione

Le regole di stile (colori, layout, struttura delle scene, controlli finali) sono in [`ISTRUZIONI_ANIMAZIONI.md`](ISTRUZIONI_ANIMAZIONI.md), scritte per essere date così come sono a un agente AI. Ogni nuovo argomento va in una cartella `NN_argomento/` e va aggiunto a questa tabella e a `index.html`.
