"""Avvia l'app di studio GAL.
Uso: ./avvia.sh  (crea l'ambiente la prima volta)  oppure  .venv/bin/python avvia.py
Con «--foto file.png» salva uno screenshot della finestra e si chiude (serve per i controlli)."""
import sys



def main():
    # Import qui dentro: il processo di calcolo (spawn) rilegge questo file e non deve caricare Qt e la finestra.
    from PySide6.QtCore import QTimer
    from PySide6.QtWidgets import QApplication

    from studio.finestra import Finestra, tema_chiaro
    app = QApplication(sys.argv)
    tema_chiaro(app)
    f = Finestra()
    app.aboutToQuit.connect(f.lavoratore.chiudi)   # chiude il processo che calcola e disegna
    f.show()
    if "--foto" in sys.argv:
        nome = sys.argv[sys.argv.index("--foto") + 1]
        QTimer.singleShot(3500, lambda: (f.grab().save(nome), app.quit()))
    sys.exit(app.exec())


if __name__ == "__main__":
    main()
