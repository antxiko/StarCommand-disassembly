# Star Command - desensamblado comentado

*(Also [in English](README.md).)*

El desensamblado comentado de **Star Command** (ASCII, 1983) para MSX, un cartucho de 16 KB.

- **100 %** del binario explicado: 16.057 bytes de programa y 327 de datos con nombre; ni un byte sin asignar.
- Las **360 líneas de BASIC** explicadas, 77 rutinas con nombre.
- El listado reensambla en el volcado **byte a byte** (`make verify`).
- El juego entero es BASIC. En texto, en `src/starcommand.bas`.
- Las cuentas de cada orden y cómo ganar: [CÓMO JUGARLO](docs/es/COMO-JUGARLO.md).
- Cada imagen y cada sonido sale de leer la ROM o de ejecutarla en un MSX emulado por nosotros.

La web: <https://antxiko.github.io/StarCommand-disassembly/es/>
(en inglés: <https://antxiko.github.io/StarCommand-disassembly/>).

## Rehacerlo

La imagen del original no se distribuye. Pon la tuya en la raíz como `starcommand.rom` (sha1 `225894da...`) y ejecuta `make`. Los detalles están en [POR DENTRO](docs/es/POR-DENTRO.md).

## Legal

El juego es de sus titulares. La licencia de `LICENSE` cubre solo las herramientas, los comentarios, el análisis y la documentación. Lee [AVISO-LEGAL.md](AVISO-LEGAL.md).
