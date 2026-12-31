"""El cartucho ejecutado. Hace falta la BIOS de un MSX1 japones (variable MSX_BIOS)."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import partida as J  # noqa: E402


class Juego(unittest.TestCase):
    def test_un_salto_cuesta_lo_que_dicen_las_cuentas(self):
        p = J.Partida(antes=31)
        self.assertEqual((p.v("KL"), p.v("BA"), p.v("M"), p.v("I")), (30, 3, 430, 20))
        self.assertAlmostEqual(p.v("W"), 37.5, places=0)
        i, j = p.cerca(lambda k, b, s: not k)[0][1:]
        _, t = p.rumbo_a_cuadrante(i, j)
        antes = p.v("E") + p.v("E1")
        p.salta(i, j)
        p.espera_orden()
        self.assertEqual((p.v("XX"), p.v("YY")), (i, j))
        self.assertAlmostEqual(antes - p.v("E") - p.v("E1"), 128 * t, delta=1)

    def test_un_combate(self):
        p = J.Partida(antes=31)
        while p.v("V") < 1:
            p.salta(*p.cerca(lambda k, b, s: k)[0][1:])
            p.espera_orden()
        habia, aqui = p.v("KL"), p.v("V")
        p.orden(2)
        p.anda(60)
        self.assertEqual(p.combate(), "puente")
        self.assertLessEqual(p.v("KL"), habia - 1)
        self.assertGreater(aqui, 0)


if __name__ == "__main__":
    unittest.main()
