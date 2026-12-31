#!/usr/bin/env python3
"""Todas las imagenes y los sonidos, de una pasada. Los dibujos salen de la ROM; lo demas, del cartucho en marcha y jugado solo con el
teclado.
Deja en work/medidas.json lo que cuenta la web.   Uso: escenas.py <carpeta de imagenes> <carpeta de sonidos>"""
import json
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import numpy as np  # noqa: E402
import partida as J  # noqa: E402
import psg_sintesis as ps  # noqa: E402
import vdp  # noqa: E402
from maquina import ROM, Maquina, imagen  # noqa: E402
from PIL import Image, ImageDraw, ImageFont  # noqa: E402

CAR = sys.argv[1] if len(sys.argv) > 1 else "work/web/img"
SON = sys.argv[2] if len(sys.argv) > 2 else "work/web/audio"
MED = {}
CPU = 3579545.0


def gif(t, nombre, corte=None, escala=1, pausa=0):
    ims, cu = [], []
    for c, ix in t:
        im = imagen(ix)
        im = im.crop(corte) if corte else im
        im = im.resize((im.width * escala, im.height * escala), Image.NEAREST) if escala > 1 else im
        if ims and ims[-1].tobytes() == im.tobytes():
            continue
        ims.append(im)
        cu.append(c)
    cu.append(t[-1][0] + 2)
    ms = [10 * max(2, round(b * 100 / 60) - round(a * 100 / 60)) for a, b in zip(cu, cu[1:])]
    ms[-1] += pausa
    p = os.path.join(CAR, nombre + ".gif")
    ims[0].save(p, save_all=True, append_images=ims[1:], duration=ms, loop=0, optimize=False, disposal=1)
    print("%-16s %4d imagenes %5.1f s %5d KB" % (nombre, len(ims), sum(ms) / 1000, os.path.getsize(p) // 1024), flush=True)


def png(m, nombre, corte=None, escala=2):
    im = imagen(m.indices())
    im = im.crop(corte) if corte else im
    im.convert("RGB").resize((im.width * escala, im.height * escala), Image.NEAREST).save(os.path.join(CAR, nombre + ".png"))


def onda(ev, ini, fin):
    """Los registros del PSG, escritos cada uno en su momento, a sonido."""
    reg, cuadros, k = [0] * 16, [], 0
    reg[7] = 0xBF
    paso = CPU / 240
    for q in range(int((fin - ini) / paso) + 1):
        c = {}
        while k < len(ev) and ev[k][0] < ini + (q + 1) * paso:
            if ev[k][1] < 16:
                c[ev[k][1]] = ev[k][2]
            k += 1
        cuadros.append(sorted(c.items()))
    return ps.sintetiza(cuadros, 240, {7: 0xB8})


def graba(m, nombre, corre):
    m.sonidos()
    a, antes = m.reloj, [(m.reloj, r, m.psg[r]) for r in range(14) if r != 13]      # como estaban los registros
    corre()
    o = onda(antes + m.sonidos(), a, m.reloj)
    ps.a_mp3(o, os.path.join(SON, nombre + ".mp3"))
    print("%-16s %5.1f s  maximo %.2f" % (nombre, len(o) / ps.MUESTREO, float(np.abs(o).max())), flush=True)


class Cinta:
    """Lo que se va viendo, de dos en dos cuadros, para un GIF."""
    def __init__(self, m=None):
        self.m, self.t = m, []

    def __call__(self):
        if self.m and (not self.t or self.m.cuadro - self.t[-1][0] >= 2):
            self.t.append((self.m.cuadro, self.m.indices()))


def sprites():
    w = Image.new("RGB", (6 * 72 + 8, 76), (0, 0, 0))
    for k, c in enumerate((15, 12, 11, 11, 4, 8)):
        a = 0x3F00 + 32 * k
        for y in range(16):
            for x in range(16):
                if ROM[a + y + 16 * (x // 8)] >> (7 - x % 8) & 1:
                    x0, y0 = 8 + 72 * k + 4 * x, 6 + 4 * y
                    w.paste(tuple(vdp.PALETA[c]), (x0, y0, x0 + 4, y0 + 4))
    w.save(os.path.join(CAR, "sprites.png"))


def portada():
    m = Maquina()
    p = J.Partida.__new__(J.Partida)
    p.m, p.mira = m, lambda: None
    p.linea(45010, 45040)
    c = Cinta(m)
    p.mira = lambda: c() if m.cuadro % 4 == 0 else None

    def corre():
        p.linea(45118, 45118, 9000)
        p.anda(200)
    graba(m, "portada", corre)
    gif(c.t, "portada")


def partida():
    """Una partida ganada, con treinta Klimzon."""
    p = J.Partida(antes=31)
    m = p.m
    v = p.v
    MED["galaxia"] = [[int(v("L", i, j)) % 10000 for j in range(1, 9)] for i in range(1, 9)]
    MED["sale"] = [int(v("XX")), int(v("YY"))]
    c = Cinta(m)
    n = [0]

    def dice(f):
        n[0] += 1
        print(f, flush=True)
        if f[0].startswith("salta") and n[0] == 1:
            png(m, "sensores")
    viejo = p.combate

    def combate():
        c.t = []
        t0 = m.cuadro
        p.mira = lambda: c() if m.cuadro % 3 == 0 and len(c.t) < 700 else None
        r = viejo()
        p.mira = lambda: None
        if "combate" not in MED.get("hechos", []) and 900 < m.cuadro - t0 < 3500:
            gif(c.t, "combate")
            MED.setdefault("hechos", []).append("combate")
        return r
    p.combate = combate
    MED["hechos"] = []
    r = p.juega(dice=dice)
    MED["partida"] = [r, p.diario]
    assert r == "gana", r
    graba(m, "gana", lambda: m.cuadros(900))
    png(m, "gana")
    del MED["hechos"]


def torpedos():
    """El combate, con torpedos y girando el reloj."""
    p = J.Partida(antes=31)
    m = p.m
    while True:
        k = p.cerca(lambda a, b, c: a)
        p.salta(*k[0][1:])
        p.espera_orden()
        if p.v("V") > 0:
            break
    p.orden(1)
    p.linea(21010, 21020, 2000)
    c = Cinta(m)
    p.mira = lambda: c() if m.cuadro % 3 == 0 else None
    for _ in range(4):
        k = p.enemigos()
        if not k or p.espera_combate() != "combate":
            break
        p.apunta(k)
        p.dispara()
        p.anda(150)
    gif(c.t, "torpedos")


def pierde():
    """En un cuadrante con cuatro o mas, sin tocar nada."""
    p = J.Partida(antes=31)
    m = p.m
    while p.v("V") < 1:
        p.salta(*(p.cerca(lambda a, b, c: a > 3) or p.cerca(lambda a, b, c: a))[0][1:])
        p.espera_orden()
    p.linea(3120, 3400, 250000)
    graba(m, "pierde", lambda: m.cuadros(900))
    png(m, "pierde")


def ruidos():
    p = J.Partida(antes=31)
    m = p.m
    while p.v("V") < 1:
        p.salta(*p.cerca(lambda a, b, c: a)[0][1:])
        p.espera_orden()
    p.orden(1)
    p.linea(21010, 21020, 2000)
    hecho = set()
    que = {3840: ("le_das", 60), 3850: ("le_das", 60), 3810: ("te_dan", 60), 3830: ("te_dan", 60), 3890: ("explosion", 90), 3880: ("explosion", 90)}
    dentro = [0]

    def mira():
        q = que.get(m.linea())
        if q and q[0] not in hecho and not dentro[0]:
            dentro[0] = 1
            hecho.add(q[0])
            graba(m, q[0], lambda: m.cuadros(q[1]))
            dentro[0] = 0
    p.mira = mira
    for _ in range(12):
        if len(hecho) == 3 or p.espera_combate() != "combate":
            break
        k = p.enemigos()
        if k:
            p.apunta(k)
            p.dispara()
            p.anda(150)
    for _ in range(200):                                                 # quieto, hasta que le den
        if len(hecho) == 3 or p.espera_combate() != "combate":
            break
        p.anda(60)
    print(hecho)


if __name__ == "__main__":
    for d in (CAR, SON):
        os.makedirs(d, exist_ok=True)
    que = sys.argv[3:] or ["sprites", "portada", "partida", "torpedos", "pierde", "ruidos"]
    if os.path.exists("work/medidas.json"):
        MED.update(json.load(open("work/medidas.json", encoding="utf-8")))
    for q in que:
        globals()[q]()
    json.dump(MED, open("work/medidas.json", "w", encoding="utf-8"), indent=1)
