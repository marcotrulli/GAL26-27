"""Compila una sola sezione (o la guida intera) per controllare che non ci siano errori.
Uso: ./py3 controlla.py sezioni/04.typ   oppure   ./py3 controlla.py guida.typ"""
import sys, pathlib, typst
qui = pathlib.Path(__file__).parent
f = sys.argv[1]
if f.endswith("guida.typ"):
    src = qui / "guida.typ"
else:
    src = qui / ".prova.typ"
    src.write_text('#import "stile.typ": *\n#show: stile\n#include "' + f + '"\n', encoding="utf-8")
try:
    pdf = typst.compile(str(src), root=str(qui))
    print("OK: compilato senza errori,", len(pdf), "byte")
except Exception as e:
    print("ERRORE DI COMPILAZIONE:\n", e)
    sys.exit(1)
