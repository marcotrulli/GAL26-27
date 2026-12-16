#!/bin/sh
# Avvia l'app di studio GAL. La prima volta crea l'ambiente .venv e installa le dipendenze.
cd "$(dirname "$0")" || exit 1
if [ ! -x .venv/bin/python ]; then
    echo "Prima esecuzione: creo .venv e installo le dipendenze (qualche minuto)..."
    python3 -m venv .venv && .venv/bin/pip install -q -r requirements.txt || exit 1
fi
exec .venv/bin/python avvia.py "$@"
