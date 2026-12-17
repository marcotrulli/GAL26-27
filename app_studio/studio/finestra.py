"""Finestra principale: a sinistra gli oggetti (vettori e matrici), in alto la scelta dell'operazione,
al centro il grafico animato e a destra la lavagna con i passaggi."""
from __future__ import annotations

import multiprocessing as mp
import os
from pathlib import Path
from concurrent.futures import ProcessPoolExecutor

import sympy as sp
from PySide6.QtCore import QObject, Qt, QTimer, Signal
from PySide6.QtGui import QColor, QFont, QImage, QPageSize, QPainter, QPalette, QPdfWriter, QPixmap
from PySide6.QtWidgets import (QAbstractItemView, QApplication, QComboBox, QFileDialog, QFrame, QGridLayout, QHBoxLayout, QHeaderView, QLabel,
                               QLineEdit, QListWidget, QListWidgetItem, QMainWindow, QPushButton, QScrollArea,
                               QSpinBox, QSplitter, QStyleFactory, QTableWidget, QTableWidgetItem, QVBoxLayout,
                               QWidget)

from . import calcoli as C
from . import lavagna
from .grafica import Grafico
from .stile import BLU, CARTA, E1, E2, GRIGLIA, OCRA, ROSSO, SFONDO, TESTO, TESTO2, VERDE

ROSSO_CHIARO = "#fbeef0"

QSS = f"""
QMainWindow, QWidget {{ background: {SFONDO}; color: {TESTO}; font-size: 13px; }}
QFrame#carta {{ background: {CARTA}; border: 1px solid #d9dee6; border-radius: 8px; }}
QLabel#titolo {{ color: {BLU}; font-size: 15px; font-weight: 600; background: transparent; }}
QLabel#nota {{ color: {TESTO2}; font-size: 12px; background: transparent; }}
QLabel {{ background: transparent; }}
QPushButton {{ background: {SFONDO}; border: 1px solid #d9dee6; border-radius: 6px; padding: 5px 11px; }}
QPushButton:hover {{ border-color: {VERDE}; }}
QPushButton:focus, QLineEdit:focus, QSpinBox:focus, QComboBox:focus {{ border: 2px solid {OCRA}; }}
QPushButton#primario {{ background: {VERDE}; color: white; border-color: {VERDE}; font-weight: 600; }}
QPushButton:disabled {{ color: #a0a8b4; }}
QLineEdit, QSpinBox, QComboBox {{ background: {CARTA}; border: 1px solid #d9dee6; border-radius: 5px; padding: 3px 6px; }}
QListWidget {{ background: {CARTA}; border: 1px solid #d9dee6; border-radius: 6px; font-family: 'DejaVu Sans Mono'; }}
QListWidget::item:selected {{ background: #eaf4f6; color: {TESTO}; }}
QTableWidget {{ background: {CARTA}; gridline-color: {GRIGLIA}; border: 1px solid #d9dee6;
               font-family: 'DejaVu Sans Mono'; font-size: 14px; }}
QScrollArea {{ border: none; background: {CARTA}; }}
QPushButton#selettore {{ background: {CARTA}; color: {BLU}; font-weight: 600; font-size: 14px; text-align: left;
                        padding: 7px 14px; border: 1px solid {VERDE}; }}
QFrame#popup {{ background: {CARTA}; border: 1px solid {VERDE}; border-radius: 8px; }}
QWidget#corpo {{ background: {CARTA}; }}
QLabel#gruppo {{ color: {VERDE}; font-size: 11px; font-weight: 700; letter-spacing: 1px; }}
QPushButton#voce {{ background: {SFONDO}; text-align: left; padding: 7px 10px; }}
QPushButton#voce:hover {{ background: #eaf4f6; border-color: {VERDE}; }}
QPushButton#voce:checked {{ background: {VERDE}; color: white; border-color: {VERDE}; }}
"""

PREDEFINITI = [
    ("u", "vettore", [["2"], ["1"]]),
    ("v", "vettore", [["1"], ["3"]]),
    ("w", "vettore", [["1"], ["2"], ["2"]]),
    ("A", "matrice", [["2", "-1"], ["1", "3"]]),
    ("B", "matrice", [["1", "2"], ["0", "1"]]),
    ("S", "matrice", [["1", "2", "0"], ["0", "1", "1"], ["2", "0", "1"]]),
    ("b", "vettore", [["3"], ["1"]]),
    ("E", "matrice", [["2", "1"], ["0", "3"]]),          # esempio del §16: λ = 2, 3
    ("Ea", "matrice", [["2", "a"], ["0", "2"]]),         # §16: diagonalizzabile solo per a = 0
    ("F", "matrice", [["2", "1"], ["0", "1"]]),          # §15: f(x, y) = (2x + y, y)
    ("Pb", "matrice", [["1", "1"], ["1", "-1"]]),        # §15: base B = ((1, 1), (1, −1))
    ("Pc", "matrice", [["1", "1"], ["0", "1"]]),         # §15: base C = ((1, 0), (1, 1))
    ("R", "matrice", [["1", "2", "3"], ["2", "4", "6"]]),  # rango 1, nucleo di dimensione 2
    ("G", "matrice", [["1", "1"], ["1", "2"]]),          # §17: matrice di Gram
    ("Bs", "matrice", [["1", "1"], ["1", "0"], ["0", "1"]]),  # §17: b1 = (1, 1, 0), b2 = (1, 0, 1)
    ("Sy", "matrice", [["2", "-1", "-1"], ["-1", "2", "-1"], ["-1", "-1", "2"]]),  # §17: autospazio doppio
    ("P", "vettore", [["1"], ["0"], ["0"]]),             # punti e direzioni per rette e piani
    ("Q", "vettore", [["0"], ["1"], ["0"]]),
    ("d", "vettore", [["1"], ["1"], ["1"]]),
    ("U", "matrice", [["1", "0"], ["0", "1"], ["0", "0"]]),  # U = piano z = 0
    ("W", "matrice", [["1", "0"], ["0", "0"], ["0", "1"]]),  # W = piano y = 0 → U ∩ W = asse x
]


def carta():
    f = QFrame()
    f.setObjectName("carta")
    return f


def titolo(s):
    l = QLabel(s)
    l.setObjectName("titolo")
    return l


def nota(s):
    l = QLabel(s)
    l.setObjectName("nota")
    l.setWordWrap(True)
    return l


# --------------------------------------------------------------------------- oggetti

class Voce:
    """Un oggetto come lo scrive l'utente: nome, tipo e testo delle caselle."""
    def __init__(self, nome, tipo, testi):
        self.nome, self.tipo, self.testi = nome, tipo, [list(r) for r in testi]

    def leggi(self):
        """-> (Oggetto, None) oppure (None, messaggio d'errore)."""
        try:
            valori = sp.Matrix([[C.leggi_casella(t) for t in riga] for riga in self.testi])
        except ValueError as err:
            return None, f"{self.nome}: {err}"
        return C.Oggetto(self.nome, self.tipo, valori), None

    def anteprima(self):
        if self.tipo == "vettore":
            return f"{self.nome} = (" + ", ".join(r[0] or "0" for r in self.testi) + ")"
        return f"{self.nome}   matrice {len(self.testi)}×{len(self.testi[0])}"


class PannelloOggetti(QFrame):
    cambiato = Signal()          # valori o dimensioni modificati
    selezionato = Signal(object)  # Voce

    def __init__(self):
        super().__init__()
        self.setObjectName("carta")
        self.voci = [Voce(*p) for p in PREDEFINITI]
        lay = QVBoxLayout(self)
        lay.addWidget(titolo("Oggetti"))
        lay.addWidget(nota("Vettori e matrici con un nome. Clicca per vederli e modificarli."))
        self.lista = QListWidget()
        self.lista.setMinimumHeight(150)
        lay.addWidget(self.lista, 1)
        bott = QHBoxLayout()
        self.b_vet, self.b_mat, self.b_del = QPushButton("+ Vettore"), QPushButton("+ Matrice"), QPushButton("Elimina")
        for b in (self.b_vet, self.b_mat, self.b_del):
            bott.addWidget(b)
        lay.addLayout(bott)

        # editor dell'oggetto selezionato
        lay.addSpacing(6)
        lay.addWidget(titolo("Modifica"))
        riga_nome = QHBoxLayout()
        riga_nome.addWidget(QLabel("Nome"))
        self.nome = QLineEdit()
        self.nome.setMaxLength(6)
        riga_nome.addWidget(self.nome)
        lay.addLayout(riga_nome)
        dims = QHBoxLayout()
        self.etic_m, self.spin_m = QLabel("m ="), QSpinBox()
        self.etic_n, self.spin_n = QLabel("n ="), QSpinBox()
        for s in (self.spin_m, self.spin_n):
            s.setRange(1, 8)
        for w in (self.etic_m, self.spin_m, self.etic_n, self.spin_n):
            dims.addWidget(w)
        dims.addStretch(1)
        lay.addLayout(dims)
        self.tabella = QTableWidget()
        self.tabella.setMinimumHeight(140)
        self.tabella.horizontalHeader().setSectionResizeMode(QHeaderView.Stretch)
        self.tabella.verticalHeader().setSectionResizeMode(QHeaderView.Stretch)
        self.tabella.setEditTriggers(QAbstractItemView.AllEditTriggers)
        lay.addWidget(self.tabella, 1)
        self.errore = nota("")
        self.errore.setStyleSheet(f"color: {ROSSO};")
        lay.addWidget(self.errore)
        lay.addWidget(nota("Caselle: 2, −1/3, 0,5, sqrt(2) oppure √2, un parametro come a o 2a."))

        self.attuale: Voce | None = None
        self._aggiorna_lista()
        self.lista.currentRowChanged.connect(self._scelta)
        self.b_vet.clicked.connect(lambda: self._nuovo("vettore"))
        self.b_mat.clicked.connect(lambda: self._nuovo("matrice"))
        self.b_del.clicked.connect(self._elimina)
        self.nome.editingFinished.connect(self._rinomina)
        self.spin_m.valueChanged.connect(self._ridimensiona)
        self.spin_n.valueChanged.connect(self._ridimensiona)
        self.tabella.itemChanged.connect(self._casella)
        self.lista.setCurrentRow(0)
        self.attuale = self.voci[0]
        self._carica()

    # -- lista
    def _aggiorna_lista(self):
        riga = self.lista.currentRow()
        self.lista.blockSignals(True)
        self.lista.clear()
        for v in self.voci:
            it = QListWidgetItem(v.anteprima())
            _, err = v.leggi()
            it.setForeground(QColor(ROSSO if err else (E1 if v.tipo == "vettore" else E2)))
            self.lista.addItem(it)
        self.lista.setCurrentRow(min(max(riga, 0), len(self.voci) - 1))
        self.lista.blockSignals(False)

    def _scelta(self, i):
        if 0 <= i < len(self.voci):
            self.attuale = self.voci[i]
            self._carica()
            self.selezionato.emit(self.attuale)

    def _nome_libero(self, tipo):
        base = "uvwxyzpqrst" if tipo == "vettore" else "ABCDEFGHMNPQ"
        usati = {v.nome for v in self.voci}
        for c in base:
            if c not in usati:
                return c
        k = 1
        while f"{base[0]}{k}" in usati:
            k += 1
        return f"{base[0]}{k}"

    def _nuovo(self, tipo):
        testi = [["0"], ["0"]] if tipo == "vettore" else [["1", "0"], ["0", "1"]]
        self.voci.append(Voce(self._nome_libero(tipo), tipo, testi))
        self._aggiorna_lista()
        self.lista.setCurrentRow(len(self.voci) - 1)
        self.cambiato.emit()

    def _elimina(self):
        i = self.lista.currentRow()
        if 0 <= i < len(self.voci) and len(self.voci) > 1:
            del self.voci[i]
            self._aggiorna_lista()
            self._scelta(self.lista.currentRow())
            self.cambiato.emit()

    # -- editor
    def _carica(self):
        v = self.attuale
        self.nome.setText(v.nome)
        vett = v.tipo == "vettore"
        self.etic_m.setText("n_v =" if vett else "m =")
        self.etic_n.setVisible(not vett)
        self.spin_n.setVisible(not vett)
        for s, val in ((self.spin_m, len(v.testi)), (self.spin_n, len(v.testi[0]))):
            s.blockSignals(True); s.setValue(val); s.blockSignals(False)
        self._riempi_tabella()

    def _riempi_tabella(self):
        v = self.attuale
        self.tabella.blockSignals(True)
        if v.tipo == "vettore":   # il vettore si scrive in riga: v = (1, 1, 1, 1)
            n = len(v.testi)
            self.tabella.setRowCount(1); self.tabella.setColumnCount(n)
            self.tabella.setHorizontalHeaderLabels([f"{v.nome}{_pedice(j + 1)}" for j in range(n)])
            self.tabella.setVerticalHeaderLabels([""])
            for j in range(n):
                self.tabella.setItem(0, j, self._item(v.testi[j][0]))
        else:
            m, n = len(v.testi), len(v.testi[0])
            self.tabella.setRowCount(m); self.tabella.setColumnCount(n)
            self.tabella.setHorizontalHeaderLabels([f"col {j + 1}" for j in range(n)])
            self.tabella.setVerticalHeaderLabels([f"R{_pedice(i + 1)}" for i in range(m)])
            for i in range(m):
                for j in range(n):
                    self.tabella.setItem(i, j, self._item(v.testi[i][j]))
        self.tabella.blockSignals(False)
        self._segna_errori()

    def _item(self, testo):
        it = QTableWidgetItem(testo)
        it.setTextAlignment(Qt.AlignCenter)
        return it

    def _segna_errori(self):
        msg = ""
        for i in range(self.tabella.rowCount()):
            for j in range(self.tabella.columnCount()):
                it = self.tabella.item(i, j)
                try:
                    C.leggi_casella(it.text())
                    it.setBackground(QColor(CARTA))
                except ValueError as err:
                    it.setBackground(QColor(ROSSO_CHIARO))
                    msg = str(err)
        self.errore.setText(msg)

    def _casella(self, it):
        v = self.attuale
        if v.tipo == "vettore":
            v.testi[it.column()][0] = it.text()
        else:
            v.testi[it.row()][it.column()] = it.text()
        self._segna_errori()
        self._aggiorna_lista()
        self.cambiato.emit()
        self.selezionato.emit(v)

    def _ridimensiona(self):
        v = self.attuale
        m = self.spin_m.value()
        n = 1 if v.tipo == "vettore" else self.spin_n.value()
        vecchi = v.testi
        v.testi = [[vecchi[i][j] if i < len(vecchi) and j < len(vecchi[0]) else "0" for j in range(n)]
                   for i in range(m)]
        self._riempi_tabella()
        self._aggiorna_lista()
        self.cambiato.emit()
        self.selezionato.emit(v)

    def _rinomina(self):
        v = self.attuale
        nuovo = self.nome.text().strip()
        if nuovo == v.nome:
            return
        if not C.NOME_VALIDO.match(nuovo) or any(x.nome == nuovo for x in self.voci):
            self.errore.setText(f"Nome «{nuovo}» non valido o già usato: lettere e cifre, inizia con una lettera.")
            self.nome.setText(v.nome)
            return
        v.nome = nuovo
        self._riempi_tabella()
        self._aggiorna_lista()
        self.cambiato.emit()
        self.selezionato.emit(v)


def _pedice(n):
    return str(n).translate(str.maketrans("0123456789", "₀₁₂₃₄₅₆₇₈₉"))


# --------------------------------------------------------------------------- operazione

class SelettoreOperazione(QPushButton):
    """Bottone che mostra l'operazione scelta; al clic apre un pannello con ricerca e le operazioni
    raggruppate per argomento (una griglia di bottoni per gruppo, invece di una lista lunga)."""
    currentIndexChanged = Signal(int)
    COLONNE = 3

    def __init__(self):
        super().__init__()
        self.setObjectName("selettore")
        self.setMinimumWidth(300)
        self.setCursor(Qt.PointingHandCursor)
        self._k = None
        self._bott: list[tuple[int, QPushButton]] = []
        self._gruppi: list[tuple[QLabel, list[tuple[int, QPushButton]]]] = []
        self.pop = QFrame(self, Qt.Popup)
        self.pop.setObjectName("popup")
        pl = QVBoxLayout(self.pop)
        self.cerca = QLineEdit()
        self.cerca.setPlaceholderText("Cerca un'operazione (det, inversa, Gauss…)")
        self.cerca.textChanged.connect(self._filtra)
        self.cerca.returnPressed.connect(self._primo)
        pl.addWidget(self.cerca)
        area = QScrollArea()
        area.setWidgetResizable(True)
        corpo = QWidget()
        corpo.setObjectName("corpo")
        cl = QVBoxLayout(corpo)
        cl.setSpacing(4)
        gruppo, griglia, n = None, None, 0
        for k, op in enumerate(C.OPERAZIONI):
            if op.gruppo != gruppo:
                gruppo, n = op.gruppo, 0
                et = QLabel(gruppo.upper())
                et.setObjectName("gruppo")
                cl.addSpacing(6)
                cl.addWidget(et)
                griglia = QGridLayout()
                griglia.setSpacing(5)
                cl.addLayout(griglia)
                self._gruppi.append((et, []))
            b = QPushButton(op.nome)
            b.setObjectName("voce")
            b.setCheckable(True)
            b.setCursor(Qt.PointingHandCursor)
            b.clicked.connect(lambda _=False, k=k: self._scegli(k))
            griglia.addWidget(b, n // self.COLONNE, n % self.COLONNE)
            n += 1
            self._bott.append((k, b))
            self._gruppi[-1][1].append((k, b))
        for c in range(self.COLONNE):
            griglia.setColumnStretch(c, 1)
        cl.addStretch(1)
        area.setWidget(corpo)
        pl.addWidget(area)
        self.pop.setMinimumSize(760, 460)
        self.clicked.connect(self._apri)

    def currentData(self):
        return self._k

    def imposta(self, k):
        if k == self._k:
            return
        self._k = k
        op = C.OPERAZIONI[k]
        self.setText(f"{op.nome}   ▾")
        self.setToolTip(f"Gruppo: {op.gruppo}")
        for kk, b in self._bott:
            b.setChecked(kk == k)
        self.currentIndexChanged.emit(k)

    def imposta_per_nome(self, nome):
        for k, op in enumerate(C.OPERAZIONI):
            if op.nome == nome:
                self.imposta(k)
                return

    def _apri(self):
        self.cerca.clear()
        self.pop.move(self.mapToGlobal(self.rect().bottomLeft()))
        self.pop.show()
        self.cerca.setFocus()

    def _scegli(self, k):
        self.pop.hide()
        self.imposta(k)

    def _filtra(self, testo):
        t = testo.strip().lower()
        for et, voci in self._gruppi:
            visibili = 0
            for k, b in voci:
                ok = not t or t in C.OPERAZIONI[k].nome.lower() or t in C.OPERAZIONI[k].gruppo.lower()
                b.setVisible(ok)
                visibili += ok
            et.setVisible(visibili > 0)

    def _primo(self):
        for k, b in self._bott:
            if b.isVisible():
                self._scegli(k)
                return


class PannelloOperazione(QFrame):
    calcola = Signal()

    def __init__(self, oggetti: PannelloOggetti):
        super().__init__()
        self.setObjectName("carta")
        self.oggetti = oggetti
        lay = QHBoxLayout(self)
        lay.addWidget(titolo("Operazione"))
        self.combo = SelettoreOperazione()
        lay.addWidget(self.combo)
        self.zona = QHBoxLayout()
        lay.addLayout(self.zona)
        lay.addStretch(1)
        self.bott = QPushButton("Calcola")
        self.bott.setObjectName("primario")
        lay.addWidget(self.bott)
        self.operandi: list[QComboBox] = []
        self.scalari: list[QLineEdit] = []
        self.combo.currentIndexChanged.connect(self._costruisci)
        self.bott.clicked.connect(self.calcola.emit)
        self.combo.imposta_per_nome("prodotto scalare ⟨u, v⟩")
        self._costruisci()

    def operazione(self) -> C.Operazione | None:
        k = self.combo.currentData()
        return None if k is None else C.OPERAZIONI[k]

    def _pulisci(self):
        while self.zona.count():
            w = self.zona.takeAt(0).widget()
            if w:
                w.hide()
                w.setParent(None)
                w.deleteLater()
        self.operandi, self.scalari = [], []

    def _costruisci(self):
        op = self.operazione()
        self._pulisci()
        if op is None:
            return
        for k, tipo in enumerate(op.operandi):
            testo = op.etichette[k] if k < len(op.etichette) else (
                ("con" if k else "su") + (" il vettore" if tipo == "vettore" else " la matrice"))
            self.zona.addWidget(QLabel(testo))
            cb = QComboBox()
            cb.setMinimumWidth(60)
            self.operandi.append(cb)
            self.zona.addWidget(cb)
        for nome in op.scalari:
            self.zona.addWidget(QLabel(f"{nome} ="))
            e = QLineEdit({"k": "2", "α": "2", "β": "1", "θ": "pi/2", "q": "x^2 + 4xy + y^2",
                           "q(x,y)": "3x^2 + 2xy + 3y^2 + 2x + 6y + 1",
                           "q(x,y,z)": "x^2 + 2xy + y^2 - 2z^2 - 2x + 4y + 6z + 1"}.get(nome, "1"))
            lungo = nome.startswith("q")
            e.setMaximumWidth(380 if lungo else 70)
            e.setMinimumWidth(260 if lungo else 0)
            e.returnPressed.connect(self.calcola.emit)
            self.scalari.append(e)
            self.zona.addWidget(e)
        self.aggiorna_operandi()

    def aggiorna_operandi(self):
        op = self.operazione()
        if op is None:
            return
        usati = []
        for cb, tipo in zip(self.operandi, op.operandi):
            scelto = cb.currentText()
            nomi = [v.nome for v in self.oggetti.voci if v.tipo == tipo]
            cb.blockSignals(True)
            cb.clear()
            cb.addItems(nomi)
            if scelto in nomi:
                cb.setCurrentText(scelto)
            else:   # proposta: oggetti diversi per operandi diversi
                libero = [x for x in nomi if x not in usati]
                if libero:
                    cb.setCurrentText(libero[0])
            usati.append(cb.currentText())
            cb.blockSignals(False)


# --------------------------------------------------------------------------- lavagna

class Lavoratore(QObject):
    """Esegue calcoli e disegni dei passaggi in un processo separato, così la finestra e l'animazione
    restano fluide (sympy e il parser delle formule di matplotlib possono impiegare secondi).
    Vale solo l'ultima richiesta: i risultati di richieste superate vengono scartati.
    Con STUDIO_SINCRONO=1 (test) o se il processo non parte, lavora nella finestra stessa."""

    def __init__(self, parent=None):
        super().__init__(parent)
        self._pool = None
        if not os.environ.get("STUDIO_SINCRONO"):
            try:
                scr = QApplication.primaryScreen()
                scala = scr.devicePixelRatio() if scr else 1.0
                self._pool = ProcessPoolExecutor(1, mp_context=mp.get_context("spawn"),
                                                 initializer=lavagna.riscalda, initargs=(scala, True))
            except Exception:   # noqa: BLE001
                self._pool = None
        self._gen = 0
        self._in_corso = []         # (generazione, future, callback)
        self._timer = QTimer(self)
        self._timer.setInterval(15)
        self._timer.timeout.connect(self._controlla)

    @property
    def occupato(self):
        return bool(self._in_corso)

    def esegui(self, fn, args, callback, subito=False):
        self._gen += 1
        if self._pool is None or subito:
            callback(fn(*args))
            return
        try:
            fut = self._pool.submit(fn, *args)
        except Exception:   # noqa: BLE001  processo morto: si lavora qui
            self._pool = None
            callback(fn(*args))
            return
        self._in_corso.append((self._gen, fut, callback, fn, args))
        self._timer.start()

    def _controlla(self):
        rimasti = []
        for g, fut, cb, fn, args in self._in_corso:
            if not fut.done():
                rimasti.append((g, fut, cb, fn, args))
                continue
            if g != self._gen:
                continue                       # richiesta superata
            try:
                ris = fut.result()
            except Exception:   # noqa: BLE001
                self._pool = None
                ris = fn(*args)
            cb(ris)
        self._in_corso = rimasti
        if not rimasti:
            self._timer.stop()

    def chiudi(self):
        if self._pool:
            self._pool.shutdown(wait=False, cancel_futures=True)


class Lavagna(QScrollArea):
    """Mostra l'immagine dei passaggi; quando cambia la larghezza la fa ridisegnare dal Lavoratore."""

    def __init__(self, lavoratore: Lavoratore):
        super().__init__()
        self.lav = lavoratore
        self.setWidgetResizable(True)
        self.etic = QLabel()
        self.etic.setAlignment(Qt.AlignTop | Qt.AlignLeft)
        self.etic.setStyleSheet(f"background: {CARTA};")
        self.setWidget(self.etic)
        self.righe = []
        self._fatto = None            # (id delle righe, larghezza, scala) dell'immagine mostrata
        # durante il ridimensionamento ridisegno solo quando l'utente si ferma per 120 ms
        self._attesa = QTimer(self)
        self._attesa.setSingleShot(True)
        self._attesa.setInterval(120)
        self._attesa.timeout.connect(self._ridisegna)

    def misure(self):
        return max(300, self.viewport().width() - 4), self.devicePixelRatioF()

    def in_attesa(self):
        self.etic.setEnabled(False)       # il disegno vecchio diventa grigio finché arriva il nuovo

    def metti(self, righe, immagine, larg, scala):
        self.righe = righe
        buf, w, h = immagine
        img = QImage(buf, w, h, QImage.Format_RGBA8888).copy()
        pm = QPixmap.fromImage(img)
        pm.setDevicePixelRatio(scala)
        self.etic.setPixmap(pm)
        self.etic.setEnabled(True)
        self._fatto = (id(righe), larg, scala)
        if (larg, scala) != self.misure():
            self._attesa.start()

    def resizeEvent(self, ev):
        super().resizeEvent(ev)
        self._attesa.start()

    def _ridisegna(self):
        if not self.righe or self.lav.occupato:
            if self.lav.occupato:
                self._attesa.start()
            return
        larg, scala = self.misure()
        if (id(self.righe), larg, scala) == self._fatto:
            return
        righe = self.righe
        self.lav.esegui(lavagna.disegna, (righe, larg, scala),
                        lambda img: self.metti(righe, img, larg, scala))


# --------------------------------------------------------------------------- finestra

class Finestra(QMainWindow):
    def __init__(self):
        super().__init__()
        self.setWindowTitle("GAL • Studio di vettori e matrici")
        self.resize(1400, 860)
        self.oggetti = PannelloOggetti()
        self.oggetti.setMinimumWidth(300)
        self.oggetti.setMaximumWidth(380)
        self.op = PannelloOperazione(self.oggetti)
        self.grafico = Grafico()
        self.lavoratore = Lavoratore(self)
        self.lavagna = Lavagna(self.lavoratore)

        g = carta(); gl = QVBoxLayout(g); gl.addWidget(titolo("Grafico")); gl.addWidget(self.grafico, 1)
        p = carta(); pl = QVBoxLayout(p)
        testa = QHBoxLayout(); testa.addWidget(titolo("Passaggi")); testa.addStretch(1)
        self.b_esporta = QPushButton("Esporta PDF/PNG")
        self.b_esporta.setToolTip("Salva grafico e passaggi in un PDF o in un'immagine PNG")
        self.b_esporta.clicked.connect(self._esporta)
        testa.addWidget(self.b_esporta)
        pl.addLayout(testa); pl.addWidget(self.lavagna, 1)
        split = QSplitter(Qt.Horizontal)
        split.addWidget(g); split.addWidget(p)
        split.setSizes([560, 520])

        centro = QWidget()
        cl = QVBoxLayout(centro)
        cl.setContentsMargins(0, 0, 0, 0)
        cl.addWidget(self.op)
        cl.addWidget(split, 1)
        radice = QWidget()
        rl = QHBoxLayout(radice)
        rl.addWidget(self.oggetti)
        rl.addWidget(centro, 1)
        self.setCentralWidget(radice)

        self.modo = "oggetto"
        self.oggetti.selezionato.connect(self._vedi_oggetto)
        self.oggetti.cambiato.connect(self._oggetti_cambiati)
        self.op.calcola.connect(self._calcola)
        self.op.combo.currentIndexChanged.connect(lambda _: self._calcola())
        self._calcola()

    def _oggetti_cambiati(self):
        self.op.aggiorna_operandi()

    def _vedi_oggetto(self, voce):
        self.modo = "oggetto"
        o, err = voce.leggi()
        if err:
            return self._errore(voce.nome, err, "Casella non valida")
        self._richiedi(("oggetto", o))

    def _calcola(self):
        op = self.op.operazione()
        if op is None:
            return
        self.modo = "operazione"
        oggetti, scalari = [], []
        for cb in self.op.operandi:
            voce = next((v for v in self.oggetti.voci if v.nome == cb.currentText()), None)
            if voce is None:
                return self._errore(op.nome, "Manca un oggetto del tipo giusto: aggiungilo a sinistra.")
            o, err = voce.leggi()
            if err:
                return self._errore(op.nome, err)
            oggetti.append(o)
        for nome, e in zip(op.scalari, self.op.scalari):
            try:
                scalari.append(C.leggi_casella(e.text()))
            except ValueError as err:
                return self._errore(op.nome, f"{nome}: {err}")
        self._richiedi(("operazione", (C.OPERAZIONI.index(op), oggetti, scalari)))

    def _richiedi(self, richiesta):
        """Calcolo e passaggi nel processo separato; il primo (all'avvio) subito, per avere già qualcosa."""
        larg, scala = self.lavagna.misure()
        self.lavagna.in_attesa()
        primo = self.lavagna._fatto is None
        self.lavoratore.esegui(lavagna.lavoro, (richiesta, larg, scala),
                               lambda ris: self._arrivato(ris, larg, scala), subito=primo)

    def _arrivato(self, ris, larg, scala):
        r, img = ris
        self.lavagna.metti(r.righe, img, larg, scala)
        self.grafico.mostra(r.scena, "Nessun disegno qui: l'operazione non ha una figura, "
                                     "oppure ci sono parametri o più di 3 dimensioni.")

    def _errore(self, nome, msg, titolo_err="Operazione non possibile"):
        r = C.Risultato(nome)
        r.titolo_sezione(titolo_err, ROSSO)
        r.testo(msg, ROSSO)
        larg, scala = self.lavagna.misure()
        self.lavoratore.esegui(lavagna.disegna, (r.righe, larg, scala),
                               lambda img: self._arrivato((r, img), larg, scala))

    def _esporta(self, percorso=None):
        """Salva il grafico (fermo a t = 1) e i passaggi in un PDF (A4, più pagine se serve) o in un PNG."""
        if percorso is None:
            percorso, _ = QFileDialog.getSaveFileName(self, "Esporta grafico e passaggi",
                                                      str(Path.home() / "gal_passaggi.pdf"),
                                                      "PDF (*.pdf);;Immagine PNG (*.png)")
        if not percorso:
            return False
        lav = self.lavagna.etic.pixmap()
        if lav is None or lav.isNull():
            return False
        if self.grafico.scena is not None:
            self.grafico.timer.stop()
            self.grafico._disegna(1.0)
            self.grafico.canvas.draw()
        graf = self.grafico.canvas.grab().toImage()
        lav_img = lav.toImage()
        if percorso.lower().endswith(".png"):
            larg = max(graf.width(), lav_img.width())
            img = QImage(larg, graf.height() + lav_img.height(), QImage.Format_RGB32)
            img.fill(QColor(CARTA))
            pt = QPainter(img)
            pt.drawImage(0, 0, graf)
            pt.drawImage(0, graf.height(), lav_img)
            pt.end()
            return img.save(percorso)
        if not percorso.lower().endswith(".pdf"):
            percorso += ".pdf"
        pdf = QPdfWriter(percorso)
        pdf.setPageSize(QPageSize(QPageSize.A4))
        pdf.setResolution(150)
        pdf.setTitle("GAL • passaggi")
        pt = QPainter(pdf)
        W = pdf.width()
        H = pdf.height()
        # pagina 1: il grafico in alto
        g = graf.scaledToWidth(int(W * 0.7), Qt.SmoothTransformation)
        pt.drawImage(int((W - g.width()) / 2), 0, g)
        y = g.height() + 20
        # poi i passaggi, tagliati a strisce alte quanto lo spazio rimasto
        scala = W / lav_img.width()
        sorgente_y = 0
        while sorgente_y < lav_img.height():
            spazio = int((H - y) / scala)
            pezzo = lav_img.copy(0, sorgente_y, lav_img.width(), min(spazio, lav_img.height() - sorgente_y))
            pt.drawImage(0, y, pezzo.scaledToWidth(W, Qt.SmoothTransformation))
            sorgente_y += spazio
            if sorgente_y < lav_img.height():
                pdf.newPage()
                y = 0
        pt.end()
        return True

    def closeEvent(self, ev):
        self.lavoratore.chiudi()
        super().closeEvent(ev)


def tema_chiaro(app: QApplication):
    app.setStyle(QStyleFactory.create("Fusion"))
    pal = QPalette()
    for ruolo, col in ((QPalette.Window, SFONDO), (QPalette.Base, CARTA), (QPalette.Text, TESTO),
                       (QPalette.WindowText, TESTO), (QPalette.Button, SFONDO), (QPalette.ButtonText, TESTO),
                       (QPalette.Highlight, VERDE), (QPalette.HighlightedText, "#ffffff"),
                       (QPalette.ToolTipBase, CARTA), (QPalette.ToolTipText, TESTO)):
        pal.setColor(ruolo, QColor(col))
    app.setPalette(pal)
    app.setFont(QFont("DejaVu Sans", 10))
    app.setStyleSheet(QSS)
