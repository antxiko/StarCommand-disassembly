"""Lo que el reensamblado no puede cazar. Sin numpy ni PIL ni BIOS: solo la ROM y el listado."""
import hashlib
import os
import re
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import basic as B  # noqa: E402
import listado as L  # noqa: E402


def lee(*r):
    with open(os.path.join(RAIZ, *r), encoding="utf-8") as f:
        return f.read()


with open(os.path.join(RAIZ, "starcommand.rom"), "rb") as _f:
    ROM = _f.read()
LS, FIN = B.lineas(B.leido())
TEXTO = {n: B.texto(b) for _, n, b in LS}


class Listado(unittest.TestCase):
    def test_la_rom(self):
        self.assertEqual(hashlib.sha1(ROM).hexdigest(), "225894da7e3afabf33abf05e519e1f6bcac77a21")
        self.assertEqual((ROM[:4], ROM[8] | ROM[9] << 8), (b"AB\0\0", 0x8012))
        self.assertEqual((ROM[0x10] | ROM[0x11] << 8, ROM[0x3FF0:0x3FF9]), (0xBFF0, b"ASCII-MSX"))

    def test_360_lineas(self):
        self.assertEqual((len(LS), LS[0][0], FIN), (360, 0x8013, 0xBECA))

    def test_el_texto_da_los_mismos_bytes(self):
        t = B.programa(lee("src", "starcommand.bas"))
        self.assertEqual((len(t), t), (16057, B.leido()[:len(t)]))

    def test_todas_las_lineas_explicadas(self):
        self.assertEqual([n for n in TEXTO if n not in L.notas()[2]], [])

    def test_ni_un_byte_sin_explicar(self):
        a = 0x8000
        for x, y in re.findall(r"^D 0x([0-9A-F]{4}) 0x([0-9A-F]{4})", lee("src", "starcommand.notes"), re.M):
            self.assertEqual(int(x, 16), a)
            a = int(y, 16)
        self.assertEqual(a, 0xC000)

    def test_los_numeros_de_ocho_bytes(self):
        self.assertIn("3.141592#", TEXTO[25000])

    def test_la_letra_cambiada(self):
        self.assertTrue(TEXTO[2560].startswith("TM=FNR(8):TM=FNR(8):"))

    def test_las_seis_entradas(self):
        """Que sprite quita cada una."""
        r = {}
        for n in range(22993, 22999):
            s = 0
            for k in range(n, 22999):
                s += int(re.search(r"SN([+-]\d)", TEXTO[k])[1])
            r[n] = s
        self.assertEqual(list(r.values()), [3, 4, 5, 6, 7, 8])


if __name__ == "__main__":
    unittest.main()
