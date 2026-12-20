' ============================================================================
' La Palude dei Non Morti e la strega Malva.
'   UX  missioni di Malva: 0 Scheletri, 1 Arpie, 2 Re dei Non Morti, 3 compiute
'   UL  1 = hai la Lanterna lunare (premio delle Arpie)
' Mostri che chiedono un oggetto speciale:
'   Scheletri       solo una mazza spezza le ossa (le lame passano in mezzo)
'   Arpie           volano alte: serve un arco
'   Re dei Non Morti senza la Lanterna lunare risorge a ogni colpo
' Incantesimi: Mazza runica (+15) e Arco incantato (+15), una volta sola.
' ============================================================================
' --- il viaggio in barca (dalla taverna o da Kho)
9600 TK=TK+2-UZ:POKE 56832,3:MP$="palude":POKE 56834,1:PRINT "{clr}Il barcaiolo spinge la barca tra":PRINT "canneti e alberi morti...":GOSUB 50:GOSUB 9395
9601 IM$="":NM$="":GOSUB 3010:IF I<=3 THEN 9603
9602 FU=0:GOSUB 3550
9603 GOSUB 160:GOSUB 230:PRINT "{clr}"
' --- la Palude
9610 POKE 56832,6:MP$="palude":POKE 56834,1:PRINT "{clr}La {rvon}PALUDE DEI NON MORTI{rvof}":PRINT "{down}Nebbia verde, fuochi fatui e, su una":PRINT "palafitta storta, la capanna di Malva."
9611 PRINT "{down}{rvon}{grn}* 1 *{rvof}{wht} le missioni della strega Malva":PRINT "{down}{rvon}* 2 *{rvof} gli incantesimi di Malva":PRINT "{down}{rvon}* 3 *{rvof} rivedere il personaggio":PRINT "{down}{rvon}* 4 *{rvof} tornare a casa"
9612 GOSUB 2760:ON N GOTO 9620,9680,9615,9616:PRINT "{up}{up}":GOTO 9612
9615 SU=1:GOSUB 340:SU=0:GOTO 9610
9616 TK=TK+2-UZ:POKE 56832,3:PRINT "{clr}Il barcaiolo ti riporta a valle...":GOSUB 50:GOSUB 9395:IM$="":NM$="":GOSUB 3010:GOSUB 160:GOSUB 230:GOSUB 9397:GOSUB 4580:GOTO 340
' --- le missioni di Malva
9620 MP$="malva":POKE 56834,1:PRINT "{clr}Malva ti squadra con un occhio verde":PRINT "e uno nero: 'Ah, carne fresca...":PRINT "voglio dire: un eroe !'"
9621 IF UX>=3 THEN PRINT "{down}'La palude e' tranquilla, grazie a":PRINT "te. Anche troppo: mi annoio.'":GOSUB 4580:GOTO 9610
9622 ON UX+1 GOTO 9630,9645,9660
' accettare o rimandare (N=1 accetta)
9625 PRINT "{down}{rvon}* 1 *{rvof} accettare":PRINT "{down}{rvon}* 2 *{rvof} tornare un'altra volta"
9626 GOSUB 2760:IF N>2 THEN PRINT "{up}{up}":GOTO 9626
9627 RETURN
' --- 1: gli Scheletri del cimitero affondato (serve una mazza)
9630 PRINT "{down}'Nel cimitero affondato gli Scheletri":PRINT "ballano ogni notte e non mi fanno":PRINT "dormire. Le lame passano tra le ossa:":PRINT "ci vuole una {yel}mazza{wht} !'"
9631 GOSUB 9625:IF N=2 THEN 9610
9632 TK=TK+1:POKE 56832,4:MP$="scheletri":POKE 56834,1:PRINT "{clr}Al cimitero affondato le ossa si":PRINT "alzano dal fango !":UO=2:GOSUB 9410:IF ZZ=1 THEN 9635
9633 RF=RF-1:POKE 56833,2:PRINT "{down}Non hai una mazza: i tuoi colpi":PRINT "passano tra le costole ! Fuggi con":PRINT "una ferita. Robustezza";RF:IF RF<=0 THEN PRINT "{down}Sei morto !":GOTO 2680
9634 GOSUB 4580:GOTO 9610
9635 GOSUB 2790:NM$=" Scheletri ":IM$="":GOSUB 4580:PRINT "{clr}":GOSUB 3150:GOSUB 9400:IF FU=1 THEN PRINT "{clr}Fuggi tra i canneti.":GOSUB 4580:GOTO 9610
9636 UX=1:DN=DN+1500:POKE 56833,4:MP$="malva":POKE 56834,1:PRINT "{clr}{lgrn}Le ossa tornano nel fango !{wht}":PRINT "{down}Malva ti paga £ 1500.":IF U2$<>"Mazza" THEN 9638
9637 U2$="Mazza runica":U2=U2+15:GOSUB 9400:POKE 56833,8:PRINT "{down}Poi incide rune sulla tua mazza:":PRINT "ora e' una {yel}Mazza runica{wht} (+";MID$(STR$(U2),2);"%) !"
9638 GOSUB 160:GOSUB 4580:GOTO 9610
' --- 2: le Arpie del canneto (serve un arco); premio: la Lanterna lunare
9645 PRINT "{down}'Le Arpie del canneto mi rubano i":PRINT "rospi per le pozioni ! Volano alte:":PRINT "ci vuole un {yel}arco{wht}. In cambio avrai la":PRINT "mia Lanterna lunare.'"
9646 GOSUB 9625:IF N=2 THEN 9610
9647 TK=TK+1:POKE 56832,4:MP$="arpie":POKE 56834,1:PRINT "{clr}Strilli dall'alto: le Arpie !":UO=3:GOSUB 9410:IF ZZ=1 THEN 9650
9648 RF=RF-2:POKE 56833,2:PRINT "{down}Senza arco non le raggiungi: ti":PRINT "graffiano e scappi. 2 ferite.":PRINT "Robustezza";RF:IF RF<=0 THEN PRINT "{down}Sei morto !":GOTO 2680
9649 GOSUB 4580:GOTO 9610
9650 GOSUB 2790:NM$=" Arpie ":IM$="":GOSUB 4580:PRINT "{clr}":GOSUB 3150:GOSUB 9400:IF FU=1 THEN PRINT "{clr}Ti ripari sotto un albero morto.":GOSUB 4580:GOTO 9610
9651 UX=2:UL=1:DN=DN+2000:POKE 56833,8:MP$="lanterna lunare":POKE 56834,1:PRINT "{clr}{lgrn}Le Arpie fuggono oltre la nebbia !{wht}":PRINT "{down}Malva ti paga £ 2000 e ti da' la":PRINT "{yel}Lanterna lunare{wht}: 'Mostra cio' che e'":PRINT "nascosto. Anche le anime dei morti.'"
9652 GOSUB 160:GOSUB 4580:GOTO 9610
' --- 3: il Re dei Non Morti (serve la Lanterna lunare)
9660 PRINT "{down}'Il Re dei Non Morti si e' svegliato":PRINT "nella torre sommersa. La sua anima e'":PRINT "nascosta: senza la Lanterna lunare":PRINT "risorge a ogni colpo.'"
9661 GOSUB 9625:IF N=2 THEN 9610
9662 TK=TK+1:POKE 56832,4:MP$="re dei non morti":POKE 56834,1:PRINT "{clr}Nella torre sommersa siede il":PRINT "{rvon}RE DEI NON MORTI{rvof} su un trono d'ossa.":GOSUB 4580:IF UL=1 THEN 9665
9663 RF=RF-2:POKE 56833,2:PRINT "{clr}Lo colpisci, ma le ossa si ricompon-":PRINT "gono ! Ti serve la Lanterna lunare.":PRINT "Fuggi con 2 ferite. Robustezza";RF:IF RF<=0 THEN PRINT "{down}Sei morto !":GOTO 2680
9664 GOSUB 4580:GOTO 9610
9665 PRINT "{clr}Alzi la Lanterna lunare: la luce":PRINT "rivela l'anima del Re, una fiammella":PRINT "blu nel petto. Ora puo' morire !":GOSUB 4580:MS$=LA$:LA$="Re dei Non Morti":HS=0:GOSUB 3950:LA$=MS$
9666 UX=3:DN=DN+4000:POKE 56832,7:MP$="malva":POKE 56834,1:PRINT "{clr}{lgrn}Il Re dei Non Morti e' polvere !{wht}":PRINT "{down}Malva ti paga £ 4000 e ti fa bere":PRINT "un intruglio verde: Robustezza +1.":IF RO<20 THEN RO=RO+1:RF=RF+1
9667 GOSUB 160:GOSUB 4580:GOTO 9610
' --- gli incantesimi di Malva (una volta sola)
9680 MP$="malva":POKE 56834,1:PRINT "{clr}Gli {rvon}INCANTESIMI{rvof} di Malva:":PRINT "{down}{rvon}* 1 *{rvof} Mazza runica +15%  {yel}£ 3000{wht}":PRINT "    la tua mazza diventa magica":PRINT "{down}{rvon}* 2 *{rvof} Arco incantato +15% {yel}£ 2500{wht}":PRINT "    il tuo arco diventa magico"
9681 PRINT "{down}{rvon}* 3 *{rvof} uscire":GOSUB 2760:ON N GOTO 9683,9690,9610:PRINT "{up}{up}":GOTO 9681
9683 IF U2$="" THEN PRINT "{down}Non hai una mazza da incantare.":GOTO 9698
9684 IF U2$<>"Mazza" THEN PRINT "{down}La tua mazza e' gia' runica.":GOTO 9698
9685 IF DN<3000 THEN PRINT "{down}Non hai abbastanza denaro.":GOTO 9698
9686 DN=DN-3000:U2$="Mazza runica":U2=U2+15:GOSUB 9400:POKE 56833,8:PRINT "{down}{yel}Le rune si accendono sulla mazza !{wht}":GOTO 9698
9690 IF U3$="" THEN PRINT "{down}Non hai un arco da incantare.":GOTO 9698
9691 IF U3$<>"Arco" THEN PRINT "{down}Il tuo arco e' gia' incantato.":GOTO 9698
9692 IF DN<2500 THEN PRINT "{down}Non hai abbastanza denaro.":GOTO 9698
9693 DN=DN-2500:U3$="Arco incantato":U3=U3+15:GOSUB 9400:POKE 56833,8:PRINT "{down}{yel}La corda dell'arco brilla di verde !{wht}"
9698 PRINT "{down}Possiedi £";DN:GOSUB 4580:GOTO 9680
