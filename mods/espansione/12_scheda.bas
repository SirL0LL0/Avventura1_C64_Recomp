' ============================================================================
' Scheda del personaggio (righe 350-460 originali) riscritta in una sola
' schermata: caratteristiche su due colonne, oggetti su due colonne,
' armi (una per tipo, in giallo quella in pugno), armatura e scudo.
' Al massimo 21 righe anche con tutti gli oggetti: non scorre mai via.
'   ME  colonna corrente (0 sinistra, 1 destra)   MY/MY$  voce da stampare
' ============================================================================
!HOOK 350 GOTO 7550
7550 GOSUB 160:PRINT "{down}Forza    (Fo)";FO;TAB(20);"Intellig. (In)";IN
7551 PRINT "Destrezza(De)";DE;TAB(20);"Fortuna   (Fr)";FR
7552 PRINT "Fascino  (Fa)";FA;TAB(20);"Robust. (Ro) ";MID$(STR$(RF),2);"/";MID$(STR$(RO),2)
7553 PRINT "{down}Attacco {rvon}";AT;"{left}%{rvof}";TAB(20);"Denaro £";DN
7554 PRINT "{down}{rvon}{orng} Oggetti speciali o magici {rvof}{wht}":ME=0:KA=0:KT=0:KF=0:FOR YY=1 TO WX:MY$=LEFT$(OS$(YY),1)
7555 IF MY$="F" THEN KF=KF+1
7556 IF MY$="T" THEN KT=KT+1
7557 IF MY$="A" THEN KA=KA+1
7558 NEXT:MY$="Filtro magico":MY=KF:GOSUB 7570:MY$="Talismano":MY=KT:GOSUB 7570:MY$="Amuleto":MY=KA:GOSUB 7570
7559 MY$="Miscela al 2000%":MY=UZ:GOSUB 7570:MY$="Lanterna lunare":MY=UL:GOSUB 7570
7560 MY$="Pane elfico (F3)":MY=UP:GOSUB 7570:MY$="Arma benedetta":MY=UK:GOSUB 7570
7561 IF ME=1 THEN PRINT
7562 IF KF+KT+KA+UZ+UL+UP+UK=0 THEN PRINT "Nessuno"
7563 PRINT "{down}{rvon}{orng} Armi {rvof}{wht} ({yel}in pugno{wht})":ME=0:IF UA$="" THEN GOSUB 9400
7564 MY=1:MY$=U1$:MX=U1:GOSUB 7575:MY=2:MY$=U2$:MX=U2:GOSUB 7575
7565 MY=3:MY$=U3$:MX=U3:GOSUB 7575:MY=4:MY$=U4$:MX=U4:GOSUB 7575
7566 IF ME=1 THEN PRINT
7567 PRINT "Armatura: ";UR$;:IF UR>0 THEN PRINT " prot.";MID$(STR$(UR),2);
7568 PRINT:IF UJ>0 THEN PRINT "Scudo: ";UJ$;" prot.";MID$(STR$(UJ),2)
7569 GOTO 470
' una voce su due colonne (MY quantita': 0 non c'e', oltre 1 "xN")
7570 IF MY=0 THEN RETURN
7571 IF MY>1 THEN MY$=MY$+" x"+MID$(STR$(MY),2)
7572 IF ME=0 THEN PRINT MY$;:ME=1:RETURN
7573 PRINT TAB(20);MY$:ME=0:RETURN
' un'arma del tipo MY (MY$ nome, MX bonus)
7575 IF MY$="" THEN RETURN
7576 IF MX>0 THEN MY$=MY$+" +"+MID$(STR$(MX),2)
7577 IF MY=UI THEN MY$="{yel}"+MY$+"{wht}"
7578 GOTO 7572
