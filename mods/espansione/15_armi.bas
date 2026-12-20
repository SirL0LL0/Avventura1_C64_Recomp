' ============================================================================
' Le armi: una per tipo, al massimo quattro.
'   U1$/U1 lama (Spada, Pugnale, spade magiche)   U2$/U2 mazza (Mazza, Mazza runica)
'   U3$/U3 arco (Arco, Arco incantato)            U4$/U4 asta (Lancia, Ascia)
'   UI  tipo dell'arma in pugno; UA$/UB il suo nome e bonus (sommato ad AT)
'   UY  1 = l'arma in pugno e' magica (per il pannello)
' In combattimento si impugna da sola la migliore: i bonus non si sommano.
' Alcuni mostri chiedono un tipo preciso (GOSUB 9410 con UO = tipo).
'   UJ$/UJ scudo e protezione; UQ armatura rinforzata; UT scudo rinforzato
' ============================================================================
' --- impugna l'arma migliore
9400 MW=0:MI=0:IF U1$<>"" THEN MI=1:MW=U1
9401 IF U2$<>"" AND (MI=0 OR U2>MW) THEN MI=2:MW=U2
9402 IF U3$<>"" AND (MI=0 OR U3>MW) THEN MI=3:MW=U3
9403 IF U4$<>"" AND (MI=0 OR U4>MW) THEN MI=4:MW=U4
9404 IF MI=0 THEN U1$="Spada":U1=0:MI=1:MW=0
' impugna l'arma del tipo MI con bonus MW
9405 AT=AT-UB+MW:UB=MW:UI=MI:UY=0:IF MI=1 THEN UA$=U1$:IF MW>=50 THEN UY=1
9406 IF MI=2 THEN UA$=U2$:IF U2$="Mazza runica" THEN UY=1
9407 IF MI=3 THEN UA$=U3$:IF U3$="Arco incantato" THEN UY=1
9408 IF MI=4 THEN UA$=U4$
9409 RETURN
' --- serve un'arma del tipo UO: ZZ=1 se ce l'hai (e la impugni)
9410 ZZ=0:IF UO=1 AND U1$<>"" THEN ZZ=1:MW=U1
9411 IF UO=2 AND U2$<>"" THEN ZZ=1:MW=U2
9412 IF UO=3 AND U3$<>"" THEN ZZ=1:MW=U3
9413 IF UO=4 AND U4$<>"" THEN ZZ=1:MW=U4
9414 IF ZZ=0 THEN RETURN
9415 MI=UO:GOSUB 9405:PRINT "{down}Impugni: {yel}";UA$;"{wht}":RETURN
' --- tipo dell'arma di nome MA$ in UO
9420 UO=1:IF LEFT$(MA$,5)="Mazza" THEN UO=2
9421 IF LEFT$(MA$,4)="Arco" THEN UO=3
9422 IF MA$="Lancia" OR MA$="Ascia" THEN UO=4
9423 RETURN
' --- mette l'arma MA$ (bonus MW) al posto di quella del tipo UO
9425 ON UO GOTO 9426,9427,9428,9429
9426 U1$=MA$:U1=MW:RETURN
9427 U2$=MA$:U2=MW:RETURN
9428 U3$=MA$:U3=MW:RETURN
9429 U4$=MA$:U4=MW:RETURN
' --- l'arma che hai gia' del tipo UO: nome in MB$, bonus in MX
9430 MB$="":MX=0:IF UO=1 THEN MB$=U1$:MX=U1
9431 IF UO=2 THEN MB$=U2$:MX=U2
9432 IF UO=3 THEN MB$=U3$:MX=U3
9433 IF UO=4 THEN MB$=U4$:MX=U4
9434 RETURN
' --- scheda: le altre armi che porti
9440 MB$="":IF U1$<>"" AND UI<>1 THEN MB$=MB$+", "+U1$
9441 IF U2$<>"" AND UI<>2 THEN MB$=MB$+", "+U2$
9442 IF U3$<>"" AND UI<>3 THEN MB$=MB$+", "+U3$
9443 IF U4$<>"" AND UI<>4 THEN MB$=MB$+", "+U4$
9444 IF MB$<>"" THEN PRINT "Altre armi: ";MID$(MB$,3)
9445 RETURN
