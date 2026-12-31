# Secretos y fallos

## Una letra cambiada

De vez en cuando llegan refuerzos de otro cuadrante, elegido a suertes. Pero la línea 2560 dice esto:

```
2560 TM=FNR(8):TM=FNR(8):IFTM=XXANDRM=YYTHEN2560 ...
```

Sortea **la fila dos veces** y la columna ninguna: el segundo `TM` debía ser `RM`. La columna es la que hubiera quedado de antes.

## Los Klimzon también se dan entre ellos

Sus torpedos van en línea recta hacia donde estabas. Si en el camino hay otro Klimzon, le quitan 700, igual que a ti. Y si hay una estrella o una base, la destruyen.

## Seis rutinas en ocho líneas

Para quitar un sprite de la pantalla no hay una rutina con un número, sino seis entradas a la misma, una debajo de otra:

```
22993 SN=SN-1
22994 SN=SN-1
22995 SN=SN-1
22996 SN=SN-1
22997 SN=SN-1
22998 SN=SN+8
22999 PUTSPRITESN,(0,199):SN=0:RETURN
```

Según por dónde se entre, resta más o menos veces, y sale un sprite u otro.

## La lista de averías no se avería

Cuando algo se estropea se sortea entre los ocho aparatos, pero si toca el quinto, la propia lista, le endosa la avería a **la computadora**, que así falla el triple que los demás.

## Lo que queda detrás

Al final hay seis sprites y, detrás, trozos repetidos de los mismos dibujos. La línea 2040 hace lo mismo que la 1980 y no llega nadie a ella.

## El mismo autor

H. Godai firma también [Pairs](https://antxiko.github.io/Pairs-disassembly/es/) y la música de [Scope On](https://antxiko.github.io/ScopeOn-disassembly/es/), del mismo año.
