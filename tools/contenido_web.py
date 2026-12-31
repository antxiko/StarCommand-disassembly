#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Star Command'
EDITOR = 'ASCII'
ANIO = 1983
REPOSITORIO = 'https://github.com/antxiko/StarCommand-disassembly'
SHA1 = '225894da7e3afabf33abf05e519e1f6bcac77a21'
TAM = 16384
CODIGO = 16057
DATOS = 327
RUTINAS = 77
INSTRUCCIONES = 360
COMENTARIOS = 360


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Star Command</em> es un juego de ASCII de 1983 para MSX. Todos los derechos sobre el juego siguen siendo de sus '
       'titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del original no se '
       'distribuye.',
 'en': '<em>Star Command</em> is a 1983 ASCII game for the MSX. All rights in the game remain with their holders. This is '
       'preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Star Command - desensamblado comentado',
        'claim': 'La Enterprise contra los <b>Klimzon</b>, en BASIC: ocho por ocho cuadrantes, ocho &oacute;rdenes y el tiempo '
                 'corriendo. Con <b>todas las cuentas</b> del programa y una partida ganada con ellas.',
        'ficha': ['<b>ASCII, 1983</b>',
                  'de <b>H. Godai</b>',
                  '<b>16 KB</b>',
                  '<b>360 l&iacute;neas de BASIC</b>',
                  'Volcado <b>225894da...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>leer la ROM</b> o de '
                 '<b>ejecutarla</b> en un emulador nuestro.'},
 'en': {'titulo': 'Star Command - commented disassembly',
        'claim': 'The Enterprise against the <b>Klimzons</b>, in BASIC: eight by eight quadrants, eight orders and the clock '
                 'ticking. With <b>all the sums</b> in the program and a game won with them.',
        'ficha': ['<b>ASCII, 1983</b>',
                  'by <b>H. Godai</b>',
                  '<b>16 KB</b>',
                  '<b>360 lines of BASIC</b>',
                  'Dump <b>225894da...</b>'],
        'aviso': '<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>reading the ROM</b> or '
                 '<b>running it</b> on an emulator of ours.'}}

PAGINAS = [[('THE-GAME.html',
   'EL-JUEGO.html',
   'The game',
   'El juego',
   'the bridge, the orders and the fight',
   'el puente, las &oacute;rdenes y el combate'),
  ('HOW-TO-PLAY-IT.html',
   'COMO-JUGARLO.html',
   'How to play it',
   'C&oacute;mo jugarlo',
   'the sums, and a game won',
   'las cuentas, y una partida ganada'),
  ('THE-SOUND.html', 'EL-SONIDO.html', 'The sound', 'El sonido', 'six, in MP3', 'seis, en MP3')],
 [('SECRETS.html',
   'SECRETOS.html',
   'Secrets and slips',
   'Secretos y fallos',
   'a wrong letter, and a trick with GOSUB',
   'una letra cambiada, y un truco con GOSUB')],
 [('UNDER-THE-HOOD.html', 'POR-DENTRO.html', 'Under the hood', 'Por dentro', 'how it is made', 'c&oacute;mo est&aacute; hecho')]]

VIEJAS = {}

LOGOTIPO = 'sensores.png'
