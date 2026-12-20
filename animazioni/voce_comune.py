"""Aggiunge la voce a un video di animazioni già generato (senza ridisegnare i fotogrammi).

Uso (dalla cartella animazioni/):
    .venv-voce/bin/python voce_comune.py 04_sistemi_gauss

Legge  NN_argomento/narrazione.json:
    {"video": "sistemi_gauss", "scene": {"titolo": "testo parlato", ...}}
e le durate delle scene da NN_argomento/video_*.py (lista SCENE).
Passi:
  1. la prima volta copia  <video>.mp4  in  <video>_muto.mp4  (l'originale senza voce resta sempre qui);
  2. Piper (voce it_IT-paola-medium) genera un WAV per scena in NN_argomento/voce_audio/ (cache per testo);
  3. ogni scena dura max(durata originale, audio + pausa): se serve più tempo il tratto di video viene
     rallentato (fattore stampato a schermo, oltre 1,4 conviene accorciare il testo);
  4. il video muto viene tagliato, rallentato e riassemblato, poi si unisce l'audio in AAC.
Serve: ffmpeg, piper-tts (pip install piper-tts) e la voce in voce/it_IT-paola-medium.onnx."""
import glob
import hashlib
import importlib.util
import json
import os
import shutil
import subprocess
import sys
import wave

import matplotlib

matplotlib.use("Agg")

QUI = os.path.dirname(os.path.abspath(__file__))
MODELLO = os.path.join(QUI, "voce", "it_IT-paola-medium.onnx")
PIPER = os.path.join(os.path.dirname(sys.executable), "piper")
FPS = 30
ANTICIPO = 0.55      # la voce parte dopo la dissolvenza di apertura
CODA = 0.7           # pausa dopo l'ultima parola
SOGLIA = 1.4


def codec():
    enc = subprocess.run(["ffmpeg", "-hide_banner", "-encoders"], capture_output=True, text=True).stdout
    return "libx264" if "libx264" in enc else "libopenh264"


def parla(testo, cartella_audio):
    """WAV di Piper per un testo (in cache). Restituisce (percorso, durata in secondi)."""
    os.makedirs(cartella_audio, exist_ok=True)
    chiave = hashlib.sha1(testo.encode()).hexdigest()[:12]
    out = os.path.join(cartella_audio, chiave + ".wav")
    if not os.path.exists(out):
        subprocess.run([PIPER, "-m", MODELLO, "-f", out, "--sentence-silence", "0.35", "--length-scale", "1.05"],
                       input=testo.encode(), check=True, capture_output=True)
    with wave.open(out) as w:
        return out, w.getnframes() / w.getframerate()


def carica_scene(cartella):
    f = glob.glob(os.path.join(cartella, "video_*.py"))[0]
    sys.path.insert(0, cartella)
    spec = importlib.util.spec_from_file_location("m_" + os.path.basename(cartella), f)
    m = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(m)
    return [(g.__name__, float(d)) for d, g in m.SCENE]


def esegui(cartella):
    cartella = os.path.abspath(cartella)
    with open(os.path.join(cartella, "narrazione.json"), encoding="utf-8") as f:
        nar = json.load(f)
    nome = nar["video"]
    finale = os.path.join(cartella, nome + ".mp4")
    muto = os.path.join(cartella, nome + "_muto.mp4")
    if not os.path.exists(muto):
        shutil.copy(finale, muto)
    scene = carica_scene(cartella)
    mancanti = [n for n, _ in scene if n not in nar["scene"]]
    if mancanti:
        sys.exit(f"Testo mancante per le scene: {mancanti}")
    dir_audio = os.path.join(cartella, "voce_audio")
    tmp = os.path.join(cartella, "voce_tmp")
    shutil.rmtree(tmp, ignore_errors=True)
    os.makedirs(tmp)
    cod = codec()
    inizio, pezzi, wavs, totale = 0.0, [], [], 0.0
    for i, (n, d) in enumerate(scene):
        wav, da = parla(nar["scene"][n], dir_audio)
        nuova = max(d, da + ANTICIPO + CODA)
        nuova = round(nuova * FPS) / FPS
        fattore = nuova / d
        flag = "  <-- ACCORCIA" if fattore > SOGLIA else ""
        print(f"{n:22s} video {d:5.1f}s  voce {da:5.1f}s  -> {nuova:5.1f}s  (x{fattore:.2f}){flag}", flush=True)
        seg = os.path.join(tmp, f"{i:02d}.mp4")
        subprocess.run(["ffmpeg", "-y", "-loglevel", "error", "-ss", f"{inizio:.3f}", "-t", f"{d:.3f}", "-i", muto,
                        "-vf", f"setpts=PTS*{fattore:.5f},fps={FPS}", "-an", "-c:v", cod, "-b:v", "4000k",
                        "-pix_fmt", "yuv420p", seg], check=True)
        pezzi.append(seg)
        wavs.append((wav, nuova))
        inizio += d
        totale += nuova
    lista = os.path.join(tmp, "lista.txt")
    with open(lista, "w") as f:
        f.writelines(f"file '{p}'\n" for p in pezzi)
    video = os.path.join(tmp, "video.mp4")
    subprocess.run(["ffmpeg", "-y", "-loglevel", "error", "-f", "concat", "-safe", "0", "-i", lista, "-c", "copy", video],
                   check=True)
    # audio: silenzio iniziale + voce + silenzio fino alla fine della scena
    audio = os.path.join(tmp, "voce.wav")
    params, dati = None, []
    for wav, durata in wavs:
        with wave.open(wav) as w:
            params = params or w.getparams()
            d = w.readframes(w.getnframes())
        passo = params.sampwidth * params.nchannels
        n_tot = int(round(durata * params.framerate))
        lead = b"\x00" * (int(ANTICIPO * params.framerate) * passo)
        blocco = (lead + d)[: n_tot * passo]
        blocco += b"\x00" * (n_tot * passo - len(blocco))
        dati.append(blocco)
    with wave.open(audio, "wb") as w:
        w.setparams(params)
        w.writeframes(b"".join(dati))
    subprocess.run(["ffmpeg", "-y", "-loglevel", "error", "-i", video, "-i", audio, "-c:v", "copy", "-c:a", "aac",
                    "-b:a", "128k", "-shortest", finale], check=True)
    shutil.rmtree(tmp, ignore_errors=True)
    print(f"Fatto: {finale}  ({totale:.0f} s con voce, originale {sum(d for _, d in scene):.0f} s)")


if __name__ == "__main__":
    for c in sys.argv[1:]:
        esegui(c)
