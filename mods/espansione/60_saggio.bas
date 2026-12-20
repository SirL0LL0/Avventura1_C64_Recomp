' ============================================================================
' Le Montagne del Tuono: il vecchio saggio Delfo e i suoi congegni,
' il Passo dei Grifoni e il Troll delle nevi.
'   UF  incarichi del saggio: 0 ingranaggio, 1 pappagallo, 2 golem, 4 miscela avuta
'   UZ  1 = hai bevuto la miscela al 2000%: i viaggi durano la meta'
'   UG  Passo dei Grifoni liberato   UH  Troll delle nevi fermato
' Mostri con le regole del duello originale (riga 3970-4020):
'   "Golem a vapore" comincia per G -> regole del golem.
' ============================================================================
!HOOK 760 GOTO 9380
!HOOK 900 GOTO 9385
!HOOK 1620 GOTO 9390
!HOOK 460 GOTO 9375
' --- il viaggio verso le Montagne (dalla taverna o da Kho)
9210 TK=TK+2-UZ:POKE 56832,3:MP$="montagne del tuono":POKE 56834,1:PRINT "{clr}Sali per i sentieri delle Montagne":PRINT "del Tuono, tra rocce e tuoni lontani...":GOSUB 50:GOSUB 9395
9211 IM$="":NM$="":GOSUB 3010:IF I<=3 THEN 9213
9212 FU=0:GOSUB 3550
9213 GOSUB 160:GOSUB 230:PRINT "{clr}"
' --- le Montagne del Tuono
9220 POKE 56832,6:MP$="montagne del tuono":POKE 56834,1:PRINT "{clr}Le {rvon}MONTAGNE DEL TUONO{rvof}":PRINT "{down}Picchi aguzzi, nuvole nere e, su uno":PRINT "sperone, una torre che sbuffa vapore."
9221 PRINT "{down}{rvon}{yel}* 1 *{rvof}{wht} la torre del vecchio saggio":PRINT "{down}{rvon}* 2 *{rvof} il Passo dei Grifoni";:IF UG=1 THEN PRINT "{lgrn} (compiuta){wht}";
9222 PRINT:PRINT "{down}{rvon}* 3 *{rvof} il rifugio dei pastori";:IF UH=1 THEN PRINT "{lgrn} (compiuta){wht}";
9223 PRINT:PRINT "{down}{rvon}* 4 *{rvof} rivedere il personaggio":PRINT "{down}{rvon}* 5 *{rvof} tornare a casa"
9224 GOSUB 2760:ON N GOTO 9240,9300,9330,9228,9229:PRINT "{up}{up}":GOTO 9224
9228 SU=1:GOSUB 340:SU=0:GOTO 9220
9229 TK=TK+2-UZ:POKE 56832,3:PRINT "{clr}Riprendi il sentiero di casa...":GOSUB 50:GOSUB 9395:IM$="":NM$="":GOSUB 3010:GOSUB 160:GOSUB 230:GOSUB 9397:GOSUB 4580:GOTO 340
' --- la torre di Delfo
9240 POKE 56832,6:MP$="saggio":POKE 56834,1:PRINT "{clr}Nella torre, tra ruote dentate e":PRINT "fischi di vapore, ti accoglie":PRINT "{yel}Delfo{wht}, il vecchio saggio."
9241 IF UF>=4 THEN PRINT "{down}'Ah, il mio corridore preferito !":PRINT "Come va la miscela ? Non hai ancora":PRINT "preso fuoco ? Bene, bene...'":GOSUB 4580:GOTO 9220
9242 ON UF+1 GOTO 9250,9270,9285,9350
' accettare o rimandare (N=1 accetta, N=2 rimanda)
9245 PRINT "{down}{rvon}* 1 *{rvof} accettare":PRINT "{down}{rvon}* 2 *{rvof} tornare un'altra volta"
9246 GOSUB 2760:IF N>2 THEN PRINT "{up}{up}":GOTO 9246
9247 RETURN
' --- 1: l'ingranaggio d'oro nella miniera dei Coboldi (furtivita', poi la mischia)
9250 PRINT "{down}'Mi serve il mio {yel}ingranaggio d'oro{wht}:":PRINT "l'ho perso nella vecchia miniera dei":PRINT "Nani, ora piena di Coboldi.":PRINT "Me lo riporti ?'"
9251 GOSUB 9245:IF N=2 THEN 9220
9252 TK=TK+1:POKE 56832,3:MP$="miniera":POKE 56834,1:PRINT "{clr}Scendi nella miniera con una":PRINT "lanterna...":GOSUB 50:GOSUB 4290
9253 GOSUB 2790:IF ZZ=0 THEN NM=INT(NM/2)+1:PRINT "{down}Ne sorprendi molti nel sonno:":PRINT "restano";NM;"{left} Coboldi svegli."
9254 NM$=" Coboldi ":IM$="":GOSUB 4580:PRINT "{clr}":GOSUB 3150:IF FU=1 THEN PRINT "{clr}Fuggi dalla miniera a mani vuote.":GOSUB 4580:GOTO 9220
9255 UF=1:DN=DN+1000:POKE 56833,4:MP$="saggio":POKE 56834,1:PRINT "{clr}Tra i sassi luccica l'ingranaggio !":PRINT "{down}Delfo lo bacia: 'Il mio tesoro !":PRINT "Tieni, £ 1000 per il disturbo.'":GOSUB 160:GOSUB 4580:GOTO 9220
' --- 2: il pappagallo meccanico (tre tentativi di Destrezza, poi la molla si scarica)
9270 PRINT "{down}'Il mio pappagallo meccanico,":PRINT "Cicalino, e' scappato ! Ruba monete":PRINT "ai pastori e dice parolacce.":PRINT "Riportamelo !'"
9271 GOSUB 9245:IF N=2 THEN 9220
9272 TK=TK+1:POKE 56832,3:MP$="pappagallo":POKE 56834,1:PRINT "{clr}Trovi Cicalino su un ramo:":PRINT "'Brutto muso ! Brutto muso !'":GOSUB 4580:MI=0
9273 MI=MI+1:PRINT "{clr}Tenti di afferrarlo: usa la":PRINT "Destrezza (";DE;"{left}) su 21.":GOSUB 20:GOSUB 50:IF DE>=D6 THEN PRINT "{down}{lgrn}Lo afferri al volo !{wht}":GOSUB 50:GOTO 9277
9274 RF=RF-1:POKE 56833,2:PRINT "{down}Ti becca il naso ! 1 ferita.":PRINT "'Lumaca ! Lumaca !'":PRINT "Robustezza";RF:IF RF<=0 THEN PRINT "{down}Sei morto !":GOTO 2680
9275 GOSUB 4580:IF MI<3 THEN 9273
9276 PRINT "{clr}A furia di gracchiare, la molla si":PRINT "scarica: Cicalino cade come un sasso.":GOSUB 50
9277 UF=2:DN=DN+800:POKE 56833,4:MP$="saggio":POKE 56834,1:PRINT "{down}{lgrn}Riporti Cicalino a Delfo !{wht}":PRINT "Nel becco aveva £ 800: sono tue.":GOSUB 4580:GOTO 9220
' --- 3: il golem a vapore impazzito (Intelligenza per la valvola, altrimenti il duello)
9285 PRINT "{down}'Il mio golem a vapore e' impazzito:":PRINT "sfonda i muri e beve tutto il mio":PRINT "caffe' ! Spegnilo, ti prego !'"
9286 GOSUB 9245:IF N=2 THEN 9220
9287 POKE 56832,4:MP$="golem a vapore":POKE 56834,1:PRINT "{clr}Il {rvon}GOLEM A VAPORE{rvof} ti carica":PRINT "fischiando ! Cerchi la valvola: usa":PRINT "l'Intelligenza (";IN;"{left}) su 21.":GOSUB 20:GOSUB 50
9288 IF IN>=D6 THEN PRINT "{down}{lgrn}Chiudi la valvola: il golem si siede":PRINT "e sbuffa come una teiera.{wht}":POKE 56833,8:GOSUB 4580:GOTO 9290
9289 PRINT "{down}Non la trovi: devi combattere !":GOSUB 4580:MS$=LA$:LA$="Golem a vapore":HS=0:GOSUB 3950:LA$=MS$
9290 UF=3:GOTO 9350
' --- la ricompensa: la miscela al 2000%
9350 UF=4:UZ=1:POKE 56832,7:MP$="saggio":POKE 56834,1:PRINT "{clr}Delfo armeggia con alambicchi e":PRINT "ingranaggi. Qualcosa esplode. Poi":PRINT "ti porge un boccale fumante:":GOSUB 4580
9351 MP$="miscela":POKE 56834,1:POKE 56833,8:PRINT "{clr}{yel}'Ecco, prendi questa miscela al 2000%'{wht}"
9352 PRINT "{down}'Caffe' di montagna, polvere di tuono":PRINT "e un goccio d'olio per ingranaggi.":PRINT "Non chiedermi le dosi: le ho perse.'"
9353 PRINT "{down}Ne bevi un sorso: i capelli ti si":PRINT "drizzano, gli occhi girano come":PRINT "trottole e le gambe partono da sole !":GOSUB 4580
9354 PRINT "{clr}{lgrn}D'ora in poi ti sposti al doppio":PRINT "della velocita' !{wht}":PRINT "{down}I viaggi durano meta' settimane e":PRINT "nelle cacce salti meta' degli":PRINT "incontri per strada."
9355 PRINT "{down}'E non berla mai dopo le sei !'":GOSUB 4580:GOTO 9220
' --- il Passo dei Grifoni: mischia contro i Grifoni, poi il duello con il loro Re
9300 IF UG=1 THEN PRINT "{down}Il Passo ora e' sicuro.":GOSUB 4580:GOTO 9220
9301 POKE 56832,3:MP$="grifoni":POKE 56834,1:PRINT "{clr}I pastori ti supplicano: 'I Grifoni":PRINT "del Passo rapiscono le nostre capre !":PRINT "Ti diamo £ 2500 se li scacci.'"
9302 GOSUB 9245:IF N=2 THEN 9220
9303 TK=TK+1:PRINT "{clr}Sali al Passo tra le nuvole...":GOSUB 50:GOSUB 2790:NM$=" Grifoni ":IM$="":GOSUB 4580:PRINT "{clr}":GOSUB 3150
9304 IF FU=1 THEN PRINT "{clr}Scendi dal Passo inseguito dagli":PRINT "strilli dei Grifoni.":GOSUB 4580:GOTO 9220
9305 PRINT "{clr}Dal nido piu' alto si leva il":PRINT "{yel}Re dei Grifoni{wht} !":GOSUB 4580:MS$=LA$:LA$="Re dei Grifoni":HS=0:GOSUB 3950:LA$=MS$
9306 UG=1:DN=DN+2500:POKE 56832,7:MP$="montagne del tuono":POKE 56834,1:PRINT "{clr}{lgrn}Il Passo e' libero !{wht}":PRINT "{down}I pastori ti pagano £ 2500.":GOSUB 160:GOSUB 4580:GOTO 9220
' --- il Troll delle nevi: chiacchiere fino all'alba (Intelligenza), altrimenti il duello
9330 IF UH=1 THEN PRINT "{down}I pastori ora dormono tranquilli.":GOSUB 4580:GOTO 9220
9331 POKE 56832,3:MP$="troll":POKE 56834,1:PRINT "{clr}Al rifugio dei pastori: 'Un Troll":PRINT "delle nevi ci mangia una pecora a":PRINT "notte ! £ 1500 e formaggio a volonta'":PRINT "a chi lo ferma !'"
9332 GOSUB 9245:IF N=2 THEN 9220
9333 TK=TK+1:PRINT "{clr}Aspetti il Troll nella notte. Se lo":PRINT "trattieni a chiacchiere fino all'alba":PRINT "il sole lo trasformera' in pietra !":PRINT "Usa l'Intelligenza (";IN;"{left}) su 21.":GOSUB 20:GOSUB 50
9334 IF IN>=D6 THEN PRINT "{down}{lgrn}Gli racconti barzellette fino":PRINT "all'alba: il Troll ride... e diventa":PRINT "una statua di pietra !{wht}":POKE 56833,8:GOSUB 4580:GOTO 9336
9335 PRINT "{down}Il Troll si annoia e ti attacca !":GOSUB 4580:MS$=LA$:LA$="Troll delle nevi":HS=0:GOSUB 3950:LA$=MS$
9336 UH=1:DN=DN+1500:UP=UP+2:POKE 56832,7:MP$="montagne del tuono":POKE 56834,1:PRINT "{clr}{lgrn}Le pecore sono salve !{wht}":PRINT "{down}I pastori ti pagano £ 1500 e ti":PRINT "regalano 2 pani elfici al formaggio.":GOSUB 160:GOSUB 4580:GOTO 9220
' --- gli oggetti della scheda (riga 460 originale): anche la miscela
9375 IF UZ=1 THEN PRINT "la Miscela al 2000% (viaggi x2)"
9376 IF UL=1 THEN PRINT "la Lanterna lunare"
9377 K0=KA+KT+KF+KS+UZ+UL:IF K0=0 THEN PRINT "Nessuno"
9378 GOTO 470
' --- la caccia (riga 760 originale): con la miscela meta' degli incontri sparisce
9380 POKE 56832,3:MP$=LA$:POKE 56834,1:TK=TK+1:PRINT "{clr}Stai dirigendoti verso":PRINT "{down}";LB$:FU=0:IM$="":NM$=""
9381 IF UZ=1 AND RND(0)<.5 THEN PRINT "{down}{yel}La miscela al 2000% ti fa volare:":PRINT "nessuno riesce a fermarti !{wht}":GOTO 780
9382 GOSUB 3010:IF I<=3 THEN 780
9383 GOTO 770
' --- la Carovana pagata (riga 900 originale): con la miscela corri davanti alla carovana
9385 DN=DN-1000:TK=TK+4:IF UZ=1 THEN TK=TK-2:PRINT "{clr}{yel}Con la miscela al 2000% corri":PRINT "davanti alla carovana: in 2 settimane":PRINT "sei gia' arrivato !{wht}":GOTO 9387
9386 PRINT "{clr}Dopo un mese di viaggio tranquillo,"
9387 QW=1:Q0=4:GOSUB 4530:GOTO 1220
' --- il ritorno da Babbakesch (riga 1620 originale)
9390 PRINT "{clr}Si torna a casa !":GOSUB 50:QR=1:IF QW=0 THEN 1630
9391 Q0=4:IF UZ=1 THEN TK=TK+2:PRINT "{yel}Con la miscela al 2000%, in sole":PRINT "2 settimane di viaggio,{wht}":GOSUB 4530:GOTO 1630
9392 TK=TK+4:PRINT "Dopo 4 settimane di viaggio,":GOSUB 4530:GOTO 1630
' --- avvisi dei viaggi
9395 IF UZ=1 THEN PRINT "{down}{yel}Con la miscela al 2000% il viaggio":PRINT "dura la meta' !{wht}"
9396 RETURN
9397 PRINT "{down}Dopo ";:IF UZ=1 THEN PRINT "una settimana";
9398 IF UZ=0 THEN PRINT "2 settimane";
9399 PRINT " sei di nuovo a casa.":RETURN
