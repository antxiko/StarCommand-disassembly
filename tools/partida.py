#!/usr/bin/env python3
"""Jugar una partida, solo con el teclado.

    p = Partida(klimzon=30)   pasa la presentacion y dice cuantos quiere
    p.juega()                 hasta ganar o perder; devuelve "gana" o "pierde"

El piloto hace trampas en una cosa: lee en la memoria en que cuadrantes hay Klimzon y bases, sin gastar tiempo con el sensor largo. Los rumbos
los calcula con las mismas cuentas que el programa, probando los 360 grados.
"""
import math
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from maquina import Maquina  # noqa: E402

ORDENES = (620, 629)


class Partida:
    def __init__(self, klimzon=30, m=None, antes=0):
        m = self.m = m or Maquina()
        self.mira = lambda: None
        self.diario = []
        self.linea(45114, 45118, 9000)
        self.anda(20 + antes)
        self.aprieta("espacio", 30, 9040)
        self.linea(9020, 9040)
        self.numero(klimzon)
        self.linea(*ORDENES)

    def anda(self, n):
        for _ in range(n):
            self.m.cuadros(1)
            self.mira()

    def linea(self, a, b, tope=9000):
        for _ in range(tope):
            if a <= self.m.linea() <= b:
                return
            self.anda(1)
        raise AssertionError("esperando la linea %d, en la %d" % (a, self.m.linea()))

    def aprieta(self, tecla, a, b):
        self.m.pulsa(tecla)
        self.linea(a, b)
        self.m.pulsa()

    def v(self, n, *i):
        for _ in range(20):                                              # el BASIC puede estar moviendo las variables
            try:
                return self.m.lista(n, *i) if i else self.m.valor(n)
            except KeyError:
                self.anda(1)
        raise KeyError(n)

    def numero(self, n):
        """Teclear un numero en la 9000 y RETURN."""
        for c in str(n):
            self.linea(9020, 9040)
            self.anda(6)
            self.m.pulsa(c)
            self.anda(7)
            self.m.pulsa()
            self.anda(8)
        self.m.pulsa("intro")
        for _ in range(200):
            self.anda(1)
            if not 9019 <= self.m.linea() <= 9040:
                break
        self.m.pulsa()
        self.anda(4)

    def orden(self, c):
        """Elegir una de las ocho ordenes en el puente."""
        for _ in range(8):
            self.espera_orden()
            self.m.pulsa(str(c))
            self.anda(8)
            self.m.pulsa()
            self.anda(20)
            if self.v("C") == c:
                break
        self.m.pulsa("intro")
        self.anda(12)
        self.m.pulsa()

    def espera_orden(self, tope=6000):
        """Hasta que el puente pregunte, o empiece un combate, o se acabe."""
        n = 0
        for _ in range(tope):
            l = self.m.linea()
            n = n + 1 if ORDENES[0] <= l <= ORDENES[1] else 0
            if n > 6:
                return "puente"
            if 21000 <= l <= 21050:
                return "combate"
            if 3120 <= l <= 3400:
                return "fin"
            self.anda(1)
        raise AssertionError("no pregunta: linea %d" % self.m.linea())

    # ------------------------------------------------------------ las cuentas del programa
    @staticmethod
    def paso(o):
        return math.sin(o * 3.1416 / 180), math.cos(o * 3.1416 / 180)

    def rumbo_a_cuadrante(self, tx, ty):
        """Las lineas 1220 y 1230."""
        x0, y0, r = int(self.v("XX")), int(self.v("YY")), None
        for t in range(1, 9):
            for o in range(0, 360, 5):
                a, b = self.paso(o)
                if (int(x0 - b * t + 7.5) % 8 + 1, int(y0 + a * t + 7.5) % 8 + 1) == (tx, ty):
                    return o, t
        return r

    def rumbo_a_casilla(self, tx, ty):
        """Las lineas 820 a 870: sin chocar antes con una estrella."""
        x0, y0 = self.v("X"), self.v("Y")
        s = {(i, j): self.v("S", i, j) for i in range(1, 9) for j in range(1, 9)}
        s[int(x0 + .5), int(y0 + .5)] = 0
        for o in range(0, 360, 1):
            a, b = self.paso(o)
            x, y = x0, y0
            for t in range(1, 13):
                x, y = x - b, y + a
                if not (.5 <= x <= 8.4 and .5 <= y <= 8.4):
                    break
                c = int(x + .5), int(y + .5)
                if c == (tx, ty):
                    return o, t
                if s[c]:
                    break
        return None

    # ------------------------------------------------------------ jugar
    def cuadrante(self, i, j):
        n = int(self.v("L", i, j)) % 10000
        return n // 100, n // 10 % 10, n % 10

    def cerca(self, f):
        x, y = int(self.v("XX")), int(self.v("YY"))
        r = []
        for i in range(1, 9):
            for j in range(1, 9):
                if (i, j) != (x, y) and f(*self.cuadrante(i, j)):
                    dx, dy = min((i - x) % 8, (x - i) % 8), min((j - y) % 8, (y - j) % 8)
                    r.append((math.hypot(dx, dy), i, j))
        return sorted(r)

    def salta(self, i, j):
        o, t = self.rumbo_a_cuadrante(i, j)
        self.orden(7)
        self.linea(9000, 9040, 900)
        self.numero(o)
        self.linea(9000, 9040, 900)
        self.numero(t)
        self.linea(9000, 9040, 900)
        self.numero(1)

    def atraca(self):
        b = [(i, j) for i in range(1, 9) for j in range(1, 9) if self.v("S", i, j) == 3]
        r = self.rumbo_a_casilla(*b[0]) if b else None
        if not r:
            return False
        self.orden(6)
        self.linea(9000, 9040, 900)
        self.numero(r[0])
        self.linea(9000, 9040, 900)
        self.numero(r[1])
        return True

    def bebe_de_una_estrella(self, tiempo):
        """La computadora, cuarta opcion."""
        self.orden(8)
        self.linea(9000, 9040, 900)
        self.numero(4)
        self.linea(9000, 9040, 900)
        self.numero(tiempo)

    def enemigos(self):
        return [(self.v("S", i, j), i, j) for i in range(1, 9) for j in range(1, 9) if self.v("S", i, j) > 6]

    def combate(self, tope=60):
        """Con el faser, la fuerza justa para acabar con todos a la vez; si no llega, la que haya."""
        m = self.m
        for _ in range(tope):
            q = self.espera_combate()
            if q != "combate":
                return q
            k = self.enemigos()
            if not k:
                self.anda(10)
                continue
            fc = 2 if self.v("Q", 2) >= self.v("W") and self.v("E") > 400 else 1
            if self.v("FC") != fc:
                m.pulsa("arriba" if fc < self.v("FC") else "abajo")
                self.anda(14)
                m.pulsa()
                self.anda(6)
                continue
            if fc == 2:
                hace = min(self.v("E") - 200, len(k) * max(k)[0] + 150)
                m.pulsa("derecha")
                for _ in range(1500):
                    self.anda(1)
                    if self.v("P") >= hace or not self.en_combate():
                        break
                m.pulsa()
            else:
                self.apunta(k)
            self.dispara()
        return "combate"

    def apunta(self, k):
        x, y = self.v("X"), self.v("Y")
        mejor = min(((abs((math.degrees(math.atan2(j - y, x - i)) / 11.25 + .5) % 1 - .5), i, j) for _, i, j in k))
        g = round(math.degrees(math.atan2(mejor[2] - y, x - mejor[1])) / 11.25) * 11.25 % 360
        for _ in range(80):
            d = (g - self.v("FC", 1)) % 360
            if d < 1 or d > 359 or not self.en_combate():
                break
            self.m.pulsa("derecha" if d <= 180 else "izquierda")
            self.anda(3)
        self.m.pulsa()

    def en_combate(self):
        return self.m.linea() >= 20000 or 2250 <= self.m.linea() <= 2630 or 3000 <= self.m.linea() <= 4010 or 2910 <= self.m.linea() <= 2980

    def dispara(self):
        self.m.pulsa("espacio")
        self.anda(14)
        self.m.pulsa()
        self.anda(40)

    def espera_combate(self, tope=6000):
        n = 0
        for _ in range(tope):
            l = self.m.linea()
            if l in (21010, 21020, 21045, 30100, 30110, 2250, 2550):
                n += 1
                if n > 3:
                    return "combate"
            if ORDENES[0] <= l <= ORDENES[1]:
                return "puente"
            if 3120 <= l <= 3400 and l not in (3810, 3830):
                return "fin"
            self.anda(1)
        raise AssertionError("combate: linea %d" % self.m.linea())

    def foto(self, que):
        v = self.v
        self.diario.append((que, int(v("KL")), int(v("E")), int(v("E1")), round(v("W"), 1), int(v("M")), int(v("BA")), int(v("I"))))
        return self.diario[-1]

    def juega(self, tope=200, dice=None):
        for _ in range(tope):
            q = self.espera_orden()
            if q == "fin" or self.v("KL") < 1:
                break
            if q == "combate" or self.v("V") > 0:
                if q == "puente":
                    self.orden(2 if self.v("Q", 2) >= self.v("W") else 1)
                    self.anda(60)
                q = self.combate()
                que = "combate"
            else:
                aqui = self.cuadrante(int(self.v("XX")), int(self.v("YY")))
                bases = self.cerca(lambda k, b, s: b)
                pobre = self.v("E") + self.v("E1") < 8500
                if pobre and self.v("H1") > 0 and self.v("Q", 6) >= self.v("W") and self.atraca():
                    que = "atraca"
                elif self.v("E") + self.v("E1") < (6500 if not bases else 3000) and self.v("H") >= 4 and self.v("W") > 9 and self.v("Q", 8) >= self.v("W"):
                    self.bebe_de_una_estrella(4)
                    que = "energia de las estrellas"
                else:
                    metas = bases if pobre and bases else self.cerca(lambda k, b, s: k)
                    self.salta(*metas[0][1:])
                    que = "salta a %d,%d" % metas[0][1:]
            f = self.foto(que)
            if dice:
                dice(f)
        self.linea(3120, 3400)
        return "gana" if self.v("KL") < 1 else "pierde"
