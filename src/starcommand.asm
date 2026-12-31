; ==========================================================================
; Star Command - ROM de 16 KB
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ----------------------------------------------------------------------
; DATOS cabecera: "AB", sin INIT ni nada mas que la direccion del programa en
;   BASIC, 0x8012
;   0x8000..0x8010  (16 bytes)
DATA_cabecera:
	defb 041h,042h,000h,000h,000h,000h,000h,000h,012h,080h,000h,000h,000h,000h,000h,000h	; 8000  AB..............

; ----------------------------------------------------------------------
; DATOS donde_la_firma: 0xBFF0: donde esta la marca "ASCII-MSX". No lo lee
;   nadie
;   0x8010..0x8012  (2 bytes)
DATA_donde_la_firma:
	defb 0f0h,0bfh	; 8010

; ----------------------------------------------------------------------
; DATOS cero_del_basic: El cero que el BASIC exige delante del programa
;   0x8012..0x8013  (1 bytes)
DATA_cero_del_basic:
	defb 000h	; 8012

; ===== EL PROGRAMA EN BASIC: 360 lineas. En texto, src/starcommand.bas =====
; Cada linea: donde empieza la siguiente, su numero, lo que dice (partido aqui en ordenes) y un 0
;
; LAS VARIABLES
;   A    un numero al azar, un angulo o lo que se mueve de lado
;   A$   un mensaje, una melodia, o "r" si se ha abandonado
;   AD   por donde van los sprites en la ROM
;   AS#  no es una variable: es el AS de OPEN
;   B    cuantos van, o lo que se mueve de alto
;   B$   la segunda voz
;   B1   sin uso: se pone a cero
;   BA   las bases que quedan
;   BF   no es una variable: el relleno de LINE
;   C    la orden elegida
;   C$   los nombres de las ocho ordenes; y una tecla
;   C1$  un trozo de musica
;   CN%  el color del torpedo
;   D$   " DESTROYED!"
;   D1%  quien dispara: columna
;   D2%  quien dispara: linea
;   D3%  donde da el rayo: x
;   D4%  donde da el rayo: y
;   DR$  el dibujo de un Klimzon
;   DX%  que casilla ataca: linea
;   DY%  que casilla ataca: columna
;   E    la energia
;   E$   "ENTERPRISE"
;   E0   el tanto por ciento del escudo
;   E1   el escudo
;   EA   lo que se mueve la nave de alto
;   EB   lo que se mueve de lado; en el titulo, una linea
;   ER   no es una variable: es el centro de INTERVAL, que el BASIC guarda como INT, ER y VAL
;   ET   una marca de la regla
;   EX   el ancho de las letras del titulo
;   EX%  la nave en la pantalla: x
;   EY   el alto de las letras del titulo
;   EY%  la nave en la pantalla: y
;   F    para contar
;   F0   la orden que se ha confirmado
;   F3   si la nave se esta moviendo
;   FC   la orden del combate; y la tabla, hacia donde apunta cada una
;   FP   de cuanto en cuanto salta el numero que se pide
;   FT   cual de los dos dibujos del torpedo suyo
;   FX   la casilla que toca: linea
;   FY   y columna
;   G$   un trozo de musica
;   G1$  un trozo de musica
;   H    las estrellas de este cuadrante
;   H1   las bases de este cuadrante
;   I    los torpedos
;   IS   si aun no han apretado
;   JA   lo que avanza el torpedo de lado
;   JB   y de alto
;   JF%  si hay un torpedo tuyo en el aire
;   JO%  hacia donde va
;   JX   donde esta el torpedo: linea
;   JY   y columna
;   K    los Klimzon que faltan por colocar
;   KK   cuantos habia al empezar
;   KL   los Klimzon que quedan
;   KL$  "KLIMZON"
;   KM%  para contar
;   L    la galaxia: 8 x 8 cuadrantes; y un cuadrante o una columna
;   L%   un cuadrante
;   LM   el cuadrante adonde se va un Klimzon
;   LN   en que linea va la lista
;   M    la tripulacion
;   M0   los que mueren
;   MD   si se esta en combate
;   MP   sin uso: se pone a cero
;   N    donde se paran las naves de la portada
;   N%   para contar
;   O    el rumbo, en grados
;   OM%  adonde se mueve un Klimzon: linea
;   OX%  la punta de la aguja: x; y la tabla, las treinta y dos
;   OY%  la punta de la aguja: y; y la tabla
;   P    la fuerza del faser
;   P1   lo que le toca a cada Klimzon
;   P1$  la primera voz
;   P2   lo que le quita un golpe
;   P2$  la segunda voz
;   P3$  la tercera
;   PC   la palanca
;   PI   cuanto cambia el numero cada vez
;   PK   la cifra que se ha tecleado
;   PK$  la tecla
;   PM   el tope del numero que se pide
;   PM%  adonde se mueve un Klimzon: columna
;   PN   el numero que se pide
;   PS   la palanca, al pedir un numero
;   PT   para contar
;   PW   si ya se ha tecleado alguna cifra
;   PX   donde se escribe el numero: columna
;   PY   y linea
;   Q    hasta cuando dura la averia de cada aparato
;   QX   el seno de cada direccion del reloj
;   QY   y el coseno
;   R    una columna
;   R%   una columna
;   R1   una columna
;   R2   lo que dura una averia
;   RM   una columna, para un Klimzon
;   RN   hasta que numero se sortea
;   S    las 8 x 8 casillas del cuadrante; y una linea
;   S$   los seis sprites; y un texto de paso
;   S1   los Klimzon, o la fuerza de un golpe
;   S2   las bases
;   S3   las estrellas
;   SD   si el sensor corto esta averiado
;   SE   la velocidad de curvatura
;   SK   con que se juega: 0, el teclado; 1 y 2, los joysticks
;   SM   la energia del Klimzon que se mueve
;   SN   que sprite quitar
;   SO   para contar
;   ST   la palanca; y un tono que no llega a usarse
;   ST%  la palanca
;   T    para contar, una linea o una distancia
;   T$   lo que se teclea, y el tempo de una musica
;   T%   una linea
;   T1   para contar
;   T2   el aparato que se averia
;   TM   una linea, para un Klimzon
;   TS   para contar
;   UA   lo que avanza su torpedo de lado
;   UB   y de alto
;   UF%  si hay un torpedo suyo en el aire
;   US   lo que se ha tocado; y si no hay que parar la palanca
;   UX   donde esta su torpedo: linea
;   UY   y columna
;   V    los Klimzon de este cuadrante
;   VV   cuantos habia al entrar en combate
;   W    el tiempo que queda; y la tabla, la temperatura de cada aparato
;   W0   cuando vuelven a atacar los Klimzon
;   X    la casilla de la nave: linea
;   X$   un trozo del bajo
;   X0%  la casilla de antes: linea
;   XP   donde se escribe: x
;   XX   el cuadrante de la nave: linea
;   Y    la casilla de la nave: columna
;   Y$   un trozo del bajo
;   Y0%  la casilla de antes: columna
;   YP   donde se escribe: y
;   YY   el cuadrante de la nave: columna
;   Z    para contar
;   Z1   lo que queda de viaje
;   Z2   el rumbo, guardado
;   ZO   para contar

programa:

; ===== EL ARRANQUE =====
; Si algo falla, a la 48000
l4:
	defw l4_fin,4		;8013   4
	defb 092h,01ch,0e8h,003h,03ah	;8017   CLEAR1000:
	defb 0bdh,00fh,00fh,02ch,012h,02ch,012h,03ah	;801c   COLOR15,1,1:
	defb 095h,0a6h,089h,00eh,080h,0bbh,03ah	;8024   ONERRORGOTO48000:
	defb 089h,00dh,039h,080h	;802b   GOTO10
	defb 000h	;802f
l4_fin:

pide_un_numero:
; El atajo a la 9000
l5:
	defw l5_fin,5		;8030   5
	defb 089h,020h,00dh,0aah,09fh	;8034   GOTO 9000
	defb 000h	;8039
l5_fin:
; Decimales, menos lo que empiece por Z, K, F e I. Los nombres de los dos bandos, y los sprites
l10:
	defw l10_fin,10		;803a   10
	defb 0adh,041h,0f2h,05ah,03ah	;803e   DEFSNGA-Z:
	defb 0ach,05ah,02ch,04bh,02ch,046h,02ch,049h,03ah	;8043   DEFINTZ,K,F,I:
	defb 086h,04fh,058h,025h,028h,00fh,020h,029h,02ch,04fh,059h,025h,028h,00fh,020h,029h,02ch,051h,058h,028h,00fh,020h,029h,02ch	;804c   DIMOX%(32),OY%(32),QX(32),QY(32):
	defb 051h,059h,028h,00fh,020h,029h,03ah	;8064
	defb 0cch,0ebh,03ah	;806b   KEYOFF:
	defb 0c5h,011h,03ah	;806e   SCREEN0:
	defb 0a0h,00fh,027h,03ah	;8071   WIDTH39:
	defb 046h,050h,0efh,012h,03ah	;8075   FP=1:
	defb 04bh,04ch,024h,0efh,022h,04bh,04ch,049h,04dh,05ah,04fh,04eh,022h,03ah	;807a   KL$="KLIMZON":
	defb 045h,024h,0efh,022h,045h,04eh,054h,045h,052h,050h,052h,049h,053h,045h,022h,03ah	;8088   E$="ENTERPRISE":
	defb 08dh,00dh,005h,0b8h,03ah	;8098   GOSUB40200:
	defb 089h,00dh,051h,0b8h	;809d   GOTO45000
	defb 000h	;80a1
l10_fin:

; ===== UNA PARTIDA NUEVA =====
; Un numero al azar de 1 a RN, donde se pinta cada casilla y donde acaba cada barra
l30:
	defw l30_fin,30		;80a2   30
	defb 044h,058h,025h,0efh,012h,03ah	;80a6   DX%=1:
	defb 044h,059h,025h,0efh,012h,03ah	;80ac   DY%=1:
	defb 097h,0deh,052h,028h,052h,04eh,029h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,052h,04eh,029h,0f1h,012h,03ah	;80b2   DEFFNR(RN)=INT(RND(1)*RN)+1:
	defb 097h,0deh,058h,028h,058h,029h,0efh,058h,0f3h,00fh,010h,0f1h,019h,03ah	;80c9   DEFFNX(X)=X*16+8:
	defb 097h,0deh,059h,028h,059h,029h,0efh,059h,0f3h,00fh,010h,0f1h,00fh,020h,03ah	;80d7   DEFFNY(Y)=Y*16+32:
	defb 097h,0deh,045h,028h,045h,029h,0efh,045h,0f4h,01dh,042h,062h,050h,000h,0f1h,00fh,04bh	;80e6   DEFFNE(E)=E/62.5+75
	defb 000h	;80f7
l30_fin:
; "¿Cuantos Klimzon, de 30 a 300?"
l60:
	defw l60_fin,60		;80f8   60
	defb 09fh,03ah	;80fc   CLS:
	defb 0d8h,020h,014h,02ch,018h,03ah	;80fe   LOCATE 3,7:
	defb 050h,04eh,0efh,00fh,032h,03ah	;8104   PN=50:
	defb 050h,04dh,0efh,01ch,02ch,001h,03ah	;810a   PM=300:
	defb 091h,022h,020h,048h,06fh,077h,020h,04dh,061h,06eh,079h,020h,04bh,04ch,049h,04dh,05ah,04fh,04eh,053h,020h,028h,033h,030h	;8111   PRINT" How Many KLIMZONS (30-300)?";:
	defb 02dh,033h,030h,030h,029h,03fh,022h,03bh,03ah	;8129
	defb 08dh,00dh,02fh,080h,03ah	;8132   GOSUB5:
	defb 04bh,04ch,0efh,050h,04eh,03ah	;8137   KL=PN:
	defb 08bh,04bh,04ch,0f0h,00fh,01eh,0dah	;813d   IFKL<30THEN
	defb 00dh,0f7h,080h	;8144   60
	defb 03ah,0a1h,0d8h,00fh,00bh,02ch,01ah,03ah	;8147   ELSELOCATE11,9:
	defb 091h,045h,024h,0f1h,022h,020h,047h,04fh,021h,022h,03ah	;814f   PRINTE$+" GO!":
	defb 04bh,04bh,0efh,04bh,04ch	;815a   KK=KL
	defb 000h	;815f
l60_fin:
; El tiempo, 1,25 por cada uno; 430 tripulantes, el escudo al 50 % y una base por cada doce
l80:
	defw l80_fin,80		;8160   80
	defb 041h,0efh,0ffh,088h,028h,0f2h,0cbh,029h,03ah	;8164   A=RND(-TIME):
	defb 08dh,00dh,098h,0aeh,03ah	;816d   GOSUB29200:
	defb 057h,0efh,04bh,04ch,0f4h,01dh,040h,080h,000h,000h,03ah	;8172   W=KL/.8:
	defb 057h,030h,0efh,057h,0f2h,01dh,040h,030h,000h,000h,03ah	;817d   W0=W-.3:
	defb 04dh,0efh,01ch,0aeh,001h,03ah	;8188   M=430:
	defb 045h,030h,0efh,00fh,032h,03ah	;818e   E0=50:
	defb 04dh,050h,0efh,011h,03ah	;8194   MP=0:
	defb 042h,041h,0efh,0ffh,085h,028h,04bh,04ch,0f4h,00fh,00ch,029h,0f1h,012h,03ah	;8199   BA=INT(KL/12)+1:
	defb 044h,024h,0efh,022h,020h,044h,045h,053h,054h,052h,04fh,059h,045h,044h,021h,022h	;81a8   D$=" DESTROYED!"
	defb 000h	;81b8
l80_fin:
; Los ocho aparatos, sin averias, y la galaxia de 8 x 8. El 10000 quiere decir que aun no se ha visto
l110:
	defw l110_fin,110		;81b9   110
	defb 08ch,00eh,09ah,010h,03ah	;81bd   RESTORE4250:
	defb 082h,054h,0efh,012h,0d9h,019h,03ah	;81c2   FORT=1TO8:
	defb 051h,028h,054h,029h,0efh,057h,03ah	;81c9   Q(T)=W:
	defb 057h,028h,054h,029h,0efh,057h,0f2h,01dh,041h,025h,000h,000h,03ah	;81d0   W(T)=W-2.5:
	defb 087h,043h,024h,028h,054h,029h,03ah	;81dd   READC$(T):
	defb 082h,052h,0efh,012h,0d9h,019h,03ah	;81e4   FORR=1TO8:
	defb 04ch,028h,054h,02ch,052h,029h,0efh,0deh,052h,028h,019h,029h,0f1h,01ch,010h,027h,03ah	;81eb   L(T,R)=FNR(8)+10000:
	defb 083h,020h,052h,02ch,054h,03ah	;81fc   NEXT R,T:
	defb 04bh,0efh,04bh,04ch	;8202   K=KL
	defb 000h	;8206
l110_fin:
; Un sitio donde quepan de uno a cinco Klimzon sin pasar de nueve
l140:
	defw l140_fin,140		;8207   140
	defb 054h,0efh,0deh,052h,028h,019h,029h,03ah	;820b   T=FNR(8):
	defb 052h,0efh,0deh,052h,028h,019h,029h,03ah	;8213   R=FNR(8):
	defb 041h,0efh,0deh,052h,028h,016h,029h,03ah	;821b   A=FNR(5):
	defb 04ch,0efh,04ch,028h,054h,02ch,052h,029h,03ah	;8223   L=L(T,R):
	defb 08bh,0ffh,085h,028h,028h,04ch,0f2h,01ch,010h,027h,029h,0f4h,00fh,064h,029h,0f1h,041h,0eeh,01ah,020h,0dah	;822c   IFINT((L-10000)/100)+A>9 THEN
	defb 00dh,006h,082h	;8241   140
	defb 03ah,0a1h,08bh,04bh,0f0h,041h,0dah	;8244   ELSEIFK<ATHEN
	defb 041h,0efh,04bh	;824b   A=K
	defb 000h	;824e
l140_fin:
; Un sitio donde quepan de uno a cinco Klimzon sin pasar de nueve
l150:
	defw l150_fin,150		;824f   150
	defb 04ch,0efh,04ch,028h,054h,02ch,052h,029h,03ah	;8253   L=L(T,R):
	defb 08bh,0ffh,085h,028h,028h,04ch,0f2h,01ch,010h,027h,029h,0f4h,00fh,064h,029h,0f1h,041h,0eeh,01ah,020h,0dah	;825c   IFINT((L-10000)/100)+A>9 THEN
	defb 00dh,006h,082h	;8271   140
	defb 000h	;8274
l150_fin:
; Los pone, y cuando no quedan, las bases
l170:
	defw l170_fin,170		;8275   170
	defb 04ch,028h,054h,02ch,052h,029h,0efh,04ch,0f1h,041h,0f3h,00fh,064h,03ah	;8279   L(T,R)=L+A*100:
	defb 04bh,0efh,04bh,0f2h,041h,03ah	;8287   K=K-A:
	defb 08bh,04bh,0eeh,011h,0dah	;828d   IFK>0THEN
	defb 00dh,006h,082h	;8292   140
	defb 03ah,0a1h,082h,042h,0efh,012h,0d9h,042h,041h	;8295   ELSEFORB=1TOBA
	defb 000h	;829e
l170_fin:
; Una por cuadrante. Van en las decenas; las estrellas, en las unidades
l180:
	defw l180_fin,180		;829f   180
	defb 054h,0efh,0deh,052h,028h,019h,029h,03ah	;82a3   T=FNR(8):
	defb 052h,0efh,0deh,052h,028h,019h,029h,03ah	;82ab   R=FNR(8):
	defb 08bh,0ffh,094h,028h,0ffh,081h,028h,0ffh,082h,028h,0ffh,093h,028h,04ch,028h,054h,02ch,052h,029h,029h,02ch,013h,029h,02ch	;82b3   IFVAL(LEFT$(RIGHT$(STR$(L(T,R)),2),1))THEN
	defb 012h,029h,029h,0dah	;82cb
	defb 00dh,09eh,082h	;82cf   180
	defb 03ah,0a1h,04ch,028h,054h,02ch,052h,029h,0efh,04ch,028h,054h,02ch,052h,029h,0f1h,00fh,00ah,03ah	;82d2   ELSEL(T,R)=L(T,R)+10:
	defb 083h	;82e5   NEXT
	defb 000h	;82e6
l180_fin:
; Donde sale la Enterprise
l190:
	defw l190_fin,190		;82e7   190
	defb 058h,058h,0efh,0deh,052h,028h,019h,029h,03ah	;82eb   XX=FNR(8):
	defb 059h,059h,0efh,0deh,052h,028h,019h,029h,03ah	;82f4   YY=FNR(8):
	defb 058h,0efh,0deh,052h,028h,019h,029h,03ah	;82fd   X=FNR(8):
	defb 059h,0efh,0deh,052h,028h,019h,029h,03ah	;8305   Y=FNR(8):
	defb 09fh,03ah	;830d   CLS:
	defb 08dh,00dh,0beh,099h,03ah	;830f   GOSUB3052:
	defb 04ch,0efh,04ch,028h,058h,058h,02ch,059h,059h,029h,03ah	;8314   L=L(XX,YY):
	defb 08dh,00dh,0e8h,08ch,03ah	;831f   GOSUB1280:
	defb 089h,00dh,053h,08ch	;8324   GOTO1180
	defb 000h	;8328
l190_fin:

; ===== EL SENSOR CORTO =====
; La orden 4
l230:
	defw l230_fin,230		;8329   230
	defb 08dh,020h,00dh,037h,083h,03ah	;832d   GOSUB 240:
	defb 089h,00dh,02fh,085h	;8333   GOTO510
	defb 000h	;8337
l230_fin:

sensor_corto:
; El cuadrante de 8 x 8
l240:
	defw l240_fin,240		;8338   240
	defb 08bh,051h,028h,015h,029h,0f0h,057h,0dah	;833c   IFQ(4)<WTHEN
	defb 00dh,0b6h,084h	;8344   460
	defb 03ah,0a1h,053h,028h,058h,02ch,059h,029h,0efh,012h,03ah	;8347   ELSES(X,Y)=1:
	defb 0d8h,020h,014h,02ch,00fh,00eh,03ah	;8352   LOCATE 3,14:
	defb 091h,022h,031h,020h,032h,020h,033h,020h,034h,020h,035h,020h,036h,020h,037h,020h,038h,022h,03bh,03ah	;8359   PRINT"1 2 3 4 5 6 7 8";:
	defb 082h,054h,0efh,012h,0d9h,019h,03ah	;836d   FORT=1TO8:
	defb 0d8h,011h,02ch,054h,0f1h,00fh,00eh,03ah	;8374   LOCATE0,T+14:
	defb 091h,0ffh,093h,028h,054h,029h,022h,03ah,022h,03bh,0dfh,00fh,00fh,029h,022h,03ah,022h	;837c   PRINTSTR$(T)":";SPC(15)":"
	defb 000h	;838d
l240_fin:
; Lo que hay en cada casilla: 1, la nave; 2, una estrella; 3, una base; mas de 6, un Klimzon con esa energia
l280:
	defw l280_fin,280		;838e   280
	defb 082h,020h,052h,0efh,012h,0d9h,019h,03ah	;8392   FOR R=1TO8:
	defb 08bh,053h,028h,054h,02ch,052h,029h,0efh,011h,0dah	;839a   IFS(T,R)=0THEN
	defb 00dh,046h,084h	;83a4   360
	defb 03ah,0a1h,053h,0efh,053h,028h,054h,02ch,052h,029h,03ah	;83a7   ELSES=S(T,R):
	defb 0d8h,020h,052h,0f3h,013h,0f1h,012h,02ch,054h,0f1h,00fh,00eh,03ah	;83b2   LOCATE R*2+1,T+14:
	defb 08bh,053h,0eeh,017h,0dah	;83bf   IFS>6THEN
	defb 091h,022h,04bh,022h,03ah	;83c4   PRINT"K":
	defb 089h,00dh,046h,084h	;83c9   GOTO360
	defb 03ah,0a1h,08bh,053h,0f0h,011h,0dah	;83cd   ELSEIFS<0THEN
	defb 00dh,037h,084h	;83d4   350
	defb 000h	;83d7
l280_fin:
; Pinta la nave, la estrella o la base
l300:
	defw l300_fin,300		;83d8   300
	defb 095h,053h,08dh,00dh,0f3h,083h,02ch,00dh,021h,084h,02ch,00dh,02ch,084h,02ch,00dh,037h,084h,03ah	;83dc   ONSGOSUB320,330,340,350:
	defb 089h,00dh,046h,084h	;83ef   GOTO360
	defb 000h	;83f3
l300_fin:

pinta_nave:
; Solo si esta donde dice
l320:
	defw l320_fin,320		;83f4   320
	defb 08bh,0ffh,085h,028h,058h,0f1h,01dh,040h,050h,000h,000h,029h,0efh,054h,020h,0f6h,0ffh,085h,028h,059h,0f1h,01dh,040h,050h	;83f8   IFINT(X+.5)=T ANDINT(Y+.5)=RTHEN
	defb 000h,000h,029h,0efh,052h,0dah	;8410
	defb 091h,022h,045h,022h,03ah	;8416   PRINT"E":
	defb 08eh	;841b   RETURN
	defb 03ah,0a1h,00dh,037h,084h	;841c   ELSE350
	defb 000h	;8421
l320_fin:

pinta_estrella:
; Un asterisco
l330:
	defw l330_fin,330		;8422   330
	defb 091h,022h,02ah,022h,03ah	;8426   PRINT"*":
	defb 08eh	;842b   RETURN
	defb 000h	;842c
l330_fin:

pinta_base:
; Una B
l340:
	defw l340_fin,340		;842d   340
	defb 091h,022h,042h,022h,03ah	;8431   PRINT"B":
	defb 08eh	;8436   RETURN
	defb 000h	;8437
l340_fin:

casilla_vacia:
; Nada
l350:
	defw l350_fin,350		;8438   350
	defb 053h,028h,054h,02ch,052h,029h,0efh,011h,03ah	;843c   S(T,R)=0:
	defb 08eh	;8445   RETURN
	defb 000h	;8446
l350_fin:
; La siguiente
l360:
	defw l360_fin,360		;8447   360
	defb 083h,052h,02ch,054h,03ah	;844b   NEXTR,T:
	defb 08eh	;8450   RETURN
	defb 000h	;8451
l360_fin:

; ===== UTILES =====

borra_mensajes:
; Las cinco lineas del medio
l430:
	defw l430_fin,430		;8452   430
	defb 082h,050h,054h,0efh,01ah,0d9h,00fh,00dh,03ah	;8456   FORPT=9TO13:
	defb 0d8h,011h,02ch,050h,054h,03ah	;845f   LOCATE0,PT:
	defb 091h,0dfh,00fh,027h,029h,03bh,03ah	;8465   PRINTSPC(39);:
	defb 083h,03ah	;846c   NEXT:
	defb 0d8h,011h,02ch,01ah,03ah	;846e   LOCATE0,9:
	defb 08eh	;8473   RETURN
	defb 000h	;8474
l430_fin:

borra_una_linea:
; La de las preguntas
l440:
	defw l440_fin,440		;8475   440
	defb 0d8h,011h,02ch,00fh,00ah,03ah	;8479   LOCATE0,10:
	defb 091h,0dfh,00fh,01fh,029h,0f1h,0ffh,096h,028h,00fh,00dh,029h,03ah	;847f   PRINTSPC(31)+CHR$(13):
	defb 0d8h,014h,02ch,00fh,00ah,03ah	;848c   LOCATE3,10:
	defb 08eh	;8492   RETURN
	defb 000h	;8493
l440_fin:

a_la_casilla:
; El cursor, donde esta la nave
l450:
	defw l450_fin,450		;8494   450
	defb 0d8h,0ffh,085h,028h,04ch,0f1h,01dh,040h,050h,000h,000h,029h,0f3h,013h,0f1h,012h,02ch,0ffh,085h,028h,053h,0f1h,01dh,042h	;8498   LOCATEINT(L+.5)*2+1,INT(S+14.5):
	defb 014h,050h,000h,029h,03ah	;84b0
	defb 08eh	;84b5   RETURN
	defb 000h	;84b6
l450_fin:

sensor_averiado:
; Todo interrogaciones, menos la nave
l460:
	defw l460_fin,460		;84b7   460
	defb 082h,054h,0efh,012h,0d9h,019h,03ah	;84bb   FORT=1TO8:
	defb 0d8h,014h,02ch,054h,0f1h,00fh,00eh,03ah	;84c2   LOCATE3,T+14:
	defb 091h,022h,03fh,020h,03fh,020h,03fh,020h,03fh,020h,03fh,020h,03fh,020h,03fh,020h,03fh,022h,03ah	;84ca   PRINT"? ? ? ? ? ? ? ?":
	defb 083h,03ah	;84dd   NEXT:
	defb 0d8h,059h,0f3h,013h,0f1h,012h,02ch,058h,0f1h,00fh,00eh,03ah	;84df   LOCATEY*2+1,X+14:
	defb 091h,022h,045h,022h,03ah	;84eb   PRINT"E":
	defb 08eh	;84f0   RETURN
	defb 000h	;84f1
l460_fin:

; ===== LA VUELTA DEL PUENTE DE MANDO =====
; "Demasiado"
l500:
	defw l500_fin,500		;84f2   500
	defb 091h,03ah	;84f6   PRINT:
	defb 08bh,041h,024h,0f0h,0eeh,022h,072h,022h,0f6h,050h,04eh,0f0h,0eeh,011h,0dah	;84f8   IFA$<>"r"ANDPN<>0THEN
	defb 0c1h,022h,06fh,037h,061h,034h,022h,03ah	;8507   PLAY"o7a4":
	defb 091h,022h,020h,054h,06fh,06fh,020h,042h,049h,047h,021h,028h,04dh,041h,058h,022h,050h,04dh,022h,029h,022h,03ah	;850f   PRINT" Too BIG!(MAX"PM")":
	defb 091h,0dfh,00fh,020h,029h,03ah	;8525   PRINTSPC(32):
	defb 08dh,00dh,062h,093h	;852b   GOSUB2100
	defb 000h	;852f
l500_fin:
; Los tres primeros aparatos no bajan de 25 grados
l510:
	defw l510_fin,510		;8530   510
	defb 046h,050h,0efh,00fh,02dh,03ah	;8534   FP=45:
	defb 050h,04dh,0efh,01ch,068h,001h,03ah	;853a   PM=360:
	defb 082h,054h,0efh,012h,0d9h,014h,03ah	;8541   FORT=1TO3:
	defb 08bh,057h,0f2h,057h,028h,054h,029h,0f0h,01dh,041h,025h,000h,000h,0dah	;8548   IFW-W(T)<2.5THEN
	defb 057h,028h,054h,029h,0efh,057h,0f2h,01dh,041h,025h,000h,000h	;8556   W(T)=W-2.5
	defb 000h	;8562
l510_fin:
; Reparte la energia entre la nave y el escudo. Sin energia, gente o tiempo, se acabo. Cada tres decimas, si hay Klimzon, atacan ellos
l530:
	defw l530_fin,530		;8563   530
	defb 083h,03ah	;8567   NEXT:
	defb 045h,0efh,045h,0f1h,045h,031h,03ah	;8569   E=E+E1:
	defb 045h,031h,0efh,045h,0f3h,045h,030h,0f4h,00fh,064h,03ah	;8570   E1=E*E0/100:
	defb 045h,0efh,045h,0f2h,045h,031h,03ah	;857b   E=E-E1:
	defb 08dh,00dh,062h,093h,03ah	;8582   GOSUB2100:
	defb 08bh,045h,0f0h,011h,0f7h,04dh,0f0h,011h,0f7h,057h,0f0h,011h,0dah	;8587   IFE<0ORM<0ORW<0THEN
	defb 00dh,053h,09ah	;8594   3120
	defb 03ah,0a1h,08bh,057h,0f0h,057h,030h,020h,0dah	;8597   ELSEIFW<W0 THEN
	defb 020h,08bh,056h,0eeh,011h,0dah	;85a0    IFV>0THEN
	defb 00dh,0d6h,0a1h	;85a6   20000
	defb 03ah,0a1h,057h,030h,0efh,057h,0f2h,01dh,040h,030h,000h,000h	;85a9   ELSEW0=W-.3
	defb 000h	;85b5
l530_fin:
; La lista de averias, o la de los Klimzon
l540:
	defw l540_fin,540		;85b6   540
	defb 08bh,056h,0efh,011h,0dah	;85ba   IFV=0THEN
	defb 08dh,00dh,09dh,090h	;85bf   GOSUB1750
	defb 03ah,0a1h,08bh,043h,0f0h,0eeh,016h,0dah	;85c3   ELSEIFC<>5THEN
	defb 08dh,00dh,05ch,08fh	;85cb   GOSUB1590
	defb 000h	;85cf
l540_fin:
; El sensor corto, si esta averiado
l550:
	defw l550_fin,550		;85d0   550
	defb 08bh,051h,028h,015h,029h,0f0h,057h,0dah	;85d4   IFQ(4)<WTHEN
	defb 08dh,00dh,0b6h,084h	;85dc   GOSUB460
	defb 000h	;85e0
l550_fin:
; Una averia porque si: un 2 %, y mas cuanta menos gente quede
l560:
	defw l560_fin,560		;85e1   560
	defb 08bh,020h,0ffh,088h,028h,012h,029h,0f0h,01dh,03fh,020h,000h,000h,0f1h,028h,01ch,0aeh,001h,0f2h,04dh,029h,0f4h,01ch,0bbh	;85e5   IF RND(1)<.02+(430-M)/699 THEN
	defb 002h,020h,0dah	;85fd
	defb 08dh,00dh,04ah,098h	;8600   GOSUB2910
	defb 000h	;8604
l560_fin:
; ¿Ya no queda ninguno?
l590:
	defw l590_fin,590		;8605   590
	defb 0d8h,011h,02ch,01ah,03ah	;8609   LOCATE0,9:
	defb 08bh,04bh,04ch,0f0h,012h,0dah	;860e   IFKL<1THEN
	defb 00dh,083h,09bh	;8614   3250
	defb 03ah,0a1h,08bh,0ech,0f0h,0eeh,022h,022h,0dah	;8617   ELSEIFINKEY$<>""THEN
	defb 00dh,004h,086h	;8620   590
	defb 000h	;8623
l590_fin:
; "¿Orden?"
l610:
	defw l610_fin,610		;8624   610
	defb 08dh,00dh,051h,084h,03ah	;8628   GOSUB430:
	defb 0c1h,022h,076h,031h,035h,06fh,036h,063h,032h,034h,022h,03ah	;862d   PLAY"v15o6c24":
	defb 091h,022h,043h,04fh,04dh,04dh,041h,04eh,044h,03fh,022h,03bh,03ah	;8639   PRINT"COMMAND?";:
	defb 043h,0efh,016h,03ah	;8646   C=5:
	defb 050h,043h,0efh,016h	;864a   PC=5
	defb 000h	;864e
l610_fin:
; El tiempo corre aunque no se haga nada
l620:
	defw l620_fin,620		;864f   620
	defb 057h,0efh,057h,0f2h,01dh,03eh,010h,000h,000h,03ah	;8653   W=W-.001:
	defb 08bh,057h,0f0h,057h,030h,0dah	;865d   IFW<W0THEN
	defb 08bh,056h,0dah	;8663   IFVTHEN
	defb 00dh,0d6h,0a1h	;8666   20000
	defb 03ah,0a1h,057h,030h,0efh,057h,0f2h,01dh,040h,030h,000h,000h	;8669   ELSEW0=W-.3
	defb 000h	;8675
l620_fin:
; Un numero, o la palanca
l621:
	defw l621_fin,621		;8676   621
	defb 043h,024h,0efh,0ech,03ah	;867a   C$=INKEY$:
	defb 050h,043h,0efh,0ffh,0a2h,028h,053h,04bh,029h,03ah	;867f   PC=STICK(SK):
	defb 08bh,0ffh,0a3h,028h,053h,04bh,029h,0f0h,0eeh,011h,020h,0f7h,020h,043h,024h,0efh,0ffh,096h,028h,00fh,00dh,029h,0dah	;8689   IFSTRIG(SK)<>0 OR C$=CHR$(13)THEN
	defb 00dh,061h,087h,020h	;86a0   650 
	defb 03ah,0a1h,020h,020h,08bh,050h,043h,0efh,011h,0dah	;86a4   ELSE  IFPC=0THEN
	defb 08bh,043h,024h,0efh,022h,022h,0dah	;86ae   IFC$=""THEN
	defb 00dh,04eh,086h	;86b5   620
	defb 03ah,0a1h,043h,0efh,0ffh,095h,028h,043h,024h,029h,0f2h,00ch,030h,000h,020h	;86b8   ELSEC=ASC(C$)-&H30 
	defb 03ah,0a1h,043h,0efh,043h,0f1h,028h,050h,043h,0efh,018h,029h,0f1h,028h,050h,043h,0efh,016h,029h,0f2h,028h,050h,043h,0efh	;86c7   ELSEC=C+(PC=7)+(PC=5)-(PC=3)-(PC=1)
	defb 014h,029h,0f2h,028h,050h,043h,0efh,012h,029h	;86df
	defb 000h	;86e8
l621_fin:
; Elegir tambien gasta tiempo
l625:
	defw l625_fin,625		;86e9   625
	defb 08dh,00dh,062h,093h,03ah	;86ed   GOSUB2100:
	defb 057h,0efh,057h,0f2h,01dh,03fh,010h,000h,000h,03ah	;86f2   W=W-.01:
	defb 08bh,057h,0f0h,011h,0dah	;86fc   IFW<0THEN
	defb 057h,0efh,011h,03ah	;8701   W=0:
	defb 089h,00dh,053h,09ah	;8705   GOTO3120
	defb 000h	;8709
l625_fin:
; Espera a que suelte la tecla
l629:
	defw l629_fin,629		;870a   629
	defb 08bh,050h,043h,0dah	;870e   IFPCTHEN
	defb 08bh,0ech,0f0h,0eeh,022h,022h,0dah	;8712   IFINKEY$<>""THEN
	defb 00dh,009h,087h	;8719   629
	defb 000h	;871c
l629_fin:
; De la 1 a la 8, en rueda
l630:
	defw l630_fin,630		;871d   630
	defb 08bh,043h,0f0h,012h,0dah	;8721   IFC<1THEN
	defb 043h,0efh,019h	;8726   C=8
	defb 03ah,0a1h,08bh,043h,0eeh,019h,0dah	;8729   ELSEIFC>8THEN
	defb 043h,0efh,012h	;8730   C=1
	defb 000h	;8733
l630_fin:
; El nombre de la orden
l640:
	defw l640_fin,640		;8734   640
	defb 0c1h,022h,04fh,036h,056h,031h,033h,043h,036h,034h,056h,031h,035h,022h,03ah	;8738   PLAY"O6V13C64V15":
	defb 0d8h,01ah,02ch,01ah,03ah	;8747   LOCATE9,9:
	defb 091h,043h,03bh,022h,03ah,022h,043h,024h,028h,043h,029h,03bh,0dfh,00fh,00ah,029h,03ah	;874c   PRINTC;":"C$(C);SPC(10):
	defb 089h,00dh,04eh,086h	;875d   GOTO620
	defb 000h	;8761
l640_fin:
; Si esta averiado, no
l650:
	defw l650_fin,650		;8762   650
	defb 0c1h,022h,04fh,037h,043h,036h,034h,022h,03ah	;8766   PLAY"O7C64":
	defb 08bh,051h,028h,043h,029h,0f0h,057h,0dah	;876f   IFQ(C)<WTHEN
	defb 054h,032h,0efh,043h,03ah	;8777   T2=C:
	defb 08dh,00dh,08fh,098h,03ah	;877c   GOSUB2950:
	defb 089h,00dh,004h,086h	;8781   GOTO590
	defb 000h	;8785
l650_fin:
; Por si acaso
l670:
	defw l670_fin,670		;8786   670
	defb 08bh,043h,0f0h,011h,0f7h,043h,0eeh,019h,0dah	;878a   IFC<0ORC>8THEN
	defb 00dh,04eh,086h	;8793   620
	defb 000h	;8796
l670_fin:
; Torpedo y faser, al combate; sensor largo, sensor corto, averias, impulso, curvatura y computadora
l690:
	defw l690_fin,690		;8797   690
	defb 095h,043h,020h,089h,00dh,0d6h,0a1h,02ch,00dh,0d6h,0a1h,02ch,00dh,026h,092h,02ch,00dh,028h,083h,02ch,00dh,08fh,090h,02ch	;879b   ONC GOTO20000,20000,1875,230,1740,730,1060,1530
	defb 00dh,0beh,087h,02ch,00dh,0d3h,08ah,02ch,00dh,0d7h,08eh	;87b3
	defb 000h	;87be
l690_fin:

; ===== EL MOTOR DE IMPULSO =====
; Moverse dentro del cuadrante. Con mas de 300 grados no arranca
l730:
	defw l730_fin,730		;87bf   730
	defb 0d8h,00fh,01ch,02ch,01ah,03ah	;87c3   LOCATE28,9:
	defb 091h,0e4h,022h,054h,045h,04dh,050h,020h,023h,023h,023h,0dfh,043h,022h,03bh,028h,057h,0f2h,057h,028h,014h,029h,029h,0f3h	;87c9   PRINTUSING"TEMP ###゜C";(W-W(3))*10;:
	defb 00fh,00ah,03bh,03ah	;87e1
	defb 08bh,057h,0f2h,057h,028h,014h,029h,0eeh,00fh,01eh,0dah	;87e5   IFW-W(3)>30THEN
	defb 00dh,003h,092h	;87f0   1860
	defb 000h	;87f3
l730_fin:
; "¿Rumbo?", de 0 a 360: 0 es arriba y 90, a la derecha
l750:
	defw l750_fin,750		;87f4   750
	defb 041h,024h,0efh,022h,022h,03ah	;87f8   A$="":
	defb 08dh,00dh,074h,084h,03ah	;87fe   GOSUB440:
	defb 050h,04dh,0efh,01ch,068h,001h,03ah	;8803   PM=360:
	defb 091h,022h,043h,04fh,055h,052h,053h,045h,03fh,022h,03bh,03ah	;880a   PRINT"COURSE?";:
	defb 08dh,00dh,02fh,080h,03ah	;8816   GOSUB5:
	defb 04fh,0efh,0ffh,094h,028h,041h,024h,029h,03ah	;881b   O=VAL(A$):
	defb 08bh,041h,024h,0efh,022h,072h,022h,0f7h,04fh,0eeh,01ch,068h,001h,0dah	;8824   IFA$="r"ORO>360THEN
	defb 00dh,0f1h,084h	;8832   500
	defb 000h	;8835
l750_fin:
; "¿Cuantas casillas?"
l770:
	defw l770_fin,770		;8836   770
	defb 08dh,00dh,074h,084h,03ah	;883a   GOSUB440:
	defb 050h,04eh,0efh,012h,03ah	;883f   PN=1:
	defb 050h,04dh,0efh,00fh,063h,03ah	;8844   PM=99:
	defb 091h,022h,053h,045h,043h,054h,04fh,052h,03fh,022h,03bh,03ah	;884a   PRINT"SECTOR?";:
	defb 046h,050h,0efh,013h,03ah	;8856   FP=2:
	defb 08dh,00dh,02fh,080h,03ah	;885b   GOSUB5:
	defb 046h,050h,0efh,00fh,02dh,03ah	;8860   FP=45:
	defb 054h,024h,0efh,041h,024h,03ah	;8866   T$=A$:
	defb 054h,0efh,0ffh,094h,028h,054h,024h,029h,03ah	;886c   T=VAL(T$):
	defb 08bh,054h,0f0h,012h,0f7h,054h,0eeh,00fh,063h,0dah	;8875   IFT<1ORT>99THEN
	defb 00dh,0f1h,084h	;887f   500
	defb 000h	;8882
l770_fin:
; Gasta tiempo y energia, y se calienta
l780:
	defw l780_fin,780		;8883   780
	defb 057h,0efh,057h,0f2h,054h,0f3h,01dh,03fh,020h,000h,000h,03ah	;8887   W=W-T*.02:
	defb 045h,0efh,045h,0f2h,054h,0f3h,014h,03ah	;8893   E=E-T*3:
	defb 057h,028h,014h,029h,0efh,057h,028h,014h,029h,0f2h,054h,0f3h,01dh,040h,025h,000h,000h,03ah	;889b   W(3)=W(3)-T*.25:
	defb 042h,031h,0efh,011h	;88ad   B1=0
	defb 000h	;88b1
l780_fin:
; En diagonal, una mas
l790:
	defw l790_fin,790		;88b2   790
	defb 08bh,054h,0eeh,012h,0f6h,04fh,0fbh,00fh,02dh,0efh,011h,0f6h,04fh,0fbh,00fh,05ah,0f0h,0eeh,011h,0dah	;88b6   IFT>1ANDOMOD45=0ANDOMOD90<>0THEN
	defb 054h,0efh,054h,0f1h,012h	;88ca   T=T+1
	defb 000h	;88cf
l790_fin:
; La casilla de salida
l800:
	defw l800_fin,800		;88d0   800
	defb 08dh,00dh,037h,099h,03ah	;88d4   GOSUB2970:
	defb 053h,028h,058h,02ch,059h,029h,0efh,011h,03ah	;88d9   S(X,Y)=0:
	defb 053h,0efh,058h,03ah	;88e2   S=X:
	defb 04ch,0efh,059h,03ah	;88e6   L=Y:
	defb 08dh,00dh,093h,084h	;88ea   GOSUB450
	defb 000h	;88ee
l800_fin:
; Avanza. Si se sale por arriba o por abajo, al cuadrante de al lado
l820:
	defw l820_fin,820		;88ef   820
	defb 082h,054h,031h,0efh,012h,0d9h,054h,03ah	;88f3   FORT1=1TOT:
	defb 058h,0efh,058h,0f2h,042h,03ah	;88fb   X=X-B:
	defb 08bh,058h,0eeh,01dh,041h,084h,000h,000h,0dah	;8901   IFX>8.4THEN
	defb 058h,0efh,012h,03ah	;890a   X=1:
	defb 04ch,0efh,00fh,0b4h,03ah	;890e   L=180:
	defb 089h,00dh,0e8h,089h	;8913   GOTO890
	defb 03ah,0a1h,08bh,058h,0f0h,01dh,040h,050h,000h,000h,0dah	;8917   ELSEIFX<.5THEN
	defb 058h,0efh,019h,03ah	;8922   X=8:
	defb 04ch,0efh,011h,03ah	;8926   L=0:
	defb 089h,00dh,0e8h,089h	;892a   GOTO890
	defb 000h	;892e
l820_fin:
; O por los lados
l840:
	defw l840_fin,840		;892f   840
	defb 059h,0efh,059h,0f1h,041h,03ah	;8933   Y=Y+A:
	defb 08bh,059h,0eeh,01dh,041h,084h,000h,000h,0dah	;8939   IFY>8.4THEN
	defb 059h,0efh,012h,03ah	;8942   Y=1:
	defb 04ch,0efh,00fh,05ah,03ah	;8946   L=90:
	defb 089h,00dh,0e8h,089h	;894b   GOTO890
	defb 03ah,0a1h,08bh,059h,0f0h,01dh,040h,050h,000h,000h,0dah	;894f   ELSEIFY<.5THEN
	defb 059h,0efh,019h,03ah	;895a   Y=8:
	defb 04ch,0efh,01ch,00eh,001h,03ah	;895e   L=270:
	defb 089h,00dh,0e8h,089h	;8964   GOTO890
	defb 000h	;8968
l840_fin:
; ¿Hay algo delante?
l860:
	defw l860_fin,860		;8969   860
	defb 08dh,00dh,093h,084h,03ah	;896d   GOSUB450:
	defb 053h,0efh,0ffh,085h,028h,058h,0f1h,01dh,040h,050h,000h,000h,029h,03ah	;8972   S=INT(X+.5):
	defb 04ch,0efh,0ffh,085h,028h,059h,0f1h,01dh,040h,050h,000h,000h,029h,03ah	;8980   L=INT(Y+.5):
	defb 08bh,053h,028h,053h,02ch,04ch,029h,0dah	;898e   IFS(S,L)THEN
	defb 00dh,05bh,08ah	;8996   920
	defb 000h	;8999
l860_fin:
; Pinta la nave
l870:
	defw l870_fin,870		;899a   870
	defb 091h,022h,020h,022h,03ah	;899e   PRINT" ":
	defb 08dh,00dh,093h,084h,03ah	;89a3   GOSUB450:
	defb 091h,022h,045h,022h,03ah	;89a8   PRINT"E":
	defb 0c1h,022h,056h,031h,035h,04fh,035h,041h,036h,034h,022h,03ah	;89ad   PLAY"V15O5A64":
	defb 083h	;89b9   NEXT
	defb 000h	;89ba
l870_fin:
; Ha llegado
l880:
	defw l880_fin,880		;89bb   880
	defb 058h,0efh,0ffh,085h,028h,058h,0f1h,01dh,040h,050h,000h,000h,029h,03ah	;89bf   X=INT(X+.5):
	defb 059h,0efh,0ffh,085h,028h,059h,0f1h,01dh,040h,050h,000h,000h,029h,03ah	;89cd   Y=INT(Y+.5):
	defb 053h,028h,058h,02ch,059h,029h,0efh,012h,03ah	;89db   S(X,Y)=1:
	defb 089h,00dh,028h,083h	;89e4   GOTO230
	defb 000h	;89e8
l880_fin:
; Cambio de cuadrante, y sigue con lo que quedaba
l890:
	defw l890_fin,890		;89e9   890
	defb 05ah,031h,0efh,054h,0f2h,054h,031h,03ah	;89ed   Z1=T-T1:
	defb 05ah,032h,0efh,04fh,03ah	;89f5   Z2=O:
	defb 04fh,0efh,04ch,03ah	;89fa   O=L:
	defb 054h,0efh,012h,03ah	;89fe   T=1:
	defb 057h,0efh,057h,0f2h,01dh,040h,070h,000h,000h,03ah	;8a02   W=W-.7:
	defb 058h,0efh,0ffh,085h,028h,058h,0f1h,01dh,040h,050h,000h,000h,029h,03ah	;8a0c   X=INT(X+.5):
	defb 059h,0efh,0ffh,085h,028h,059h,0f1h,01dh,040h,050h,000h,000h,029h	;8a1a   Y=INT(Y+.5)
	defb 000h	;8a27
l890_fin:
; Cambio de cuadrante, y sigue con lo que quedaba
l900:
	defw l900_fin,900		;8a28   900
	defb 053h,028h,058h,02ch,059h,029h,0efh,012h,03ah	;8a2c   S(X,Y)=1:
	defb 08dh,00dh,07fh,08ch,03ah	;8a35   GOSUB1210:
	defb 08dh,00dh,042h,092h,03ah	;8a3a   GOSUB1890:
	defb 08dh,00dh,037h,083h,03ah	;8a3f   GOSUB240:
	defb 054h,0efh,05ah,031h,03ah	;8a44   T=Z1:
	defb 04fh,0efh,05ah,032h,03ah	;8a49   O=Z2:
	defb 08bh,054h,0efh,011h,0dah	;8a4e   IFT=0THEN
	defb 00dh,0bah,089h	;8a53   880
	defb 03ah,0a1h,00dh,0cfh,088h	;8a56   ELSE800
	defb 000h	;8a5b
l900_fin:
; Si es una base, atraca
l920:
	defw l920_fin,920		;8a5c   920
	defb 058h,0efh,053h,03ah	;8a60   X=S:
	defb 059h,0efh,04ch,03ah	;8a64   Y=L:
	defb 091h,022h,045h,022h,03ah	;8a68   PRINT"E":
	defb 08bh,053h,028h,058h,02ch,059h,029h,0f0h,0eeh,014h,0dah	;8a6d   IFS(X,Y)<>3THEN
	defb 08dh,00dh,074h,084h,03ah	;8a78   GOSUB440:
	defb 089h,00dh,0aah,08ah	;8a7d   GOTO960
	defb 03ah,0a1h,053h,028h,058h,02ch,059h,029h,0efh,011h,03ah	;8a81   ELSES(X,Y)=0:
	defb 08dh,00dh,065h,099h,03ah	;8a8c   GOSUB3010:
	defb 089h,00dh,0bah,089h	;8a91   GOTO880
	defb 000h	;8a95
l920_fin:
; Un paso atras
l950:
	defw l950_fin,950		;8a96   950
	defb 058h,0efh,058h,0f1h,042h,03ah	;8a9a   X=X+B:
	defb 059h,0efh,059h,0f2h,041h,03ah	;8aa0   Y=Y-A:
	defb 089h,00dh,0bah,089h	;8aa6   GOTO880
	defb 000h	;8aaa
l950_fin:
; "¡Peligro! ¡Parada de emergencia!"
l960:
	defw l960_fin,960		;8aab   960
	defb 08dh,00dh,0fah,09eh,03ah	;8aaf   GOSUB3970:
	defb 091h,022h,044h,041h,04eh,047h,045h,052h,021h,020h,045h,04dh,045h,052h,047h,045h,04eh,043h,059h,020h,053h,054h,04fh,050h	;8ab4   PRINT"DANGER! EMERGENCY STOP!":
	defb 021h,022h,03ah	;8acc
	defb 089h,00dh,095h,08ah	;8acf   GOTO950
	defb 000h	;8ad3
l960_fin:

; ===== LA CURVATURA =====
; Ir a otro cuadrante. Con mas de 300 grados no arranca
l1060:
	defw l1060_fin,1060		;8ad4   1060
	defb 0d8h,00fh,01ch,02ch,01ah,03ah	;8ad8   LOCATE28,9:
	defb 091h,0e4h,022h,054h,045h,04dh,050h,020h,023h,023h,023h,0dfh,043h,022h,03bh,028h,057h,0f2h,057h,028h,013h,029h,029h,0f3h	;8ade   PRINTUSING"TEMP ###゜C";(W-W(2))*10;:
	defb 00fh,00ah,03bh,03ah	;8af6
	defb 08bh,057h,0f2h,057h,028h,013h,029h,0eeh,00fh,01eh,0dah	;8afa   IFW-W(2)>30THEN
	defb 00dh,003h,092h	;8b05   1860
	defb 000h	;8b08
l1060_fin:
; "¿Rumbo?"
l1070:
	defw l1070_fin,1070		;8b09   1070
	defb 041h,024h,0efh,022h,022h,03ah	;8b0d   A$="":
	defb 08dh,00dh,074h,084h,03ah	;8b13   GOSUB440:
	defb 050h,04dh,0efh,01ch,068h,001h,03ah	;8b18   PM=360:
	defb 091h,022h,043h,04fh,055h,052h,053h,045h,03fh,022h,03bh,03ah	;8b1f   PRINT"COURSE?";:
	defb 08dh,00dh,02fh,080h,03ah	;8b2b   GOSUB5:
	defb 04fh,0efh,050h,04eh,03ah	;8b30   O=PN:
	defb 08bh,041h,024h,0efh,022h,072h,022h,0f7h,04fh,0eeh,01ch,068h,001h,0dah	;8b35   IFA$="r"ORO>360THEN
	defb 00dh,0f1h,084h	;8b43   500
	defb 000h	;8b46
l1070_fin:
; "¿Cuantos cuadrantes?"
l1100:
	defw l1100_fin,1100		;8b47   1100
	defb 050h,04eh,0efh,012h,03ah	;8b4b   PN=1:
	defb 050h,04dh,0efh,019h,03ah	;8b50   PM=8:
	defb 046h,050h,0efh,013h,03ah	;8b55   FP=2:
	defb 08dh,00dh,074h,084h,03ah	;8b5a   GOSUB440:
	defb 091h,022h,051h,055h,041h,044h,03fh,022h,03bh,03ah	;8b5f   PRINT"QUAD?";:
	defb 08dh,00dh,02fh,080h,03ah	;8b69   GOSUB5:
	defb 054h,0efh,050h,04eh,03ah	;8b6e   T=PN:
	defb 08bh,054h,0f0h,012h,0f7h,054h,0eeh,019h,0dah	;8b73   IFT<1ORT>8THEN
	defb 00dh,0f1h,084h	;8b7c   500
	defb 000h	;8b7f
l1100_fin:
; "¿Velocidad?", de 1 a 15
l1110:
	defw l1110_fin,1110		;8b80   1110
	defb 050h,04eh,0efh,012h,03ah	;8b84   PN=1:
	defb 050h,04dh,0efh,00fh,00fh,03ah	;8b89   PM=15:
	defb 03ah	;8b8f   :
	defb 08dh,00dh,074h,084h,03ah	;8b90   GOSUB440:
	defb 091h,022h,053h,050h,045h,045h,044h,03fh,022h,03bh,03ah	;8b95   PRINT"SPEED?";:
	defb 08dh,00dh,02fh,080h,03ah	;8ba0   GOSUB5:
	defb 046h,050h,0efh,00fh,02dh,03ah	;8ba5   FP=45:
	defb 053h,045h,0efh,050h,04eh,03ah	;8bab   SE=PN:
	defb 08bh,053h,045h,0f0h,012h,0f7h,053h,045h,0eeh,00fh,00fh,0dah	;8bb1   IFSE<1ORSE>15THEN
	defb 00dh,0f1h,084h	;8bbd   500
	defb 000h	;8bc0
l1110_fin:
; Mas deprisa gasta menos tiempo y mas energia, y calienta mas
l1130:
	defw l1130_fin,1130		;8bc1   1130
	defb 057h,0efh,057h,0f2h,028h,012h,0f4h,053h,045h,029h,03ah	;8bc5   W=W-(1/SE):
	defb 045h,0efh,045h,0f2h,054h,0f3h,053h,045h,0f3h,00fh,080h,03ah	;8bd0   E=E-T*SE*128:
	defb 057h,028h,013h,029h,0efh,057h,028h,013h,029h,0f2h,054h,0f3h,053h,045h,0f4h,01dh,041h,015h,070h,000h	;8bdc   W(2)=W(2)-T*SE/1.57
	defb 000h	;8bf0
l1130_fin:
; Lo que ha costado
l1140:
	defw l1140_fin,1140		;8bf1   1140
	defb 091h,03ah	;8bf5   PRINT:
	defb 091h,022h,055h,053h,045h,020h,045h,04eh,045h,052h,047h,059h,020h,049h,053h,022h,054h,0f3h,053h,045h,0f3h,00fh,080h,022h	;8bf7   PRINT"USE ENERGY IS"T*SE*128" AT";
	defb 020h,041h,054h,022h,03bh	;8c0f
	defb 000h	;8c14
l1140_fin:
; Lo que ha costado
l1150:
	defw l1150_fin,1150		;8c15   1150
	defb 091h,0ffh,085h,028h,028h,012h,0f4h,053h,045h,029h,0f3h,00fh,064h,029h,0f4h,00fh,064h,022h,020h,054h,049h,04dh,045h,022h	;8c19   PRINTINT((1/SE)*100)/100" TIME":
	defb 03ah	;8c31
	defb 0d8h,059h,0f3h,013h,0f1h,012h,02ch,058h,0f1h,00fh,00eh,03ah	;8c32   LOCATEY*2+1,X+14:
	defb 091h,022h,020h,022h	;8c3e   PRINT" "
	defb 000h	;8c42
l1150_fin:
; Guarda como queda este cuadrante
l1170:
	defw l1170_fin,1170		;8c43   1170
	defb 053h,0efh,058h,03ah	;8c47   S=X:
	defb 04ch,0efh,059h,03ah	;8c4b   L=Y:
	defb 08dh,00dh,07fh,08ch	;8c4f   GOSUB1210
	defb 000h	;8c53
l1170_fin:
; Al llegar, los dos sensores
l1180:
	defw l1180_fin,1180		;8c54   1180
	defb 08dh,00dh,037h,083h,03ah	;8c58   GOSUB240:
	defb 08dh,00dh,042h,092h,03ah	;8c5d   GOSUB1890:
	defb 08bh,051h,028h,019h,029h,0f0h,057h,0dah	;8c62   IFQ(8)<WTHEN
	defb 00dh,02fh,085h	;8c6a   510
	defb 000h	;8c6d
l1180_fin:
; Si hay Klimzon, la computadora los lista
l1200:
	defw l1200_fin,1200		;8c6e   1200
	defb 08bh,056h,0eeh,011h,0dah	;8c72   IFV>0THEN
	defb 00dh,04eh,08fh	;8c77   1580
	defb 03ah,0a1h,00dh,02fh,085h	;8c7a   ELSE510
	defb 000h	;8c7f
l1200_fin:

salta_de_cuadrante:
; Klimzon, bases y estrellas, en un solo numero
l1210:
	defw l1210_fin,1210		;8c80   1210
	defb 04ch,028h,058h,058h,02ch,059h,059h,029h,0efh,056h,0f3h,00fh,064h,0f1h,048h,031h,0f3h,00fh,00ah,0f1h,048h	;8c84   L(XX,YY)=V*100+H1*10+H
	defb 000h	;8c99
l1210_fin:
; El salto
l1220:
	defw l1220_fin,1220		;8c9a   1220
	defb 08dh,00dh,037h,099h,03ah	;8c9e   GOSUB2970:
	defb 082h,054h,031h,0efh,012h,0d9h,054h,03ah	;8ca3   FORT1=1TOT:
	defb 058h,058h,0efh,058h,058h,0f2h,042h,03ah	;8cab   XX=XX-B:
	defb 059h,059h,0efh,059h,059h,0f1h,041h,03ah	;8cb3   YY=YY+A:
	defb 083h	;8cbb   NEXT
	defb 000h	;8cbc
l1220_fin:
; La galaxia da la vuelta por los bordes
l1230:
	defw l1230_fin,1230		;8cbd   1230
	defb 058h,058h,0efh,0ffh,085h,028h,058h,058h,0f1h,01dh,041h,075h,000h,000h,029h,0fbh,019h,0f1h,012h,03ah	;8cc1   XX=INT(XX+7.5)MOD8+1:
	defb 059h,059h,0efh,0ffh,085h,028h,059h,059h,0f1h,01dh,041h,075h,000h,000h,029h,0fbh,019h,0f1h,012h	;8cd5   YY=INT(YY+7.5)MOD8+1
	defb 000h	;8ce8
l1230_fin:

monta_el_cuadrante:
; Ya se ha visto
l1280:
	defw l1280_fin,1280		;8ce9   1280
	defb 08bh,04ch,028h,058h,058h,02ch,059h,059h,029h,0eeh,01ch,00fh,027h,0dah	;8ced   IFL(XX,YY)>9999THEN
	defb 04ch,028h,058h,058h,02ch,059h,059h,029h,0efh,04ch,028h,058h,058h,02ch,059h,059h,029h,0f2h,01ch,010h,027h	;8cfb   L(XX,YY)=L(XX,YY)-10000
	defb 000h	;8d10
l1280_fin:
; Vacia las casillas
l1300:
	defw l1300_fin,1300		;8d11   1300
	defb 04ch,0efh,04ch,028h,058h,058h,02ch,059h,059h,029h,03ah	;8d15   L=L(XX,YY):
	defb 082h,054h,0efh,012h,0d9h,019h,03ah	;8d20   FORT=1TO8:
	defb 082h,052h,0efh,012h,0d9h,019h,03ah	;8d27   FORR=1TO8:
	defb 053h,028h,054h,02ch,052h,029h,0efh,011h,03ah	;8d2e   S(T,R)=0:
	defb 083h,020h,052h,02ch,054h	;8d37   NEXT R,T
	defb 000h	;8d3c
l1300_fin:
; Separa el numero en sus tres cifras
l1310:
	defw l1310_fin,1310		;8d3d   1310
	defb 053h,031h,0efh,0ffh,085h,028h,04ch,0f4h,00fh,064h,029h,03ah	;8d41   S1=INT(L/100):
	defb 053h,032h,0efh,0ffh,085h,028h,04ch,0f4h,00fh,00ah,029h,0f2h,053h,031h,0f3h,00fh,00ah,03ah	;8d4d   S2=INT(L/10)-S1*10:
	defb 053h,033h,0efh,04ch,0f2h,053h,031h,0f3h,00fh,064h,0f2h,053h,032h,0f3h,00fh,00ah,03ah	;8d5f   S3=L-S1*100-S2*10:
	defb 056h,0efh,053h,031h	;8d70   V=S1
	defb 000h	;8d74
l1310_fin:
; La nave
l1320:
	defw l1320_fin,1320		;8d75   1320
	defb 053h,028h,058h,02ch,059h,029h,0efh,012h,03ah	;8d79   S(X,Y)=1:
	defb 08bh,053h,031h,0efh,011h,0dah	;8d82   IFS1=0THEN
	defb 00dh,0e2h,08dh	;8d88   1380
	defb 03ah,0a1h,082h,041h,0efh,012h,0d9h,053h,031h	;8d8b   ELSEFORA=1TOS1
	defb 000h	;8d94
l1320_fin:
; Los Klimzon, de 999 a 4000 de energia; uno de cada cincuenta, bastante mas
l1340:
	defw l1340_fin,1340		;8d95   1340
	defb 08dh,00dh,046h,08eh,03ah	;8d99   GOSUB1470:
	defb 053h,028h,054h,02ch,052h,029h,0efh,0ffh,088h,028h,012h,029h,0f3h,0ffh,088h,028h,012h,029h,0f3h,01ch,0b8h,00bh,0f1h,01ch	;8d9e   S(T,R)=RND(1)*RND(1)*3000+999:
	defb 0e7h,003h,03ah	;8db6
	defb 08bh,0ffh,088h,028h,012h,029h,0f0h,01dh,03fh,020h,000h,000h,0dah	;8db9   IFRND(1)<.02THEN
	defb 053h,028h,054h,02ch,052h,029h,0efh,053h,028h,054h,02ch,052h,029h,0f1h,0ffh,088h,028h,012h,029h,0f3h,01ch,088h,013h,03ah	;8dc6   S(T,R)=S(T,R)+RND(1)*5000:
	defb 083h	;8dde   NEXT
	defb 03ah,0a1h,083h	;8ddf   ELSENEXT
	defb 000h	;8de2
l1340_fin:
; La base
l1380:
	defw l1380_fin,1380		;8de3   1380
	defb 08bh,053h,032h,0efh,011h,0dah	;8de7   IFS2=0THEN
	defb 00dh,009h,08eh	;8ded   1420
	defb 03ah,0a1h,082h,041h,0efh,012h,0d9h,053h,032h,03ah	;8df0   ELSEFORA=1TOS2:
	defb 08dh,00dh,046h,08eh,03ah	;8dfa   GOSUB1470:
	defb 053h,028h,054h,02ch,052h,029h,0efh,014h,03ah	;8dff   S(T,R)=3:
	defb 083h	;8e08   NEXT
	defb 000h	;8e09
l1380_fin:
; Las estrellas
l1420:
	defw l1420_fin,1420		;8e0a   1420
	defb 08bh,053h,033h,0f0h,012h,0dah	;8e0e   IFS3<1THEN
	defb 00dh,030h,08eh	;8e14   1460
	defb 03ah,0a1h,082h,041h,0efh,012h,0d9h,053h,033h,03ah	;8e17   ELSEFORA=1TOS3:
	defb 08dh,00dh,046h,08eh,03ah	;8e21   GOSUB1470:
	defb 053h,028h,054h,02ch,052h,029h,0efh,013h,03ah	;8e26   S(T,R)=2:
	defb 083h	;8e2f   NEXT
	defb 000h	;8e30
l1420_fin:
; Cuantos hay de cada cosa
l1460:
	defw l1460_fin,1460		;8e31   1460
	defb 056h,0efh,053h,031h,03ah	;8e35   V=S1:
	defb 048h,031h,0efh,053h,032h,03ah	;8e3a   H1=S2:
	defb 048h,0efh,053h,033h,03ah	;8e40   H=S3:
	defb 08eh	;8e45   RETURN
	defb 000h	;8e46
l1460_fin:

casilla_libre:
; Una al azar
l1470:
	defw l1470_fin,1470		;8e47   1470
	defb 054h,0efh,0deh,052h,028h,019h,029h,03ah	;8e4b   T=FNR(8):
	defb 052h,0efh,0deh,052h,028h,019h,029h,03ah	;8e53   R=FNR(8):
	defb 08bh,053h,028h,054h,02ch,052h,029h,0dah	;8e5b   IFS(T,R)THEN
	defb 00dh,046h,08eh	;8e63   1470
	defb 03ah,0a1h,08eh	;8e66   ELSERETURN
	defb 000h	;8e69
l1470_fin:

; ===== LA COMPUTADORA =====
; "¿Que hago?"
l1490:
	defw l1490_fin,1490		;8e6a   1490
	defb 0d8h,011h,02ch,019h,03ah	;8e6e   LOCATE0,8:
	defb 091h,0dfh,00fh,020h,029h,03ah	;8e73   PRINTSPC(32):
	defb 0d8h,011h,02ch,01ah,03ah	;8e79   LOCATE0,9:
	defb 050h,04eh,0efh,012h,03ah	;8e7e   PN=1:
	defb 091h,022h,043h,04fh,04dh,050h,055h,054h,045h,052h,020h,04ah,04fh,042h,03fh,022h,03bh,03ah	;8e83   PRINT"COMPUTER JOB?";:
	defb 050h,04dh,0efh,015h,03ah	;8e95   PM=4:
	defb 046h,050h,0efh,013h,03ah	;8e9a   FP=2:
	defb 08dh,00dh,02fh,080h,03ah	;8e9f   GOSUB5:
	defb 050h,04dh,0efh,01ch,068h,001h,03ah	;8ea4   PM=360:
	defb 046h,050h,0efh,00fh,02dh,03ah	;8eab   FP=45:
	defb 08bh,050h,04eh,0f0h,012h,0f7h,050h,04eh,0eeh,015h,0dah	;8eb1   IFPN<1ORPN>4THEN
	defb 00dh,0f1h,084h	;8ebc   500
	defb 000h	;8ebf
l1490_fin:
; Las cuatro cosas
l1520:
	defw l1520_fin,1520		;8ec0   1520
	defb 095h,050h,04eh,089h,00dh,04eh,08fh,02ch,00dh,0e2h,08fh,02ch,00dh,02eh,090h,02ch,00dh,060h,091h	;8ec4   ONPNGOTO1580,1650,1680,1780
	defb 000h	;8ed7
l1520_fin:
; Energia de los Klimzon, el escudo, torpedos por energia y energia de una estrella
l1530:
	defw l1530_fin,1530		;8ed8   1530
	defb 08dh,00dh,051h,084h,03ah	;8edc   GOSUB430:
	defb 091h,03ah	;8ee1   PRINT:
	defb 091h,022h,03ah,031h,020h,045h,04eh,045h,052h,047h,059h,020h,04fh,046h,020h,04bh,04ch,049h,04dh,05ah,04fh,04eh,053h,022h	;8ee3   PRINT":1 ENERGY OF KLIMZONS"
	defb 000h	;8efb
l1530_fin:
; Energia de los Klimzon, el escudo, torpedos por energia y energia de una estrella
l1540:
	defw l1540_fin,1540		;8efc   1540
	defb 091h,022h,03ah,032h,020h,053h,045h,054h,020h,053h,048h,049h,045h,04ch,044h,025h,022h	;8f00   PRINT":2 SET SHIELD%"
	defb 000h	;8f11
l1540_fin:
; Energia de los Klimzon, el escudo, torpedos por energia y energia de una estrella
l1550:
	defw l1550_fin,1550		;8f12   1550
	defb 091h,022h,03ah,033h,020h,054h,04fh,052h,050h,020h,074h,06fh,020h,045h,04eh,045h,052h,047h,059h,022h	;8f16   PRINT":3 TORP to ENERGY"
	defb 000h	;8f2a
l1550_fin:
; Energia de los Klimzon, el escudo, torpedos por energia y energia de una estrella
l1560:
	defw l1560_fin,1560		;8f2b   1560
	defb 091h,022h,03ah,034h,020h,047h,045h,054h,020h,045h,04eh,045h,052h,047h,059h,020h,046h,052h,04fh,04dh,020h,053h,054h,041h	;8f2f   PRINT":4 GET ENERGY FROM STAR":
	defb 052h,022h,03ah	;8f47
	defb 089h,00dh,069h,08eh	;8f4a   GOTO1490
	defb 000h	;8f4e
l1560_fin:
; La lista
l1580:
	defw l1580_fin,1580		;8f4f   1580
	defb 08dh,00dh,05ch,08fh,03ah	;8f53   GOSUB1590:
	defb 089h,00dh,02fh,085h	;8f58   GOTO510
	defb 000h	;8f5c
l1580_fin:

lista_de_klimzon:
; Todas las casillas
l1590:
	defw l1590_fin,1590		;8f5d   1590
	defb 04ch,04eh,0efh,011h,03ah	;8f61   LN=0:
	defb 082h,054h,0efh,012h,0d9h,019h,03ah	;8f66   FORT=1TO8:
	defb 082h,052h,0efh,012h,0d9h,019h,03ah	;8f6d   FORR=1TO8:
	defb 08bh,053h,028h,054h,02ch,052h,029h,0f0h,017h,0dah	;8f74   IFS(T,R)<6THEN
	defb 00dh,0d8h,08fh	;8f7e   1630
	defb 000h	;8f81
l1590_fin:
; Donde esta
l1600:
	defw l1600_fin,1600		;8f82   1600
	defb 0d8h,00fh,013h,02ch,04ch,04eh,0f1h,00fh,00eh,03ah	;8f86   LOCATE19,LN+14:
	defb 091h,052h,03bh,0f2h,054h,022h,020h,0a5h,0a5h,0a5h,022h,03bh,03ah	;8f90   PRINTR;-T" ・・・";:
	defb 04ch,04eh,0efh,04ch,04eh,0f1h,012h	;8f9d   LN=LN+1
	defb 000h	;8fa4
l1600_fin:
; Su energia. La de los muy fuertes no la dice, ni la de tres de cada cien
l1610:
	defw l1610_fin,1610		;8fa5   1610
	defb 08bh,053h,028h,054h,02ch,052h,029h,0eeh,01ch,088h,013h,0f7h,0ffh,088h,028h,012h,029h,0f0h,01dh,03fh,030h,000h,000h,0dah	;8fa9   IFS(T,R)>5000ORRND(1)<.03THEN
	defb 091h,022h,020h,03fh,03fh,03fh,03fh,022h,03ah	;8fc1   PRINT" ????":
	defb 03ah,0a1h,091h,0ffh,085h,028h,053h,028h,054h,02ch,052h,029h,029h,02ch	;8fca   ELSEPRINTINT(S(T,R)),
	defb 000h	;8fd8
l1610_fin:
; La siguiente
l1630:
	defw l1630_fin,1630		;8fd9   1630
	defb 083h,03ah	;8fdd   NEXT:
	defb 083h,03ah	;8fdf   NEXT:
	defb 08eh	;8fe1   RETURN
	defb 000h	;8fe2
l1630_fin:
; El tanto por ciento del escudo, hasta 75
l1650:
	defw l1650_fin,1650		;8fe3   1650
	defb 050h,04eh,0efh,045h,030h,03ah	;8fe7   PN=E0:
	defb 050h,04dh,0efh,00fh,04bh,03ah	;8fed   PM=75:
	defb 08dh,00dh,051h,084h,03ah	;8ff3   GOSUB430:
	defb 091h,022h,020h,053h,048h,049h,045h,04ch,044h,025h,020h,028h,031h,02dh,037h,035h,029h,022h,03bh,03ah	;8ff8   PRINT" SHIELD% (1-75)";:
	defb 08dh,00dh,02fh,080h,03ah	;900c   GOSUB5:
	defb 08bh,041h,024h,0efh,022h,072h,022h,0f7h,050h,04eh,0eeh,00fh,04bh,0dah	;9011   IFA$="r"ORPN>75THEN
	defb 00dh,0f1h,084h	;901f   500
	defb 03ah,0a1h,045h,030h,0efh,050h,04eh,03ah	;9022   ELSEE0=PN:
	defb 089h,00dh,02fh,085h	;902a   GOTO510
	defb 000h	;902e
l1650_fin:
; Cada torpedo, 500 de energia
l1680:
	defw l1680_fin,1680		;902f   1680
	defb 050h,04eh,0efh,012h,03ah	;9033   PN=1:
	defb 050h,04dh,0efh,049h,03ah	;9038   PM=I:
	defb 08dh,00dh,051h,084h,03ah	;903d   GOSUB430:
	defb 091h,022h,020h,048h,04fh,057h,020h,04dh,041h,04eh,059h,020h,028h,035h,030h,030h,075h,06eh,069h,074h,073h,02fh,054h,04fh	;9042   PRINT" HOW MANY (500units/TORP) ?";:
	defb 052h,050h,029h,020h,03fh,022h,03bh,03ah	;905a
	defb 08dh,00dh,02fh,080h,03ah	;9062   GOSUB5:
	defb 08bh,041h,024h,0efh,022h,072h,022h,0f7h,050h,04eh,0eeh,049h,0dah	;9067   IFA$="r"ORPN>ITHEN
	defb 00dh,0f1h,084h	;9074   500
	defb 03ah,0a1h,049h,0efh,049h,0f2h,050h,04eh,03ah	;9077   ELSEI=I-PN:
	defb 045h,0efh,045h,0f1h,050h,04eh,0f3h,01ch,0f4h,001h,03ah	;9080   E=E+PN*500:
	defb 089h,00dh,02fh,085h	;908b   GOTO510
	defb 000h	;908f
l1680_fin:
; La orden 5
l1740:
	defw l1740_fin,1740		;9090   1740
	defb 08dh,00dh,09dh,090h,03ah	;9094   GOSUB1750:
	defb 089h,00dh,02fh,085h	;9099   GOTO510
	defb 000h	;909d
l1740_fin:

lista_de_averias:
; Los ocho aparatos
l1750:
	defw l1750_fin,1750		;909e   1750
	defb 08bh,051h,028h,016h,029h,0f0h,057h,0dah	;90a2   IFQ(5)<WTHEN
	defb 08eh	;90aa   RETURN
	defb 03ah,0a1h,0d8h,00fh,012h,02ch,00fh,00eh,03ah	;90ab   ELSELOCATE18,14:
	defb 091h,0dfh,00fh,014h,029h,03ah	;90b4   PRINTSPC(20):
	defb 082h,054h,0efh,012h,0d9h,019h	;90ba   FORT=1TO8
	defb 000h	;90c0
l1750_fin:
; Bien, o cuanto falta para que se arregle solo
l1760:
	defw l1760_fin,1760		;90c1   1760
	defb 0d8h,00fh,012h,02ch,054h,0f1h,00fh,00eh,03ah	;90c5   LOCATE18,T+14:
	defb 091h,022h,03ah,022h,03bh,0ffh,081h,028h,043h,024h,028h,054h,029h,0f1h,022h,020h,020h,020h,022h,02ch,019h,029h,03bh,022h	;90ce   PRINT":";LEFT$(C$(T)+"   ",8);" ";:
	defb 020h,022h,03bh,03ah	;90e6
	defb 08bh,051h,028h,054h,029h,0eeh,0efh,057h,0dah	;90ea   IFQ(T)>=WTHEN
	defb 091h,022h,04fh,04bh,021h,022h,03bh	;90f3   PRINT"OK!";
	defb 03ah,0a1h,091h,0e4h,022h,044h,04fh,057h,04eh,028h,023h,023h,02eh,023h,023h,029h,022h,03bh,0ffh,085h,028h,028h,057h,0f2h	;90fa   ELSEPRINTUSING"DOWN(##.##)";INT((W-Q(T))*100)/100;:
	defb 051h,028h,054h,029h,029h,0f3h,00fh,064h,029h,0f4h,00fh,064h,03bh,03ah	;9112
	defb 089h,00dh,058h,091h	;9120   GOTO1770
	defb 000h	;9124
l1760_fin:
; De los dos motores, los grados. Los lee cruzados: 9-T cambia el 6 por el 3 y el 7 por el 2, que es donde estan
l1765:
	defw l1765_fin,1765		;9125   1765
	defb 08bh,054h,0efh,017h,0f7h,054h,0efh,018h,0dah	;9129   IFT=6ORT=7THEN
	defb 091h,0e4h,022h,023h,023h,023h,0dfh,043h,022h,03bh,028h,057h,0f2h,057h,028h,01ah,0f2h,054h,029h,029h,0f3h,00fh,00ah,03bh	;9132   PRINTUSING"###゜C";(W-W(9-T))*10;:
	defb 03ah	;914a
	defb 091h,022h,020h,020h,020h,022h,03bh	;914b   PRINT"   ";
	defb 03ah,0a1h,091h,0dfh,019h,029h	;9152   ELSEPRINTSPC(8)
	defb 000h	;9158
l1765_fin:
; El siguiente
l1770:
	defw l1770_fin,1770		;9159   1770
	defb 083h,03ah	;915d   NEXT:
	defb 08eh	;915f   RETURN
	defb 000h	;9160
l1770_fin:
; Sin estrella no hay energia
l1780:
	defw l1780_fin,1780		;9161   1780
	defb 08bh,048h,0efh,011h,0dah	;9165   IFH=0THEN
	defb 091h,022h,04eh,04fh,020h,053h,054h,041h,052h,021h,022h,03ah	;916a   PRINT"NO STAR!":
	defb 089h,00dh,02fh,085h	;9176   GOTO510
	defb 000h	;917a
l1780_fin:
; "¿Cuanto tiempo?", hasta 10
l1800:
	defw l1800_fin,1800		;917b   1800
	defb 050h,04eh,0efh,012h,03ah	;917f   PN=1:
	defb 050h,04dh,0efh,00fh,00ah,03ah	;9184   PM=10:
	defb 08dh,00dh,051h,084h,03ah	;918a   GOSUB430:
	defb 091h,022h,048h,04fh,057h,020h,04dh,041h,04eh,059h,020h,054h,049h,04dh,045h,053h,022h,03bh,03ah	;918f   PRINT"HOW MANY TIMES";:
	defb 08dh,00dh,02fh,080h,03ah	;91a2   GOSUB5:
	defb 08bh,050h,04eh,0f0h,011h,0f7h,057h,0f0h,050h,04eh,0f7h,050h,04eh,0eeh,00fh,00ah,0dah	;91a7   IFPN<0ORW<PNORPN>10THEN
	defb 00dh,0f1h,084h	;91b8   500
	defb 000h	;91bb
l1800_fin:
; 64 por cada estrella y unidad de tiempo
l1810:
	defw l1810_fin,1810		;91bc   1810
	defb 045h,0efh,045h,0f1h,050h,04eh,0f3h,00fh,040h,0f3h,048h,03ah	;91c0   E=E+PN*64*H:
	defb 057h,0efh,057h,0f2h,050h,04eh,03ah	;91cc   W=W-PN:
	defb 091h	;91d3   PRINT
	defb 000h	;91d4
l1810_fin:
; Lo que ha ganado
l1820:
	defw l1820_fin,1820		;91d5   1820
	defb 091h,020h,022h,020h,043h,048h,041h,052h,047h,045h,020h,045h,04eh,045h,052h,047h,059h,020h,049h,053h,020h,022h,050h,04eh	;91d9   PRINT " CHARGE ENERGY IS "PN*64*H" UNITS":
	defb 0f3h,00fh,040h,0f3h,048h,022h,020h,055h,04eh,049h,054h,053h,022h,03ah	;91f1
	defb 089h,00dh,02fh,085h	;91ff   GOTO510
	defb 000h	;9203
l1820_fin:
; "¡Recalentado!"
l1860:
	defw l1860_fin,1860		;9204   1860
	defb 0c1h,022h,056h,031h,035h,04fh,036h,041h,032h,022h,03ah	;9208   PLAY"V15O6A2":
	defb 091h,022h,020h,04fh,056h,045h,052h,048h,045h,041h,054h,021h,021h,022h,03ah	;9213   PRINT" OVERHEAT!!":
	defb 089h,00dh,02fh,085h	;9222   GOTO510
	defb 000h	;9226
l1860_fin:

; ===== EL SENSOR LARGO =====
; La orden 3
l1875:
	defw l1875_fin,1875		;9227   1875
	defb 08dh,00dh,034h,092h,03ah	;922b   GOSUB1880:
	defb 089h,00dh,02fh,085h	;9230   GOTO510
	defb 000h	;9234
l1875_fin:

sensor_largo:
; Una decima de tiempo
l1880:
	defw l1880_fin,1880		;9235   1880
	defb 057h,0efh,057h,0f2h,01dh,040h,010h,000h,000h	;9239   W=W-.1
	defb 000h	;9242
l1880_fin:

mira_alrededor:
; Los nueve cuadrantes de alrededor
l1890:
	defw l1890_fin,1890		;9243   1890
	defb 08bh,051h,028h,014h,029h,0f0h,057h,0dah	;9247   IFQ(3)<WTHEN
	defb 08eh	;924f   RETURN
	defb 03ah,0a1h,082h,054h,031h,0efh,058h,058h,0f2h,012h,0d9h,058h,058h,0f1h,012h,03ah	;9250   ELSEFORT1=XX-1TOXX+1:
	defb 082h,052h,031h,0efh,059h,059h,0f2h,012h,0d9h,059h,059h,0f1h,012h,03ah	;9260   FORR1=YY-1TOYY+1:
	defb 054h,0efh,054h,031h,03ah	;926e   T=T1:
	defb 052h,0efh,052h,031h	;9273   R=R1
	defb 000h	;9277
l1890_fin:
; Dando la vuelta por los bordes
l1900:
	defw l1900_fin,1900		;9278   1900
	defb 054h,0efh,028h,054h,031h,0f1h,018h,029h,0fbh,019h,0f1h,012h,03ah	;927c   T=(T1+7)MOD8+1:
	defb 052h,0efh,028h,052h,031h,0f1h,018h,029h,0fbh,019h,0f1h,012h	;9289   R=(R1+7)MOD8+1
	defb 000h	;9295
l1900_fin:
; Quita la marca de no visto
l1940:
	defw l1940_fin,1940		;9296   1940
	defb 08bh,04ch,028h,054h,02ch,052h,029h,0eeh,01ch,00fh,027h,0dah	;929a   IFL(T,R)>9999THEN
	defb 04ch,028h,054h,02ch,052h,029h,0efh,04ch,028h,054h,02ch,052h,029h,0f2h,01ch,010h,027h	;92a6   L(T,R)=L(T,R)-10000
	defb 000h	;92b7
l1940_fin:
; El siguiente
l1960:
	defw l1960_fin,1960		;92b8   1960
	defb 083h,020h,052h,031h,02ch,054h,031h	;92bc   NEXT R1,T1
	defb 000h	;92c3
l1960_fin:

pinta_la_galaxia:
; El mapa de la galaxia: tres cifras por cuadrante, o asteriscos
l1980:
	defw l1980_fin,1980		;92c4   1980
	defb 0d8h,011h,02ch,011h,03ah	;92c8   LOCATE0,0:
	defb 082h,054h,025h,0efh,012h,0d9h,019h,03ah	;92cd   FORT%=1TO8:
	defb 082h,052h,025h,0efh,012h,0d9h,019h,03ah	;92d5   FORR%=1TO8:
	defb 0d8h,052h,025h,0f3h,015h,0f2h,015h,02ch,054h,025h,0f2h,012h,03ah	;92dd   LOCATER%*4-4,T%-1:
	defb 04ch,025h,0efh,04ch,028h,054h,025h,02ch,052h,025h,029h,03ah	;92ea   L%=L(T%,R%):
	defb 08bh,04ch,025h,0eeh,01ch,00fh,027h,0dah	;92f6   IFL%>9999THEN
	defb 091h,022h,02ah,02ah,02ah,022h,03bh	;92fe   PRINT"***";
	defb 03ah,0a1h,08bh,054h,025h,0efh,058h,058h,0f6h,052h,025h,0efh,059h,059h,0dah	;9305   ELSEIFT%=XXANDR%=YYTHEN
	defb 091h,022h,0dbh,0dbh,0dbh,022h,03bh	;9314   PRINT"ロロロ";
	defb 03ah,0a1h,091h,0e4h,022h,023h,023h,023h,022h,03bh,04ch,025h,03bh	;931b   ELSEPRINTUSING"###";L%;
	defb 000h	;9328
l1980_fin:
; El siguiente
l2020:
	defw l2020_fin,2020		;9329   2020
	defb 083h,052h,025h,02ch,054h,025h,03ah	;932d   NEXTR%,T%:
	defb 089h,00dh,074h,084h	;9334   GOTO440
	defb 000h	;9338
l2020_fin:
; Lo mismo que hace la 1980. No llega nadie
l2040:
	defw l2040_fin,2040		;9339   2040
	defb 08bh,054h,025h,0efh,058h,058h,0f6h,052h,025h,0efh,059h,059h,0dah	;933d   IFT%=XXANDR%=YYTHEN
	defb 091h,022h,0dbh,0dbh,0dbh,022h,03bh,03ah	;934a   PRINT"ロロロ";:
	defb 08eh	;9352   RETURN
	defb 03ah,0a1h,091h,0e4h,022h,023h,023h,023h,022h,03bh,04ch,025h,03bh,03ah	;9353   ELSEPRINTUSING"###";L%;:
	defb 08eh	;9361   RETURN
	defb 000h	;9362
l2040_fin:

cuadro_de_mandos:
; Sin pasar de 9999
l2100:
	defw l2100_fin,2100		;9363   2100
	defb 053h,024h,0efh,0e3h,028h,019h,02ch,00fh,01dh,029h,0f1h,0ffh,096h,028h,00fh,01fh,029h,03ah	;9367   S$=STRING$(8,29)+CHR$(31):
	defb 08bh,045h,0eeh,01ch,00fh,027h,0dah	;9379   IFE>9999THEN
	defb 045h,0efh,01ch,00fh,027h	;9380   E=9999
	defb 03ah,0a1h,08bh,045h,0f0h,011h,0dah	;9385   ELSEIFE<0THEN
	defb 045h,0efh,0f2h,012h	;938c   E=-1
	defb 000h	;9390
l2100_fin:
; Sin pasar de 9999
l2112:
	defw l2112_fin,2112		;9391   2112
	defb 08bh,045h,031h,0eeh,01ch,00fh,027h,0dah	;9395   IFE1>9999THEN
	defb 045h,031h,0efh,01ch,00fh,027h	;939d   E1=9999
	defb 03ah,0a1h,08bh,045h,031h,0f0h,011h,0dah	;93a3   ELSEIFE1<0THEN
	defb 045h,031h,0efh,0f2h,012h	;93ab   E1=-1
	defb 000h	;93b0
l2112_fin:
; Energia, escudo, Klimzon y tripulacion
l2120:
	defw l2120_fin,2120		;93b1   2120
	defb 0d8h,00fh,01fh,02ch,011h,03ah	;93b5   LOCATE31,0:
	defb 091h,0e4h,022h,03ah,045h,04eh,020h,023h,023h,023h,023h,022h,03bh,045h,03bh,03ah	;93bb   PRINTUSING":EN ####";E;:
	defb 091h,0e4h,053h,024h,0f1h,022h,03ah,053h,048h,020h,023h,023h,023h,023h,022h,03bh,045h,031h,03bh,03ah	;93cb   PRINTUSINGS$+":SH ####";E1;:
	defb 091h,0e4h,053h,024h,0f1h,022h,03ah,04bh,04ch,049h,020h,023h,023h,023h,022h,03bh,04bh,04ch,03bh,03ah	;93df   PRINTUSINGS$+":KLI ###";KL;:
	defb 091h,0e4h,053h,024h,0f1h,022h,03ah,043h,052h,045h,020h,023h,023h,023h,022h,03bh,04dh,03bh	;93f3   PRINTUSINGS$+":CRE ###";M;
	defb 000h	;9405
l2120_fin:
; Tiempo, torpedos y bases
l2160:
	defw l2160_fin,2160		;9406   2160
	defb 091h,0e4h,053h,024h,0f1h,022h,03ah,054h,049h,04dh,045h,023h,023h,023h,022h,03bh,057h,03bh,03ah	;940a   PRINTUSINGS$+":TIME###";W;:
	defb 091h,0e4h,053h,024h,0f1h,022h,03ah,054h,04fh,052h,050h,020h,023h,023h,022h,03bh,049h,03bh,03ah	;941d   PRINTUSINGS$+":TORP ##";I;:
	defb 091h,0e4h,053h,024h,0f1h,022h,03ah,042h,041h,053h,045h,023h,023h,023h,022h,03bh,042h,041h,03bh	;9430   PRINTUSINGS$+":BASE###";BA;
	defb 000h	;9443
l2160_fin:
; Rojo, si hay Klimzon; amarillo, si falta energia; azul, si hay base; si no, verde
l2190:
	defw l2190_fin,2190		;9444   2190
	defb 0d8h,00fh,01fh,02ch,018h,03ah	;9448   LOCATE31,7:
	defb 08bh,020h,056h,0f0h,0eeh,011h,020h,0dah	;944e   IF V<>0 THEN
	defb 020h,091h,022h,03ah,02dh,020h,052h,045h,044h,020h,02dh,022h,03bh,020h,020h	;9456    PRINT":- RED -";  
	defb 03ah,0a1h,020h,08bh,020h,045h,0f0h,01ch,0e8h,003h,020h,0dah	;9465   ELSE IF E<1000 THEN
	defb 091h,022h,03ah,02ah,059h,045h,04ch,04ch,04fh,057h,022h,020h	;9471   PRINT":*YELLOW" 
	defb 03ah,0a1h,020h,08bh,020h,048h,031h,020h,0dah	;947d   ELSE IF H1 THEN
	defb 020h,091h,022h,03ah,02dh,042h,04ch,055h,045h,02dh,022h,03bh,020h	;9486    PRINT":-BLUE-"; 
	defb 03ah,0a1h,020h,091h,022h,03ah,02dh,047h,052h,045h,045h,04eh,02dh,022h,03bh	;9493   ELSE PRINT":-GREEN-";
	defb 000h	;94a2
l2190_fin:
; Listo
l2240:
	defw l2240_fin,2240		;94a3   2240
	defb 08eh	;94a7   RETURN
	defb 000h	;94a8
l2240_fin:

; ===== LO QUE HACEN LOS KLIMZON =====

un_klimzon_se_mueve:
; Solo los que tengan menos de mil de energia, y solo en combate
l2250:
	defw l2250_fin,2250		;94a9   2250
	defb 08dh,00dh,0f0h,096h,03ah	;94ad   GOSUB2550:
	defb 054h,04dh,0efh,0deh,052h,028h,019h,029h,03ah	;94b2   TM=FNR(8):
	defb 052h,04dh,0efh,0deh,052h,028h,019h,029h,03ah	;94bb   RM=FNR(8):
	defb 08bh,053h,028h,054h,04dh,02ch,052h,04dh,029h,0f0h,017h,0f7h,053h,028h,054h,04dh,02ch,052h,04dh,029h,0eeh,01ch,0e8h,003h	;94c4   IFS(TM,RM)<6ORS(TM,RM)>1000ORMD=0THEN
	defb 0f7h,04dh,044h,0efh,011h,0dah	;94dc
	defb 08eh	;94e2   RETURN
	defb 000h	;94e3
l2250_fin:
; Lo borra de donde estaba
l2280:
	defw l2280_fin,2280		;94e4   2280
	defb 0ffh,085h,045h,052h,0ffh,094h,0ebh,03ah	;94e8   INTERVALOFF:
	defb 046h,058h,0efh,054h,04dh,03ah	;94f0   FX=TM:
	defb 046h,059h,0efh,052h,04dh,03ah	;94f6   FY=RM:
	defb 0b3h,0c7h,019h,02ch,028h,046h,059h,0f3h,00fh,010h,0f1h,019h,02ch,046h,058h,0f3h,00fh,010h,0f1h,00fh,020h,029h,02ch,019h	;94fc   PUTSPRITE8,(FY*16+8,FX*16+32),8,6:
	defb 02ch,017h,03ah	;9514
	defb 08dh,00dh,0ceh,0b2h,03ah	;9517   GOSUB29700:
	defb 041h,024h,0efh,0ffh,093h,028h,052h,04dh,029h,0f1h,0ffh,093h,028h,0f2h,054h,04dh,029h,0f1h,022h,020h,022h,0f1h,04bh,04ch	;951c   A$=STR$(RM)+STR$(-TM)+" "+KL$+" "
	defb 024h,0f1h,022h,020h,022h	;9534
	defb 000h	;9539
l2280_fin:
; Se lleva su energia
l2290:
	defw l2290_fin,2290		;953a   2290
	defb 053h,04dh,0efh,053h,028h,054h,04dh,02ch,052h,04dh,029h,03ah	;953e   SM=S(TM,RM):
	defb 053h,028h,054h,04dh,02ch,052h,04dh,029h,0efh,011h	;954a   S(TM,RM)=0
	defb 000h	;9554
l2290_fin:
; A una casilla de al lado
l2300:
	defw l2300_fin,2300		;9555   2300
	defb 04fh,04dh,025h,0efh,0deh,052h,028h,014h,029h,0f2h,013h,03ah	;9559   OM%=FNR(3)-2:
	defb 050h,04dh,025h,0efh,0deh,052h,028h,014h,029h,0f2h,013h,03ah	;9565   PM%=FNR(3)-2:
	defb 08bh,04fh,04dh,025h,0efh,011h,0f6h,050h,04dh,025h,0efh,011h,0dah	;9571   IFOM%=0ANDPM%=0THEN
	defb 00dh,054h,095h	;957e   2300
	defb 03ah,0a1h,054h,04dh,0efh,054h,04dh,0f1h,04fh,04dh,025h,03ah	;9581   ELSETM=TM+OM%:
	defb 052h,04dh,0efh,052h,04dh,0f1h,050h,04dh,025h	;958d   RM=RM+PM%
	defb 000h	;9596
l2300_fin:
; Si se sale del cuadrante, se va
l2310:
	defw l2310_fin,2310		;9597   2310
	defb 08bh,054h,04dh,0f0h,012h,0f7h,054h,04dh,0eeh,019h,0f7h,052h,04dh,0f0h,012h,0f7h,052h,04dh,0eeh,019h,020h,0dah	;959b   IFTM<1ORTM>8ORRM<1ORRM>8 THEN
	defb 00dh,04ch,096h	;95b1   2350
	defb 000h	;95b4
l2310_fin:
; Si esta ocupada, tambien; si no, se mueve
l2320:
	defw l2320_fin,2320		;95b5   2320
	defb 08bh,053h,028h,054h,04dh,02ch,052h,04dh,029h,0dah	;95b9   IFS(TM,RM)THEN
	defb 00dh,04ch,096h	;95c3   2350
	defb 03ah,0a1h,082h,04bh,04dh,025h,0efh,012h,0d9h,00fh,010h,03ah	;95c6   ELSEFORKM%=1TO16:
	defb 0b3h,0c7h,019h,02ch,028h,046h,059h,0f3h,00fh,010h,0f1h,019h,0f1h,050h,04dh,025h,0f3h,04bh,04dh,025h,02ch,046h,058h,0f3h	;95d2   PUTSPRITE8,(FY*16+8+PM%*KM%,FX*16+32+OM%*KM%),8,6:
	defb 00fh,010h,0f1h,00fh,020h,0f1h,04fh,04dh,025h,0f3h,04bh,04dh,025h,029h,02ch,019h,02ch,017h,03ah	;95ea
	defb 083h	;95fd   NEXT
	defb 000h	;95fe
l2320_fin:
; "Se mueve"
l2330:
	defw l2330_fin,2330		;95ff   2330
	defb 041h,024h,0efh,041h,024h,0f1h,022h,04dh,04fh,056h,045h,020h,022h,03ah	;9603   A$=A$+"MOVE ":
	defb 058h,050h,0efh,052h,04dh,0f3h,00fh,010h,0f1h,019h,03ah	;9611   XP=RM*16+8:
	defb 059h,050h,0efh,054h,04dh,0f3h,00fh,010h,0f1h,00fh,020h,03ah	;961c   YP=TM*16+32:
	defb 08dh,00dh,00fh,0b1h,03ah	;9628   GOSUB29400:
	defb 08dh,00dh,0f8h,0a8h,03ah	;962d   GOSUB22998:
	defb 08dh,00dh,07ah,0b3h,03ah	;9632   GOSUB29995:
	defb 053h,028h,054h,04dh,02ch,052h,04dh,029h,0efh,053h,04dh,03ah	;9637   S(TM,RM)=SM:
	defb 0ffh,085h,045h,052h,0ffh,094h,095h,03ah	;9643   INTERVALON:
	defb 08eh	;964b   RETURN
	defb 000h	;964c
l2330_fin:
; "¡Se va!"
l2350:
	defw l2350_fin,2350		;964d   2350
	defb 08dh,00dh,0f8h,0a8h,03ah	;9651   GOSUB22998:
	defb 041h,024h,0efh,041h,024h,0f1h,022h,057h,041h,052h,050h,021h,022h,03ah	;9656   A$=A$+"WARP!":
	defb 08dh,00dh,07ah,0b3h,03ah	;9664   GOSUB29995:
	defb 0c1h,022h,053h,037h,04dh,035h,030h,030h,030h,04fh,033h,043h,033h,022h	;9669   PLAY"S7M5000O3C3"
	defb 000h	;9677
l2350_fin:
; A otro cuadrante cualquiera
l2360:
	defw l2360_fin,2360		;9678   2360
	defb 054h,04dh,0efh,0deh,052h,028h,019h,029h,03ah	;967c   TM=FNR(8):
	defb 052h,04dh,0efh,0deh,052h,028h,019h,029h,03ah	;9685   RM=FNR(8):
	defb 08bh,058h,058h,0efh,054h,04dh,0f6h,059h,059h,0efh,052h,04dh,0dah	;968e   IFXX=TMANDYY=RMTHEN
	defb 00dh,077h,096h	;969b   2360
	defb 000h	;969e
l2360_fin:
; Que deja de estar visto
l2370:
	defw l2370_fin,2370		;969f   2370
	defb 04ch,04dh,0efh,04ch,028h,054h,04dh,02ch,052h,04dh,029h,03ah	;96a3   LM=L(TM,RM):
	defb 08bh,04ch,04dh,0f0h,01ch,00fh,027h,0dah	;96af   IFLM<9999THEN
	defb 04ch,04dh,0efh,04ch,04dh,0f1h,01ch,010h,027h	;96b7   LM=LM+10000
	defb 000h	;96c0
l2370_fin:
; Uno menos aqui y uno mas alli
l2380:
	defw l2380_fin,2380		;96c1   2380
	defb 08bh,04ch,04dh,0eeh,01ch,093h,02ah,0dah	;96c5   IFLM>10899THEN
	defb 00dh,077h,096h	;96cd   2360
	defb 03ah,0a1h,056h,0efh,056h,0f2h,012h,03ah	;96d0   ELSEV=V-1:
	defb 04ch,028h,054h,04dh,02ch,052h,04dh,029h,0efh,04ch,04dh,0f1h,00fh,064h,03ah	;96d8   L(TM,RM)=LM+100:
	defb 0ffh,085h,045h,052h,0ffh,094h,095h,03ah	;96e7   INTERVALON:
	defb 08eh	;96ef   RETURN
	defb 000h	;96f0
l2380_fin:

llega_otro:
; De vez en cuando, y mas cuanta menos energia te quede
l2550:
	defw l2550_fin,2550		;96f1   2550
	defb 08bh,0ffh,088h,028h,012h,029h,0f0h,045h,0f4h,01dh,045h,099h,099h,090h,0f1h,01dh,040h,070h,000h,000h,0f7h,056h,0eeh,019h	;96f5   IFRND(1)<E/99999+.7ORV>8THEN
	defb 0dah	;970d
	defb 08eh	;970e   RETURN
	defb 000h	;970f
l2550_fin:
; De que cuadrante viene. Debia ser TM y RM, pero pone TM dos veces: la columna es la que hubiera
l2560:
	defw l2560_fin,2560		;9710   2560
	defb 054h,04dh,0efh,0deh,052h,028h,019h,029h,03ah	;9714   TM=FNR(8):
	defb 054h,04dh,0efh,0deh,052h,028h,019h,029h,03ah	;971d   TM=FNR(8):
	defb 08bh,054h,04dh,0efh,058h,058h,0f6h,052h,04dh,0efh,059h,059h,0dah	;9726   IFTM=XXANDRM=YYTHEN
	defb 00dh,00fh,097h	;9733   2560
	defb 03ah,0a1h,08bh,053h,028h,054h,04dh,02ch,052h,04dh,029h,0dah	;9736   ELSEIFS(TM,RM)THEN
	defb 08eh	;9742   RETURN
	defb 000h	;9743
l2560_fin:
; Tiene que haber alguno, y ya visto
l2580:
	defw l2580_fin,2580		;9744   2580
	defb 08bh,04ch,028h,054h,04dh,02ch,052h,04dh,029h,0eeh,01ch,00fh,027h,0f7h,04ch,028h,054h,04dh,02ch,052h,04dh,029h,0f0h,00fh	;9748   IFL(TM,RM)>9999ORL(TM,RM)<100THEN
	defb 064h,0dah	;9760
	defb 08eh	;9762   RETURN
	defb 000h	;9763
l2580_fin:
; Un aviso
l2590:
	defw l2590_fin,2590		;9764   2590
	defb 0c1h,022h,053h,037h,04dh,036h,039h,039h,039h,04fh,033h,041h,033h,022h,03ah	;9768   PLAY"S7M6999O3A3":
	defb 0ffh,085h,045h,052h,0ffh,094h,0ebh	;9777   INTERVALOFF
	defb 000h	;977e
l2590_fin:
; Lo pinta
l2600:
	defw l2600_fin,2600		;977f   2600
	defb 08bh,04dh,044h,0efh,011h,0dah	;9783   IFMD=0THEN
	defb 0d8h,052h,04dh,0f3h,013h,0f1h,012h,02ch,054h,04dh,0f1h,00fh,00eh,03ah	;9789   LOCATERM*2+1,TM+14:
	defb 091h,022h,04bh,022h	;9797   PRINT"K"
	defb 03ah,0a1h,058h,050h,0efh,052h,04dh,0f3h,00fh,010h,0f1h,019h,03ah	;979b   ELSEXP=RM*16+8:
	defb 059h,050h,0efh,054h,04dh,0f3h,00fh,010h,0f1h,00fh,020h,03ah	;97a8   YP=TM*16+32:
	defb 08dh,00dh,00fh,0b1h	;97b4   GOSUB29400
	defb 000h	;97b8
l2600_fin:
; Llega con energia nueva
l2610:
	defw l2610_fin,2610		;97b9   2610
	defb 056h,0efh,056h,0f1h,012h,03ah	;97bd   V=V+1:
	defb 056h,056h,0efh,056h,056h,0f1h,012h,03ah	;97c3   VV=VV+1:
	defb 053h,028h,054h,04dh,02ch,052h,04dh,029h,0efh,0ffh,088h,028h,012h,029h,0f3h,01ch,0a0h,00fh,0f1h,01ch,0e7h,003h	;97cb   S(TM,RM)=RND(1)*4000+999
	defb 000h	;97e1
l2610_fin:
; Uno menos alli
l2620:
	defw l2620_fin,2620		;97e2   2620
	defb 04ch,028h,054h,04dh,02ch,052h,04dh,029h,0efh,04ch,028h,054h,04dh,02ch,052h,04dh,029h,0f2h,00fh,064h,0f1h,01ch,010h,027h	;97e6   L(TM,RM)=L(TM,RM)-100+10000
	defb 000h	;97fe
l2620_fin:
; "Ha salido un Klimzon en..."
l2630:
	defw l2630_fin,2630		;97ff   2630
	defb 08dh,00dh,051h,084h,03ah	;9803   GOSUB430:
	defb 041h,024h,0efh,022h,043h,041h,04dh,045h,020h,04fh,055h,054h,020h,022h,0f1h,04bh,04ch,024h,0f1h,022h,020h,061h,074h,022h	;9808   A$="CAME OUT "+KL$+" at"+STR$(RM)+STR$(-TM):
	defb 0f1h,0ffh,093h,028h,052h,04dh,029h,0f1h,0ffh,093h,028h,0f2h,054h,04dh,029h,03ah	;9820
	defb 055h,053h,0efh,011h,03ah	;9830   US=0:
	defb 08bh,04dh,044h,0efh,012h,0dah	;9835   IFMD=1THEN
	defb 00dh,08ch,0b3h	;983b   29996
	defb 03ah,0a1h,08dh,00dh,051h,084h,03ah	;983e   ELSEGOSUB430:
	defb 091h,041h,024h,03ah	;9845   PRINTA$:
	defb 08eh	;9849   RETURN
	defb 000h	;984a
l2630_fin:

; ===== LAS AVERIAS =====

averia:
; Un aparato, y de una a seis unidades de tiempo. La lista de averias no se estropea: le toca a la computadora
l2910:
	defw l2910_fin,2910		;984b   2910
	defb 052h,032h,0efh,0ffh,088h,028h,012h,029h,0f3h,016h,0f1h,012h,03ah	;984f   R2=RND(1)*5+1:
	defb 054h,032h,0efh,0deh,052h,028h,01ah,029h,03ah	;985c   T2=FNR(9):
	defb 08bh,054h,032h,0eeh,019h,0f7h,054h,032h,0efh,016h,0dah	;9865   IFT2>8ORT2=5THEN
	defb 054h,032h,0efh,019h	;9870   T2=8
	defb 000h	;9874
l2910_fin:
; Si ya estaba, nada
l2930:
	defw l2930_fin,2930		;9875   2930
	defb 08bh,051h,028h,054h,032h,029h,0f0h,057h,0dah	;9879   IFQ(T2)<WTHEN
	defb 08eh	;9882   RETURN
	defb 03ah,0a1h,051h,028h,054h,032h,029h,0efh,057h,0f2h,052h,032h	;9883   ELSEQ(T2)=W-R2
	defb 000h	;988f
l2930_fin:

dice_la_averia:
; "... esta averiado", y cuanto le queda
l2950:
	defw l2950_fin,2950		;9890   2950
	defb 041h,024h,0efh,0ffh,081h,028h,043h,024h,028h,054h,032h,029h,0f1h,022h,020h,020h,020h,022h,02ch,00fh,00ah,029h,0f1h,022h	;9894   A$=LEFT$(C$(T2)+"   ",10)+" is BREAKDOWN"
	defb 020h,069h,073h,020h,042h,052h,045h,041h,04bh,044h,04fh,057h,04eh,022h	;98ac
	defb 000h	;98ba
l2950_fin:
; "... esta averiado", y cuanto le queda
l2960:
	defw l2960_fin,2960		;98bb   2960
	defb 08dh,00dh,0adh,09eh,03ah	;98bf   GOSUB3920:
	defb 041h,024h,0efh,041h,024h,0f1h,0ffh,093h,028h,0ffh,085h,028h,028h,057h,0f2h,051h,028h,054h,032h,029h,029h,0f3h,00fh,064h	;98c4   A$=A$+STR$(INT((W-Q(T2))*100)/100)+"time":
	defb 029h,0f4h,00fh,064h,029h,0f1h,022h,074h,069h,06dh,065h,022h,03ah	;98dc
	defb 08bh,04dh,044h,0efh,012h,0dah	;98e9   IFMD=1THEN
	defb 08dh,00dh,07ah,0b3h,03ah	;98ef   GOSUB29995:
	defb 08bh,054h,032h,0efh,015h,0dah	;98f4   IFT2=4THEN
	defb 00dh,010h,099h	;98fa   2965
	defb 03ah,0a1h,08eh	;98fd   ELSERETURN
	defb 03ah,0a1h,0d8h,011h,02ch,00fh,00ah,03ah	;9900   ELSELOCATE0,10:
	defb 091h,041h,024h,03ah	;9908   PRINTA$:
	defb 089h,00dh,09dh,090h	;990c   GOTO1750
	defb 000h	;9910
l2960_fin:

fondo_del_sector:
; El cuadro del combate, negro, o rojo si falla el sensor corto
l2965:
	defw l2965_fin,2965		;9911   2965
	defb 0afh,028h,00fh,015h,02ch,00fh,02dh,029h,0f2h,028h,00fh,09bh,02ch,00fh,0b3h,029h,02ch,012h,0f2h,028h,051h,028h,015h,029h	;9915   LINE(21,45)-(155,179),1-(Q(4)<W)*7,BF:
	defb 0f0h,057h,029h,0f3h,018h,02ch,042h,046h,03ah	;992d
	defb 08eh	;9936   RETURN
	defb 000h	;9937
l2965_fin:

seno_y_coseno:
; Un REM: aqui se entra a veces
l2970:
	defw l2970_fin,2970		;9938   2970
	defb 08fh	;993c   REM
	defb 000h	;993d
l2970_fin:

seno_y_coseno_2:
; Del rumbo en grados
l2980:
	defw l2980_fin,2980		;993e   2980
	defb 041h,0efh,0ffh,089h,028h,04fh,0f3h,01dh,041h,031h,041h,060h,0f4h,00fh,0b4h,029h,03ah	;9942   A=SIN(O*3.1416/180):
	defb 042h,0efh,0ffh,08ch,028h,04fh,0f3h,01dh,041h,031h,041h,060h,0f4h,00fh,0b4h,029h,03ah	;9953   B=COS(O*3.1416/180):
	defb 08eh	;9964   RETURN
	defb 000h	;9965
l2980_fin:

atraca:
; Un REM
l3010:
	defw l3010_fin,3010		;9966   3010
	defb 08fh	;996a   REM
	defb 000h	;996b
l3010_fin:

atraca_en_combate:
; Unas notas
l3030:
	defw l3030_fin,3030		;996c   3030
	defb 0c1h,022h,053h,039h,04dh,035h,030h,030h,030h,04fh,035h,04ch,031h,036h,043h,045h,047h,04fh,036h,043h,031h,022h	;9970   PLAY"S9M5000O5L16CEGO6C1"
	defb 000h	;9986
l3030_fin:
; Enfria los tres primeros
l3040:
	defw l3040_fin,3040		;9987   3040
	defb 082h,054h,0efh,012h,0d9h,014h,03ah	;998b   FORT=1TO3:
	defb 057h,028h,054h,029h,0efh,057h,028h,054h,029h,0f1h,00fh,014h,03ah	;9992   W(T)=W(T)+20:
	defb 083h	;999f   NEXT
	defb 000h	;99a0
l3040_fin:
; La base se gasta: una menos
l3050:
	defw l3050_fin,3050		;99a1   3050
	defb 057h,0efh,057h,0f2h,01dh,040h,030h,000h,000h,03ah	;99a5   W=W-.3:
	defb 042h,041h,0efh,042h,041h,0f2h,012h,03ah	;99af   BA=BA-1:
	defb 048h,031h,0efh,048h,031h,0f2h,012h	;99b7   H1=H1-1
	defb 000h	;99be
l3050_fin:

llena_el_deposito:
; 9000 de energia, 9000 de escudo y veinte torpedos
l3052:
	defw l3052_fin,3052		;99bf   3052
	defb 045h,0efh,01ch,028h,023h,03ah	;99c3   E=9000:
	defb 045h,031h,0efh,01ch,028h,023h,03ah	;99c9   E1=9000:
	defb 049h,0efh,00fh,014h,03ah	;99d0   I=20:
	defb 08eh	;99d5   RETURN
	defb 000h	;99d6
l3052_fin:

hacia_la_nave:
; Cuanto avanza un torpedo suyo en cada paso, de sexto en sexto de casilla
l3060:
	defw l3060_fin,3060		;99d7   3060
	defb 053h,0efh,059h,0f2h,044h,059h,025h,03ah	;99db   S=Y-DY%:
	defb 04ch,0efh,058h,0f2h,044h,058h,025h,03ah	;99e3   L=X-DX%:
	defb 08bh,0ffh,086h,028h,053h,029h,0eeh,0ffh,086h,028h,04ch,029h,0dah	;99eb   IFABS(S)>ABS(L)THEN
	defb 055h,041h,0efh,012h,03ah	;99f8   UA=1:
	defb 055h,042h,0efh,0ffh,086h,028h,04ch,0f4h,053h,029h	;99fd   UB=ABS(L/S)
	defb 03ah,0a1h,055h,042h,0efh,012h,03ah	;9a07   ELSEUB=1:
	defb 055h,041h,0efh,0ffh,086h,028h,053h,0f4h,04ch,029h	;9a0e   UA=ABS(S/L)
	defb 000h	;9a18
l3060_fin:
; Cuanto avanza un torpedo suyo en cada paso, de sexto en sexto de casilla
l3071:
	defw l3071_fin,3071		;9a19   3071
	defb 08bh,020h,058h,0f0h,044h,058h,025h,0dah	;9a1d   IF X<DX%THEN
	defb 055h,042h,0efh,0f2h,055h,042h	;9a25   UB=-UB
	defb 000h	;9a2b
l3071_fin:
; Cuanto avanza un torpedo suyo en cada paso, de sexto en sexto de casilla
l3100:
	defw l3100_fin,3100		;9a2c   3100
	defb 08bh,059h,0f0h,044h,059h,025h,0dah	;9a30   IFY<DY%THEN
	defb 055h,041h,0efh,0f2h,055h,041h	;9a37   UA=-UA
	defb 000h	;9a3d
l3100_fin:
; Cuanto avanza un torpedo suyo en cada paso, de sexto en sexto de casilla
l3110:
	defw l3110_fin,3110		;9a3e   3110
	defb 055h,041h,0efh,055h,041h,0f4h,017h,03ah	;9a42   UA=UA/6:
	defb 055h,042h,0efh,055h,042h,0f4h,017h,03ah	;9a4a   UB=UB/6:
	defb 08eh	;9a52   RETURN
	defb 000h	;9a53
l3110_fin:

; ===== EL FINAL =====
; La marcha funebre
l3120:
	defw l3120_fin,3120		;9a54   3120
	defb 08dh,00dh,051h,084h,03ah	;9a58   GOSUB430:
	defb 054h,024h,0efh,022h,054h,031h,031h,030h,056h,039h,04fh,035h,022h,03ah	;9a5d   T$="T110V9O5":
	defb 0c1h,020h,054h,024h,02ch,054h,024h,02ch,054h,024h	;9a6b   PLAY T$,T$,T$
	defb 000h	;9a75
l3120_fin:
; La marcha funebre
l3122:
	defw l3122_fin,3122		;9a76   3122
	defb 0c1h,022h,04ch,031h,036h,043h,038h,043h,052h,031h,036h,043h,038h,052h,031h,036h,043h,033h,032h,052h,033h,032h,043h,032h	;9a7a   PLAY"L16C8CR16C8R16C32R32C2C8CR16C8R16C32R32C2","L16A8AR16A8R16A32R32A2G8GR16G8R16G32R32G2","S9M5000L4O3FCO2AFO3GECO2G"
	defb 043h,038h,043h,052h,031h,036h,043h,038h,052h,031h,036h,043h,033h,032h,052h,033h,032h,043h,032h,022h,02ch,022h,04ch,031h	;9a92
	defb 036h,041h,038h,041h,052h,031h,036h,041h,038h,052h,031h,036h,041h,033h,032h,052h,033h,032h,041h,032h,047h,038h,047h,052h	;9aaa
	defb 031h,036h,047h,038h,052h,031h,036h,047h,033h,032h,052h,033h,032h,047h,032h,022h,02ch,022h,053h,039h,04dh,035h,030h,030h	;9ac2
	defb 030h,04ch,034h,04fh,033h,046h,043h,04fh,032h,041h,046h,04fh,033h,047h,045h,043h,04fh,032h,047h,022h	;9ada
	defb 000h	;9aee
l3122_fin:
; La marcha funebre
l3123:
	defw l3123_fin,3123		;9aef   3123
	defb 0c1h,022h,04ch,031h,036h,046h,038h,046h,052h,031h,036h,046h,038h,052h,031h,036h,046h,033h,032h,052h,033h,032h,046h,034h	;9af3   PLAY"L16F8FR16F8R16F32R32F4L12BABL16O6C8CR16C8C32R32C2","L16O4B8BR16B8R16B32R32B4B4O4C8CR16C8R16C32R32C2","O3DO2BGDO3CO2GC2"
	defb 04ch,031h,032h,042h,041h,042h,04ch,031h,036h,04fh,036h,043h,038h,043h,052h,031h,036h,043h,038h,043h,033h,032h,052h,033h	;9b0b
	defb 032h,043h,032h,022h,02ch,022h,04ch,031h,036h,04fh,034h,042h,038h,042h,052h,031h,036h,042h,038h,052h,031h,036h,042h,033h	;9b23
	defb 032h,052h,033h,032h,042h,034h,042h,034h,04fh,034h,043h,038h,043h,052h,031h,036h,043h,038h,052h,031h,036h,043h,033h,032h	;9b3b
	defb 052h,033h,032h,043h,032h,022h,02ch,022h,04fh,033h,044h,04fh,032h,042h,047h,044h,04fh,033h,043h,04fh,032h,047h,043h,032h	;9b53
	defb 022h	;9b6b
	defb 000h	;9b6c
l3123_fin:
; "¡Enterprise destruida!"
l3140:
	defw l3140_fin,3140		;9b6d   3140
	defb 091h,022h,020h,020h,020h,022h,045h,024h,03bh,044h,024h,03ah	;9b71   PRINT"   "E$;D$:
	defb 091h,03ah	;9b7d   PRINT:
	defb 089h,00dh,026h,09dh	;9b7f   GOTO3400
	defb 000h	;9b83
l3140_fin:
; La musica de haber ganado
l3250:
	defw l3250_fin,3250		;9b84   3250
	defb 091h,0ffh,096h,028h,018h,029h,03bh,03ah	;9b88   PRINTCHR$(7);:
	defb 08dh,00dh,02ch,0b1h,03ah	;9b90   GOSUB29490:
	defb 047h,031h,024h,0efh,022h,06fh,032h,067h,038h,072h,031h,036h,072h,031h,036h,06fh,033h,067h,031h,036h,072h,031h,036h,06fh	;9b95   G1$="o2g8r16r16o3g16r16o2g16r16g8r8o3gr16r8":
	defb 032h,067h,031h,036h,072h,031h,036h,067h,038h,072h,038h,06fh,033h,067h,072h,031h,036h,072h,038h,022h,03ah	;9bad
	defb 0c1h,022h,074h,031h,035h,030h,076h,031h,030h,06ch,031h,036h,022h,02ch,022h,074h,031h,035h,030h,076h,031h,030h,06ch,031h	;9bc2   PLAY"t150v10l16","t150v10l16","t150v10l8"
	defb 036h,022h,02ch,022h,074h,031h,035h,030h,076h,031h,030h,06ch,038h,022h	;9bda
	defb 000h	;9be8
l3250_fin:
; La musica de haber ganado
l3252:
	defw l3252_fin,3252		;9be9   3252
	defb 047h,024h,0efh,022h,072h,034h,06fh,034h,064h,072h,038h,072h,031h,036h,072h,034h,064h,072h,031h,036h,072h,038h,022h	;9bed   G$="r4o4dr8r16r4dr16r8"
	defb 000h	;9c04
l3252_fin:
; La musica de haber ganado
l3253:
	defw l3253_fin,3253		;9c05   3253
	defb 043h,031h,024h,0efh,022h,06fh,032h,063h,038h,072h,031h,036h,072h,031h,036h,06fh,033h,063h,072h,031h,036h,06fh,032h,063h	;9c09   C1$="o2c8r16r16o3cr16o2cr16c8r8o3cr16r8":
	defb 072h,031h,036h,063h,038h,072h,038h,06fh,033h,063h,072h,031h,036h,072h,038h,022h,03ah	;9c21
	defb 0c4h,018h,02ch,00ch,0f0h,000h,03ah	;9c32   SOUND7,&HF0:
	defb 0c4h,017h,02ch,011h	;9c39   SOUND6,0
	defb 000h	;9c3d
l3253_fin:
; La musica de haber ganado
l3254:
	defw l3254_fin,3254		;9c3e   3254
	defb 043h,024h,0efh,022h,072h,034h,06fh,034h,063h,072h,038h,072h,031h,036h,072h,034h,063h,072h,031h,036h,072h,038h,022h,03ah	;9c42   C$="r4o4cr8r16r4cr16r8":
	defb 041h,024h,0efh,022h,06fh,035h,065h,063h,06fh,034h,067h,06fh,035h,065h,063h,06fh,034h,067h,06fh,035h,065h,063h,064h,06fh	;9c5a   A$="o5eco4go5eco4go5ecdo4bgo5do4bgo5do4bo5gdo4go5gdo4go5gd"
	defb 034h,062h,067h,06fh,035h,064h,06fh,034h,062h,067h,06fh,035h,064h,06fh,034h,062h,06fh,035h,067h,064h,06fh,034h,067h,06fh	;9c72
	defb 035h,067h,064h,06fh,034h,067h,06fh,035h,067h,064h,022h	;9c8a
	defb 000h	;9c95
l3254_fin:
; La musica de haber ganado
l3255:
	defw l3255_fin,3255		;9c96   3255
	defb 050h,031h,024h,0efh,043h,024h,0f1h,047h,024h,0f1h,047h,024h,0f1h,043h,024h,03ah	;9c9a   P1$=C$+G$+G$+C$:
	defb 050h,032h,024h,0efh,043h,031h,024h,0f1h,047h,031h,024h,0f1h,047h,031h,024h,0f1h,043h,031h,024h,03ah	;9caa   P2$=C1$+G1$+G1$+C1$:
	defb 050h,033h,024h,0efh,041h,024h,0f1h,022h,066h,065h,065h,065h,02dh,065h,032h,022h,03ah	;9cbe   P3$=A$+"feee-e2":
	defb 0c1h,050h,031h,024h,02ch,050h,032h,024h,02ch,050h,033h,024h,03ah	;9ccf   PLAYP1$,P2$,P3$:
	defb 050h,033h,024h,0efh,041h,024h,0f1h,022h,06fh,036h,063h,06fh,035h,067h,067h,065h,063h,032h,022h,03ah	;9cdc   P3$=A$+"o6co5ggec2":
	defb 0c1h,050h,031h,024h,02ch,050h,032h,024h,02ch,050h,033h,024h	;9cf0   PLAYP1$,P2$,P3$
	defb 000h	;9cfc
l3255_fin:
; "¡Has ganado!", con el color cambiando
l3350:
	defw l3350_fin,3350		;9cfd   3350
	defb 091h,022h,020h,059h,04fh,055h,020h,057h,049h,04eh,021h,021h,021h,022h,03bh,03ah	;9d01   PRINT" YOU WIN!!!";:
	defb 095h,0ffh,085h,045h,052h,0ffh,094h,0efh,016h,08dh,00eh,052h,00dh,03ah	;9d11   ONINTERVAL=5GOSUB3410:
	defb 0ffh,085h,045h,052h,0ffh,094h,095h	;9d1f   INTERVALON
	defb 000h	;9d26
l3350_fin:
; Diez por tripulante y cien por Klimzon, menos 4300; ganando, 10000 por base que quede y diez por unidad de tiempo
l3400:
	defw l3400_fin,3400		;9d27   3400
	defb 091h,022h,020h,059h,04fh,055h,052h,020h,053h,043h,04fh,052h,045h,020h,069h,073h,020h,022h,03bh,0ffh,085h,028h,04dh,0f3h	;9d2b   PRINT" YOUR SCORE is ";INT(M*10-(BA*10000+W*10)*(KL=0)+(KK-KL)*100-4300):
	defb 00fh,00ah,0f2h,028h,042h,041h,0f3h,01ch,010h,027h,0f1h,057h,0f3h,00fh,00ah,029h,0f3h,028h,04bh,04ch,0efh,011h,029h,0f1h	;9d43
	defb 028h,04bh,04bh,0f2h,04bh,04ch,029h,0f3h,00fh,064h,0f2h,01ch,0cch,010h,029h,03ah	;9d5b
	defb 082h,054h,0efh,012h,0d9h,01ch,057h,01bh,03ah	;9d6b   FORT=1TO6999:
	defb 054h,0efh,054h,0f2h,0ffh,0a3h,028h,053h,04bh,029h,0f3h,01ch,010h,027h,03ah	;9d74   T=T-STRIG(SK)*10000:
	defb 083h,03ah	;9d83   NEXT:
	defb 091h,0ffh,096h,028h,018h,029h,03ah	;9d85   PRINTCHR$(7):
	defb 0ffh,085h,045h,052h,0ffh,094h,0ebh,03ah	;9d8c   INTERVALOFF:
	defb 089h,00dh,012h,080h	;9d94   GOTO4
	defb 000h	;9d98
l3400_fin:

cambia_de_color:
; Uno al azar
l3410:
	defw l3410_fin,3410		;9d99   3410
	defb 0bdh,0ffh,088h,028h,012h,029h,0f3h,00fh,00eh,0f1h,013h,03ah	;9d9d   COLORRND(1)*14+2:
	defb 08eh	;9da9   RETURN
	defb 000h	;9daa
l3410_fin:

; ===== LOS RUIDOS =====

ruido_te_dan:
; Un acorde
l3810:
	defw l3810_fin,3810		;9dab   3810
	defb 054h,024h,0efh,022h,053h,031h,032h,04dh,020h,037h,030h,030h,04fh,036h,054h,031h,032h,030h,04ch,034h,022h,03ah	;9daf   T$="S12M 700O6T120L4":
	defb 0c1h,020h,054h,024h,02ch,054h,024h,02ch,054h,024h	;9dc5   PLAY T$,T$,T$
	defb 000h	;9dcf
l3810_fin:
; Un acorde
l3830:
	defw l3830_fin,3830		;9dd0   3830
	defb 0c1h,020h,022h,043h,022h,02ch,022h,046h,02bh,022h,02ch,022h,041h,02bh,022h,03ah	;9dd4   PLAY "C","F+","A+":
	defb 08eh	;9de4   RETURN
	defb 000h	;9de5
l3830_fin:

ruido_le_das:
; Otro
l3840:
	defw l3840_fin,3840		;9de6   3840
	defb 08fh	;9dea   REM
	defb 000h	;9deb
l3840_fin:
; Otro
l3850:
	defw l3850_fin,3850		;9dec   3850
	defb 054h,024h,0efh,022h,053h,031h,032h,04dh,036h,030h,030h,04fh,035h,054h,031h,032h,030h,04ch,034h,022h,03ah	;9df0   T$="S12M600O5T120L4":
	defb 0c1h,054h,024h,02ch,054h,024h,02ch,054h,024h,03ah	;9e05   PLAYT$,T$,T$:
	defb 0c1h,022h,043h,02bh,022h,02ch,022h,047h,022h,02ch,022h,042h,022h	;9e0f   PLAY"C+","G","B"
	defb 000h	;9e1c
l3850_fin:
; Otro
l3860:
	defw l3860_fin,3860		;9e1d   3860
	defb 08eh	;9e21   RETURN
	defb 000h	;9e22
l3860_fin:

ruido_explosion:
; Y si es la nave, cambia de color
l3870:
	defw l3870_fin,3870		;9e23   3870
	defb 08fh	;9e27   REM
	defb 000h	;9e28
l3870_fin:
; Y si es la nave, cambia de color
l3880:
	defw l3880_fin,3880		;9e29   3880
	defb 0c4h,018h,02ch,011h,03ah	;9e2d   SOUND7,0:
	defb 0c4h,019h,02ch,00fh,00fh	;9e32   SOUND8,15
	defb 000h	;9e37
l3880_fin:
; Y si es la nave, cambia de color
l3890:
	defw l3890_fin,3890		;9e38   3890
	defb 082h,053h,04fh,0efh,012h,0d9h,00fh,0ffh,0dch,00fh,00ah,03ah	;9e3c   FORSO=1TO255STEP10:
	defb 0c4h,011h,02ch,053h,04fh,03ah	;9e48   SOUND0,SO:
	defb 0c4h,017h,02ch,0ffh,085h,028h,053h,04fh,0f4h,019h,029h,0f1h,012h,03ah	;9e4e   SOUND6,INT(SO/8)+1:
	defb 08bh,055h,053h,0efh,012h,0dah	;9e5c   IFUS=1THEN
	defb 0b3h,0c7h,012h,02ch,028h,045h,058h,025h,02ch,045h,059h,025h,029h,02ch,0ffh,088h,028h,012h,029h,0f3h,00fh,00dh,0f1h,013h	;9e62   PUTSPRITE1,(EX%,EY%),RND(1)*13+2,1
	defb 02ch,012h	;9e7a
	defb 000h	;9e7c
l3890_fin:
; Y si es la nave, cambia de color
l3900:
	defw l3900_fin,3900		;9e7d   3900
	defb 083h,03ah	;9e81   NEXT:
	defb 0c4h,018h,02ch,00ch,0f8h,000h,03ah	;9e83   SOUND7,&HF8:
	defb 0c4h,019h,02ch,011h,03ah	;9e8a   SOUND8,0:
	defb 08bh,055h,053h,0efh,012h,0dah	;9e8f   IFUS=1THEN
	defb 0b3h,0c7h,012h,02ch,028h,045h,058h,025h,02ch,045h,059h,025h,029h,02ch,00fh,00fh,02ch,012h	;9e95   PUTSPRITE1,(EX%,EY%),15,1
	defb 000h	;9ea7
l3900_fin:
; Y si es la nave, cambia de color
l3910:
	defw l3910_fin,3910		;9ea8   3910
	defb 08eh	;9eac   RETURN
	defb 000h	;9ead
l3910_fin:

ruido_averia:
; Solo ruido
l3920:
	defw l3920_fin,3920		;9eae   3920
	defb 08fh	;9eb2   REM
	defb 000h	;9eb3
l3920_fin:
; Solo ruido
l3930:
	defw l3930_fin,3930		;9eb4   3930
	defb 0c4h,018h,02ch,00ch,0f7h,000h,03ah	;9eb8   SOUND7,&HF7:
	defb 0c4h,019h,02ch,00fh,00fh	;9ebf   SOUND8,15
	defb 000h	;9ec4
l3930_fin:
; Solo ruido
l3940:
	defw l3940_fin,3940		;9ec5   3940
	defb 082h,054h,053h,0efh,012h,0d9h,00fh,0ffh,0dch,018h,020h,03ah	;9ec9   FORTS=1TO255STEP7 :
	defb 0c4h,017h,02ch,0ffh,085h,028h,053h,04fh,0f4h,019h,029h,0f1h,012h	;9ed5   SOUND6,INT(SO/8)+1
	defb 000h	;9ee2
l3940_fin:
; Solo ruido
l3950:
	defw l3950_fin,3950		;9ee3   3950
	defb 083h,03ah	;9ee7   NEXT:
	defb 0c4h,018h,02ch,00ch,0f8h,000h,03ah	;9ee9   SOUND7,&HF8:
	defb 0c4h,019h,02ch,011h	;9ef0   SOUND8,0
	defb 000h	;9ef4
l3950_fin:
; Solo ruido
l3960:
	defw l3960_fin,3960		;9ef5   3960
	defb 08eh	;9ef9   RETURN
	defb 000h	;9efa
l3960_fin:

ruido_parada:
; Un tono que baja
l3970:
	defw l3970_fin,3970		;9efb   3970
	defb 08fh	;9eff   REM
	defb 000h	;9f00
l3970_fin:
; Un tono que baja
l3980:
	defw l3980_fin,3980		;9f01   3980
	defb 0c4h,018h,02ch,00ch,0f8h,000h,03ah	;9f05   SOUND7,&HF8:
	defb 0c4h,012h,02ch,012h,03ah	;9f0c   SOUND1,1:
	defb 0c4h,019h,02ch,00fh,00fh,03ah	;9f11   SOUND8,15:
	defb 053h,054h,0efh,011h	;9f17   ST=0
	defb 000h	;9f1b
l3980_fin:
; Un tono que baja
l3990:
	defw l3990_fin,3990		;9f1c   3990
	defb 082h,054h,053h,0efh,012h,0d9h,00fh,050h,0dch,013h,03ah	;9f20   FORTS=1TO80STEP2:
	defb 053h,054h,0efh,053h,054h,0f1h,054h,053h,0f4h,00fh,064h,03ah	;9f2b   ST=ST+TS/100:
	defb 0c4h,011h,02ch,054h,053h	;9f37   SOUND0,TS
	defb 000h	;9f3c
l3990_fin:
; Un tono que baja
l4000:
	defw l4000_fin,4000		;9f3d   4000
	defb 083h,03ah	;9f41   NEXT:
	defb 0c4h,019h,02ch,011h	;9f43   SOUND8,0
	defb 000h	;9f47
l4000_fin:
; Un tono que baja
l4010:
	defw l4010_fin,4010		;9f48   4010
	defb 08eh	;9f4c   RETURN
	defb 000h	;9f4d
l4010_fin:
; Las ocho ordenes, que son tambien los ocho aparatos
l4250:
	defw l4250_fin,4250		;9f4e   4250
	defb 084h,020h,054h,04fh,052h,050h,045h,044h,04fh,02ch,050h,048h,041h,053h,045h,052h,02ch,04ch,02dh,053h,045h,04eh,053h,04fh	;9f52   DATA TORPEDO,PHASER,L-SENSOR,S-SENSOR,BREAKDOWN DISPLAY,IMPULSE ENGINE,WARP ENGINE,COMPUTER
	defb 052h,02ch,053h,02dh,053h,045h,04eh,053h,04fh,052h,02ch,042h,052h,045h,041h,04bh,044h,04fh,057h,04eh,020h,044h,049h,053h	;9f6a
	defb 050h,04ch,041h,059h,02ch,049h,04dh,050h,055h,04ch,053h,045h,020h,045h,04eh,047h,049h,04eh,045h,02ch,057h,041h,052h,050h	;9f82
	defb 020h,045h,04eh,047h,049h,04eh,045h,02ch,043h,04fh,04dh,050h,055h,054h,045h,052h	;9f9a
	defb 000h	;9faa
l4250_fin:

; ===== PEDIR UN NUMERO =====
; Espera a que suelte el boton
l9000:
	defw l9000_fin,9000		;9fab   9000
	defb 08bh,0ffh,0a3h,028h,053h,04bh,029h,0dah	;9faf   IFSTRIG(SK)THEN
	defb 00dh,0aah,09fh	;9fb7   9000
	defb 000h	;9fba
l9000_fin:
; Donde se escribe
l9010:
	defw l9010_fin,9010		;9fbb   9010
	defb 050h,04bh,024h,0efh,022h,022h,03ah	;9fbf   PK$="":
	defb 050h,058h,0efh,0ffh,091h,028h,011h,029h,03ah	;9fc6   PX=POS(0):
	defb 050h,059h,0efh,0e8h,03ah	;9fcf   PY=CSRLIN:
	defb 050h,049h,0efh,012h,03ah	;9fd4   PI=1:
	defb 0c1h,022h,056h,031h,035h,04fh,035h,043h,036h,034h,04fh,036h,043h,036h,034h,022h,03ah	;9fd9   PLAY"V15O5C64O6C64":
	defb 050h,057h,0efh,011h	;9fea   PW=0
	defb 000h	;9fee
l9010_fin:
; El numero, o "QUIT" si es negativo
l9020:
	defw l9020_fin,9020		;9fef   9020
	defb 0d8h,050h,058h,02ch,050h,059h,03ah	;9ff3   LOCATEPX,PY:
	defb 08bh,050h,04eh,0f0h,011h,0dah	;9ffa   IFPN<0THEN
	defb 091h,022h,051h,055h,049h,054h,022h	;a000   PRINT"QUIT"
	defb 03ah,0a1h,091h,0ffh,085h,028h,050h,04eh,029h,03bh,022h,020h,020h,022h	;a007   ELSEPRINTINT(PN);"  "
	defb 000h	;a015
l9020_fin:
; El boton o RETURN: ese
l9021:
	defw l9021_fin,9021		;a016   9021
	defb 050h,053h,0efh,0ffh,0a2h,028h,053h,04bh,029h,03ah	;a01a   PS=STICK(SK):
	defb 08bh,0ffh,0a3h,028h,053h,04bh,029h,0f0h,0eeh,011h,0f7h,050h,04bh,024h,0efh,0ffh,096h,028h,00fh,00dh,029h,0dah	;a024   IFSTRIG(SK)<>0ORPK$=CHR$(13)THEN
	defb 00dh,0a2h,0a1h	;a03a   9045
	defb 000h	;a03d
l9021_fin:
; Las cifras
l9022:
	defw l9022_fin,9022		;a03e   9022
	defb 050h,04bh,024h,0efh,0ech,03ah	;a042   PK$=INKEY$:
	defb 08bh,020h,050h,04bh,024h,0eeh,0efh,022h,030h,022h,0f6h,050h,04bh,024h,0f0h,0efh,022h,039h,022h,020h,0dah	;a048   IF PK$>="0"ANDPK$<="9" THEN
	defb 020h,050h,04eh,0efh,050h,04eh,0f3h,050h,057h,03ah	;a05d    PN=PN*PW:
	defb 050h,057h,0efh,012h,03ah	;a067   PW=1:
	defb 050h,04bh,0efh,0ffh,094h,028h,050h,04bh,024h,029h,03ah	;a06c   PK=VAL(PK$):
	defb 050h,04eh,0efh,0ffh,085h,028h,050h,04eh,029h,0f3h,00fh,00ah,0f1h,050h,04bh,03ah	;a077   PN=INT(PN)*10+PK:
	defb 08bh,050h,04eh,0eeh,01ch,0e7h,003h,0dah	;a087   IFPN>999THEN
	defb 050h,04eh,0efh,0ffh,094h,028h,0ffh,082h,028h,0ffh,093h,028h,050h,04eh,029h,02ch,014h,029h,029h	;a08f   PN=VAL(RIGHT$(STR$(PN),3))
	defb 000h	;a0a2
l9022_fin:
; El menos lo pone a cero; la Q, abandona
l9023:
	defw l9023_fin,9023		;a0a3   9023
	defb 08bh,050h,04bh,024h,0efh,022h,02dh,022h,0dah	;a0a7   IFPK$="-"THEN
	defb 050h,04eh,0efh,011h	;a0b0   PN=0
	defb 03ah,0a1h,08bh,050h,04bh,024h,0efh,022h,051h,022h,0f7h,050h,04bh,024h,0efh,022h,071h,022h,0dah	;a0b4   ELSEIFPK$="Q"ORPK$="q"THEN
	defb 050h,04eh,0efh,0f2h,012h,03ah	;a0c7   PN=-1:
	defb 089h,00dh,0a2h,0a1h	;a0cd   GOTO9045
	defb 000h	;a0d1
l9023_fin:
; Con la palanca: arriba y abajo de uno en uno, cada vez mas deprisa; a los lados, de FP en FP
l9025:
	defw l9025_fin,9025		;a0d2   9025
	defb 08bh,020h,050h,053h,0efh,011h,0dah	;a0d6   IF PS=0THEN
	defb 020h,050h,049h,0efh,012h,03ah	;a0dd    PI=1:
	defb 089h,020h,00dh,0eeh,09fh,020h	;a0e3   GOTO 9020 
	defb 03ah,0a1h,020h,0c4h,019h,02ch,00fh,00dh,03ah	;a0e9   ELSE SOUND8,13:
	defb 082h,050h,054h,0efh,012h,0d9h,020h,00fh,01eh,0f4h,050h,049h,03ah	;a0f2   FORPT=1TO 30/PI:
	defb 0c4h,019h,02ch,011h,03ah	;a0ff   SOUND8,0:
	defb 083h,03ah	;a104   NEXT:
	defb 0c4h,019h,02ch,011h,03ah	;a106   SOUND8,0:
	defb 08bh,020h,050h,053h,0efh,012h,0dah	;a10b   IF PS=1THEN
	defb 050h,04eh,0efh,050h,04eh,0f1h,050h,049h,03ah	;a112   PN=PN+PI:
	defb 050h,049h,0efh,050h,049h,0f1h,050h,049h,0f4h,019h,020h	;a11b   PI=PI+PI/8 
	defb 03ah,0a1h,020h,08bh,020h,050h,053h,0efh,016h,020h,0dah	;a126   ELSE IF PS=5 THEN
	defb 020h,050h,04eh,0efh,050h,04eh,0f2h,050h,049h,03ah	;a131    PN=PN-PI:
	defb 050h,049h,0efh,050h,049h,0f1h,050h,049h,0f4h,019h,020h	;a13b   PI=PI+PI/8 
	defb 03ah,0a1h,020h,08bh,050h,053h,0efh,014h,0dah	;a146   ELSE IFPS=3THEN
	defb 050h,04eh,0efh,028h,028h,050h,04eh,0f1h,046h,050h,029h,0fch,046h,050h,029h,0f3h,046h,050h	;a14f   PN=((PN+FP)\FP)*FP
	defb 03ah,0a1h,08bh,050h,053h,0efh,018h,0dah	;a161   ELSEIFPS=7THEN
	defb 050h,04eh,0efh,028h,028h,050h,04eh,0f2h,046h,050h,029h,0fch,046h,050h,029h,0f3h,046h,050h	;a169   PN=((PN-FP)\FP)*FP
	defb 000h	;a17b
l9025_fin:
; Entre -1 y el tope
l9030:
	defw l9030_fin,9030		;a17c   9030
	defb 08bh,050h,04eh,0f0h,011h,0dah	;a180   IFPN<0THEN
	defb 050h,04eh,0efh,0f2h,012h	;a186   PN=-1
	defb 03ah,0a1h,08bh,050h,04eh,0eeh,050h,04dh,0dah	;a18b   ELSEIFPN>PMTHEN
	defb 050h,04eh,0efh,050h,04dh	;a194   PN=PM
	defb 000h	;a199
l9030_fin:
; Otra vez
l9040:
	defw l9040_fin,9040		;a19a   9040
	defb 089h,00dh,0eeh,09fh	;a19e   GOTO9020
	defb 000h	;a1a2
l9040_fin:
; Lo devuelve tambien como texto. Negativo es "r"
l9045:
	defw l9045_fin,9045		;a1a3   9045
	defb 0c1h,022h,06fh,037h,063h,036h,034h,022h,03ah	;a1a7   PLAY"o7c64":
	defb 050h,04eh,0efh,0ffh,085h,028h,050h,04eh,029h,03ah	;a1b0   PN=INT(PN):
	defb 041h,024h,0efh,0ffh,093h,028h,050h,04eh,029h,03ah	;a1ba   A$=STR$(PN):
	defb 08bh,020h,050h,04eh,0f0h,011h,0dah	;a1c4   IF PN<0THEN
	defb 041h,024h,0efh,022h,072h,022h,03ah	;a1cb   A$="r":
	defb 08eh	;a1d2   RETURN
	defb 03ah,0a1h,08eh	;a1d3   ELSERETURN
	defb 000h	;a1d6
l9045_fin:

; ===== EL COMBATE =====
; Otra pantalla, con dibujos
l20000:
	defw l20000_fin,20000		;a1d7   20000
	defb 0c1h,022h,053h,031h,030h,04dh,038h,030h,030h,04fh,036h,043h,032h,022h,02ch,022h,046h,02bh,032h,022h,03ah	;a1db   PLAY"S10M800O6C2","F+2":
	defb 0c5h,020h,013h,02ch,013h,03ah	;a1f0   SCREEN 2,2:
	defb 0bdh,012h,02ch,016h,02ch,01ah,03ah	;a1f6   COLOR1,5,9:
	defb 09fh,03ah	;a1fd   CLS:
	defb 08dh,00dh,010h,099h,03ah	;a1ff   GOSUB2965:
	defb 082h,054h,0efh,012h,0d9h,017h,03ah	;a204   FORT=1TO6:
	defb 0c7h,024h,028h,054h,029h,0efh,053h,024h,028h,054h,029h,03ah	;a20b   SPRITE$(T)=S$(T):
	defb 083h,03ah	;a217   NEXT:
	defb 04fh,058h,025h,0efh,00fh,0cch,03ah	;a219   OX%=204:
	defb 04fh,059h,025h,0efh,00fh,098h,03ah	;a220   OY%=152:
	defb 056h,056h,0efh,056h,03ah	;a227   VV=V:
	defb 04dh,044h,0efh,012h,03ah	;a22c   MD=1:
	defb 050h,0efh,00fh,064h	;a231   P=100
	defb 000h	;a235
l20000_fin:
; Empieza con la orden elegida
l20001:
	defw l20001_fin,20001		;a236   20001
	defb 046h,043h,0efh,043h,03ah	;a23a   FC=C:
	defb 08bh,043h,0f0h,012h,0f7h,043h,0eeh,015h,0dah	;a23f   IFC<1ORC>4THEN
	defb 046h,043h,0efh,012h	;a248   FC=1
	defb 000h	;a24c
l20001_fin:
; El letrero y el recuadro de las barras
l20002:
	defw l20002_fin,20002		;a24d   20002
	defb 0afh,028h,011h,02ch,00fh,0c0h,0f2h,01ah,029h,0f2h,028h,00fh,0ffh,02ch,00fh,0c0h,029h,02ch,00fh,00fh,02ch,042h,046h,03ah	;a251   LINE(0,192-9)-(255,192),15,BF:
	defb 0b4h,03ah	;a269   CLOSE:
	defb 0b0h,022h,047h,052h,050h,03ah,022h,041h,053h,023h,012h,03ah	;a26b   OPEN"GRP:"AS#1:
	defb 0afh,028h,00fh,00ah,02ch,014h,029h,0f2h,028h,00fh,0f7h,02ch,00fh,020h,029h,02ch,00fh,00fh,02ch,042h,046h,03ah	;a277   LINE(10,3)-(247,32),15,BF:
	defb 058h,050h,0efh,00fh,014h,03ah	;a28d   XP=20:
	defb 059h,050h,0efh,00fh,0b8h,03ah	;a293   YP=184:
	defb 0bdh,019h,03ah	;a299   COLOR8:
	defb 08dh,00dh,062h,0b3h,03ah	;a29c   GOSUB29990:
	defb 091h,023h,012h,02ch,022h,020h,020h,02dh,02dh,02dh,02dh,02dh,020h,046h,049h,047h,048h,054h,020h,04dh,04fh,044h,045h,020h	;a2a1   PRINT#1,"  ----- FIGHT MODE -----":
	defb 02dh,02dh,02dh,02dh,02dh,022h,03ah	;a2b9
	defb 0bdh,012h	;a2c0   COLOR1
	defb 000h	;a2c2
l20002_fin:
; "Energia", "escudo" y "fuerza"
l20012:
	defw l20012_fin,20012		;a2c3   20012
	defb 058h,050h,0efh,00fh,012h,03ah	;a2c7   XP=18:
	defb 059h,050h,0efh,016h,020h,03ah	;a2cd   YP=5 :
	defb 08dh,00dh,062h,0b3h,03ah	;a2d3   GOSUB29990:
	defb 091h,023h,012h,02ch,022h,045h,04eh,045h,052h,047h,059h,03ah,022h,03ah	;a2d8   PRINT#1,"ENERGY:":
	defb 059h,050h,0efh,00fh,00eh,03ah	;a2e6   YP=14:
	defb 08dh,00dh,062h,0b3h,03ah	;a2ec   GOSUB29990:
	defb 091h,023h,012h,02ch,022h,053h,048h,049h,045h,04ch,044h,03ah,022h,03ah	;a2f1   PRINT#1,"SHIELD:":
	defb 059h,050h,0efh,00fh,017h,03ah	;a2ff   YP=23:
	defb 08dh,00dh,062h,0b3h,03ah	;a305   GOSUB29990:
	defb 091h,023h,012h,02ch,022h,050h,04fh,057h,045h,052h,020h,03ah,022h	;a30a   PRINT#1,"POWER :"
	defb 000h	;a317
l20012_fin:
; El dibujo de un Klimzon, para DRAW
l20030:
	defw l20030_fin,20030		;a318   20030
	defb 044h,052h,024h,0efh,022h,043h,038h,042h,04dh,03dh,058h,050h,03bh,02ch,03dh,059h,050h,03bh,042h,044h,032h,042h,046h,037h	;a31c   DR$="C8BM=XP;,=YP;BD2BF7BGR5EU2E2L4G4L2U2L3GDFR5F2R4H2":
	defb 042h,047h,052h,035h,045h,055h,032h,045h,032h,04ch,034h,047h,034h,04ch,032h,055h,032h,04ch,033h,047h,044h,046h,052h,035h	;a334
	defb 046h,032h,052h,034h,048h,032h,022h,03ah	;a34c
	defb 08bh,051h,028h,015h,029h,0f0h,057h,0dah	;a354   IFQ(4)<WTHEN
	defb 053h,044h,0efh,012h	;a35c   SD=1
	defb 03ah,0a1h,053h,044h,0efh,011h	;a360   ELSESD=0
	defb 000h	;a366
l20030_fin:
; Las cuatro ordenes: torpedo, faser, mover y salir
l20031:
	defw l20031_fin,20031		;a367   20031
	defb 0afh,028h,00fh,0a5h,02ch,00fh,030h,029h,0f2h,028h,00fh,0f3h,02ch,00fh,067h,029h,02ch,00fh,00eh,02ch,042h,046h,03ah	;a36b   LINE(165,48)-(243,103),14,BF:
	defb 0bdh,012h,03ah	;a382   COLOR1:
	defb 058h,050h,0efh,00fh,0aah,03ah	;a385   XP=170:
	defb 059h,050h,0efh,00fh,033h,03ah	;a38b   YP=51:
	defb 08dh,00dh,062h,0b3h,03ah	;a391   GOSUB29990:
	defb 091h,023h,012h,02ch,022h,02ah,043h,04fh,04dh,04dh,041h,04eh,044h,02ah,022h,03ah	;a396   PRINT#1,"*COMMAND*":
	defb 058h,050h,0efh,00fh,0b2h,03ah	;a3a6   XP=178:
	defb 059h,050h,0efh,00fh,03eh,03ah	;a3ac   YP=62:
	defb 08dh,00dh,062h,0b3h,03ah	;a3b2   GOSUB29990:
	defb 091h,023h,012h,02ch,022h,0a5h,054h,04fh,052h,050h,045h,044h,04fh,022h,03ah	;a3b7   PRINT#1,"・TORPEDO":
	defb 059h,050h,0efh,00fh,047h,03ah	;a3c6   YP=71:
	defb 08dh,00dh,062h,0b3h,03ah	;a3cc   GOSUB29990:
	defb 091h,023h,012h,02ch,022h,0a5h,050h,048h,041h,053h,045h,052h,022h,03ah	;a3d1   PRINT#1,"・PHASER":
	defb 059h,050h,0efh,00fh,050h,03ah	;a3df   YP=80:
	defb 08dh,00dh,062h,0b3h,03ah	;a3e5   GOSUB29990:
	defb 091h,023h,012h,02ch,022h,0a5h,04dh,04fh,056h,045h,022h,03ah	;a3ea   PRINT#1,"・MOVE":
	defb 059h,050h,0efh,00fh,059h,03ah	;a3f6   YP=89:
	defb 08dh,00dh,062h,0b3h,03ah	;a3fc   GOSUB29990:
	defb 091h,023h,012h,02ch,022h,0a5h,045h,058h,049h,054h,022h	;a401   PRINT#1,"・EXIT"
	defb 000h	;a40c
l20031_fin:
; La Enterprise
l20040:
	defw l20040_fin,20040		;a40d   20040
	defb 045h,058h,025h,0efh,059h,0f3h,00fh,010h,0f1h,019h,03ah	;a411   EX%=Y*16+8:
	defb 045h,059h,025h,0efh,058h,0f3h,00fh,010h,0f1h,00fh,020h,03ah	;a41c   EY%=X*16+32:
	defb 020h,0b3h,0c7h,012h,02ch,028h,045h,058h,025h,02ch,045h,059h,025h,029h,02ch,00fh,00fh,02ch,012h	;a428    PUTSPRITE1,(EX%,EY%),15,1
	defb 000h	;a43b
l20040_fin:
; El reloj del rumbo
l20050:
	defw l20050_fin,20050		;a43c   20050
	defb 0afh,028h,00fh,016h,0f3h,019h,02ch,00fh,07dh,029h,0f2h,028h,00fh,01dh,0f3h,019h,02ch,00fh,0b3h,029h,02ch,00fh,00fh,02ch	;a440   LINE(22*8,125)-(29*8,179),15,BF:
	defb 042h,046h,03ah	;a458
	defb 0bch,028h,00fh,0cch,02ch,00fh,098h,029h,02ch,00fh,014h,02ch,012h,03ah	;a45b   CIRCLE(204,152),20,1:
	defb 0bfh,028h,00fh,0cch,02ch,00fh,098h,029h,02ch,012h,02ch,012h	;a469   PAINT(204,152),1,1
	defb 000h	;a475
l20050_fin:
; Su aguja
l20055:
	defw l20055_fin,20055		;a476   20055
	defb 08dh,020h,00dh,01dh,0afh,03ah	;a47a   GOSUB 29250:
	defb 0b3h,0c7h,013h,02ch,028h,00fh,0cch,0f2h,019h,02ch,00fh,098h,0f2h,01ah,029h,02ch,00fh,00ah,02ch,012h,03ah	;a480   PUTSPRITE2,(204-8,152-9),10,1:
	defb 04fh,0efh,046h,043h,028h,046h,043h,029h,03ah	;a495   O=FC(FC):
	defb 08dh,00dh,019h,0b0h	;a49e   GOSUB29310
	defb 000h	;a4a2
l20055_fin:
; Los numeros y lo que hay en cada casilla
l20100:
	defw l20100_fin,20100		;a4a3   20100
	defb 08bh,053h,044h,0efh,012h,0dah	;a4a7   IFSD=1THEN
	defb 00dh,090h,0a5h	;a4ad   21000
	defb 03ah,0a1h,0bdh,00fh,00fh,03ah	;a4b0   ELSECOLOR15:
	defb 058h,050h,0efh,00fh,01eh,03ah	;a4b6   XP=30:
	defb 059h,050h,0efh,00fh,026h,03ah	;a4bc   YP=38:
	defb 08dh,00dh,062h,0b3h,03ah	;a4c2   GOSUB29990:
	defb 091h,023h,012h,02ch,022h,031h,020h,032h,020h,033h,020h,034h,020h,035h,020h,036h,020h,037h,020h,038h,022h,03ah	;a4c7   PRINT#1,"1 2 3 4 5 6 7 8":
	defb 082h,054h,0efh,012h,0d9h,019h,03ah	;a4dd   FORT=1TO8:
	defb 058h,050h,0efh,014h,03ah	;a4e4   XP=3:
	defb 059h,050h,0efh,054h,0f3h,00fh,010h,0f1h,00fh,024h,03ah	;a4e9   YP=T*16+36:
	defb 08dh,00dh,062h,0b3h,03ah	;a4f4   GOSUB29990:
	defb 091h,023h,012h,02ch,054h,03ah	;a4f9   PRINT#1,T:
	defb 082h,052h,0efh,012h,0d9h,019h,03ah	;a4ff   FORR=1TO8:
	defb 08bh,053h,028h,054h,02ch,052h,029h,0efh,011h,0dah	;a506   IFS(T,R)=0THEN
	defb 00dh,086h,0a5h	;a510   20190
	defb 000h	;a513
l20100_fin:
; Donde se pinta
l20110:
	defw l20110_fin,20110		;a514   20110
	defb 042h,0efh,053h,028h,054h,02ch,052h,029h,03ah	;a518   B=S(T,R):
	defb 058h,050h,0efh,052h,0f3h,00fh,010h,0f1h,019h,03ah	;a521   XP=R*16+8:
	defb 059h,050h,0efh,054h,0f3h,00fh,010h,0f1h,00fh,020h	;a52b   YP=T*16+32
	defb 000h	;a535
l20110_fin:
; Una estrella
l20135:
	defw l20135_fin,20135		;a536   20135
	defb 08bh,042h,0efh,013h,0dah	;a53a   IFB=2THEN
	defb 0bdh,00fh,00bh,03ah	;a53f   COLOR11:
	defb 058h,050h,0efh,058h,050h,0f1h,016h,03ah	;a543   XP=XP+5:
	defb 059h,050h,0efh,059h,050h,0f1h,015h,03ah	;a54b   YP=YP+4:
	defb 08dh,00dh,062h,0b3h,03ah	;a553   GOSUB29990:
	defb 091h,023h,012h,02ch,022h,02ah,022h	;a558   PRINT#1,"*"
	defb 000h	;a55f
l20135_fin:
; La base
l20140:
	defw l20140_fin,20140		;a560   20140
	defb 08bh,042h,0efh,014h,0dah	;a564   IFB=3THEN
	defb 0b3h,0c7h,018h,02ch,028h,058h,050h,02ch,059h,050h,029h,02ch,015h,02ch,016h	;a569   PUTSPRITE7,(XP,YP),4,5
	defb 000h	;a578
l20140_fin:
; Un Klimzon
l20150:
	defw l20150_fin,20150		;a579   20150
	defb 08bh,042h,0eeh,017h,0dah	;a57d   IFB>6THEN
	defb 08dh,00dh,00fh,0b1h	;a582   GOSUB29400
	defb 000h	;a586
l20150_fin:
; La siguiente
l20190:
	defw l20190_fin,20190		;a587   20190
	defb 083h,020h,052h,02ch,054h	;a58b   NEXT R,T
	defb 000h	;a590
l20190_fin:

; ===== LA VUELTA DEL COMBATE =====
; La palanca se mira cada doce interrupciones; el boton, en cualquier momento
l21000:
	defw l21000_fin,21000		;a591   21000
	defb 08dh,00dh,0a8h,0adh,03ah	;a595   GOSUB29100:
	defb 0ffh,085h,045h,052h,0ffh,094h,020h,0ebh,03ah	;a59a   INTERVAL OFF:
	defb 095h,020h,0ffh,085h,045h,052h,0ffh,094h,0efh,00fh,00ch,020h,08dh,020h,00eh,0a0h,073h,03ah	;a5a3   ON INTERVAL=12 GOSUB 29600:
	defb 0ffh,085h,045h,052h,0ffh,094h,020h,095h,03ah	;a5b5   INTERVAL ON:
	defb 095h,020h,0ffh,0a3h,08dh,00eh,0cbh,074h,02ch,00eh,0cbh,074h,02ch,00eh,0cbh,074h,03ah	;a5be   ON STRIGGOSUB29899,29899,29899:
	defb 0ffh,0a3h,028h,053h,04bh,029h,095h,03ah	;a5cf   STRIG(SK)ON:
	defb 049h,053h,0efh,0f2h,012h	;a5d7   IS=-1
	defb 000h	;a5dc
l21000_fin:
; Mira una casilla y mueve a los Klimzon. Si no queda ninguno, fuera
l21010:
	defw l21010_fin,21010		;a5dd   21010
	defb 08dh,020h,00dh,0e2h,0b3h,03ah	;a5e1   GOSUB 30000:
	defb 08dh,00dh,0a8h,094h,03ah	;a5e7   GOSUB2250:
	defb 0bdh,02ch,02ch,046h,043h,0f1h,018h,03ah	;a5ec   COLOR,,FC+7:
	defb 08bh,056h,0efh,011h,0f6h,056h,056h,0f0h,0eeh,011h,0dah	;a5f4   IFV=0ANDVV<>0THEN
	defb 00dh,026h,0adh	;a5ff   29000
	defb 000h	;a602
l21010_fin:
; Se acabo
l21020:
	defw l21020_fin,21020		;a603   21020
	defb 08bh,045h,0f0h,011h,0f7h,04dh,0f0h,011h,0f7h,057h,0f0h,011h,0dah	;a607   IFE<0ORM<0ORW<0THEN
	defb 00dh,060h,0adh	;a614   29010
	defb 000h	;a617
l21020_fin:
; Hasta que aprieten
l21045:
	defw l21045_fin,21045		;a618   21045
	defb 08bh,049h,053h,0dah	;a61c   IFISTHEN
	defb 00dh,0dch,0a5h	;a620   21010
	defb 03ah,0a1h,020h,0ffh,0a3h,028h,053h,04bh,029h,0ebh,03ah	;a623   ELSE STRIG(SK)OFF:
	defb 0ffh,085h,045h,052h,0ffh,094h,020h,0ebh,03ah	;a62e   INTERVAL OFF:
	defb 095h,0ffh,085h,045h,052h,0ffh,094h,0efh,01ch,00fh,027h,08dh,00eh,02fh,075h,03ah	;a637   ONINTERVAL=9999GOSUB29999:
	defb 055h,053h,0efh,011h,03ah	;a647   US=0:
	defb 08dh,00dh,0bch,0a8h	;a64c   GOSUB22993
	defb 000h	;a650
l21045_fin:
; ¿Esta averiado?
l21047:
	defw l21047_fin,21047		;a651   21047
	defb 08bh,028h,046h,043h,0f0h,014h,0f6h,051h,028h,046h,043h,029h,0f0h,057h,029h,0f7h,028h,046h,043h,0efh,014h,0f6h,051h,028h	;a655   IF(FC<3ANDQ(FC)<W)OR(FC=3ANDQ(6)<W)THEN
	defb 017h,029h,0f0h,057h,029h,0dah	;a66d
	defb 054h,032h,0efh,046h,043h,0f2h,028h,046h,043h,0efh,014h,029h,0f3h,014h,03ah	;a673   T2=FC-(FC=3)*3:
	defb 08dh,00dh,08fh,098h,03ah	;a682   GOSUB2950:
	defb 089h,00dh,090h,0a5h	;a687   GOTO21000
	defb 000h	;a68b
l21047_fin:
; Lo que hayan elegido
l21050:
	defw l21050_fin,21050		;a68c   21050
	defb 046h,043h,0efh,046h,030h,03ah	;a690   FC=F0:
	defb 095h,046h,043h,089h,00dh,0a9h,0a6h,02ch,00dh,01bh,0a9h,02ch,00dh,0dch,0a9h,02ch,00dh,026h,0adh	;a696   ONFCGOTO22000,23000,25000,29000
	defb 000h	;a6a9
l21050_fin:

; ===== EL TORPEDO =====
; "No quedan torpedos"
l22000:
	defw l22000_fin,22000		;a6aa   22000
	defb 0bdh,012h,03ah	;a6ae   COLOR1:
	defb 08bh,020h,049h,0f0h,012h,020h,0dah	;a6b1   IF I<1 THEN
	defb 020h,041h,024h,0efh,022h,020h,04eh,04fh,020h,054h,04fh,052h,050h,045h,044h,04fh,021h,022h,03ah	;a6b8    A$=" NO TORPEDO!":
	defb 08dh,00dh,07ah,0b3h,03ah	;a6cb   GOSUB29995:
	defb 089h,00dh,090h,0a5h	;a6d0   GOTO21000
	defb 000h	;a6d4
l22000_fin:
; Solo uno a la vez
l22010:
	defw l22010_fin,22010		;a6d5   22010
	defb 08bh,020h,04ah,046h,025h,0efh,012h,020h,0dah	;a6d9   IF JF%=1 THEN
	defb 020h,00dh,090h,0a5h	;a6e2    21000
	defb 000h	;a6e6
l22010_fin:
; Sale hacia donde marca el reloj
l22020:
	defw l22020_fin,22020		;a6e7   22020
	defb 043h,04eh,025h,0efh,011h,03ah	;a6eb   CN%=0:
	defb 04ah,058h,0efh,058h,03ah	;a6f1   JX=X:
	defb 04ah,059h,0efh,059h,03ah	;a6f6   JY=Y:
	defb 04ah,04fh,025h,0efh,046h,043h,028h,012h,029h,03ah	;a6fb   JO%=FC(1):
	defb 04fh,0efh,04ah,04fh,025h,03ah	;a705   O=JO%:
	defb 04ah,046h,025h,0efh,012h,03ah	;a70b   JF%=1:
	defb 08dh,00dh,03dh,099h,03ah	;a711   GOSUB2980:
	defb 04ah,041h,0efh,041h,0f4h,014h,03ah	;a716   JA=A/3:
	defb 04ah,042h,0efh,042h,0f4h,014h,03ah	;a71d   JB=B/3:
	defb 0c1h,022h,04fh,036h,041h,036h,034h,022h	;a724   PLAY"O6A64"
	defb 000h	;a72c
l22020_fin:
; Los que quedan
l22030:
	defw l22030_fin,22030		;a72d   22030
	defb 049h,0efh,049h,0f2h,012h,03ah	;a731   I=I-1:
	defb 041h,024h,0efh,022h,020h,054h,04fh,052h,050h,045h,044h,04fh,020h,04ch,045h,046h,054h,03ah,022h,0f1h,0ffh,093h,028h,049h	;a737   A$=" TORPEDO LEFT:"+STR$(I):
	defb 029h,03ah	;a74f
	defb 08dh,020h,00dh,07ah,0b3h	;a751   GOSUB 29995
	defb 000h	;a756
l22030_fin:
; Sigue el combate
l22040:
	defw l22040_fin,22040		;a757   22040
	defb 089h,020h,00dh,090h,0a5h	;a75b   GOTO 21000
	defb 000h	;a760
l22040_fin:

mueve_el_torpedo:
; Un tercio de casilla cada vez
l22100:
	defw l22100_fin,22100		;a761   22100
	defb 04ah,058h,0efh,04ah,058h,0f2h,04ah,042h,03ah	;a765   JX=JX-JB:
	defb 04ah,059h,0efh,04ah,059h,0f1h,04ah,041h,03ah	;a76e   JY=JY+JA:
	defb 08bh,04ah,058h,0eeh,01dh,041h,084h,000h,000h,0f7h,04ah,059h,0eeh,01dh,041h,084h,000h,000h,0f7h,04ah,058h,0f0h,01dh,040h	;a777   IFJX>8.4ORJY>8.4ORJX<.5ORJY<.5THEN
	defb 050h,000h,000h,0f7h,04ah,059h,0f0h,01dh,040h,050h,000h,000h,0dah	;a78f
	defb 00dh,0a6h,0a8h	;a79c   22900
	defb 000h	;a79f
l22100_fin:
; Lo pinta
l22105:
	defw l22105_fin,22105		;a7a0   22105
	defb 0b3h,0c7h,015h,02ch,028h,0deh,058h,028h,04ah,059h,029h,02ch,0deh,059h,028h,04ah,058h,029h,029h,02ch,043h,04eh,025h,0fbh	;a7a4   PUTSPRITE4,(FNX(JY),FNY(JX)),CN%MOD13+2,3+FPMOD2:
	defb 00fh,00dh,0f1h,013h,02ch,014h,0f1h,046h,050h,0fbh,013h,03ah	;a7bc
	defb 046h,050h,0efh,046h,050h,0f1h,012h,03ah	;a7c8   FP=FP+1:
	defb 043h,04eh,025h,0efh,043h,04eh,025h,0f1h,013h	;a7d0   CN%=CN%+2
	defb 000h	;a7d9
l22105_fin:
; Si se cruza con el de ellos, revientan los dos
l22107:
	defw l22107_fin,22107		;a7da   22107
	defb 08bh,020h,0ffh,086h,028h,055h,058h,0f2h,04ah,058h,029h,0f0h,01dh,040h,020h,000h,000h,020h,0f6h,020h,0ffh,086h,028h,055h	;a7de   IF ABS(UX-JX)<.2 AND ABS(UY-JY) <.2AND UF%=1 THEN
	defb 059h,0f2h,04ah,059h,029h,020h,0f0h,01dh,040h,020h,000h,000h,0f6h,020h,055h,046h,025h,0efh,012h,020h,0dah	;a7f6
	defb 020h,055h,053h,0efh,011h,03ah	;a80b    US=0:
	defb 08dh,00dh,022h,09eh,03ah	;a811   GOSUB3870:
	defb 08dh,00dh,0c8h,0a8h,03ah	;a816   GOSUB22994:
	defb 08dh,00dh,0d4h,0a8h,03ah	;a81b   GOSUB22995:
	defb 055h,046h,025h,0efh,011h,03ah	;a820   UF%=0:
	defb 089h,00dh,0a6h,0a8h	;a826   GOTO22900
	defb 000h	;a82a
l22107_fin:
; ¿Ha llegado a algo?
l22110:
	defw l22110_fin,22110		;a82b   22110
	defb 08bh,053h,028h,0ffh,085h,028h,04ah,058h,0f1h,01dh,040h,050h,000h,000h,029h,02ch,0ffh,085h,028h,04ah,059h,0f1h,01dh,040h	;a82f   IFS(INT(JX+.5),INT(JY+.5))<2 THEN
	defb 050h,000h,000h,029h,029h,0f0h,013h,020h,0dah	;a847
	defb 08eh,020h	;a850   RETURN 
	defb 03ah,0a1h,04ah,046h,025h,0efh,011h	;a852   ELSEJF%=0
	defb 000h	;a859
l22110_fin:
; A un Klimzon le quita 700; a una estrella o a una base las destruye
l22120:
	defw l22120_fin,22120		;a85a   22120
	defb 054h,0efh,0ffh,085h,028h,04ah,058h,0f1h,01dh,040h,050h,000h,000h,029h,03ah	;a85e   T=INT(JX+.5):
	defb 052h,0efh,0ffh,085h,028h,04ah,059h,0f1h,01dh,040h,050h,000h,000h,029h,03ah	;a86d   R=INT(JY+.5):
	defb 055h,053h,0efh,053h,028h,054h,02ch,052h,029h,03ah	;a87c   US=S(T,R):
	defb 08bh,055h,053h,0eeh,017h,0dah	;a886   IFUS>6THEN
	defb 050h,032h,0efh,01ch,0bch,002h,03ah	;a88c   P2=700:
	defb 08dh,00dh,03dh,0b1h	;a893   GOSUB29500
	defb 03ah,0a1h,095h,055h,053h,0f2h,012h,08dh,00dh,072h,0ach,02ch,00dh,0d4h,0ach	;a897   ELSEONUS-1GOSUB28000,28100
	defb 000h	;a8a6
l22120_fin:

fuera_el_torpedo:
; Lo quita
l22900:
	defw l22900_fin,22900		;a8a7   22900
	defb 055h,053h,0efh,011h,03ah	;a8ab   US=0:
	defb 04ah,046h,025h,0efh,011h,03ah	;a8b0   JF%=0:
	defb 08dh,00dh,0c8h,0a8h,03ah	;a8b6   GOSUB22994:
	defb 08eh	;a8bb   RETURN
	defb 000h	;a8bc
l22900_fin:

quita_el_sprite_3:
; Seis entradas a la misma cuenta, segun que sprite haya que quitar
l22993:
	defw l22993_fin,22993		;a8bd   22993
	defb 053h,04eh,0efh,053h,04eh,0f2h,012h	;a8c1   SN=SN-1
	defb 000h	;a8c8
l22993_fin:

quita_el_sprite_4:
; El 4
l22994:
	defw l22994_fin,22994		;a8c9   22994
	defb 053h,04eh,0efh,053h,04eh,0f2h,012h	;a8cd   SN=SN-1
	defb 000h	;a8d4
l22994_fin:

quita_el_sprite_5:
; El 5
l22995:
	defw l22995_fin,22995		;a8d5   22995
	defb 053h,04eh,0efh,053h,04eh,0f2h,012h	;a8d9   SN=SN-1
	defb 000h	;a8e0
l22995_fin:
; El 6
l22996:
	defw l22996_fin,22996		;a8e1   22996
	defb 053h,04eh,0efh,053h,04eh,0f2h,012h	;a8e5   SN=SN-1
	defb 000h	;a8ec
l22996_fin:

quita_el_sprite_7:
; El 7
l22997:
	defw l22997_fin,22997		;a8ed   22997
	defb 053h,04eh,0efh,053h,04eh,0f2h,012h	;a8f1   SN=SN-1
	defb 000h	;a8f8
l22997_fin:

quita_el_sprite_8:
; El 8
l22998:
	defw l22998_fin,22998		;a8f9   22998
	defb 053h,04eh,0efh,053h,04eh,0f1h,019h	;a8fd   SN=SN+8
	defb 000h	;a904
l22998_fin:
; Lo saca de la pantalla
l22999:
	defw l22999_fin,22999		;a905   22999
	defb 0b3h,0c7h,053h,04eh,02ch,028h,011h,02ch,00fh,0c7h,029h,03ah	;a909   PUTSPRITESN,(0,199):
	defb 053h,04eh,0efh,011h,03ah	;a915   SN=0:
	defb 08eh	;a91a   RETURN
	defb 000h	;a91b
l22999_fin:

; ===== EL FASER =====
; La fuerza se reparte entre todos los Klimzon del cuadrante
l23000:
	defw l23000_fin,23000		;a91c   23000
	defb 08bh,056h,0efh,011h,0f7h,045h,0f0h,00fh,064h,0dah	;a920   IFV=0ORE<100THEN
	defb 00dh,090h,0a5h	;a92a   21000
	defb 03ah,0a1h,050h,031h,0efh,050h,0f4h,056h,03ah	;a92d   ELSEP1=P/V:
	defb 045h,0efh,045h,0f2h,050h,03ah	;a936   E=E-P:
	defb 050h,0efh,00fh,064h,03ah	;a93c   P=100:
	defb 055h,053h,0efh,011h	;a941   US=0
	defb 000h	;a945
l23000_fin:
; Uno a uno
l23010:
	defw l23010_fin,23010		;a946   23010
	defb 082h,020h,054h,0efh,012h,0d9h,019h,03ah	;a94a   FOR T=1TO8:
	defb 082h,052h,0efh,012h,0d9h,019h,03ah	;a952   FORR=1TO8:
	defb 08bh,053h,028h,054h,02ch,052h,029h,0f0h,017h,0dah	;a959   IFS(T,R)<6THEN
	defb 00dh,0c8h,0a9h	;a963   23100
	defb 000h	;a966
l23010_fin:
; El rayo
l23020:
	defw l23020_fin,23020		;a967   23020
	defb 050h,032h,0efh,050h,031h,03ah	;a96b   P2=P1:
	defb 0afh,028h,045h,058h,025h,0f1h,019h,02ch,045h,059h,025h,0f1h,019h,029h,0f2h,028h,0deh,058h,028h,052h,029h,0f1h,019h,02ch	;a971   LINE(EX%+8,EY%+8)-(FNX(R)+8,FNY(T)+8),8:
	defb 0deh,059h,028h,054h,029h,0f1h,019h,029h,02ch,019h,03ah	;a989
	defb 08dh,00dh,03dh,0b1h	;a994   GOSUB29500
	defb 000h	;a998
l23020_fin:
; Lo borra
l23090:
	defw l23090_fin,23090		;a999   23090
	defb 0afh,028h,045h,058h,025h,0f1h,019h,02ch,045h,059h,025h,0f1h,019h,029h,0f2h,028h,0deh,058h,028h,052h,029h,0f1h,019h,02ch	;a99d   LINE(EX%+8,EY%+8)-(FNX(R)+8,FNY(T)+8),1-(SD=1)*7
	defb 0deh,059h,028h,054h,029h,0f1h,019h,029h,02ch,012h,0f2h,028h,053h,044h,0efh,012h,029h,0f3h,018h	;a9b5
	defb 000h	;a9c8
l23090_fin:
; El siguiente
l23100:
	defw l23100_fin,23100		;a9c9   23100
	defb 083h,020h,052h,02ch,054h,03ah	;a9cd   NEXT R,T:
	defb 08dh,00dh,0a8h,0adh,03ah	;a9d3   GOSUB29100:
	defb 089h,00dh,0a2h,0a4h	;a9d8   GOTO20100
	defb 000h	;a9dc
l23100_fin:

; ===== MOVERSE EN COMBATE =====
; Hacia donde marca el reloj, de octavo en octavo de casilla
l25000:
	defw l25000_fin,25000		;a9dd   25000
	defb 045h,042h,0efh,0ffh,089h,028h,046h,043h,028h,014h,029h,0f3h,01fh,041h,031h,041h,059h,020h,000h,000h,000h,0f4h,00fh,0b4h	;a9e1   EB=SIN(FC(3)*3.141592#/180)/8:
	defb 029h,0f4h,019h,03ah	;a9f9
	defb 045h,041h,0efh,0f2h,0ffh,08ch,028h,046h,043h,028h,014h,029h,0f3h,01fh,041h,031h,041h,059h,020h,000h,000h,000h,0f4h,00fh	;a9fd   EA=-COS(FC(3)*3.141592#/180)/8:
	defb 0b4h,029h,0f4h,019h,03ah	;aa15
	defb 055h,053h,0efh,011h,03ah	;aa1a   US=0:
	defb 046h,033h,0efh,012h,03ah	;aa1f   F3=1:
	defb 058h,0efh,028h,045h,059h,025h,0f2h,00fh,020h,029h,0f4h,00fh,010h,03ah	;aa24   X=(EY%-32)/16:
	defb 059h,0efh,028h,045h,058h,025h,0f2h,019h,029h,0f4h,00fh,010h	;aa32   Y=(EX%-8)/16
	defb 000h	;aa3e
l25000_fin:
; Mientras no se suelte el boton
l25010:
	defw l25010_fin,25010		;aa3f   25010
	defb 058h,030h,025h,0efh,058h,0f1h,01dh,040h,050h,000h,000h,03ah	;aa43   X0%=X+.5:
	defb 059h,030h,025h,0efh,059h,0f1h,01dh,040h,050h,000h,000h,03ah	;aa4f   Y0%=Y+.5:
	defb 058h,0efh,058h,0f1h,045h,041h,03ah	;aa5b   X=X+EA:
	defb 059h,0efh,059h,0f1h,045h,042h,03ah	;aa62   Y=Y+EB:
	defb 08bh,059h,0eeh,019h,0dah	;aa69   IFY>8THEN
	defb 059h,0efh,019h	;aa6e   Y=8
	defb 03ah,0a1h,08bh,059h,0f0h,012h,0dah	;aa71   ELSEIFY<1THEN
	defb 059h,0efh,012h	;aa78   Y=1
	defb 000h	;aa7b
l25010_fin:
; Sin salirse
l25022:
	defw l25022_fin,25022		;aa7c   25022
	defb 08bh,058h,0eeh,019h,0dah	;aa80   IFX>8THEN
	defb 058h,0efh,019h	;aa85   X=8
	defb 03ah,0a1h,08bh,058h,0f0h,012h,0dah	;aa88   ELSEIFX<1THEN
	defb 058h,0efh,012h	;aa8f   X=1
	defb 000h	;aa92
l25022_fin:
; La pinta
l25030:
	defw l25030_fin,25030		;aa93   25030
	defb 045h,058h,025h,0efh,059h,0f3h,00fh,010h,0f1h,019h,03ah	;aa97   EX%=Y*16+8:
	defb 045h,059h,025h,0efh,058h,0f3h,00fh,010h,0f1h,00fh,020h,03ah	;aaa2   EY%=X*16+32:
	defb 0b3h,0c7h,012h,02ch,028h,045h,058h,025h,02ch,045h,059h,025h,029h,02ch,00fh,00fh,02ch,012h	;aaae   PUTSPRITE1,(EX%,EY%),15,1
	defb 000h	;aac0
l25030_fin:
; ¿Hay algo delante?
l25033:
	defw l25033_fin,25033		;aac1   25033
	defb 08bh,020h,053h,028h,058h,0f1h,01dh,040h,050h,000h,000h,02ch,059h,0f1h,01dh,040h,050h,000h,000h,029h,0f0h,013h,020h,0dah	;aac5   IF S(X+.5,Y+.5)<2 THEN
	defb 020h,00dh,020h,0abh,020h	;aadd    25035 
	defb 03ah,0a1h,058h,0efh,0ffh,085h,028h,058h,0f1h,01dh,040h,050h,000h,000h,029h,03ah	;aae2   ELSEX=INT(X+.5):
	defb 059h,0efh,0ffh,085h,028h,059h,0f1h,01dh,040h,050h,000h,000h,029h,03ah	;aaf2   Y=INT(Y+.5):
	defb 08bh,053h,028h,058h,02ch,059h,029h,0eeh,017h,0dah	;ab00   IFS(X,Y)>6THEN
	defb 00dh,093h,0abh	;ab0a   25100
	defb 03ah,0a1h,095h,053h,028h,058h,02ch,059h,029h,0f2h,012h,089h,00dh,0d7h,0abh,02ch,00dh,02eh,0ach	;ab0d   ELSEONS(X,Y)-1GOTO25200,25300
	defb 000h	;ab20
l25033_fin:
; Deja libre la casilla de antes
l25035:
	defw l25035_fin,25035		;ab21   25035
	defb 08bh,053h,028h,058h,030h,025h,02ch,059h,030h,025h,029h,0efh,012h,0dah	;ab25   IFS(X0%,Y0%)=1THEN
	defb 053h,028h,058h,030h,025h,02ch,059h,030h,025h,029h,0efh,011h	;ab33   S(X0%,Y0%)=0
	defb 000h	;ab3f
l25035_fin:
; Y mientras, ellos siguen atacando
l25036:
	defw l25036_fin,25036		;ab40   25036
	defb 053h,028h,058h,0f1h,01dh,040h,050h,000h,000h,02ch,059h,0f1h,01dh,040h,050h,000h,000h,029h,0efh,012h,03ah	;ab44   S(X+.5,Y+.5)=1:
	defb 08dh,00dh,0e2h,0b3h,03ah	;ab59   GOSUB30000:
	defb 08bh,0ffh,0a3h,028h,053h,04bh,029h,0dah	;ab5e   IFSTRIG(SK)THEN
	defb 00dh,03eh,0aah	;ab66   25010
	defb 000h	;ab69
l25036_fin:
; Ha parado
l25050:
	defw l25050_fin,25050		;ab6a   25050
	defb 046h,033h,0efh,011h,03ah	;ab6e   F3=0:
	defb 058h,0efh,0ffh,085h,028h,058h,0f1h,01dh,040h,050h,000h,000h,029h,03ah	;ab73   X=INT(X+.5):
	defb 059h,0efh,0ffh,085h,028h,059h,0f1h,01dh,040h,050h,000h,000h,029h,03ah	;ab81   Y=INT(Y+.5):
	defb 089h,00dh,090h,0a5h	;ab8f   GOTO21000
	defb 000h	;ab93
l25050_fin:
; Embestir a un Klimzon lo destruye, y el escudo pierde la energia que el tuviera
l25100:
	defw l25100_fin,25100		;ab94   25100
	defb 055h,053h,0efh,012h,03ah	;ab98   US=1:
	defb 08dh,00dh,022h,09eh,03ah	;ab9d   GOSUB3870:
	defb 046h,058h,0efh,058h,03ah	;aba2   FX=X:
	defb 046h,059h,0efh,059h,03ah	;aba7   FY=Y:
	defb 08dh,00dh,00fh,0b2h,03ah	;abac   GOSUB29550:
	defb 055h,053h,0efh,011h,03ah	;abb1   US=0:
	defb 053h,031h,0efh,053h,028h,058h,02ch,059h,029h,03ah	;abb6   S1=S(X,Y):
	defb 08dh,00dh,072h,0b7h,03ah	;abc0   GOSUB31950:
	defb 053h,028h,058h,02ch,059h,029h,0efh,011h,03ah	;abc5   S(X,Y)=0:
	defb 08dh,00dh,060h,0b1h,03ah	;abce   GOSUB29505:
	defb 089h,00dh,069h,0abh	;abd3   GOTO25050
	defb 000h	;abd7
l25100_fin:
; "¡Peligro!": una estrella. Un paso atras
l25200:
	defw l25200_fin,25200		;abd8   25200
	defb 08dh,00dh,0fah,09eh,03ah	;abdc   GOSUB3970:
	defb 041h,024h,0efh,022h,020h,044h,041h,04eh,047h,045h,052h,021h,022h,03ah	;abe1   A$=" DANGER!":
	defb 08dh,00dh,07ah,0b3h,03ah	;abef   GOSUB29995:
	defb 058h,0efh,058h,030h,025h,03ah	;abf4   X=X0%:
	defb 059h,0efh,059h,030h,025h,03ah	;abfa   Y=Y0%:
	defb 045h,058h,025h,0efh,059h,0f3h,00fh,010h,0f1h,019h,03ah	;ac00   EX%=Y*16+8:
	defb 045h,059h,025h,0efh,058h,0f3h,00fh,010h,0f1h,00fh,020h,03ah	;ac0b   EY%=X*16+32:
	defb 0b3h,0c7h,012h,02ch,028h,045h,058h,025h,02ch,045h,059h,025h,029h,02ch,00fh,00fh,02ch,012h,03ah	;ac17   PUTSPRITE1,(EX%,EY%),15,1:
	defb 089h,00dh,069h,0abh	;ac2a   GOTO25050
	defb 000h	;ac2e
l25200_fin:
; "Llega a la base"
l25300:
	defw l25300_fin,25300		;ac2f   25300
	defb 041h,024h,0efh,022h,020h,041h,052h,052h,049h,056h,045h,020h,061h,074h,020h,042h,041h,053h,045h,021h,022h,03ah	;ac33   A$=" ARRIVE at BASE!":
	defb 08dh,00dh,07ah,0b3h,03ah	;ac49   GOSUB29995:
	defb 08dh,00dh,06bh,099h,03ah	;ac4e   GOSUB3030:
	defb 053h,028h,058h,02ch,059h,029h,0efh,012h,03ah	;ac53   S(X,Y)=1:
	defb 053h,028h,058h,030h,025h,02ch,059h,030h,025h,029h,0efh,011h,03ah	;ac5c   S(X0%,Y0%)=0:
	defb 08dh,00dh,0ech,0a8h,03ah	;ac69   GOSUB22997:
	defb 089h,00dh,069h,0abh	;ac6e   GOTO25050
	defb 000h	;ac72
l25300_fin:

; ===== DESTRUIR UNA ESTRELLA O UNA BASE =====

destruye_estrella:
; La que alcanza tu torpedo
l28000:
	defw l28000_fin,28000		;ac73   28000
	defb 046h,058h,0efh,054h,03ah	;ac77   FX=T:
	defb 046h,059h,0efh,052h,03ah	;ac7c   FY=R:
	defb 089h,00dh,095h,0ach	;ac81   GOTO28010
	defb 000h	;ac85
l28000_fin:

destruye_estrella_2:
; La que alcanza el suyo
l28005:
	defw l28005_fin,28005		;ac86   28005
	defb 046h,058h,0efh,055h,058h,03ah	;ac8a   FX=UX:
	defb 046h,059h,0efh,055h,059h	;ac90   FY=UY
	defb 000h	;ac95
l28005_fin:
; Una estrella menos
l28010:
	defw l28010_fin,28010		;ac96   28010
	defb 048h,0efh,048h,0f2h,012h,03ah	;ac9a   H=H-1:
	defb 041h,024h,0efh,022h,020h,053h,054h,041h,052h,020h,022h	;aca0   A$=" STAR "
	defb 000h	;acab
l28010_fin:
; "Destruida"
l28020:
	defw l28020_fin,28020		;acac   28020
	defb 053h,028h,046h,058h,02ch,046h,059h,029h,0efh,011h,03ah	;acb0   S(FX,FY)=0:
	defb 08dh,00dh,022h,09eh,03ah	;acbb   GOSUB3870:
	defb 041h,024h,0efh,041h,024h,0f1h,044h,024h,03ah	;acc0   A$=A$+D$:
	defb 08dh,00dh,07ah,0b3h,03ah	;acc9   GOSUB29995:
	defb 08dh,00dh,0ceh,0b2h,03ah	;acce   GOSUB29700:
	defb 08eh	;acd3   RETURN
	defb 000h	;acd4
l28020_fin:

destruye_base:
; La que alcanza tu torpedo
l28100:
	defw l28100_fin,28100		;acd5   28100
	defb 08fh	;acd9   REM
	defb 000h	;acda
l28100_fin:
; La que alcanza tu torpedo
l28104:
	defw l28104_fin,28104		;acdb   28104
	defb 046h,058h,0efh,054h,03ah	;acdf   FX=T:
	defb 046h,059h,0efh,052h,03ah	;ace4   FY=R:
	defb 089h,00dh,0fdh,0ach	;ace9   GOTO28110
	defb 000h	;aced
l28104_fin:

destruye_base_2:
; La que alcanza el suyo
l28105:
	defw l28105_fin,28105		;acee   28105
	defb 046h,058h,0efh,055h,058h,03ah	;acf2   FX=UX:
	defb 046h,059h,0efh,055h,059h	;acf8   FY=UY
	defb 000h	;acfd
l28105_fin:
; Una base menos
l28110:
	defw l28110_fin,28110		;acfe   28110
	defb 048h,031h,0efh,048h,031h,0f2h,012h,03ah	;ad02   H1=H1-1:
	defb 042h,041h,0efh,042h,041h,0f2h,012h,03ah	;ad0a   BA=BA-1:
	defb 041h,024h,0efh,022h,020h,042h,041h,053h,045h,022h,03ah	;ad12   A$=" BASE":
	defb 08dh,00dh,0ech,0a8h,03ah	;ad1d   GOSUB22997:
	defb 089h,00dh,0abh,0ach	;ad22   GOTO28020
	defb 000h	;ad26
l28110_fin:

; ===== SALIR DEL COMBATE =====
; No se puede con un torpedo en el aire, ni a los tres decimas de tiempo si quedan Klimzon
l29000:
	defw l29000_fin,29000		;ad27   29000
	defb 08bh,055h,046h,025h,0efh,012h,0f7h,04ah,046h,025h,0efh,012h,0f7h,028h,056h,0eeh,011h,0f6h,057h,0f0h,057h,030h,029h,0dah	;ad2b   IFUF%=1ORJF%=1OR(V>0ANDW<W0)THEN
	defb 0bdh,011h,03ah	;ad43   COLOR0:
	defb 041h,024h,0efh,022h,020h,043h,041h,04eh,027h,054h,020h,045h,058h,049h,054h,022h,03ah	;ad46   A$=" CAN'T EXIT":
	defb 08dh,00dh,07ah,0b3h,03ah	;ad57   GOSUB29995:
	defb 089h,00dh,090h,0a5h	;ad5c   GOTO21000
	defb 000h	;ad60
l29000_fin:
; Vuelta al puente
l29010:
	defw l29010_fin,29010		;ad61   29010
	defb 08dh,00dh,02ch,0b1h,03ah	;ad65   GOSUB29490:
	defb 0ffh,085h,045h,052h,0ffh,094h,0ebh,03ah	;ad6a   INTERVALOFF:
	defb 095h,0ffh,085h,045h,052h,0ffh,094h,0efh,01ch,0e7h,003h,08dh,00eh,02fh,075h,03ah	;ad72   ONINTERVAL=999GOSUB29999:
	defb 0ffh,0a3h,028h,053h,04bh,029h,0ebh,03ah	;ad82   STRIG(SK)OFF:
	defb 0c5h,011h,03ah	;ad8a   SCREEN0:
	defb 04dh,044h,0efh,011h,03ah	;ad8d   MD=0:
	defb 0bdh,00fh,00fh,02ch,012h,02ch,012h,03ah	;ad92   COLOR15,1,1:
	defb 08dh,00dh,062h,093h,03ah	;ad9a   GOSUB2100:
	defb 08dh,00dh,0c3h,092h,03ah	;ad9f   GOSUB1980:
	defb 089h,00dh,028h,083h	;ada4   GOTO230
	defb 000h	;ada8
l29010_fin:

pinta_las_barras:
; Sin que la palanca moleste
l29100:
	defw l29100_fin,29100		;ada9   29100
	defb 08bh,055h,053h,0efh,011h,0dah	;adad   IFUS=0THEN
	defb 0ffh,085h,045h,052h,0ffh,094h,0ebh	;adb3   INTERVALOFF
	defb 000h	;adba
l29100_fin:

pinta_dos_barras:
; Energia y escudo
l29101:
	defw l29101_fin,29101		;adbb   29101
	defb 0afh,028h,00fh,0ebh,02ch,018h,029h,0f2h,028h,0deh,045h,028h,045h,029h,02ch,01ah,029h,02ch,00fh,00fh,02ch,042h,046h,03ah	;adbf   LINE(235,7)-(FNE(E),9),15,BF:
	defb 0afh,0f2h,028h,00fh,04bh,02ch,018h,029h,02ch,013h,0f2h,028h,045h,0f0h,012h,029h,0f3h,00fh,00dh,02ch,042h,046h,03ah	;add7   LINE-(75,7),2-(E<1)*13,BF:
	defb 0afh,028h,00fh,0ebh,02ch,018h,0f1h,01ah,029h,0f2h,028h,0deh,045h,028h,045h,031h,029h,02ch,01ah,0f1h,01ah,029h,02ch,00fh	;adee   LINE(235,7+9)-(FNE(E1),9+9),15,BF:
	defb 00fh,02ch,042h,046h,03ah	;ae06
	defb 0afh,0f2h,028h,00fh,04bh,02ch,018h,0f1h,01ah,029h,02ch,013h,0f2h,028h,045h,031h,0f0h,012h,029h,0f3h,00fh,00dh,02ch,042h	;ae0b   LINE-(75,7+9),2-(E1<1)*13,BF
	defb 046h	;ae23
	defb 000h	;ae24
l29101_fin:
; La fuerza del faser y la regla
l29120:
	defw l29120_fin,29120		;ae25   29120
	defb 0afh,020h,028h,00fh,0ebh,02ch,018h,0f1h,00fh,012h,029h,0f2h,028h,0deh,045h,028h,050h,029h,02ch,01ah,0f1h,00fh,012h,029h	;ae29   LINE (235,7+18)-(FNE(P),9+18),15,BF:
	defb 02ch,00fh,00fh,02ch,042h,046h,03ah	;ae41
	defb 0afh,0f2h,028h,00fh,04bh,02ch,018h,0f1h,00fh,012h,029h,02ch,019h,02ch,042h,046h,03ah	;ae48   LINE-(75,7+18),8,BF:
	defb 0afh,020h,028h,00fh,04bh,02ch,00fh,01fh,029h,0f2h,028h,00fh,0ebh,02ch,00fh,01fh,029h,02ch,012h,02ch,042h,046h,03ah	;ae59   LINE (75,31)-(235,31),1,BF:
	defb 082h,045h,054h,0efh,011h,0d9h,01ch,010h,027h,0dch,01ch,0e8h,003h,03ah	;ae70   FORET=0TO10000STEP1000:
	defb 0c2h,028h,045h,054h,0f4h,01dh,042h,062h,050h,000h,0f1h,00fh,04bh,02ch,00fh,01eh,029h,02ch,012h,03ah	;ae7e   PSET(ET/62.5+75,30),1:
	defb 083h,03ah	;ae92   NEXT:
	defb 089h,00dh,0c3h,0b3h	;ae94   GOTO29998
	defb 000h	;ae98
l29120_fin:

prepara_el_reloj:
; Treinta y dos direcciones
l29200:
	defw l29200_fin,29200		;ae99   29200
	defb 04eh,025h,0efh,011h,03ah	;ae9d   N%=0:
	defb 082h,020h,053h,0efh,011h,020h,0d9h,020h,01dh,041h,064h,000h,000h,020h,0dch,020h,01dh,041h,031h,041h,060h,0f4h,00fh,010h	;aea2   FOR S=0 TO 6.4 STEP 3.1416/16
	defb 000h	;aeba
l29200_fin:
; Treinta y dos direcciones
l29210:
	defw l29210_fin,29210		;aebb   29210
	defb 051h,058h,028h,04eh,025h,029h,0efh,0ffh,089h,028h,053h,029h,03ah	;aebf   QX(N%)=SIN(S):
	defb 051h,059h,028h,04eh,025h,029h,0efh,0f2h,0ffh,08ch,028h,053h,029h	;aecc   QY(N%)=-COS(S)
	defb 000h	;aed9
l29210_fin:
; Treinta y dos direcciones
l29215:
	defw l29215_fin,29215		;aeda   29215
	defb 04fh,058h,025h,028h,04eh,025h,029h,0efh,01dh,043h,020h,045h,000h,0f1h,051h,058h,028h,04eh,025h,029h,0f3h,00fh,012h,03ah	;aede   OX%(N%)=204.5+QX(N%)*18:
	defb 04fh,059h,025h,028h,04eh,025h,029h,0efh,01dh,043h,015h,025h,000h,0f1h,051h,059h,028h,04eh,025h,029h,0f3h,00fh,012h,03ah	;aef6   OY%(N%)=152.5+QY(N%)*18:
	defb 04eh,025h,0efh,04eh,025h,0f1h,012h	;af0e   N%=N%+1
	defb 000h	;af15
l29215_fin:
; Treinta y dos direcciones
l29220:
	defw l29220_fin,29220		;af16   29220
	defb 083h,03ah	;af1a   NEXT:
	defb 08eh	;af1c   RETURN
	defb 000h	;af1d
l29220_fin:

pinta_el_reloj:
; Dieciseis rayas, una larga y otra corta
l29250:
	defw l29250_fin,29250		;af1e   29250
	defb 082h,020h,054h,0efh,011h,020h,0d9h,020h,00fh,01fh,020h,0dch,013h	;af22   FOR T=0 TO 31 STEP2
	defb 000h	;af2f
l29250_fin:
; Dieciseis rayas, una larga y otra corta
l29255:
	defw l29255_fin,29255		;af30   29255
	defb 08bh,020h,054h,020h,0fbh,015h,020h,0efh,011h,020h,0dah	;af34   IF T MOD4 =0 THEN
	defb 04ch,0efh,00fh,019h	;af3f   L=25
	defb 03ah,0a1h,04ch,0efh,00fh,016h	;af43   ELSEL=22
	defb 000h	;af49
l29255_fin:
; Dieciseis rayas, una larga y otra corta
l29260:
	defw l29260_fin,29260		;af4a   29260
	defb 0afh,028h,01dh,043h,020h,045h,000h,0f1h,051h,058h,028h,054h,029h,0f3h,04ch,020h,02ch,01dh,043h,015h,025h,000h,0f1h,051h	;af4e   LINE(204.5+QX(T)*L ,152.5+QY(T)*L )-(204,152),1
	defb 059h,028h,054h,029h,0f3h,04ch,020h,029h,0f2h,028h,00fh,0cch,02ch,00fh,098h,029h,02ch,012h	;af66
	defb 000h	;af78
l29260_fin:
; Dieciseis rayas, una larga y otra corta
l29270:
	defw l29270_fin,29270		;af79   29270
	defb 083h,03ah	;af7d   NEXT:
	defb 08eh	;af7f   RETURN
	defb 000h	;af80
l29270_fin:

mira_la_palanca:
; Quieta
l29300:
	defw l29300_fin,29300		;af81   29300
	defb 08bh,0ffh,0a2h,028h,053h,04bh,029h,0efh,011h,0f7h,046h,043h,0efh,015h,0dah	;af85   IFSTICK(SK)=0ORFC=4THEN
	defb 046h,0efh,011h,03ah	;af94   F=0:
	defb 08eh	;af98   RETURN
	defb 000h	;af99
l29300_fin:
; Con el faser, cambia la fuerza
l29302:
	defw l29302_fin,29302		;af9a   29302
	defb 08bh,046h,043h,0efh,013h,0dah	;af9e   IFFC=2THEN
	defb 00dh,072h,0b0h	;afa4   29350
	defb 000h	;afa7
l29302_fin:

gira_la_aguja:
; Borra la de antes
l29303:
	defw l29303_fin,29303		;afa8   29303
	defb 04fh,0efh,046h,043h,028h,046h,043h,029h,03ah	;afac   O=FC(FC):
	defb 0afh,028h,00fh,0cch,02ch,00fh,098h,029h,0f2h,028h,04fh,058h,025h,02ch,04fh,059h,025h,029h,02ch,012h	;afb5   LINE(204,152)-(OX%,OY%),1
	defb 000h	;afc9
l29303_fin:
; 11,25 grados
l29305:
	defw l29305_fin,29305		;afca   29305
	defb 08bh,020h,0ffh,0a2h,028h,053h,04bh,029h,0efh,014h,0dah	;afce   IF STICK(SK)=3THEN
	defb 04fh,0efh,04fh,0f1h,01dh,042h,011h,025h,000h	;afd9   O=O+11.25
	defb 03ah,0a1h,08bh,0ffh,0a2h,028h,053h,04bh,029h,0efh,018h,0dah	;afe2   ELSEIFSTICK(SK)=7THEN
	defb 04fh,0efh,04fh,0f2h,01dh,042h,011h,025h,000h	;afee   O=O-11.25
	defb 000h	;aff7
l29305_fin:
; Entre 0 y 360
l29306:
	defw l29306_fin,29306		;aff8   29306
	defb 08bh,04fh,0eeh,0efh,01ch,068h,001h,0dah	;affc   IFO>=360THEN
	defb 04fh,0efh,04fh,0f2h,01ch,068h,001h	;b004   O=O-360
	defb 03ah,0a1h,08bh,04fh,0f0h,011h,0dah	;b00b   ELSEIFO<0THEN
	defb 04fh,0efh,04fh,0f1h,01ch,068h,001h	;b012   O=O+360
	defb 000h	;b019
l29306_fin:

pinta_la_aguja:
; La nueva
l29310:
	defw l29310_fin,29310		;b01a   29310
	defb 04fh,0efh,028h,04fh,0fch,01dh,042h,011h,025h,000h,029h,0f3h,01dh,042h,011h,025h,000h,03ah	;b01e   O=(O\11.25)*11.25:
	defb 04fh,058h,025h,0efh,04fh,058h,025h,028h,04fh,0f4h,01dh,042h,011h,025h,000h,029h,03ah	;b030   OX%=OX%(O/11.25):
	defb 04fh,059h,025h,0efh,04fh,059h,025h,028h,04fh,0f4h,01dh,042h,011h,025h,000h,029h,03ah	;b041   OY%=OY%(O/11.25):
	defb 0afh,028h,00fh,0cch,02ch,00fh,098h,029h,0f2h,028h,04fh,058h,025h,02ch,04fh,059h,025h,029h,02ch,00fh,00fh,03ah	;b052   LINE(204,152)-(OX%,OY%),15:
	defb 046h,043h,028h,046h,043h,029h,0efh,04fh,03ah	;b068   FC(FC)=O:
	defb 08eh	;b071   RETURN
	defb 000h	;b072
l29310_fin:
; De cien en cien
l29350:
	defw l29350_fin,29350		;b073   29350
	defb 053h,054h,0efh,0ffh,0a2h,028h,053h,04bh,029h,03ah	;b077   ST=STICK(SK):
	defb 08bh,020h,053h,054h,0efh,018h,0f7h,053h,054h,0efh,014h,0dah	;b081   IF ST=7ORST=3THEN
	defb 050h,0efh,050h,0f2h,00fh,064h,0f3h,028h,053h,054h,0efh,014h,029h,0f1h,00fh,064h,0f3h,028h,053h,054h,0efh,018h,029h,03ah	;b08d   P=P-100*(ST=3)+100*(ST=7):
	defb 0afh,028h,0deh,045h,028h,050h,029h,02ch,00fh,019h,029h,0f2h,028h,0deh,045h,028h,050h,0f1h,00fh,0c8h,0f3h,028h,053h,054h	;b0a5   LINE(FNE(P),25)-(FNE(P+200*(ST=3)-(ST=7)*200),27),8-(ST=7)*7,BF
	defb 0efh,014h,029h,0f2h,028h,053h,054h,0efh,018h,029h,0f3h,00fh,0c8h,029h,02ch,00fh,01bh,029h,02ch,019h,0f2h,028h,053h,054h	;b0bd
	defb 0efh,018h,029h,0f3h,018h,02ch,042h,046h	;b0d5
	defb 000h	;b0dd
l29350_fin:
; Cien como poco
l29365:
	defw l29365_fin,29365		;b0de   29365
	defb 08bh,050h,0f0h,00fh,064h,0dah	;b0e2   IFP<100THEN
	defb 050h,0efh,00fh,064h,03ah	;b0e8   P=100:
	defb 089h,00dh,0a8h,0adh	;b0ed   GOTO29100
	defb 000h	;b0f1
l29365_fin:
; Y siempre cien menos de lo que haya
l29366:
	defw l29366_fin,29366		;b0f2   29366
	defb 08bh,050h,0eeh,045h,0f2h,00fh,064h,0dah	;b0f6   IFP>E-100THEN
	defb 050h,0efh,045h,0f2h,00fh,064h,03ah	;b0fe   P=E-100:
	defb 089h,00dh,0a8h,0adh	;b105   GOTO29100
	defb 000h	;b109
l29366_fin:
; Listo
l29370:
	defw l29370_fin,29370		;b10a   29370
	defb 08eh	;b10e   RETURN
	defb 000h	;b10f
l29370_fin:

dibuja_klimzon:
; Con DRAW, y lo rellena
l29400:
	defw l29400_fin,29400		;b110   29400
	defb 0beh,020h,044h,052h,024h,03ah	;b114   DRAW DR$:
	defb 0bfh,028h,058h,050h,0f1h,014h,02ch,059h,050h,0f1h,019h,029h,02ch,019h,02ch,019h,03ah	;b11a   PAINT(XP+3,YP+8),8,8:
	defb 08eh	;b12b   RETURN
	defb 000h	;b12c
l29400_fin:

espera:
; Mil vueltas
l29490:
	defw l29490_fin,29490		;b12d   29490
	defb 082h,054h,0efh,012h,0d9h,01ch,0e8h,003h,03ah	;b131   FORT=1TO1000:
	defb 083h,03ah	;b13a   NEXT:
	defb 08eh	;b13c   RETURN
	defb 000h	;b13d
l29490_fin:

da_a_un_klimzon:
; El que toca
l29500:
	defw l29500_fin,29500		;b13e   29500
	defb 046h,058h,0efh,054h,03ah	;b142   FX=T:
	defb 046h,059h,0efh,052h,03ah	;b147   FY=R:
	defb 089h,00dh,060h,0b1h	;b14c   GOTO29505
	defb 000h	;b150
l29500_fin:

da_a_un_klimzon_2:
; El que alcanza un torpedo suyo
l29501:
	defw l29501_fin,29501		;b151   29501
	defb 046h,058h,0efh,055h,058h,03ah	;b155   FX=UX:
	defb 046h,059h,0efh,055h,059h	;b15b   FY=UY
	defb 000h	;b160
l29501_fin:

dano_a_un_klimzon:
; El ruido y el destello
l29505:
	defw l29505_fin,29505		;b161   29505
	defb 08dh,020h,00dh,0e5h,09dh,03ah	;b165   GOSUB 3840:
	defb 08dh,00dh,00fh,0b2h,03ah	;b16b   GOSUB29550:
	defb 041h,024h,0efh,0ffh,093h,028h,046h,059h,029h,0f1h,0ffh,093h,028h,0f2h,046h,058h,029h,0f1h,022h,020h,022h,0f1h,04bh,04ch	;b170   A$=STR$(FY)+STR$(-FX)+" "+KL$
	defb 024h	;b188
	defb 000h	;b189
l29505_fin:
; Le quita la energia. Sin ella, uno menos
l29510:
	defw l29510_fin,29510		;b18a   29510
	defb 053h,028h,046h,058h,02ch,046h,059h,029h,0efh,053h,028h,046h,058h,02ch,046h,059h,029h,0f2h,050h,032h,03ah	;b18e   S(FX,FY)=S(FX,FY)-P2:
	defb 08bh,053h,028h,046h,058h,02ch,046h,059h,029h,0f0h,017h,0dah	;b1a3   IFS(FX,FY)<6THEN
	defb 053h,028h,046h,058h,02ch,046h,059h,029h,0efh,011h,03ah	;b1af   S(FX,FY)=0:
	defb 056h,0efh,056h,0f2h,012h,03ah	;b1ba   V=V-1:
	defb 04bh,04ch,0efh,04bh,04ch,0f2h,012h,03ah	;b1c0   KL=KL-1:
	defb 041h,024h,0efh,041h,024h,0f1h,044h,024h,03ah	;b1c8   A$=A$+D$:
	defb 08dh,00dh,022h,09eh,03ah	;b1d1   GOSUB3870:
	defb 08dh,00dh,0ceh,0b2h	;b1d6   GOSUB29700
	defb 03ah,0a1h,041h,024h,0efh,041h,024h,0f1h,022h,020h,044h,041h,04dh,041h,047h,045h,021h,022h,0f1h,0ffh,093h,028h,0ffh,085h	;b1da   ELSEA$=A$+" DAMAGE!"+STR$(INT(S(FX,FY)))+" LEFT"
	defb 028h,053h,028h,046h,058h,02ch,046h,059h,029h,029h,029h,0f1h,022h,020h,04ch,045h,046h,054h,022h	;b1f2
	defb 000h	;b205
l29510_fin:
; Lo dice
l29520:
	defw l29520_fin,29520		;b206   29520
	defb 089h,020h,00dh,07ah,0b3h	;b20a   GOTO 29995
	defb 000h	;b20f
l29520_fin:

destello:
; Treinta colores al azar
l29550:
	defw l29550_fin,29550		;b210   29550
	defb 082h,05ah,04fh,0efh,012h,0d9h,00fh,01eh,03ah	;b214   FORZO=1TO30:
	defb 0b3h,0c7h,019h,02ch,028h,046h,059h,0f3h,00fh,010h,0f1h,019h,02ch,046h,058h,0f3h,00fh,010h,0f1h,00fh,020h,029h,02ch,0ffh	;b21d   PUTSPRITE8,(FY*16+8,FX*16+32),RND(1)*14+2,6:
	defb 088h,028h,012h,029h,0f3h,00fh,00eh,0f1h,013h,02ch,017h,03ah	;b235
	defb 083h,03ah	;b241   NEXT:
	defb 089h,00dh,0f8h,0a8h	;b243   GOTO22998
	defb 000h	;b247
l29550_fin:

cada_doce_interrupciones:
; Arriba y abajo cambian de orden
l29600:
	defw l29600_fin,29600		;b248   29600
	defb 053h,054h,025h,0efh,0ffh,0a2h,028h,053h,04bh,029h,03ah	;b24c   ST%=STICK(SK):
	defb 08bh,053h,054h,025h,0efh,012h,0f7h,053h,054h,025h,0efh,016h,020h,0dah	;b257   IFST%=1ORST%=5 THEN
	defb 020h,08dh,00dh,00ah,0b3h,03ah	;b265    GOSUB29800:
	defb 046h,043h,0efh,028h,046h,043h,0f2h,028h,053h,054h,025h,0efh,016h,029h,0f1h,028h,053h,054h,025h,0efh,012h,029h,0f1h,014h	;b26b   FC=(FC-(ST%=5)+(ST%=1)+3)MOD4+1:
	defb 029h,0fbh,015h,0f1h,012h,03ah	;b283
	defb 08dh,00dh,0a7h,0afh	;b289   GOSUB29303
	defb 000h	;b28d
l29600_fin:
; Tu torpedo
l29611:
	defw l29611_fin,29611		;b28e   29611
	defb 08bh,020h,04ah,046h,025h,0efh,012h,0dah	;b292   IF JF%=1THEN
	defb 08dh,00dh,060h,0a7h	;b29a   GOSUB22100
	defb 000h	;b29e
l29611_fin:
; El suyo
l29612:
	defw l29612_fin,29612		;b29f   29612
	defb 08bh,020h,055h,046h,025h,0efh,012h,0dah	;b2a3   IF UF%=1THEN
	defb 08dh,00dh,0f4h,0b5h	;b2ab   GOSUB31100
	defb 000h	;b2af
l29612_fin:
; La marca de la orden
l29615:
	defw l29615_fin,29615		;b2b0   29615
	defb 0b3h,0c7h,014h,02ch,028h,00fh,0a7h,02ch,00fh,033h,0f1h,046h,043h,0f3h,01ah,029h,02ch,00fh,00ch,02ch,013h,03ah	;b2b4   PUTSPRITE3,(167,51+FC*9),12,2:
	defb 089h,00dh,080h,0afh	;b2ca   GOTO29300
	defb 000h	;b2ce
l29615_fin:

borra_una_casilla:
; Con el color del fondo
l29700:
	defw l29700_fin,29700		;b2cf   29700
	defb 0afh,028h,046h,059h,0f3h,00fh,010h,0f1h,019h,02ch,046h,058h,0f3h,00fh,010h,0f1h,00fh,020h,029h,0f2h,028h,046h,059h,0f3h	;b2d3   LINE(FY*16+8,FX*16+32)-(FY*16+23,FX*16+47),1-(SD=1)*7,BF:
	defb 00fh,010h,0f1h,00fh,017h,02ch,046h,058h,0f3h,00fh,010h,0f1h,00fh,02fh,029h,02ch,012h,0f2h,028h,053h,044h,0efh,012h,029h	;b2eb
	defb 0f3h,018h,02ch,042h,046h,03ah	;b303
	defb 08eh	;b309   RETURN
	defb 000h	;b30a
l29700_fin:

clic:
; Un ruidito
l29800:
	defw l29800_fin,29800		;b30b   29800
	defb 0c4h,011h,02ch,020h,00fh,01eh,03ah	;b30f   SOUND0, 30:
	defb 0c4h,012h,02ch,011h,03ah	;b316   SOUND1,0:
	defb 0c4h,019h,02ch,00fh,00fh	;b31b   SOUND8,15
	defb 000h	;b320
l29800_fin:
; Un ruidito
l29810:
	defw l29810_fin,29810		;b321   29810
	defb 0c4h,019h,02ch,011h,03ah	;b325   SOUND8,0:
	defb 08eh	;b32a   RETURN
	defb 000h	;b32b
l29810_fin:

han_apretado:
; El boton
l29899:
	defw l29899_fin,29899		;b32c   29899
	defb 049h,053h,0efh,011h,03ah	;b330   IS=0:
	defb 046h,030h,0efh,046h,043h	;b335   F0=FC
	defb 000h	;b33a
l29899_fin:
; Un ruidito
l29900:
	defw l29900_fin,29900		;b33b   29900
	defb 0c4h,015h,02ch,00fh,028h,03ah	;b33f   SOUND4,40:
	defb 0c4h,016h,02ch,011h,03ah	;b345   SOUND5,0:
	defb 0c4h,00fh,00ah,02ch,00fh,00fh,03ah	;b34a   SOUND10,15:
	defb 082h,053h,04fh,0efh,012h,0d9h,013h,03ah	;b351   FORSO=1TO2:
	defb 083h,03ah	;b359   NEXT:
	defb 0c4h,00fh,00ah,02ch,011h,03ah	;b35b   SOUND10,0:
	defb 08eh	;b361   RETURN
	defb 000h	;b362
l29900_fin:

a_un_punto:
; Mueve el cursor de los graficos sin pintar nada
l29990:
	defw l29990_fin,29990		;b363   29990
	defb 0c2h,028h,058h,050h,02ch,059h,050h,029h,02ch,0edh,028h,058h,050h,02ch,059h,050h,029h,03ah	;b367   PSET(XP,YP),POINT(XP,YP):
	defb 08eh	;b379   RETURN
	defb 000h	;b37a
l29990_fin:

mensaje:
; Que nadie moleste
l29995:
	defw l29995_fin,29995		;b37b   29995
	defb 08bh,055h,053h,0efh,011h,0dah	;b37f   IFUS=0THEN
	defb 0ffh,085h,045h,052h,0ffh,094h,0ebh	;b385   INTERVALOFF
	defb 000h	;b38c
l29995_fin:

mensaje_sin_parar:
; En la linea de abajo
l29996:
	defw l29996_fin,29996		;b38d   29996
	defb 0afh,028h,00fh,0ffh,02ch,00fh,0bfh,029h,0f2h,028h,011h,02ch,00fh,0c0h,0f2h,01ah,029h,02ch,00fh,00fh,02ch,042h,046h	;b391   LINE(255,191)-(0,192-9),15,BF
	defb 000h	;b3a8
l29996_fin:
; En la linea de abajo
l29997:
	defw l29997_fin,29997		;b3a9   29997
	defb 0bdh,012h,03ah	;b3ad   COLOR1:
	defb 0c2h,028h,012h,02ch,00fh,0c0h,0f2h,019h,029h,02ch,00fh,00fh,03ah	;b3b0   PSET(1,192-8),15:
	defb 091h,023h,012h,02ch,041h,024h	;b3bd   PRINT#1,A$
	defb 000h	;b3c3
l29997_fin:
; Sigue la palanca
l29998:
	defw l29998_fin,29998		;b3c4   29998
	defb 08bh,055h,053h,0f0h,0eeh,011h,0dah	;b3c8   IFUS<>0THEN
	defb 08eh	;b3cf   RETURN
	defb 03ah,0a1h,0ffh,085h,045h,052h,0ffh,094h,020h,095h,03ah	;b3d0   ELSEINTERVAL ON:
	defb 08eh	;b3db   RETURN
	defb 000h	;b3dc
l29998_fin:

nada:
; Nada
l29999:
	defw l29999_fin,29999		;b3dd   29999
	defb 08eh	;b3e1   RETURN
	defb 000h	;b3e2
l29999_fin:

; ===== LOS KLIMZON ATACAN =====

una_casilla:
; Si la nave se mueve, los torpedos los mueve esto
l30000:
	defw l30000_fin,30000		;b3e3   30000
	defb 08bh,046h,033h,0efh,012h,0f6h,055h,046h,025h,0efh,012h,0dah	;b3e7   IFF3=1ANDUF%=1THEN
	defb 08dh,00dh,0f4h,0b5h	;b3f3   GOSUB31100
	defb 000h	;b3f7
l30000_fin:
; Si la nave se mueve, los torpedos los mueve esto
l30002:
	defw l30002_fin,30002		;b3f8   30002
	defb 08bh,046h,033h,0efh,012h,0f6h,04ah,046h,025h,0efh,012h,0dah	;b3fc   IFF3=1ANDJF%=1THEN
	defb 08dh,00dh,060h,0a7h	;b408   GOSUB22100
	defb 000h	;b40c
l30002_fin:
; Mira una casilla cada vez. Al acabar las 64, una decima de tiempo
l30100:
	defw l30100_fin,30100		;b40d   30100
	defb 020h,044h,058h,025h,0efh,044h,058h,025h,0f1h,012h,03ah	;b411    DX%=DX%+1:
	defb 08bh,044h,058h,025h,0eeh,019h,0dah	;b41c   IFDX%>8THEN
	defb 044h,058h,025h,0efh,012h,03ah	;b423   DX%=1:
	defb 044h,059h,025h,0efh,044h,059h,025h,0f1h,012h,03ah	;b429   DY%=DY%+1:
	defb 08bh,044h,059h,025h,0eeh,019h,0dah	;b433   IFDY%>8THEN
	defb 044h,059h,025h,0efh,012h,03ah	;b43a   DY%=1:
	defb 057h,030h,0efh,057h,0f2h,01dh,040h,030h,000h,000h,03ah	;b440   W0=W-.3:
	defb 057h,0efh,057h,0f2h,01dh,040h,010h,000h,000h	;b44b   W=W-.1
	defb 000h	;b454
l30100_fin:
; Si no hay Klimzon, nada
l30110:
	defw l30110_fin,30110		;b455   30110
	defb 08bh,020h,053h,028h,044h,058h,025h,02ch,044h,059h,025h,029h,0f0h,017h,020h,0dah	;b459   IF S(DX%,DY%)<6 THEN
	defb 08eh	;b469   RETURN
	defb 000h	;b46a
l30110_fin:
; Te dispara de un cuarto a un decimo de su energia, y la pierde. Si le queda poca, tira un torpedo
l30115:
	defw l30115_fin,30115		;b46b   30115
	defb 053h,031h,0efh,053h,028h,044h,058h,025h,02ch,044h,059h,025h,029h,03ah	;b46f   S1=S(DX%,DY%):
	defb 08bh,053h,031h,0f0h,00fh,01eh,0dah	;b47d   IFS1<30THEN
	defb 08eh	;b484   RETURN
	defb 03ah,0a1h,053h,031h,0efh,053h,031h,0f4h,028h,0ffh,088h,028h,012h,029h,0f3h,017h,0f1h,015h,029h,03ah	;b485   ELSES1=S1/(RND(1)*6+4):
	defb 053h,028h,044h,058h,025h,02ch,044h,059h,025h,029h,0efh,053h,028h,044h,058h,025h,02ch,044h,059h,025h,029h,0f2h,053h,031h	;b499   S(DX%,DY%)=S(DX%,DY%)-S1:
	defb 03ah	;b4b1
	defb 08bh,053h,031h,0f0h,00fh,096h,0dah	;b4b2   IFS1<150THEN
	defb 00dh,0a0h,0b5h	;b4b9   31000
	defb 000h	;b4bc
l30115_fin:
; El rayo
l30120:
	defw l30120_fin,30120		;b4bd   30120
	defb 044h,031h,025h,0efh,044h,059h,025h,03ah	;b4c1   D1%=DY%:
	defb 044h,032h,025h,0efh,044h,058h,025h,03ah	;b4c9   D2%=DX%:
	defb 044h,033h,025h,0efh,045h,058h,025h,0f1h,019h,03ah	;b4d1   D3%=EX%+8:
	defb 044h,034h,025h,0efh,045h,059h,025h,0f1h,019h,03ah	;b4db   D4%=EY%+8:
	defb 0bdh,012h,03ah	;b4e5   COLOR1:
	defb 0afh,028h,0deh,058h,028h,044h,031h,025h,029h,0f1h,019h,02ch,0deh,059h,028h,044h,032h,025h,029h,0f1h,019h,029h,0f2h,028h	;b4e8   LINE(FNX(D1%)+8,FNY(D2%)+8)-(EX%+8,EY%+8),8:
	defb 045h,058h,025h,0f1h,019h,02ch,045h,059h,025h,0f1h,019h,029h,02ch,019h,03ah	;b500
	defb 055h,053h,0efh,011h	;b50f   US=0
	defb 000h	;b513
l30120_fin:
; "Te ha dado"
l30130:
	defw l30130_fin,30130		;b514   30130
	defb 08dh,00dh,072h,0b7h,03ah	;b518   GOSUB31950:
	defb 08dh,020h,00dh,0aah,09dh,03ah	;b51d   GOSUB 3810:
	defb 041h,024h,0efh,022h,020h,048h,049h,054h,020h,022h,0f1h,0ffh,093h,028h,044h,059h,025h,029h,0f1h,0ffh,093h,028h,0f2h,044h	;b523   A$=" HIT "+STR$(DY%)+STR$(-DX%)+" "+KL$+" "+STR$(INT(S1))+"units":
	defb 058h,025h,029h,0f1h,022h,020h,022h,0f1h,04bh,04ch,024h,0f1h,022h,020h,022h,0f1h,0ffh,093h,028h,0ffh,085h,028h,053h,031h	;b53b
	defb 029h,029h,0f1h,022h,075h,06eh,069h,074h,073h,022h,03ah	;b553
	defb 08dh,00dh,07ah,0b3h,03ah	;b55e   GOSUB29995:
	defb 055h,053h,0efh,011h	;b563   US=0
	defb 000h	;b567
l30130_fin:
; Lo borra
l30150:
	defw l30150_fin,30150		;b568   30150
	defb 0afh,028h,0deh,058h,028h,044h,031h,025h,029h,0f1h,019h,02ch,0deh,059h,028h,044h,032h,025h,029h,0f1h,019h,029h,0f2h,028h	;b56c   LINE(FNX(D1%)+8,FNY(D2%)+8)-(D3%,D4%),1-(SD=1)*7
	defb 044h,033h,025h,02ch,044h,034h,025h,029h,02ch,012h,0f2h,028h,053h,044h,0efh,012h,029h,0f3h,018h	;b584
	defb 000h	;b597
l30150_fin:
; Las barras
l30160:
	defw l30160_fin,30160		;b598   30160
	defb 089h,00dh,0a8h,0adh	;b59c   GOTO29100
	defb 000h	;b5a0
l30160_fin:
; Solo uno a la vez
l31000:
	defw l31000_fin,31000		;b5a1   31000
	defb 08bh,020h,055h,046h,025h,0efh,012h,020h,0dah	;b5a5   IF UF%=1 THEN
	defb 020h,00dh,0bch,0b4h	;b5ae    30120
	defb 000h	;b5b2
l31000_fin:
; Sale hacia la nave
l31020:
	defw l31020_fin,31020		;b5b3   31020
	defb 0ffh,085h,045h,052h,0ffh,094h,0ebh,03ah	;b5b7   INTERVALOFF:
	defb 055h,046h,025h,0efh,012h,03ah	;b5bf   UF%=1:
	defb 08dh,00dh,0d6h,099h,03ah	;b5c5   GOSUB3060:
	defb 055h,058h,0efh,044h,058h,025h,0f1h,055h,042h,0f3h,014h,03ah	;b5ca   UX=DX%+UB*3:
	defb 055h,059h,0efh,044h,059h,025h,0f1h,055h,041h,0f3h,014h,03ah	;b5d6   UY=DY%+UA*3:
	defb 0c1h,022h,04fh,033h,041h,036h,034h,022h,03ah	;b5e2   PLAY"O3A64":
	defb 0ffh,085h,045h,052h,0ffh,094h,095h,03ah	;b5eb   INTERVALON:
	defb 08eh	;b5f3   RETURN
	defb 000h	;b5f4
l31020_fin:

mueve_el_suyo:
; Un sexto de casilla
l31100:
	defw l31100_fin,31100		;b5f5   31100
	defb 055h,058h,0efh,055h,058h,0f1h,055h,042h,03ah	;b5f9   UX=UX+UB:
	defb 055h,059h,0efh,055h,059h,0f1h,055h,041h,03ah	;b602   UY=UY+UA:
	defb 08bh,055h,058h,0eeh,01dh,041h,084h,000h,000h,0f7h,055h,059h,0eeh,01dh,041h,084h,000h,000h,0f7h,055h,058h,0f0h,01dh,040h	;b60b   IFUX>8.4ORUY>8.4ORUX<.5ORUY<.5THEN
	defb 050h,000h,000h,0f7h,055h,059h,0f0h,01dh,040h,050h,000h,000h,0dah	;b623
	defb 00dh,015h,0b7h	;b630   31900
	defb 000h	;b633
l31100_fin:
; Lo pinta
l31105:
	defw l31105_fin,31105		;b634   31105
	defb 0b3h,0c7h,016h,02ch,028h,0deh,058h,028h,055h,059h,029h,02ch,0deh,059h,028h,055h,058h,029h,029h,02ch,00fh,00bh,02ch,014h	;b638   PUTSPRITE5,(FNX(UY),FNY(UX)),11,3+FTMOD2:
	defb 0f1h,046h,054h,0fbh,013h,03ah	;b650
	defb 046h,054h,0efh,046h,054h,0f1h,012h	;b656   FT=FT+1
	defb 000h	;b65d
l31105_fin:
; ¿Te ha dado?
l31106:
	defw l31106_fin,31106		;b65e   31106
	defb 08bh,0ffh,086h,028h,055h,058h,0f2h,058h,029h,0f0h,01dh,040h,050h,000h,000h,0f6h,0ffh,086h,028h,055h,059h,0f2h,059h,029h	;b662   IFABS(UX-X)<.5ANDABS(UY-Y)<.5THEN
	defb 0f0h,01dh,040h,050h,000h,000h,0dah	;b67a
	defb 055h,053h,0efh,012h,03ah	;b681   US=1:
	defb 089h,00dh,0cah,0b6h	;b686   GOTO31120
	defb 000h	;b68a
l31106_fin:
; ¿Ha dado a otra cosa?
l31110:
	defw l31110_fin,31110		;b68b   31110
	defb 08bh,053h,028h,0ffh,085h,028h,055h,058h,0f1h,01dh,040h,050h,000h,000h,029h,02ch,0ffh,085h,028h,055h,059h,0f1h,01dh,040h	;b68f   IFS(INT(UX+.5),INT(UY+.5))<2 THEN
	defb 050h,000h,000h,029h,029h,0f0h,013h,020h,0dah	;b6a7
	defb 08eh	;b6b0   RETURN
	defb 03ah,0a1h,055h,053h,0efh,053h,028h,055h,058h,0f1h,01dh,040h,050h,000h,000h,02ch,055h,059h,0f1h,01dh,040h,050h,000h,000h	;b6b1   ELSEUS=S(UX+.5,UY+.5)
	defb 029h	;b6c9
	defb 000h	;b6ca
l31110_fin:
; En que casilla
l31120:
	defw l31120_fin,31120		;b6cb   31120
	defb 055h,058h,0efh,0ffh,085h,028h,055h,058h,0f1h,01dh,040h,050h,000h,000h,029h,03ah	;b6cf   UX=INT(UX+.5):
	defb 055h,059h,0efh,0ffh,085h,028h,055h,059h,0f1h,01dh,040h,050h,000h,000h,029h	;b6df   UY=INT(UY+.5)
	defb 000h	;b6ee
l31120_fin:
; Tambien se dan entre ellos
l31130:
	defw l31130_fin,31130		;b6ef   31130
	defb 08bh,055h,053h,0eeh,017h,0dah	;b6f3   IFUS>6THEN
	defb 050h,032h,0efh,01ch,0bch,002h,03ah	;b6f9   P2=700:
	defb 08dh,00dh,050h,0b1h	;b700   GOSUB29501
	defb 03ah,0a1h,095h,055h,053h,08dh,00dh,02bh,0b7h,02ch,00dh,085h,0ach,02ch,00dh,0edh,0ach	;b704   ELSEONUSGOSUB31910,28005,28105
	defb 000h	;b715
l31130_fin:

fuera_el_suyo:
; Lo quita
l31900:
	defw l31900_fin,31900		;b716   31900
	defb 055h,053h,0efh,011h,03ah	;b71a   US=0:
	defb 055h,046h,025h,0efh,011h,03ah	;b71f   UF%=0:
	defb 08dh,00dh,0d4h,0a8h,03ah	;b725   GOSUB22995:
	defb 08eh	;b72a   RETURN
	defb 000h	;b72b
l31900_fin:

te_da_su_torpedo:
; 700
l31910:
	defw l31910_fin,31910		;b72c   31910
	defb 08dh,00dh,022h,09eh,03ah	;b730   GOSUB3870:
	defb 053h,031h,0efh,01ch,0bch,002h,03ah	;b735   S1=700:
	defb 041h,024h,0efh,022h,020h,048h,049h,054h,020h,022h,0f1h,04bh,04ch,024h,0f1h,022h,020h,054h,04fh,052h,050h,020h,044h,041h	;b73c   A$=" HIT "+KL$+" TORP DAMAGE 700unit":
	defb 04dh,041h,047h,045h,020h,037h,030h,030h,075h,06eh,069h,074h,022h,03ah	;b754
	defb 08dh,00dh,08ch,0b3h,03ah	;b762   GOSUB29996:
	defb 08dh,00dh,072h,0b7h,03ah	;b767   GOSUB31950:
	defb 08dh,00dh,0bah,0adh,03ah	;b76c   GOSUB29101:
	defb 08eh	;b771   RETURN
	defb 000h	;b772
l31910_fin:

quita_escudo:
; Lo que no aguante el escudo lo paga la nave
l31950:
	defw l31950_fin,31950		;b773   31950
	defb 045h,031h,0efh,045h,031h,0f2h,053h,031h,03ah	;b777   E1=E1-S1:
	defb 08bh,045h,031h,0f0h,011h,0dah	;b780   IFE1<0THEN
	defb 045h,0efh,045h,0f1h,045h,031h,03ah	;b786   E=E+E1:
	defb 045h,031h,0efh,011h,03ah	;b78d   E1=0:
	defb 03ah,0a1h,08eh	;b792   ELSERETURN
	defb 000h	;b795
l31950_fin:
; "Sin escudo": mueren hasta veinte, y cuatro de cada cinco veces se averia algo
l31960:
	defw l31960_fin,31960		;b796   31960
	defb 041h,024h,0efh,022h,020h,053h,048h,049h,045h,04ch,044h,020h,04fh,056h,045h,052h,021h,022h,03ah	;b79a   A$=" SHIELD OVER!":
	defb 08dh,00dh,07ah,0b3h,03ah	;b7ad   GOSUB29995:
	defb 08dh,00dh,022h,09eh,03ah	;b7b2   GOSUB3870:
	defb 04dh,030h,0efh,0deh,052h,028h,00fh,014h,029h,03ah	;b7b7   M0=FNR(20):
	defb 04dh,0efh,04dh,0f2h,04dh,030h,03ah	;b7c1   M=M-M0:
	defb 041h,024h,0efh,0ffh,093h,028h,04dh,030h,029h,0f1h,022h,020h,04bh,049h,04ch,04ch,045h,044h,021h,020h,028h,022h,0f1h,0ffh	;b7c8   A$=STR$(M0)+" KILLED! ("+STR$(M)+"LEFT)":
	defb 093h,028h,04dh,029h,0f1h,022h,04ch,045h,046h,054h,029h,022h,03ah	;b7e0
	defb 08dh,00dh,07ah,0b3h,03ah	;b7ed   GOSUB29995:
	defb 08bh,0ffh,088h,028h,012h,029h,0f0h,01dh,040h,020h,000h,000h,0dah	;b7f2   IFRND(1)<.2THEN
	defb 08eh	;b7ff   RETURN
	defb 03ah,0a1h,00dh,04ah,098h	;b800   ELSE2910
	defb 000h	;b805
l31960_fin:

carga_sprites:
; Los seis, de BF00
l40200:
	defw l40200_fin,40200		;b806   40200
	defb 041h,044h,0efh,00ch,000h,0bfh,03ah	;b80a   AD=&HBF00:
	defb 082h,05ah,0efh,012h,0d9h,017h,03ah	;b811   FORZ=1TO6:
	defb 053h,024h,0efh,022h,022h,03ah	;b818   S$="":
	defb 082h,054h,0efh,012h,0d9h,00fh,020h,03ah	;b81e   FORT=1TO32:
	defb 053h,024h,0efh,053h,024h,0f1h,0ffh,096h,028h,0ffh,097h,028h,041h,044h,029h,029h	;b826   S$=S$+CHR$(PEEK(AD))
	defb 000h	;b836
l40200_fin:
; Los seis, de BF00
l40210:
	defw l40210_fin,40210		;b837   40210
	defb 041h,044h,0efh,041h,044h,0f1h,012h,03ah	;b83b   AD=AD+1:
	defb 083h,03ah	;b843   NEXT:
	defb 053h,024h,028h,05ah,029h,0efh,053h,024h,03ah	;b845   S$(Z)=S$:
	defb 083h,03ah	;b84e   NEXT:
	defb 08eh	;b850   RETURN
	defb 000h	;b851
l40210_fin:

; ===== LA PRESENTACION =====
; La pantalla
l45000:
	defw l45000_fin,45000		;b852   45000
	defb 0c5h,020h,013h,02ch,013h,03ah	;b856   SCREEN 2,2:
	defb 0bdh,00fh,00fh,02ch,012h,02ch,012h	;b85c   COLOR15,1,1
	defb 000h	;b863
l45000_fin:
; El espacio o los dos joysticks, a empezar
l45010:
	defw l45010_fin,45010		;b864   45010
	defb 095h,0ffh,0a3h,08dh,00eh,0c4h,0b3h,02ch,00eh,0bah,0b3h,02ch,00eh,0b0h,0b3h,03ah	;b868   ONSTRIGGOSUB46020,46010,46000:
	defb 082h,054h,0efh,011h,0d9h,013h,03ah	;b878   FORT=0TO2:
	defb 0ffh,0a3h,028h,054h,029h,095h,03ah	;b87f   STRIG(T)ON:
	defb 083h	;b886   NEXT
	defb 000h	;b887
l45010_fin:
; Doscientas cincuenta estrellas
l45020:
	defw l45020_fin,45020		;b888   45020
	defb 057h,0efh,013h,03ah	;b88c   W=2:
	defb 082h,046h,0efh,012h,0d9h,00fh,0fah,03ah	;b890   FORF=1TO250:
	defb 0c2h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,0ffh,02ch,0ffh,088h,028h,012h,029h,0f3h,00fh,0bfh,029h,02ch,0ffh,088h,028h	;b898   PSET(RND(1)*255,RND(1)*191),RND(1)*16:
	defb 012h,029h,0f3h,00fh,010h,03ah	;b8b0
	defb 083h	;b8b6   NEXT
	defb 000h	;b8b7
l45020_fin:
; El titulo, cuatro veces, cada vez mas pequeño y de otro color
l45040:
	defw l45040_fin,45040		;b8b8   45040
	defb 082h,020h,05ah,0efh,014h,0d9h,00fh,00fh,0dch,015h	;b8bc   FOR Z=3TO15STEP4
	defb 000h	;b8c6
l45040_fin:
; Los trazos
l45050:
	defw l45050_fin,45050		;b8c7   45050
	defb 08ch,00eh,040h,0b0h,03ah	;b8cb   RESTORE45120:
	defb 046h,0efh,011h	;b8d0   F=0
	defb 000h	;b8d3
l45050_fin:
; 255, otro trazo; 254, el final
l45060:
	defw l45060_fin,45060		;b8d4   45060
	defb 087h,058h,03ah	;b8d8   READX:
	defb 08bh,058h,0efh,00fh,0ffh,0dah	;b8db   IFX=255THEN
	defb 046h,0efh,011h,03ah	;b8e1   F=0:
	defb 089h,00dh,0d3h,0b8h	;b8e5   GOTO45060
	defb 03ah,0a1h,08bh,058h,0efh,00fh,0feh,0dah	;b8e9   ELSEIFX=254THEN
	defb 00dh,060h,0b9h	;b8f1   45100
	defb 000h	;b8f4
l45060_fin:
; Una linea
l45070:
	defw l45070_fin,45070		;b8f5   45070
	defb 058h,0efh,058h,0f2h,00fh,00fh,03ah	;b8f9   X=X-15:
	defb 087h,059h,03ah	;b900   READY:
	defb 045h,058h,0efh,059h,0f4h,015h,0f1h,057h,03ah	;b903   EX=Y/4+W:
	defb 045h,042h,0efh,00fh,014h,0f1h,057h,0f3h,015h,03ah	;b90c   EB=20+W*4:
	defb 045h,059h,0efh,057h,0f1h,01dh,041h,015h,000h,000h,03ah	;b916   EY=W+1.5:
	defb 08bh,046h,0efh,011h,0dah	;b921   IFF=0THEN
	defb 0c2h,028h,058h,0f3h,045h,058h,0f1h,00fh,080h,02ch,059h,0f3h,045h,059h,0f1h,045h,042h,029h,02ch,011h,03ah	;b926   PSET(X*EX+128,Y*EY+EB),0:
	defb 046h,0efh,012h,03ah	;b93b   F=1:
	defb 089h,00dh,0d3h,0b8h	;b93f   GOTO45060
	defb 03ah,0a1h,0afh,020h,0f2h,028h,058h,0f3h,045h,058h,0f1h,00fh,080h,02ch,059h,0f3h,045h,059h,0f1h,045h,042h,029h,02ch,05ah	;b943   ELSELINE -(X*EX+128,Y*EY+EB),Z:
	defb 03ah	;b95b
	defb 089h,00dh,0d3h,0b8h	;b95c   GOTO45060
	defb 000h	;b960
l45070_fin:
; La capa siguiente
l45100:
	defw l45100_fin,45100		;b961   45100
	defb 057h,0efh,057h,0f2h,01dh,03fh,050h,000h,000h,03ah	;b965   W=W-.05:
	defb 083h,020h,05ah	;b96f   NEXT Z
	defb 000h	;b972
l45100_fin:
; "Pulse un boton o el espacio", y el copyright
l45110:
	defw l45110_fin,45110		;b973   45110
	defb 0b4h,03ah	;b977   CLOSE:
	defb 0b0h,022h,047h,052h,050h,03ah,022h,041h,053h,023h,012h,03ah	;b979   OPEN"GRP:"AS#1:
	defb 0afh,028h,00fh,01eh,02ch,00fh,09eh,029h,0f2h,028h,00fh,0e0h,02ch,00fh,0a7h,029h,02ch,00fh,00ch,02ch,042h,046h,03ah	;b985   LINE(30,158)-(224,167),12,BF:
	defb 0bdh,011h,03ah	;b99c   COLOR0:
	defb 058h,050h,0efh,00fh,020h,03ah	;b99f   XP=32:
	defb 059h,050h,0efh,00fh,09fh,03ah	;b9a5   YP=159:
	defb 08dh,00dh,062h,0b3h,03ah	;b9ab   GOSUB29990:
	defb 091h,023h,012h,02ch,022h,050h,055h,053h,048h,020h,042h,055h,054h,054h,04fh,04eh,020h,04fh,052h,020h,053h,050h,041h,043h	;b9b0   PRINT#1,"PUSH BUTTON OR SPACE KEY":
	defb 045h,020h,04bh,045h,059h,022h,03ah	;b9c8
	defb 058h,050h,0efh,00fh,010h,03ah	;b9cf   XP=16:
	defb 059h,050h,0efh,00fh,0b4h,03ah	;b9d5   YP=180:
	defb 0bdh,00fh,00fh,03ah	;b9db   COLOR15:
	defb 08dh,00dh,062h,0b3h,03ah	;b9df   GOSUB29990:
	defb 091h,023h,012h,02ch,022h,043h,04fh,050h,059h,052h,049h,047h,048h,054h,020h,031h,039h,038h,033h,020h,041h,053h,043h,049h	;b9e4   PRINT#1,"COPYRIGHT 1983 ASCII H.GODAI":
	defb 049h,020h,048h,02eh,047h,04fh,044h,041h,049h,022h,03ah	;b9fc
	defb 058h,050h,0efh,00fh,088h,03ah	;ba07   XP=136:
	defb 08ch,00eh,046h,0c3h	;ba0d   RESTORE49990
	defb 000h	;ba11
l45110_fin:
; Los sprites
l45111:
	defw l45111_fin,45111		;ba12   45111
	defb 082h,046h,0efh,012h,0d9h,017h,03ah	;ba16   FORF=1TO6:
	defb 0c7h,024h,028h,046h,029h,0efh,053h,024h,028h,046h,029h,03ah	;ba1d   SPRITE$(F)=S$(F):
	defb 083h,03ah	;ba29   NEXT:
	defb 043h,0efh,00fh,00fh,03ah	;ba2b   C=15:
	defb 046h,0efh,012h,03ah	;ba30   F=1:
	defb 04eh,0efh,00fh,06eh,03ah	;ba34   N=110:
	defb 054h,0efh,00fh,0ffh	;ba39   T=255
	defb 000h	;ba3d
l45111_fin:
; El bajo
l45112:
	defw l45112_fin,45112		;ba3e   45112
	defb 059h,024h,0efh,022h,06ch,038h,06fh,032h,063h,06fh,033h,063h,06fh,032h,063h,06fh,033h,063h,022h,03ah	;ba42   Y$="l8o2co3co2co3c":
	defb 043h,024h,0efh,059h,024h,0f1h,059h,024h,03ah	;ba56   C$=Y$+Y$:
	defb 058h,024h,0efh,022h,06fh,032h,067h,06fh,033h,067h,06fh,032h,067h,06fh,033h,067h,022h,03ah	;ba5f   X$="o2go3go2go3g":
	defb 047h,024h,0efh,058h,024h,0f1h,058h,024h,03ah	;ba71   G$=X$+X$:
	defb 043h,024h,028h,012h,029h,0efh,043h,024h,0f1h,043h,024h,03ah	;ba7a   C$(1)=C$+C$:
	defb 043h,024h,028h,013h,029h,0efh,043h,024h,0f1h,047h,024h,0f1h,043h,024h,0f1h,058h,024h,0f1h,022h,04fh,032h,047h,04fh,033h	;ba86   C$(2)=C$+G$+C$+X$+"O2GO3G":
	defb 047h,022h,03ah	;ba9e
	defb 043h,024h,028h,014h,029h,0efh,043h,024h,028h,012h,029h,0f1h,043h,024h,03ah	;baa1   C$(3)=C$(1)+C$:
	defb 041h,024h,0efh,022h,076h,039h,04ch,031h,036h,074h,039h,039h,022h,03ah	;bab0   A$="v9L16t99":
	defb 0c1h,041h,024h,02ch,041h,024h,02ch,041h,024h	;babe   PLAYA$,A$,A$
	defb 000h	;bac7
l45112_fin:
; Las tres voces, de los DATA del final
l45113:
	defw l45113_fin,45113		;bac8   45113
	defb 082h,05ah,0efh,012h,0d9h,014h,03ah	;bacc   FORZ=1TO3:
	defb 087h,041h,024h,028h,05ah,029h,02ch,042h,024h,028h,05ah,029h,03ah	;bad3   READA$(Z),B$(Z):
	defb 083h,03ah	;bae0   NEXT:
	defb 041h,024h,028h,012h,029h,0efh,041h,024h,028h,012h,029h,0f1h,041h,024h,028h,012h,029h,03ah	;bae2   A$(1)=A$(1)+A$(1):
	defb 041h,024h,028h,013h,029h,0efh,041h,024h,028h,013h,029h,0f1h,022h,047h,034h,022h,0f1h,041h,024h,028h,013h,029h,03ah	;baf4   A$(2)=A$(2)+"G4"+A$(2):
	defb 042h,024h,028h,012h,029h,0efh,042h,024h,028h,012h,029h,0f1h,042h,024h,028h,012h,029h,03ah	;bb0b   B$(1)=B$(1)+B$(1):
	defb 042h,024h,028h,013h,029h,0efh,042h,024h,028h,013h,029h,0f1h,022h,044h,034h,022h,0f1h,042h,024h,028h,013h,029h,03ah	;bb1d   B$(2)=B$(2)+"D4"+B$(2):
	defb 082h,05ah,0efh,012h,0d9h,014h,03ah	;bb34   FORZ=1TO3:
	defb 0c1h,041h,024h,028h,05ah,029h,02ch,042h,024h,028h,05ah,029h,02ch,043h,024h,028h,05ah,029h,03ah	;bb3b   PLAYA$(Z),B$(Z),C$(Z):
	defb 083h	;bb4e   NEXT
	defb 000h	;bb4f
l45113_fin:
; La Enterprise y el Klimzon entran por la derecha
l45114:
	defw l45114_fin,45114		;bb50   45114
	defb 08bh,054h,0efh,04eh,0dah	;bb54   IFT=NTHEN
	defb 08bh,043h,0efh,00fh,00fh,0dah	;bb59   IFC=15THEN
	defb 054h,0efh,00fh,0ffh,03ah	;bb5f   T=255:
	defb 043h,0efh,01ah,03ah	;bb64   C=9:
	defb 046h,0efh,017h,03ah	;bb68   F=6:
	defb 04eh,0efh,00fh,0beh	;bb6c   N=190
	defb 03ah,0a1h,00dh,093h,0bbh	;bb70   ELSE45116
	defb 000h	;bb75
l45114_fin:
; Un punto
l45115:
	defw l45115_fin,45115		;bb76   45115
	defb 054h,0efh,054h,0f2h,012h,03ah	;bb7a   T=T-1:
	defb 0b3h,0c7h,046h,02ch,028h,054h,02ch,00fh,06eh,029h,02ch,043h,02ch,046h,03ah	;bb80   PUTSPRITEF,(T,110),C,F:
	defb 089h,00dh,04fh,0bbh	;bb8f   GOTO45114
	defb 000h	;bb93
l45115_fin:
; "Base", "Enterprise" y "Klimzon"
l45116:
	defw l45116_fin,45116		;bb94   45116
	defb 0b3h,0c7h,016h,02ch,028h,00fh,028h,02ch,00fh,06eh,029h,02ch,015h,02ch,016h,03ah	;bb98   PUTSPRITE5,(40,110),4,5:
	defb 0c2h,028h,00fh,021h,02ch,00fh,082h,029h,02ch,011h,03ah	;bba8   PSET(33,130),0:
	defb 020h,0bdh,00fh,00fh,03ah	;bbb3    COLOR15:
	defb 091h,023h,012h,02ch,022h,042h,041h,053h,045h,022h,03ah	;bbb8   PRINT#1,"BASE":
	defb 0c2h,028h,00fh,050h,02ch,00fh,082h,029h,02ch,011h,03ah	;bbc3   PSET(80,130),0:
	defb 091h,023h,012h,02ch,045h,024h,03ah	;bbce   PRINT#1,E$:
	defb 0c2h,028h,00fh,0b4h,02ch,00fh,082h,029h,02ch,011h,03ah	;bbd5   PSET(180,130),0:
	defb 091h,023h,012h,02ch,04bh,04ch,024h	;bbe0   PRINT#1,KL$
	defb 000h	;bbe7
l45116_fin:
; Un torpedo, y la nave destella
l45117:
	defw l45117_fin,45117		;bbe8   45117
	defb 082h,046h,0efh,00fh,0beh,0d9h,00fh,06eh,0dch,0f2h,012h,03ah	;bbec   FORF=190TO110STEP-1:
	defb 0b3h,0c7h,014h,02ch,028h,046h,02ch,00fh,06eh,029h,02ch,0ffh,088h,028h,012h,029h,0f3h,00fh,00eh,0f1h,013h,02ch,046h,0fbh	;bbf8   PUTSPRITE3,(F,110),RND(1)*14+2,FMOD2+3:
	defb 013h,0f1h,014h,03ah	;bc10
	defb 083h,03ah	;bc14   NEXT:
	defb 082h,046h,0efh,012h,0d9h,00fh,061h,03ah	;bc16   FORF=1TO97:
	defb 0b3h,0c7h,012h,02ch,028h,00fh,06eh,02ch,00fh,06eh,029h,02ch,046h,0fbh,00fh,00eh,0f1h,013h,02ch,012h,03ah	;bc1e   PUTSPRITE1,(110,110),FMOD14+2,1:
	defb 083h,03ah	;bc33   NEXT:
	defb 08dh,00dh,0bch,0a8h	;bc35   GOSUB22993
	defb 000h	;bc39
l45117_fin:
; Y otra vez
l45118:
	defw l45118_fin,45118		;bc3a   45118
	defb 082h,05ah,0efh,012h,0d9h,01ch,02fh,075h,03ah	;bc3e   FORZ=1TO29999:
	defb 083h,03ah	;bc47   NEXT:
	defb 089h,00dh,051h,0b8h	;bc49   GOTO45000
	defb 000h	;bc4d
l45118_fin:
; S y T
l45120:
	defw l45120_fin,45120		;bc4e   45120
	defb 084h,036h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,034h,02ch,036h,02ch,034h,02ch,036h,02ch,038h,02ch,030h,02ch,038h	;bc52   DATA6,0,0,0,0,4,6,4,6,8,0,8,255
	defb 02ch,032h,035h,035h	;bc6a
	defb 000h	;bc6e
l45120_fin:
; S y T
l45130:
	defw l45130_fin,45130		;bc6f   45130
	defb 084h,038h,02ch,030h,02ch,031h,034h,02ch,030h,02ch,032h,035h,035h,02ch,031h,031h,02ch,030h,02ch,031h,031h,02ch,038h,02ch	;bc73   DATA8,0,14,0,255,11,0,11,8,255
	defb 032h,035h,035h	;bc8b
	defb 000h	;bc8e
l45130_fin:
; A
l45140:
	defw l45140_fin,45140		;bc8f   45140
	defb 084h,031h,036h,02ch,038h,02ch,031h,036h,02ch,030h,02ch,032h,032h,02ch,030h,02ch,032h,032h,02ch,038h,02ch,032h,035h,035h	;bc93   DATA16,8,16,0,22,0,22,8,255,16,4,22,4,255
	defb 02ch,031h,036h,02ch,034h,02ch,032h,032h,02ch,034h,02ch,032h,035h,035h	;bcab
	defb 000h	;bcb9
l45140_fin:
; R
l45150:
	defw l45150_fin,45150		;bcba   45150
	defb 084h,032h,034h,02ch,038h,02ch,032h,034h,02ch,030h,02ch,033h,030h,02ch,030h,02ch,033h,030h,02ch,034h,02ch,032h,034h,02ch	;bcbe   DATA24,8,24,0,30,0,30,4,24,4,255,28,4,30,8,255
	defb 034h,02ch,032h,035h,035h,02ch,032h,038h,02ch,034h,02ch,033h,030h,02ch,038h,02ch,032h,035h,035h	;bcd6
	defb 000h	;bce9
l45150_fin:
; C, O y M
l45160:
	defw l45160_fin,45160		;bcea   45160
	defb 084h,02dh,031h,02ch,031h,036h,02ch,02dh,035h,02ch,031h,036h,02ch,02dh,035h,02ch,031h,030h,02ch,02dh,031h,02ch,031h,030h	;bcee   DATA-1,16,-5,16,-5,10,-1,10,255,1,10,6,10,6,16,1,16,1,10,255,7,16,7,10,9,13,11,10,11,16,255
	defb 02ch,032h,035h,035h,02ch,031h,02ch,031h,030h,02ch,036h,02ch,031h,030h,02ch,036h,02ch,031h,036h,02ch,031h,02ch,031h,036h	;bd06
	defb 02ch,031h,02ch,031h,030h,02ch,032h,035h,035h,02ch,037h,02ch,031h,036h,02ch,037h,02ch,031h,030h,02ch,039h,02ch,031h,033h	;bd1e
	defb 02ch,031h,031h,02ch,031h,030h,02ch,031h,031h,02ch,031h,036h,02ch,032h,035h,035h	;bd36
	defb 000h	;bd46
l45160_fin:
; La otra M
l45170:
	defw l45170_fin,45170		;bd47   45170
	defb 084h,031h,033h,02ch,031h,036h,02ch,031h,033h,02ch,031h,030h,02ch,031h,035h,02ch,031h,033h,02ch,031h,037h,02ch,031h,030h	;bd4b   DATA13,16,13,10,15,13,17,10,17,16,255
	defb 02ch,031h,037h,02ch,031h,036h,02ch,032h,035h,035h	;bd63
	defb 000h	;bd6d
l45170_fin:
; A
l45180:
	defw l45180_fin,45180		;bd6e   45180
	defb 084h,031h,039h,02ch,031h,036h,02ch,031h,039h,02ch,031h,030h,02ch,032h,033h,02ch,031h,030h,02ch,032h,033h,02ch,031h,036h	;bd72   DATA19,16,19,10,23,10,23,16,255,19,13,23,13,255
	defb 02ch,032h,035h,035h,02ch,031h,039h,02ch,031h,033h,02ch,032h,033h,02ch,031h,033h,02ch,032h,035h,035h	;bd8a
	defb 000h	;bd9e
l45180_fin:
; N
l45190:
	defw l45190_fin,45190		;bd9f   45190
	defb 084h,032h,035h,02ch,031h,036h,02ch,032h,035h,02ch,031h,030h,02ch,032h,039h,02ch,031h,036h,02ch,032h,039h,02ch,031h,030h	;bda3   DATA25,16,25,10,29,16,29,10,255
	defb 02ch,032h,035h,035h	;bdbb
	defb 000h	;bdbf
l45190_fin:
; D
l45200:
	defw l45200_fin,45200		;bdc0   45200
	defb 084h,033h,031h,02ch,031h,036h,02ch,033h,031h,02ch,031h,030h,02ch,033h,034h,02ch,031h,030h,02ch,033h,035h,02ch,031h,031h	;bdc4   DATA31,16,31,10,34,10,35,11,35,15,34,16,31,16,255,254
	defb 02ch,033h,035h,02ch,031h,035h,02ch,033h,034h,02ch,031h,036h,02ch,033h,031h,02ch,031h,036h,02ch,032h,035h,035h,02ch,032h	;bddc
	defb 035h,034h	;bdf4
	defb 000h	;bdf6
l45200_fin:

con_joystick_2:
; Suma dos
l46000:
	defw l46000_fin,46000		;bdf7   46000
	defb 053h,04bh,0efh,012h	;bdfb   SK=1
	defb 000h	;bdff
l46000_fin:

con_joystick_1:
; Suma uno
l46010:
	defw l46010_fin,46010		;be00   46010
	defb 053h,04bh,0efh,053h,04bh,0f1h,012h	;be04   SK=SK+1
	defb 000h	;be0b
l46010_fin:

empieza:
; Con lo que haya apretado
l46020:
	defw l46020_fin,46020		;be0c   46020
	defb 082h,054h,0efh,011h,0d9h,013h,03ah	;be10   FORT=0TO2:
	defb 0ffh,0a3h,028h,054h,029h,0ebh,03ah	;be17   STRIG(T)OFF:
	defb 083h,03ah	;be1e   NEXT:
	defb 0c5h,011h,03ah	;be20   SCREEN0:
	defb 0bdh,00fh,00fh,03ah	;be23   COLOR15:
	defb 08eh,00dh,0a1h,080h	;be27   RETURN30
	defb 000h	;be2b
l46020_fin:
; Si algo falla, sigue en el puente de mando
l48000:
	defw l48000_fin,48000		;be2c   48000
	defb 08bh,053h,04bh,0f0h,011h,0f7h,053h,04bh,0eeh,013h,0dah	;be30   IFSK<0ORSK>2THEN
	defb 053h,04bh,0efh,011h	;be3b   SK=0
	defb 000h	;be3f
l48000_fin:
; Sin dar mas explicaciones
l48010:
	defw l48010_fin,48010		;be40   48010
	defb 04dh,044h,0efh,011h,03ah	;be44   MD=0:
	defb 057h,030h,0efh,057h,0f2h,01dh,040h,030h,000h,000h,03ah	;be49   W0=W-.3:
	defb 0a7h,00dh,02fh,085h	;be54   RESUME510
	defb 000h	;be58
l48010_fin:
; La melodia, a tres voces y dos trozos
l49990:
	defw l49990_fin,49990		;be59   49990
	defb 084h,04fh,034h,043h,045h,034h,043h,038h,04fh,035h,043h,038h,04fh,034h,047h,032h,02ch,04fh,032h,047h,04fh,033h,043h,034h	;be5d   DATAO4CE4C8O5C8O4G2,O2GO3C4E8G8O4C2,O5E4E8FED4C4D4D8EDO4G4,O4C4C8O3BO4CD4E4F4F8FFD4,O5G4F2E4D4E1,O3G4O4C2C4C4C1
	defb 045h,038h,047h,038h,04fh,034h,043h,032h,02ch,04fh,035h,045h,034h,045h,038h,046h,045h,044h,034h,043h,034h,044h,034h,044h	;be75
	defb 038h,045h,044h,04fh,034h,047h,034h,02ch,04fh,034h,043h,034h,043h,038h,04fh,033h,042h,04fh,034h,043h,044h,034h,045h,034h	;be8d
	defb 046h,034h,046h,038h,046h,046h,044h,034h,02ch,04fh,035h,047h,034h,046h,032h,045h,034h,044h,034h,045h,031h,02ch,04fh,033h	;bea5
	defb 047h,034h,04fh,034h,043h,032h,043h,034h,043h,034h,043h,031h	;bebd
	defb 000h	;bec9
l49990_fin:

; No hay mas lineas
	defw 00000h		;beca

; ----------------------------------------------------------------------
; DATOS variables_de_la_ultima_vez: Tres variables de la ultima vez que se
;   ejecuto antes de grabarlo, y restos de un sprite
;   0xbecc..0xbf00  (52 bytes)
DATA_variables_de_la_ultima_vez:
	defb 000h,02ch,002h,046h,050h,02dh,000h,003h,04bh,04ch,007h,07fh,080h,003h,045h,000h	; becc  .,.FP-..KL....E.
	defb 00ah,08ch,080h,004h,041h,044h,0c5h,016h,032h,000h,000h,000h,000h,07fh,0feh,07ch	; bedc  ....AD..2......|
	defb 000h,000h,000h,07fh,0feh,07ch,008h,004h,002h,002h,001h,000h,000h,000h,000h,000h	; beec  .....|..........
	defb 000h,000h,000h,01fh	; befc

; ----------------------------------------------------------------------
; DATOS sprites: Los seis sprites: la Enterprise, la marca, los dos dibujos
;   del torpedo, la base y el Klimzon
;   0xbf00..0xbfc0  (192 bytes)
DATA_sprites:
	defb 000h,000h,000h,07fh,0feh,07ch,008h,004h,002h,002h,001h,000h,000h,000h,000h,000h	; bf00  .....|..........
	defb 000h,000h,000h,01fh,03eh,01fh,020h,040h,0f8h,0f8h,0fch,0f8h,000h,000h,000h,000h	; bf10  ....>. @........
	defb 078h,03ch,079h,010h,03fh,010h,079h,03ch,078h,000h,000h,000h,000h,000h,000h,000h	; bf20  x<y.?.y<x.......
	defb 000h,000h,080h,0c0h,0e0h,0c0h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf30  ................
	defb 000h,000h,000h,002h,001h,019h,007h,003h,00fh,013h,002h,004h,004h,000h,000h,000h	; bf40  ................
	defb 000h,000h,000h,040h,020h,020h,0c8h,0f0h,0c0h,0e0h,098h,080h,040h,000h,000h,000h	; bf50  ...@  ......@...
	defb 000h,000h,000h,008h,004h,002h,00bh,017h,003h,007h,009h,012h,001h,000h,000h,000h	; bf60  ................
	defb 000h,000h,000h,080h,048h,090h,0e0h,0c0h,0e8h,0d0h,040h,020h,010h,000h,000h,000h	; bf70  ....H.....@ ....
	defb 030h,061h,0e7h,09fh,019h,031h,031h,07eh,07eh,031h,031h,019h,09fh,0e7h,061h,030h	; bf80  0a...11~~11...a0
	defb 00ch,086h,0e7h,0f9h,098h,08ch,08ch,07eh,07eh,08ch,08ch,098h,0f9h,0e7h,086h,00ch	; bf90  .......~~.......
	defb 000h,000h,000h,000h,000h,000h,078h,0f9h,0feh,07fh,000h,000h,000h,000h,000h,000h	; bfa0  ......x.........
	defb 000h,000h,000h,000h,03eh,044h,088h,008h,008h,0f8h,084h,07eh,000h,000h,000h,000h	; bfb0  ....>D.....~....

; ----------------------------------------------------------------------
; DATOS restos_de_sprites: Otra copia de unos trozos. No la lee nadie
;   0xbfc0..0xbff0  (48 bytes)
DATA_restos_de_sprites:
	defb 000h,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,000h,000h,000h,07fh	; bfc0  .***********....
	defb 0feh,07ch,008h,004h,002h,002h,001h,000h,000h,000h,000h,000h,000h,000h,000h,01fh	; bfd0  .|..............
	defb 03eh,01fh,020h,040h,0f8h,0f8h,0fch,0f8h,000h,000h,000h,000h,078h,03ch,079h,010h	; bfe0  >. @........x<y.

; ----------------------------------------------------------------------
; DATOS firma: "ASCII-MSX" y siete bytes mas. No la lee nadie
;   0xbff0..0xc000  (16 bytes)
DATA_firma:
	defb 041h,053h,043h,049h,049h,02dh,04dh,053h,058h,011h,04dh,003h,000h,003h,000h,031h	; bff0  ASCII-MSX.M....1
