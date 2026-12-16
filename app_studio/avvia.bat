@echo off
rem Avvia l'app di studio GAL su Windows (doppio clic su questo file).
rem La prima volta crea l'ambiente .venv e installa le dipendenze: servono Python 3.10+ e internet.
cd /d "%~dp0"
if not exist ".venv\Scripts\python.exe" (
    echo Prima esecuzione: creo .venv e installo le dipendenze, qualche minuto...
    py -3 -m venv .venv 2>nul || python -m venv .venv
    if errorlevel 1 (
        echo Python non trovato. Installalo da https://www.python.org/downloads/ spuntando "Add python.exe to PATH".
        pause
        exit /b 1
    )
    ".venv\Scripts\python.exe" -m pip install -q -r requirements.txt
    if errorlevel 1 (
        echo Installazione delle dipendenze non riuscita. Controlla la connessione e riprova.
        pause
        exit /b 1
    )
)
".venv\Scripts\python.exe" avvia.py %*
if errorlevel 1 pause
