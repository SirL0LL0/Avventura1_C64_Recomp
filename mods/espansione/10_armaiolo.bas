' ============================================================================
' Armi comuni, armature, Pane elfico e l'Armaiolo di Babbakesch.
'   UA$/UB  l'arma in pugno e il suo bonus in % (sommato ad AT); le armi per tipo in 15_armi.bas
'   UR$/UR  armatura e protezione (1-3)
'   UP      pani elfici (F3 quando il gioco chiede "premi un tasto": +3 Ro)
'   US$     nome della Spada magica posseduta (ricavato da OS$: +50/+75/+100)
' ============================================================================
!HOOK 1230 GOTO 7200
!HOOK 4160 GOSUB 7400
!HOOK 3240 GOSUB 7410
!HOOK 4600 GOSUB 7420
!HOOK 470 GOSUB 7520
!HOOK 1270 GOTO 7270
!HOOK 1360 GOTO 7275
!HOOK 450 GOTO 7285
!HOOK 4420 GOSUB 7530
!HOOK 4490 GOSUB 7540
' --- il bazar: quattro botteghe
7200 PRINT "{clr}Nel bazar ci sono 4 botteghe:":PRINT "{down}{rvon}* 1 *{rvof} il Fabbro magico":PRINT "{down}{rvon}* 2 *{rvof} l'Alchimista":PRINT "{down}{rvon}* 3 *{rvof} lo Stregone":PRINT "{down}{rvon}{lblu}* 4 *{rvof}{wht} l'Armaiolo{down}":FOR MI=1 TO 20:PRINT "- ";:NEXT
7205 PRINT "{down}{rvon}{grn}* 5 *{wht}{rvof} voglio rivedere il personaggio":PRINT "{down}{rvon}{yel}* 6 *{wht}{rvof} ritorno a casa ":MP$="babbakesch":POKE 56834,1
7210 GOSUB 2760:IF N>6 THEN PRINT "{up}{up}":GOTO 7210
7220 ON N GOTO 1260,1380,1470,7300,1560,1620
' --- il Fabbro magico: le tre spade hanno un nome
7270 PRINT "{down}{down}{rvon}* 1 *{rvof} Lama di Fiamma +50%   {yel}£ 7500{wht}":PRINT "{down}{rvon}* 2 *{rvof} Spada del Vento +75%  {yel}£ 10000{wht}":PRINT "{down}{rvon}* 3 *{rvof} Spada dei Re +100%   {yel}£ 20000{wht}":GOSUB 4270:GOTO 1280
7275 GOSUB 7280:AT=AT-MZ:MB$=U1$:U1$=US$:U1=MZ:GOSUB 9400:POKE 56833,6:MP$="spada":POKE 56834,1:PRINT "{down}Hai acquistato la {yel}";US$;"{wht} !":IF MB$<>"" THEN PRINT "Lasci al fabbro: ";MB$;"."
7276 GOTO 1570
' nome e bonus della spada magica in US$/MZ (dall'oggetto "Spada magica +NN" in OS$)
7280 US$="":MZ=0:FOR MI=1 TO WX:IF LEFT$(OS$(MI),1)="S" THEN MZ=VAL(MID$(OS$(MI),14))
7281 NEXT:US$="Spada Magica":IF MZ=50 THEN US$="Lama di Fiamma"
7282 IF MZ=75 THEN US$="Spada del Vento"
7283 IF MZ=100 THEN US$="Spada dei Re"
7284 RETURN
' scheda del personaggio: la spada compare come arma (riga Arma), non tra gli oggetti
7285 GOTO 460
' --- l'Armaiolo: armi (una per tipo), armature e scudi, rinforzi
7300 PRINT "{clr}La bottega dell' {rvon}ARMAIOLO{rvof}":MP$="armaiolo":POKE 56834,1
7301 PRINT "{down}{rvon}* 1 *{rvof} Armi":PRINT "{down}{rvon}* 2 *{rvof} Armature e scudi":PRINT "{down}{rvon}* 3 *{rvof} Rinforzare armatura e scudo":PRINT "{down}{rvon}* 4 *{rvof} Pane elfico +3 Ro (F3)  {yel}£ 300{wht}":PRINT "{down}{rvon}* 5 *{rvof} Grazie, tornero' piu' tardi"
7302 GOSUB 2760:ON N GOTO 7305,7320,7335,7380,1370:PRINT "{up}{up}":GOTO 7302
7305 PRINT "{clr}{rvon}ARMI{rvof}  una per tipo: lama, mazza,":PRINT "arco e asta. Combatti con la migliore;":PRINT "alcuni mostri chiedono un'arma precisa."
7306 PRINT "{down}{rvon}* 1 *{rvof} Pugnale lama  +10%  {yel}£ 800{wht}":PRINT "{rvon}* 2 *{rvof} Lancia  asta  +15%  {yel}£ 1500{wht}":PRINT "{rvon}* 3 *{rvof} Ascia   asta  +20%  {yel}£ 2500{wht}"
7307 PRINT "{rvon}* 4 *{rvof} Mazza   mazza +15%  {yel}£ 2000{wht}":PRINT "{rvon}* 5 *{rvof} Arco    arco  +10%  {yel}£ 1500{wht}":PRINT "{down}{rvon}* 6 *{rvof} indietro"
7308 GOSUB 2760:IF N>6 THEN PRINT "{up}{up}":GOTO 7308
7309 PRINT "{down}":ON N GOTO 7310,7311,7312,7313,7314,7300
7310 MC=800:MW=10:MA$="Pugnale":GOTO 7390
7311 MC=1500:MW=15:MA$="Lancia":GOTO 7390
7312 MC=2500:MW=20:MA$="Ascia":GOTO 7390
7313 MC=2000:MW=15:MA$="Mazza":GOTO 7390
7314 MC=1500:MW=10:MA$="Arco":GOTO 7390
7320 PRINT "{clr}{rvon}ARMATURE{rvof}  ne indossi una: ogni punto":PRINT "toglie 1 ferita nei duelli e para il":PRINT "20% dei colpi in mischia."
7321 PRINT "{rvon}* 1 *{rvof} Giaco di cuoio   prot.1 {yel}£ 1500{wht}":PRINT "{rvon}* 2 *{rvof} Cotta di maglia  prot.2 {yel}£ 4000{wht}":PRINT "{rvon}* 3 *{rvof} Corazza elfica   prot.3 {yel}£ 9000{wht}"
7322 PRINT "{down}{rvon}SCUDI{rvof}  ogni punto para il 10% dei":PRINT "colpi in mischia (parata massima 60%)."
7323 PRINT "{rvon}* 4 *{rvof} Scudo di legno   prot.1 {yel}£ 800{wht}":PRINT "{rvon}* 5 *{rvof} Scudo di ferro   prot.2 {yel}£ 2500{wht}":PRINT "{down}{rvon}* 6 *{rvof} indietro"
7324 GOSUB 2760:IF N>6 THEN PRINT "{up}{up}":GOTO 7324
7325 PRINT "{down}":ON N GOTO 7326,7327,7328,7329,7330,7300
7326 MC=1500:MW=1:MA$="Giaco di cuoio":GOTO 7360
7327 MC=4000:MW=2:MA$="Cotta di maglia":GOTO 7360
7328 MC=9000:MW=3:MA$="Corazza elfica":GOTO 7360
7329 MC=800:MW=1:MA$="Scudo di legno":GOTO 7365
7330 MC=2500:MW=2:MA$="Scudo di ferro":GOTO 7365
' rinforzi: una volta sola per pezzo (UQ armatura, UT scudo)
7335 PRINT "{clr}{rvon}RINFORZI{rvof}  piastre e borchie, una":PRINT "volta sola per ogni pezzo:"
7336 PRINT "{down}{rvon}* 1 *{rvof} armatura +1 prot.  {yel}£ 3000{wht}":PRINT "{down}{rvon}* 2 *{rvof} scudo    +1 prot.  {yel}£ 2000{wht}":PRINT "{down}{rvon}* 3 *{rvof} indietro"
7337 GOSUB 2760:PRINT "{down}":ON N GOTO 7340,7350,7300:PRINT "{up}{up}{up}":GOTO 7337
7340 IF UR=0 THEN PRINT "La Giubba imbottita non si rinforza.":GOTO 1570
7341 IF UQ=1 THEN PRINT "La tua armatura e' gia' rinforzata.":GOTO 1570
7342 IF DN<3000 THEN 4280
7343 DN=DN-3000:UR=UR+1:UQ=1:POKE 56833,4:PRINT "Armatura rinforzata: prot.";UR:GOTO 1570
7350 IF UJ=0 THEN PRINT "Non hai uno scudo da rinforzare.":GOTO 1570
7351 IF UT=1 THEN PRINT "Il tuo scudo e' gia' rinforzato.":GOTO 1570
7352 IF DN<2000 THEN 4280
7353 DN=DN-2000:UJ=UJ+1:UT=1:POKE 56833,4:PRINT "Scudo rinforzato: prot.";UJ:GOTO 1570
' --- acquisto di un'armatura: sostituisce quella che indossi
7360 IF DN<MC THEN 4280
7361 IF MW<=UR THEN PRINT "La tua armatura e' gia' buona quanto":PRINT "questa o migliore !":GOTO 1570
7362 DN=DN-MC:UR=MW:UR$=MA$:UQ=0:POKE 56833,4:PRINT "{down}Indossi ora:{yel} ";UR$;"{wht} (prot.";UR;"{left})":PRINT "Lasci all'armaiolo quella vecchia.":GOTO 1570
' --- acquisto di uno scudo: sostituisce quello vecchio
7365 IF DN<MC THEN 4280
7366 IF MW<=UJ THEN PRINT "Il tuo scudo e' gia' buono quanto":PRINT "questo o migliore !":GOTO 1570
7367 DN=DN-MC:UJ=MW:UJ$=MA$:UT=0:POKE 56833,4:PRINT "{down}Imbracci ora:{yel} ";UJ$;"{wht} (prot.";UJ;"{left})":GOTO 1570
' --- Pane elfico
7380 IF DN<300 THEN 4280
7381 DN=DN-300:UP=UP+1:POKE 56833,4:PRINT "{down}Pane elfico comprato: ne hai";UP:PRINT "Mangialo con F3 quando ti viene chiesto":PRINT "di premere un tasto.":GOTO 1570
' la spada magica ceduta esce dagli oggetti
7386 IF LEFT$(OS$(MI),1)="S" THEN OS$(MI)="x"
7387 RETURN
' --- acquisto di un'arma: prende il posto di quella dello stesso tipo
7390 IF DN<MC THEN 4280
7391 GOSUB 9420:GOSUB 9430:IF MB$=MA$ THEN PRINT "Hai gia' questa arma !":GOTO 1570
7392 IF MB$<>"" AND MX>=MW THEN PRINT "La tua arma di questo tipo e' migliore":GOTO 1570
7393 IF UO<>1 OR U1<50 THEN 7398
7394 PRINT "Dovrai cedere la {yel}";U1$;"{wht} !":PRINT "Sei sicuro  ( S/N ) ?"
7395 GET P$:IF P$<>"s" AND P$<>"n" THEN 7395
7396 IF P$="n" THEN 1570
7397 FOR MI=1 TO WX:GOSUB 7386:NEXT:KS=0
7398 IF MB$<>"" THEN PRINT "Lasci in cambio: ";MB$;"."
7399 DN=DN-MC:GOSUB 9425:GOSUB 9400:POKE 56833,4:MP$="armaiolo":POKE 56834,1:PRINT "{down}Hai acquistato:{yel} ";MA$:PRINT "{wht}In pugno: ";UA$;"  attacco{rvon}";AT;"{left}%{rvof}":GOTO 1570
' --- duello: l'armatura riduce la ferita (prima della riga che la sottrae)
7400 IF UR=0 THEN RETURN
7401 HY=HY-UR:IF HY<1 THEN HY=1
7402 PRINT "{down}{lblu}La tua armatura attutisce il colpo{wht}":POKE 56833,1:RETURN
' --- mischia: l'armatura puo' fermare il colpo (20% per punto di protezione)
7410 IF CS<>1 OR UR+UJ=0 THEN RETURN
7411 MX=UR*2+UJ:IF MX>6 THEN MX=6
7412 IF INT(10*RND(0))<MX THEN CS=0:PRINT "{lblu}*{wht} Pari il colpo !":POKE 56833,1
7413 RETURN
' --- F3 al "premi un tasto": mangia un Pane elfico
7420 IF P$<>"{f3}" OR UP=0 THEN RETURN
7421 IF RF>=RO THEN PRINT "{down}Non hai fame: Robustezza al massimo.":RETURN
7422 UP=UP-1:RF=RF+3:IF RF>RO THEN RF=RO
7423 POKE 56833,5:PRINT "{down}{lgrn}Mangi un Pane elfico: Ro";RF;"{left}/";RO;"{left}{wht}":RETURN
' --- scheda del personaggio: equipaggiamento della mod
7520 IF UA$="" THEN GOSUB 9400
7521 PRINT "Arma: ";UA$;:IF UB>0 THEN PRINT " +";MID$(STR$(UB),2);"% attacco";
7522 PRINT:GOSUB 9440:IF UR$<>"" THEN PRINT "Armatura: ";UR$;:IF UR>0 THEN PRINT " prot.";MID$(STR$(UR),2);
7523 PRINT:IF UJ>0 THEN PRINT "Scudo: ";UJ$;" prot.";MID$(STR$(UJ),2)
7524 IF UP>0 THEN PRINT UP;"pani elfici (F3)"
7525 RETURN
' --- salvataggio esteso (in coda al file: i vecchi salvataggi restano validi)
7530 PRINT#8,"MOD4":PRINT#8,UA$:PRINT#8,UB:PRINT#8,UR$:PRINT#8,UR:PRINT#8,UP:PRINT#8,UK:PRINT#8,MF:PRINT#8,MD:PRINT#8,MQ:PRINT#8,UM:PRINT#8,MR:PRINT#8,MT:PRINT#8,MG:PRINT#8,MJ:PRINT#8,MK
7531 PRINT#8,UF:PRINT#8,UZ:PRINT#8,UG:PRINT#8,UH
7532 PRINT#8,"*"+U1$:PRINT#8,U1:PRINT#8,"*"+U2$:PRINT#8,U2:PRINT#8,"*"+U3$:PRINT#8,U3:PRINT#8,"*"+U4$:PRINT#8,U4
7533 PRINT#8,"*"+UJ$:PRINT#8,UJ:PRINT#8,UQ:PRINT#8,UT:PRINT#8,UX:PRINT#8,UL:PRINT#8,UU:RETURN
' le stringhe vuote si salvano con un "*" davanti
7540 INPUT#8,M$:IF M$<>"MOD1" AND M$<>"MOD2" AND M$<>"MOD3" AND M$<>"MOD4" THEN RETURN
7541 INPUT#8,UA$,UB,UR$,UR,UP:IF M$<>"MOD1" THEN INPUT#8,UK,MF,MD,MQ,UM,MR,MT,MG,MJ,MK
7542 IF M$="MOD3" OR M$="MOD4" THEN INPUT#8,UF,UZ,UG,UH
7543 IF M$<>"MOD4" THEN U1$="":U2$="":U3$="":U4$="":MA$=UA$:MW=UB:GOSUB 9420:GOSUB 9425:GOTO 7546
7544 INPUT#8,U1$,U1,U2$,U2,U3$,U3,U4$,U4:U1$=MID$(U1$,2):U2$=MID$(U2$,2):U3$=MID$(U3$,2):U4$=MID$(U4$,2)
7545 INPUT#8,UJ$,UJ,UQ,UT,UX,UL,UU:UJ$=MID$(UJ$,2)
7546 GOSUB 9400:RETURN
