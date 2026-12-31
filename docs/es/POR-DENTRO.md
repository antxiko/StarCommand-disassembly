# Por dentro

| | |
|---|---|
| Bytes explicados | 16.384, el 100 % |
| Líneas de BASIC | 360, todas explicadas |
| Bytes de programa | 16.057 |
| Todo lo demás | 327 bytes |
| Rutinas con nombre | 77 |
| sha1 del volcado | `225894da7e3afabf33abf05e519e1f6bcac77a21` |

El juego entero es un programa en MSX BASIC, sin código máquina, y llena el cartucho hasta el final. El programa en texto está en `src/starcommand.bas`, y vuelto a convertir da los mismos bytes. Las notas van a veces por grupos: una para varias líneas seguidas.

## La galaxia, en un número

Cada cuadrante es **un solo número de tres cifras**: 307 son tres Klimzon, ninguna base y siete estrellas. Si aún no lo has visto, lleva 10.000 más. Los sitios dentro del cuadrante no se guardan: se sortean cada vez que entras.

## El combate

`una_casilla` (0xB3E3, línea 30000) mira **una casilla por vuelta**. Si hay un Klimzon, dispara. Al acabar las 64 empieza otra vez, y se resta una décima de tiempo. Cuantas más vueltas, más tiros.

La palanca se mira aparte, con el reloj, cinco veces por segundo.

## El reloj del rumbo

Se calcula una sola vez, al empezar: treinta y dos direcciones, de 11,25 en 11,25 grados.

## Si algo falla

La línea 4 manda cualquier error a la 48000, que vuelve al puente de mando sin decir nada.

## Los dibujos

![los sprites](../imagenes/sprites.png)

*La Enterprise, la marca de la orden, los dos pasos del torpedo, la base y el Klimzon. En el combate, los Klimzon se dibujan con DRAW.*

## Qué se ha comprobado

- Una partida ganada y otra perdida, enteras, con el teclado en nuestro emulador.
- No hemos jugado con joystick, ni con más de treinta Klimzon.
- No está probado en un MSX de verdad.
