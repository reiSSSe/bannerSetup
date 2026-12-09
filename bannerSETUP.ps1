# Animated terminal banner for PowerShell.
# The banner reveals out of noise once, then a stripe keeps running over it
# and recolours the banner in a random order of base colours.
# It picks the biggest art that fits your window, so it looks best fullscreen (F11).
# If you resize the window, the banner is redrawn for the new size.
# Under the banner there is a menu for installing basic apps after a fresh Windows
# install (uses winget). Main menu: [1] Apps, [2] Utilities, [L] open log folder, [Q] quit. Inside a section:
# 1-9 = one item, S = deep scan of all drives, A = everything, B or Esc = back.
# Keys are read by physical key, so it works on any keyboard layout (RU/UA too).
#
# Run:  irm <raw url of this file> | iex
# or:   powershell -ExecutionPolicy Bypass -File .\bannerSETUP.ps1

& {
$oldOutEnc = [Console]::OutputEncoding
$oldPsEnc  = $OutputEncoding
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$OutputEncoding = [System.Text.Encoding]::UTF8

$ctl = @{ result = 'key' }
$arts = @()

# ~100 columns wide
$arts += ,(@'
           BB   UD                                                                    UDCB      B
    FFGGHAZYR    aZFB                                                        Ub  c  UHTRZIIHHHHAR
   BDEEIIEIOGUDCaGEAIFEDCCD U                                              BEIVBcLUGYAKQOIIIWECBB
UFAAAAZIOZINQTRZHbZHTAZLUGIWTZEB  E                                  CEFTSIIARBZIMZABTQIPIY RRRRRR
       QK AJ ZGCQIHGFFECIMUECBQIGDcWC                               ARIIOcIIHAITZWCcY R SA
        J  RV DCCCCCDDRYAIFAZIAAAAAZIGT                       CEGGGAAAIJ IIR ARDIIAA
               RRAAAAACcHECBBCEGTaHFDBR                     U FFFEEEIIHTSAV   ARR
                     AARRRAZAAAZIW ZIYAIF                   cIFFIVRRRRRFGHIGFE
                                QIOQIIT  A               UFGBAAA aZE
                                 AW AAAAGGFEC          BbAAAAAR    aA
                                   V        R
'@ -split "`r?`n")

# ~120 columns wide
$arts += ,(@'
               B    DB                                                                                  ECB
   CCDDEEFFGGHYV     AGD                                                                      c   T   cT AIIHGFFFFGAV
     RRRAIJ cJ CB   ECaZHDB                                                                 UIV  cN DHYIOU ZIGIBRR
  BDFHIIIIZHIL WAZGEBZIEAIIIHAAHW aE                                                  B  EFHIA FcIPHIA  WIPIIYAZIGGFT
aAAARRRRZIOAII QW RZIEAAV RAVFYAAHEaIFC  WT                                       CFHIIOSIIACDTaII A EYSIASIY
         ZK aZWaAIF ZIIIHHGFDIWaGFDCCIIHFcIFB                                    aCCcIK HIIIYAINaIDEcI    aV
          K   RVUDCCCBBCDEBURAIHDAIIYARRAAZIIGT                           BDFGGGAAAAZINSIIV cARDHIIAV
                  RAAAAIIAABcGDRAV RCEF AGECRRA                           UEEDDDDDIIGE QIV    AAAR
                         UGAAAAZIHHIIIIIT ZIIHHGD                       CIECIIYAAAAAACDEFGEDCB
                                 R    aIIPSIIMRRAXT                   BCAZIIIY HE    RRAAAAARRR
                                       ZIMSIIIWCB                   UcIWFFFF  aRZHT
                                        RZT RRAAAAAAGEB            bARRRRR       RA
                                          a
'@ -split "`r?`n")

# ~140 columns wide
$arts += ,(@'
                       DB                                                                                                DC
        BBCCDDEEFGV     AHE                                                                                   EP  UT   UT AIHGFEDCCCDDFY
     AAAAIIIYARcY     CB aZIE                                                                                cL  UIP  UIIT  AIIIZYAZAAR
      BCDDcIISIIPUFDC  AHFCAIIEDCCB BC                                                                     DII   cK CcIYAJ J QIIIWDCB
  BCFHIIIIIIZIII aWRAIHEaIIWRAIIIYAAIIM aWC                                                         BC UFGIIYVaGHILQIIV  QcI IIJAAAZIHHGV
aAAAARR RAIIPAIIN IW  AIHDAAA  aAOEIAAIHTaZGD   IT                                              CFGIII SIIYRCDTaIILaA DGVQIVSIIV
          aIL aZI QIHD QIIIHGGFFCSII FECR  ZIIFCaIE                                            aARUIIM GIIHIAZITaIK CcIV A  cA
           QJ   AIT RRV AARRRRRAAZIIWBZIIHHIYAIIIIIIFB                                   BCDDDEGHIIIIPSIIYAAGHAVUIIIIYV
            L     RAAGFFFFFFGHHDAEBAIIFBAYA   UCRRAAIIE                                 AAAAARRDEDAAJ UIIP  V CGIIAAR
                       RRAAAAAARCcIGECRR BDFIW aZGECB R                              B ZGGFFFFFEIIIHE QAV    AAR
                             UFAAAAAAIIIIIIIIIIT ZIIIIHHE                           BIHDCcIIAAAAAAACCDEGGFEDCB
                                      RRR   aZIIP IIIRRAAZD                         AZIIIIY QW    RRAAAAAAAAARR
                                             SIIN IIIWT   RV                     EHHBCCRRR  AZIT
                                              aZJ aZIIIGFEEDDB                 DIIIAAAAAR     aZW
                                                aW     RRRRAAAV               aR                R
                                                 a
'@ -split "`r?`n")

# ~160 columns wide
$arts += ,(@'
                          EC                                                                                                              UC
             BBBCDDEF      AIFC                                                                                               UO   U     C aZHGFEDCBBBBBCDET
      FGGHHIIIIAAZIY         AIWD                                                                                            cY   UK    cIW  aZIIIAIIIIIYAR
          RRZIK cIJ CB    AFDBaZIGD                                                                                        UHIP  UIM  DIIIIOSM ZIIHIP R
     BDFGHHIIIIEIIM IAZGFDBRZIGTAIIIHGGFEEFG  UC                                                                        CDFIIVUCCIIODHIYV aMQK cIIIIIHGFEDCCBB
 CDEHIIYAZIIIKaIIIL QW  AIIFBZIIE AZIIV DGIIWB ZWC     E                                                        BCDEF SIIIIYV  ZIIIPZIA  D HIK IIIP RRAAAAARRR
RRRRR      AIIPaZIIP IWT RZIIECRAA  RA cIAAAAZF AIHD   ZW                                                    BEHIIIIM SIIYCDEGE ZIIPa UFIVUIAVSIYV
            aIL  AIW QIIGB ZIIIIIHHHGDBIINaGFDB  QIIIGDCIHD                                                 aARRUIIIPUIIIIIYRZIT ZINBDIIV R   bV
             ZJ   aAW   RR  ARRRRRRRAAZIIIEaZIIIHIYAAIIIIIIIE                                         BDDDDEFHIIIIIL QIIYRRRGIARUHIIIIAV
             SL      RAAGFFFEEEFGHIFBXD AZIHDRAIAR   DCRRAAIIIE                                    UFHAAAAARCDDCAAZN QIIV  aR CFIIIAA
                          RAAAZIIYAAVBcIFDRRR   BDGHT AHGEC  RRV                                   UFFEEEDDDDDIIIHE  cIA     AAARR
                                  CEHIIIIIIHGGGHIIIIIW  ZIIIHGFFD                                QGD AZIIIIIIIIYAAAVBCEEDCB
                                  RR      RAAAARRRAIIIJ  ZIIIAAZIGC                             FIIIHHIIY E      AAIIIIIIIIHG
                                                    ZIIO QIIIT   RAWB                        BDDTRAZIIIV cIHT        RRR
                                                    aIIL QIIIIEB                            EIIWEEFFFE   RRZIW
                                                     aAIT AAAAZIHGGGFFD                   UIAAAAAAARR       aAJ
                                                       RZT         RRRAAV                aR
                                                         V
'@ -split "`r?`n")

# ~175 columns wide
$arts += ,(@'
                           UCB                                                                                                                        UC
               BBCCDEF      RZHEB                                                                                                        UO    T     C aZHGFEDCB     BCDF
    UEEFFGGHHIIIYAZIYR        aZIWC                                                                                                     cY    cO    cIW  aZIIIIAIIIIIIYAR
        RRRAZIIO cIY B      EDB AIIGC                                                                                                 UcIV   cI   DcIIIT E aIIIGIP RR
      CDFFGHHIIWQIIO IAGFDC  AIHE ZIIHGFEEDCCDE   T                                                                                 CFIIM   cIL DHIIA aKUIOSIIIIIHGFDCB
  BDFHIIIIIIIIAIIIIO QW RZIIFBaIIHTaAIIIIARRcIIW  ZWC      C                                                                BCC  GHIIIYV aIIIIMQIIY  B KcIPQIIIRAAAAAAAAAAA
AAAAARR   RZIIN ZIIW SIW  RZIIFRAAAW  RAJ FIIIIIIE AIHD    QW                                                           DFHIIIY  IIIYR CETaIIIMSYR DGM IIA QIIV
            aIJ  AIIT ZIHD  ZIIIHGFEEDDB QIITUDB RV RZIIFD SIWT                                                      CFAAAZIIIO FIIIGHYZIIT ZIL  UIIY aA  UIA
             QIN  aZIT RAAAT ZYAAAAAAAAIHFIIWBAIIHFEEIIIIIIHIIIGD                                                   RCDEFGIIIK SIIIIAAUDcIV UIIGHIIY      a
              IO    RA DCCBB     BBCEC UBRAIIIERAIIIIARRRRAAZIIIIHE                                          CEFHHHHYAAAAZIIIN SIII   cYV BcIIIIYA
              a         RAAAZIIIIIIIIIGTAGDBAAIIT aA  CC aFDC RRAAAWT                                       AARRRRR   aHHFDCA  QIIV    BDGIIAAR
                               RRAAARR DFIIIGEDBBBBDEHIIW  AIIGEDCB                                       D AZIIHHHHHHGHIIIIHT AAV     RRR
                                    EGYAAAAAAZIIIIIIIIIIIID aZIIIIIIIGT                                  CIHDBCIIIAAAAAAAAABCDEFGHGFEDCB
                                               aAR    RAIIIN SIIIYRAAAIWT                               AZIIIIIIIV GT     RAAAAZIIYAAAAAA
                                                        ZIIL SIIIIT    RAX                           DFFT RAAAAA  cIIWB
                                                        SIII  IIIIIFDB                             UcIIIGGGGGG    R aZIE
                                                          AZW RRAAAAAZIIIHGFDB                   CcAAAARRRRR          aZM
                                                            AF           RRRAAV                 aR
                                                             a
'@ -split "`r?`n")

# ~190 columns wide
$arts += ,(@'
                              DB                                                                                                                                    B
                    BCCDT     RAHFC                                                                                                                  UT             AIGFEDCB         BCE
    BBCCDDEEFFGGHHIYZIYV         AIIE                                                                                                               EI    UY     cIT  aZIIIIIHGGFGGHIIAV
    RRRRAAAAZIIIYR EIY        DB  aZIIE                                                                                                           BcIV   UIN   BcIIIT U aIIIWEIAAAAAR
         BBCDEIIJ cIIN FEDB   RZHFD AIIIFDCB                                                                                                     UIIY   UIIP BFIIYAZK QM QIIIIIECB
     CEGIIIIIIIIIWIII  ZTAAIHFD aIIITRZIIIIIIHHGGHIN  ZE                                                                                    BCEFHIIY UEDcII FIIIA   JUIL QIIIIIIIIIGFFEEDDC
BDEFIIIIAAAIIIILaIIIIN QIT  AIIHTaIIIWCRAZIIL  EHIIID  ZIEB     QT                                                                  BCDEFG  IIIIIYV   ZIIIJ ZIYR BE QIIM IIIK   RRRRRRRR
RRRRR       aIIJ  ZIIW  IIT  RZIIGDRRAAV  RAVUIIAAAAZID AIIGC   aID                                                              BEHIIIIIY  cIIYRCDFGT ZIIJ aR DGIV cIA UIIA
              ZIN  AIIM QIIHD  ZIIIIIHGGFFEC QIITUFDCBRV  IIIHEC QIWC                                                         CDaAARRcIIIP cIIIIIIAAIIT AII  BcIIV aV   cAR
              aIK   aZIE RRAAA  AAAAAAAAAAAIHcIIITaIIIHGEcIIIIIIIIIIIGD                                                        CDEFGHIIIL SIIIIAAAUDIIA UIIHHIIIA
               ZL     RAVEDCCB       BCDD  DRAAIIIE AZIIIIARRRRAAAIIIIIHD                                             BDEGIIHIYAAAAAIIIIN SIIIN  BcAV BFIIIIIAV
               SN         RAAAIIIHHHIIIIIHERZFBRAZIIF RAV  B   FDB RRAAZIWT                                          aAAAAAAR   FGHGEDRAP QIIY   R  DFIIIAAR
                                RRAAAAAAARRCFIIHFCB     BEGIIE  AIHGEC                                             B AHHGGGFFFFFFFIIIIIF  cYAV     AARR
                                       BDFIIIIIIIIIIHHHIIIIIIIHT RZIIIIIHGGE                                       IHC RAIIIIIIIIIIYAAAARBCEFEDCB
                                       RRR       RRAIAAARRAZIIIIT  ZIIIYAIIIID                                   UHIIIHHIIIA D       AHHIIIIIIIIIIHGF
                                                            RIIIL  QIIIW    RAZD                               BBBRAIIIIIIV QIIT         RRRRRRR
                                                             aIIIP QIIIIWB     RV                            DIIIVBCCCCBB   AAZIWB
                                                              AIIL aIIIIIIGEDCCCB                          UcIIIIIIIIAAAR      AIIT
                                                                AIT  RRRRAAAAAAIIIGFC                    UcAARRR                 aA
                                                                  ZT              RRRA                   V
                                                                   V
'@ -split "`r?`n")

# ~205 columns wide
$arts += ,(@'
                                DC                                                                                                                                               B
                        BCD      AZGEB                                                                                                                            T              AHGFDCB             CD
         BBCCDEEEFFFGHHIIAR        aZIFT                                                                                                                        UIV    cO     QHT  AIIIIIHHFFEEEEFGHIAV
     AAAAAIIIIIIIIAARUcIV            AIIGT                                                                                                                     cIN    cI     EIIIT   AIIIIYRIYAIIYAR
             RaIIIP cIIN CB     aZFDB aZIIWT                                                                                                                 UHIY    QIK   DHIIIIK UM SIIIIIIT
       BDFFGGHIIIIWQIII  IAZGFDC  aZIIF AIIIIGFFEEDCCDFT  UT                                                                                               CFIIIV   UIIN DHIIYV aI cI SIIIIIIIHFFDCB
    BEGIIIIIIIIIIAIIIII  QW RAIIIGB ZIIHTRAIIIIIYARRZIIJ   ZWT                                                                                      B  UGHIIIIYV aIHIIIOQIIIA    QUII SIIIYAAAAIIIIIIIAAV
EFHIIAAAARRAAIIIIPaIIIIO SIW   AIIIE AIIIWT RAIIO EIIIIIHF  ZIGC     SW                                                                       CEFGHII  QIIIIAV  B aIIIIOSIAR BEY QIIY QIIIV
              ZIIM RZIIJ  ZIWB  RZIIIFDCRRR    R cIJRRRAAAIT aIIHEB   ZIT                                                                  UFHIIIIIIL  QIIICDEGHIW aIIIO R UGII  IYV  cIYV
               QII   AIIW aIIIGC  IIIIIIIIIHHGEC IIIOaHFECBR  SIIIIHECBIIWB                                                             UTaARR UcIII  cIIIIIIYAAIIW aIIN BDIIIV aR   cYV
                ZIO   RZIF  RRAAV aAAAAAAAAAAAZIHIIIITaZIIIHFFIIIIIIIIIIIIIGT                                                            CDFGGHIIIIM  IIIIYAAVEFIYA UcIIIIIIYV       R
                aIP     RAVEDCBB        BCDEB UBRAZIIIFBaZIIIIYAR RRAAAIIIIIIGT                                                 BDFHIIIIIAAAAAIIIIIO SIIIY   UIAR  EIIIIIYAR
                 Z          RAAAIIIHHHHIIIIIIFCAGD RAIIIFTRAAV  B   FDB  RAAZIIW                                               AAAAAAAAR  UFGGFCBRA  SIIIV   R  CFIIIIAA
                                  RAAAAZIIAAARRBcIIGDBRRR     DGIHT RZIHFDB    RR                                             aHGGFEEEEEEEEDcIIIIHT  cIIA      AAARR
                                            CFHIIIIIIIHGFFFFHIIIIIIFB aZIIIIGGFEDC                                          QFC RAIIIIIIIIIIIIIIIYAV RBDCB
                                           AAAARRRRRRAAIIIIYAAAIIIIIIT  ZIIIIIIIIIWT                                       EIIIGEEGIIYRRRRRRRR DEEFGGHIIIIIHGEEDCB
                                                        RR      RAIIIJ  SIIIIPRRRAAIFB                                    aAIIIIIIIIY UIW        RRAAAAAAAAAAARRR
                                                                  ZIIIP SIIIIW      RAE                                EGFF  aAAAAAA  cIIWT
                                                                  SIIIM SIIIIIIEB                                    UcIIIEEFFFFEE    RRaIIWB
                                                                   aZIIP aAIIIIIIGFFFFEDC                          CcIIIIYAAAAAAR         AIIP
                                                                     RAW       RRRAAAAAZIIGEB                    BFARR                      aV
                                                                       aW                  RR                    R
                                                                        a
'@ -split "`r?`n")

# ~220 columns wide
$arts += ,(@'
                                   CB                                                                                                                                                        CB
                           BC      RAHFD                                                                                                                                      T               AIGFDCB               CT
            BBCCDDEEFFGGHIIYR         AIIFT                                                                                                                                 UIV    UJ      QGT  AZIIIIHGFFEDDDDEFFHIA
       AHHIIIIIIIIIIAARDHIV            RZIIGT                                                                                                                              cIM    UIN     EIIIT   aZIIIIAAIIZIIIYAR
              RAZIIL  cIIN        RAFDB  aIIIGC                                                                                                                          UcIJ    UIIO   UHIIIIJ  F  ZIIIHIIP  R
         BDDEFFGIIIIPcIIJ  IHGFDC   RZIHFT ZIIIHFEDDCBB  BCC   C                                                                                                       BEIIIO    III  DHIIIV aIOUIO QIIIIIIHFEDB
      DFHIIIIIIIIIYIIIIIK  ZW AAIIHFT aIIIWBaZIIIIIIIAAAZIII   ZGB                                                                                                BDEFHIIIIV QGFcIIL HIIIA    QOIIN QIIIYAIIIIIIIHGGGFFE
BCEFGIIIIAAAAIIIIINaIIIIIP aIM  RAIIIWBaIIIIE RAZIII  CFIIIIWD  ZIGD      SW                                                                              CDEFGHP QIIIIIYA    ZIIIIL IIYV  CE QIIIO IIIIO    RRRRRRR
RRRRRR        aZIIW  ZIIIM  ZIW   RZIIIFBRAAAA   RAA EIIAAAAZIIT aIIHEB    ZIT                                                                        BDGIIIIIIK  SIIIYV CDFGT aIIIL AV  EHIV cIYV SIIIV
                ZIIT  AIIIT QIIIEB  ZIIIIIHGFFEDDC  SIIJ UDCB RAV  ZIIIGDB SIIF                                                                    BDFYAAARIIIIV UGIIIIHIIAIIIT aIIK   UIIIV SAR   cIA
                 ZIK    ZIIT AAAIIFB ZIIIIIIIIIIIIIGDIIIW AIIIGEDBCcIIIIIIHFcIIIFB                                                                 R  BDDEIIIIY  ZIIIIIIIT UIIK  QIIFFGIIIM       aV
                 SIK     aAIT         R          RRAZIIIIWBaZIIIIIIIYAAAAIIIIIIIIIWC                                                        BDEEEEFGHIIIIIIIIIV  IIIIN   SIIAR  FIIIIIIYAR
                  ZM        RAAGFFFEDDDDDDEFFHIWD ZEB aZIIIWTRAIIIYR    B  RRAAZIIIIWT                                                  CFGIIIIIIAAR  BCRAAAII   IIIJ   UYV   EIIIIIYAR
                  aV             RAAAIIIIIIIIIIIIL aZGD RAAAAV  R   CFT  AHFDB   RAAAZT                                                 CCBB        aAAIIIFEBR  UIIIV      DGIIYAAR
                                       RRRAAAAR  BDFIIIIGEDB    BCEGIIIWB  AIIIGDCB                                                  UC aZIIIIIHHHHHHHHIIIIIIW  QAAR      RRR
                                              CFGIIIIIAZIIIIIIIIIIIIIIIIIE  aIIIIIIIIHGFT                                            QIGC  RZIIIIIIIIIIIAAAAAR BCEGGFECB
                                              RRR        RRAIIYAAAAAAIIIIIW   ZIIIIIIIIIIWB                                        CGIIIIHGIIIIV D        aHHIIIIIIIIIIIIHGFF
                                                                      aIIIIO  QIIII    RaAIW                                       RRAZIIIIIIIV UIIT          RRAAAAAARRRR
                                                                       QIIIM  QIIIIWT      aA                                  UGIHY   RAAAAA  SIIIIWT
                                                                        IIII  QIIIIIIFC                                      BFIIIIGGGGGGGGO    R  ZIIE
                                                                         AIIL  AAAIIIIIIHGGGFFED                            EIIIAAAAAAAARR          aAIK
                                                                           aIT         RRRAAAAAIIGEB                      EAR                          A
                                                                             ZN                   RR                     a
                                                                              V
'@ -split "`r?`n")

# ~240 columns wide
$arts += ,(@'
                                      CB                                                                                                                                                                       B
                               B      RAHFD                                                                                                                                                   B                AHGEDC                   B
                  BBBCCDDEEFGHYA         AIIGC                                                                                                                                               cN     UT      UE   aZIIIHGFEDCCBB BBCCDEGHY
     CDDDEEFFGGHIIIIIIIIYAZIIV             ZIIWD                                                                                                                                           UIY     UIP      cIIT   aZIIIIIIIIIIIIIIIIYAR
        RRRAAAAAIIIIIYR UcIIO         DC    aIIIWD                                                                                                                                        EIIP    UIJ     UIIIIJ   T aIIIIWDcYRRAAAR
                 RIIIW UIIIM UDB       AIGDC  ZIIIHDB                                                                                                                                   UcIIM    UIIL   UcIIIYZIL QJ  QIIIIIIWB
         BDFGGHHIIIIIITQIIIO QIAZHGEDB   ZIIIF aIIIIIIGGFEEDCCDEFT   F                                                                                                                CFIIIY     cIIN CGIIIYV  ZK cIO QIIIIIIIIHGFECB
      CFHIIIIIIIIIIIAIIIIIIO  IT RAZIIHFB ZIIIHT AIIIIIIIYAAAAIIIW   aID                                                                                                         UEFHIIIIIYV aIGIIIIPSIIIIA     KUIIO cIIIYAAAZIIIIIIIIHHGG
BCEFGIIIIIAAAAZIIIIIOaZIIIIM  QIT   AZIIIE AIIIIFT RAIIIK  CFIIIIIFD  AIHE       SHT                                                                                    CDEFGHK  QIIIIIIAR    aIIIIIPSIIYR  CE  IIII  IIIIK      RRRRR
RRRRRRR         AIIIM  ZIIIIP aIIE    AIIIID RAAAA    RAA DIIAAAAIIIWC aZIIFC     ZIT                                                                                DGIIIIIIIM  SIIIIA  CDEGT aIIIIPSAR  DGIM SIIYV SIIIA
                 aIII   AIIIL  ZIIWD   aIIIIIHFFEDDCCB   SIIIT CB  RAAE  AIIIHEB  aIIE                                                                            CFIIAAAZIIII  UcIIIIFHIIIIII  aIIIP   UcIIY  cAR   cIYR
                  aIIL   aZIIT aZIIIIE  ZIIIIIIIIIIIIIIGD IIIW AIIGFDCB  UIIIIIIGFDcIIIEB                                                                       aARR  BCcIIIIN  IIIIIIIIJ  QIIW  aIIWCDEIIIY        QAR
                   ZIK     aIIF    RRAA  AAAAARRRRRRRAAZIIIIIIW aZIIIIIHHIIIIIIIIIIIIIIIIFB                                                                BB  BCDFGHIIIIIIIIP  IIIIIAAAAXFIIYV  cIIIIIIIIA
                   SIL       RAXECCBB           BCDE  UC RAZIIIIE aZIIIIIYAR   RAAAIIIIIIIIGT                                                         BCEGHIIIIIIAAAAAZIIIIIK  SIIIIN   BcYA   DIIIIIIIAR
                    QN           RAAZIIHHHGGGHHIIIIIIEBaHEB RZIIIID RAZYV      UDC   RRAZIIIIE                                                       aAAAAAAAAAR  DEFFED RAZL  SIIIJ    AR  BDHIIIIYAR
                                      RRAAZIIIIIIIIIYAA  ZIGD  RAAAV      DGHD  aZIGEC     RAAV                                                     UEEEDCCCBBBBBBRRAIIIIHFT   cIIIV      DGIYAARR
                                             RRRRR    DFHIIIIIHFDCBBBBCDFIIIIIWB  AIIIIGEDCBB                                                    SEB aAIIIIIIIIIIIIIIIIIIIIIE  AAR
                                                  BEGIIIIIYAAIIIIIIIIIIIIIIIIIIIE   ZIIIIIIIIIHGT                                                SIIFB  RZIIIIIIIIIIIAAAAAARR CDEGHFEDC
                                                  RRRR         RAAIIIAAAAAAIIIIIIW   ZIIIIIIIIIIIWT                                            BFIIIIIGGIIIIY  B         GGHIIIIIIIIIIIIIGFEET
                                                                  R         RZIIIIO  QIIIIL  RRRAAIGT                                          RAAIIIIIIIIIA  cIE          RRAAAAAAAAAAARRRR
                                                                              IIIIN  QIIIIIE       aZF                                      EGFFT  aAAAAAAV  QIIIWC
                                                                              QIIIJ  QIIIIIIWB                                            DIIIICDDDDDDDDD    AARZIIW
                                                                               AIIIN  ZIIIIIIIHEDCBCBB                                  UcIIIIIIIIIIIAARR        AIIIT
                                                                                 AIJ   RRRAAAAAIIIIIIIIHGDB                           BGYAAARRRRRR                 aZJ
                                                                                   ZW              RRRAAAAZHE                        FA
                                                                                    aL
                                                                                     R
'@ -split "`r?`n")

# The art is stored as plain ASCII letters, so this file works with any text encoding.
# They are turned back into block characters right before the banner is drawn.
$glyphFrom = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabc'
$glyphTo   = @(0x2580, 0x2581, 0x2582, 0x2583, 0x2584, 0x2585, 0x2586, 0x2587, 0x2588, 0x2589, 0x258A, 0x258B, 0x258C, 0x258D, 0x258E, 0x258F, 0x2590, 0x2594, 0x2595, 0x2596, 0x2597, 0x2598, 0x2599, 0x259A, 0x259B, 0x259C, 0x259D, 0x259E, 0x259F)

function ConvertFrom-ArtCode {
    param([string[]]$Lines)
    $result = @()
    foreach ($line in $Lines) {
        $chars = $line.ToCharArray()
        for ($i = 0; $i -lt $chars.Length; $i++) {
            $k = $glyphFrom.IndexOf($chars[$i])
            if ($k -ge 0) { $chars[$i] = [char]$glyphTo[$k] }
        }
        $result += (-join $chars)
    }
    return $result
}

function Show-BannerLoop {
    param(
        [string[]]$Lines,
        [double]$ColsPerSecond = 70,  # SPEED of the stripe, characters per second (lower = slower)
        [double]$FadeCols = 7,        # width of the smooth colour transition behind the stripe, in characters
        [double]$EdgeCols = 6,        # width of the bright edge on the stripe, 0 = off
        [double]$PauseSeconds = 0.3,  # pause between stripe passes, seconds
        [double]$NoiseSeconds = 0.25, # seconds of pure noise before the reveal starts (happens once)
        [int]$DelayMs = 30,           # frame time in milliseconds
        [hashtable]$Ctl               # used to report why the loop ended
    )
    $ErrorActionPreference = 'Stop'
    $Ctl.result = 'key'
    $Ctl.choice = $null
    $menu      = @($Ctl.menu)
    $menuCount = $menu.Count

    # base colours (RGB) and the closest classic-console colours
    $palRGB = @(
        @(235, 45, 45),     # red
        @(0, 235, 150),     # mint
        @(120, 185, 255),   # sky blue
        @(30, 200, 50),     # green
        @(0, 200, 220),     # cyan
        @(50, 100, 255),    # blue
        @(160, 70, 235),    # purple
        @(240, 70, 180)     # pink
    )
    $palCC = @(
        [System.ConsoleColor]::Red,
        [System.ConsoleColor]::DarkCyan,
        [System.ConsoleColor]::Gray,
        [System.ConsoleColor]::Green,
        [System.ConsoleColor]::Cyan,
        [System.ConsoleColor]::Blue,
        [System.ConsoleColor]::DarkMagenta,
        [System.ConsoleColor]::Magenta
    )
    $c0 = @(22, 198, 12)    # colour of the noise at the start

    $rnd      = New-Object System.Random
    $pool     = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789#$%&*+=-_/\|<>'.ToCharArray()
    $poolLen  = $pool.Length
    $esc      = [string][char]27
    $noiseEsc = $esc + "[38;2;22;198;12m"
    $resetEsc = $esc + "[0m"

    $w = 0
    foreach ($l in $Lines) { if ($l.Length -gt $w) { $w = $l.Length } }
    $padded = @()
    foreach ($l in $Lines) { $padded += $l.PadRight($w) }
    $h = $padded.Count

    $winW0 = [Console]::WindowWidth
    $winH0 = [Console]::WindowHeight

    # centred horizontally, at the top
    $pad = [int][Math]::Floor(($winW0 - $w) / 2)
    if ($pad -lt 0) { $pad = 0 }

    # for the noise: row characters and indexes of non-empty cells
    $rowChars = @()
    $nonSpace = @()
    for ($y = 0; $y -lt $h; $y++) {
        $ca = $padded[$y].ToCharArray()
        $idx = New-Object System.Collections.Generic.List[int]
        for ($x = 0; $x -lt $w; $x++) { if ($ca[$x] -ne [char]32) { $idx.Add($x) } }
        $rowChars += ,$ca
        $nonSpace += ,($idx.ToArray())
    }

    $useVT  = [bool]$env:WT_SESSION
    # length of one stripe lap in characters (banner width + pause); speed does not depend on art size
    $lap      = [Math]::Max($w + $PauseSeconds * $ColsPerSecond, $FadeCols + 1)
    $fadeW  = [Math]::Max($FadeCols, 0.001)
    $seq    = New-Object System.Collections.ArrayList   # random colour queue
    $noisy  = @($false) * $w
    $colEsc = @('') * $w
    $colCC  = @([System.ConsoleColor]::Green) * $w
    $segS   = New-Object System.Collections.Generic.List[int]
    $segL   = New-Object System.Collections.Generic.List[int]
    $segV   = New-Object System.Collections.ArrayList
    $sb     = New-Object System.Text.StringBuilder

    # reserve space so the window does not jump
    $reserve = $h + 1 + $menuCount
    for ($i = 0; $i -lt $reserve; $i++) { Write-Host "" }
    $top = [Console]::CursorTop - $reserve
    if ($top -lt 0) { $top = 0 }

    # menu under the banner (drawn once, the banner animation does not touch these rows)
    $menuW = 0
    foreach ($m in $menu) {
        $len = $m.Text.Length
        if ($m.Key) { $len += 4 }
        if ($m.Done) { $len += 13 }
        if ($len -gt $menuW) { $menuW = $len }
    }
    $menuPad = [int][Math]::Floor(($winW0 - $menuW) / 2)
    if ($menuPad -lt 0) { $menuPad = 0 }
    $menuTop = $top + $h + 1
    for ($i = 0; $i -lt $menuCount; $i++) {
        $m = $menu[$i]
        [Console]::SetCursorPosition($menuPad, $menuTop + $i)
        if ($m.Key) {
            [Console]::ForegroundColor = [System.ConsoleColor]::Cyan
            [Console]::Write('[' + $m.Key + ']')
            [Console]::ForegroundColor = [System.ConsoleColor]::White
            [Console]::Write(' ' + $m.Text)
            if ($m.Done) {
                [Console]::ForegroundColor = [System.ConsoleColor]::Green
                [Console]::Write('  (installed)')
            }
        }
        else {
            [Console]::ForegroundColor = [System.ConsoleColor]::DarkGray
            [Console]::Write($m.Text)
        }
    }
    [Console]::ResetColor()

    $cursorHidden = $false
    $running = $true
    $sw = [System.Diagnostics.Stopwatch]::StartNew()
    try {
        try { [Console]::CursorVisible = $false; $cursorHidden = $true } catch {}

        while ($running) {
            $frameStart = $sw.ElapsedMilliseconds
            # stripe position in characters is based on real time (speed does not depend on the PC or the window size)
            $pos = ($frameStart / 1000.0 - $NoiseSeconds) * $ColsPerSecond

            # window size changed - leave, the banner will be redrawn for the new size
            if ([Console]::WindowWidth -ne $winW0 -or [Console]::WindowHeight -ne $winH0) {
                $Ctl.result = 'resize'
                $running = $false
                continue
            }

            # extend the random colour queue (shuffled deck, no repeats in a row)
            $cMax = [int][Math]::Floor($pos / $lap)
            while ($seq.Count -le $cMax) {
                $bag = @(0..($palRGB.Count - 1) | Sort-Object { $rnd.Next() })
                if ($seq.Count -gt 0 -and $bag[0] -eq $seq[$seq.Count - 1]) {
                    $tmp = $bag[0]; $bag[0] = $bag[1]; $bag[1] = $tmp
                }
                foreach ($i in $bag) { [void]$seq.Add($i) }
            }

            # colour of every column in this frame
            $xN = $w    # first column that is still noise
            for ($x = 0; $x -lt $w; $x++) {
                $age = $pos - $x
                if ($age -lt 0) {
                    $noisy[$x]  = $true
                    $colEsc[$x] = $noiseEsc
                    $colCC[$x]  = [System.ConsoleColor]::Green
                    if ($xN -eq $w) { $xN = $x }
                }
                else {
                    $noisy[$x] = $false
                    $cyc = [int][Math]::Floor($age / $lap)
                    $a = $age - $cyc * $lap
                    if ($a -ge $fadeW) { $t = 1.0 } else { $t = $a / $fadeW }

                    $toIdx = $seq[$cyc]
                    $to = $palRGB[$toIdx]
                    if ($cyc -eq 0) {
                        $from = $c0
                        $fromCC = [System.ConsoleColor]::Green
                    }
                    else {
                        $fromIdx = $seq[$cyc - 1]
                        $from = $palRGB[$fromIdx]
                        $fromCC = $palCC[$fromIdx]
                    }

                    $r = $from[0] + ($to[0] - $from[0]) * $t
                    $g = $from[1] + ($to[1] - $from[1]) * $t
                    $b = $from[2] + ($to[2] - $from[2]) * $t

                    # bright edge on the stripe itself
                    if ($a -lt $EdgeCols) {
                        $e = 0.75 * (1 - $a / $EdgeCols)
                        $r = $r + (255 - $r) * $e
                        $g = $g + (255 - $g) * $e
                        $b = $b + (255 - $b) * $e
                    }

                    $colEsc[$x] = $esc + "[38;2;" + [int]$r + ";" + [int]$g + ";" + [int]$b + "m"

                    if ($a -lt $EdgeCols) { $colCC[$x] = [System.ConsoleColor]::White }
                    elseif ($t -lt 0.5) { $colCC[$x] = $fromCC }
                    else { $colCC[$x] = $palCC[$toIdx] }
                }
            }

            # split the revealed part into same-colour segments (makes a frame draw fast)
            if ($useVT) { $keyArr = $colEsc } else { $keyArr = $colCC }
            $segS.Clear(); $segL.Clear(); $segV.Clear()
            if ($xN -gt 0) {
                $runStart = 0
                $prevV = $keyArr[0]
                for ($x = 1; $x -le $xN; $x++) {
                    if ($x -eq $xN) { $isBreak = $true }
                    else { $isBreak = ($keyArr[$x] -ne $prevV) }
                    if ($isBreak) {
                        $segS.Add($runStart)
                        $segL.Add($x - $runStart)
                        [void]$segV.Add($prevV)
                        $runStart = $x
                        if ($x -lt $xN) { $prevV = $keyArr[$x] }
                    }
                }
            }
            $segCount = $segS.Count

            # draw the frame
            for ($y = 0; $y -lt $h; $y++) {
                $row = $padded[$y]
                [Console]::SetCursorPosition($pad, $top + $y)

                if ($xN -lt $w) {
                    # noise only on the art characters, only at the start
                    $tmp = $rowChars[$y].Clone()
                    foreach ($i in $nonSpace[$y]) {
                        if ($i -ge $xN) { $tmp[$i] = $pool[$rnd.Next($poolLen)] }
                    }
                }

                if ($useVT) {
                    [void]$sb.Clear()
                    for ($s = 0; $s -lt $segCount; $s++) {
                        [void]$sb.Append($segV[$s])
                        [void]$sb.Append($row.Substring($segS[$s], $segL[$s]))
                    }
                    if ($xN -lt $w) {
                        [void]$sb.Append($noiseEsc)
                        [void]$sb.Append($tmp, $xN, $w - $xN)
                    }
                    [void]$sb.Append($resetEsc)
                    [Console]::Write($sb.ToString())
                }
                else {
                    for ($s = 0; $s -lt $segCount; $s++) {
                        [Console]::ForegroundColor = $segV[$s]
                        [Console]::Write($row.Substring($segS[$s], $segL[$s]))
                    }
                    if ($xN -lt $w) {
                        [Console]::ForegroundColor = [System.ConsoleColor]::Green
                        [Console]::Write((-join $tmp[$xN..($w - 1)]))
                    }
                }
            }

            $spent = $sw.ElapsedMilliseconds - $frameStart
            if ($spent -lt $DelayMs) { Start-Sleep -Milliseconds ($DelayMs - $spent) }

            # any key - exit
            try {
                while ($running -and [Console]::KeyAvailable) {
                    $k = [Console]::ReadKey($true)
                    $kn = $k.Key.ToString()
                    $choice = $null
                    if ($kn -match '^(D|NumPad)(\d)$') { $choice = $Matches[2] }
                    elseif ($kn -eq 'Escape') { $choice = 'Q' }
                    elseif ($kn.Length -eq 1) { $choice = $kn }
                    if ($choice -and ($Ctl.valid -contains $choice)) {
                        $Ctl.choice = $choice
                        $running = $false
                    }
                }
            } catch {}
        }
        try { [Console]::SetCursorPosition(0, $top + $h + 1 + $menuCount) } catch {}
    }
    finally {
        [Console]::ResetColor()
        if ($cursorHidden) { try { [Console]::CursorVisible = $true } catch {} }
    }
}

# wait until the window size settles (matters when the window opens fullscreen)
function Wait-WindowStable {
    $lw = -1; $lh = -1
    for ($i = 0; $i -lt 25; $i++) {
        $cw = [Console]::WindowWidth
        $ch = [Console]::WindowHeight
        if ($cw -eq $lw -and $ch -eq $lh) { return }
        $lw = $cw; $lh = $ch
        Start-Sleep -Milliseconds 120
    }
}

# ---------------------------------------------------------------------------
# SETTINGS
# ---------------------------------------------------------------------------
# Set to $true to also run a deep scan of ALL local drives the first time a
# section is opened (can take minutes). Otherwise use the [S] key in a section.
$deepScanOnStart = $false

# Your own download place for tools that are NOT in winget (GitHub Releases).
# An item with  File = 'name.exe'  is downloaded from  $repoBase/name.exe
# (or put a full link into  Url = '...'  instead). Replace YOUR_USER / YOUR_REPO.
$repoBase = 'https://github.com/reiSSSe/bannerSetup/releases/download/tools'

# Portable tools (.zip or a portable .exe) are unpacked into a folder here.
$toolsDir = Join-Path $env:USERPROFILE 'Tools'

# One log file per run.
$logDir  = Join-Path $env:LOCALAPPDATA 'banner-installer\logs'
$logFile = Join-Path $logDir ('install-' + (Get-Date -Format 'yyyyMMdd-HHmmss') + '.log')

# ---------------------------------------------------------------------------
# ITEMS
#   Id     = winget package id            (installed with winget)
#   Url    = full download link           (downloaded, SHA256 checked)
#   File   = file name under $repoBase    (same, shorter)
#   Sha256 = expected hash of the download (strongly recommended)
#   Kind   = 'installer' (run it) or 'portable' (unpack/copy into $toolsDir)
#   Args   = silent switches for an installer, empty = normal installer window
#   Exe    = file name for the deep scan,  Reg = name in "Installed apps"
# Keys must be 1..9 inside one section.
# ---------------------------------------------------------------------------
$apps = @(
    @{ Key = '1'; Name = 'Discord'; Id = 'Discord.Discord'; Exe = 'Discord.exe'; Reg = 'Discord*'
       Paths = @("$env:LOCALAPPDATA\Discord\Update.exe") },
    @{ Key = '2'; Name = 'Steam'; Id = 'Valve.Steam'; Exe = 'steam.exe'; Reg = 'Steam'
       Paths = @("${env:ProgramFiles(x86)}\Steam\steam.exe", "$env:ProgramFiles\Steam\steam.exe") },
    @{ Key = '3'; Name = 'Google Chrome'; Id = 'Google.Chrome'; Exe = 'chrome.exe'; Reg = 'Google Chrome*'
       Paths = @("$env:ProgramFiles\Google\Chrome\Application\chrome.exe",
                 "${env:ProgramFiles(x86)}\Google\Chrome\Application\chrome.exe",
                 "$env:LOCALAPPDATA\Google\Chrome\Application\chrome.exe") },
    @{ Key = '4'; Name = 'Roblox Player'; Id = 'Roblox.Roblox'; Exe = 'RobloxPlayerBeta.exe'; Reg = 'Roblox Player*'
       Paths = @("$env:LOCALAPPDATA\Roblox\Versions\*\RobloxPlayerBeta.exe") },
    @{ Key = '5'; Name = 'Telegram'; Id = 'Telegram.TelegramDesktop'; Exe = 'Telegram.exe'; Reg = 'Telegram Desktop*'
       Paths = @("$env:APPDATA\Telegram Desktop\Telegram.exe",
                 "$env:LOCALAPPDATA\Programs\Telegram Desktop\Telegram.exe",
                 "$env:ProgramFiles\Telegram Desktop\Telegram.exe") },
    @{ Key = '6'; Name = 'WinRAR'; Id = 'RARLab.WinRAR'; Exe = 'WinRAR.exe'; Reg = 'WinRAR*'
       Paths = @("$env:ProgramFiles\WinRAR\WinRAR.exe", "${env:ProgramFiles(x86)}\WinRAR\WinRAR.exe") }
)

$utils = @(
    @{ Key = '1'; Name = 'System Informer (Process Hacker)'; Id = 'WinsiderSS.SystemInformer'
       Exe = 'SystemInformer.exe'; Reg = 'System Informer*'
       Paths = @("$env:ProgramFiles\SystemInformer\SystemInformer.exe") },
    # --- tools from your own repo: fill in File (or Url) and Sha256 ---
    @{ Key = '2'; Name = 'AnVir Task Manager'; File = 'Anvir.zip'; Url = ''
       Sha256 = 'F59DE4BF8C093C999BF40DA956F87C7914C5E84F0D8108CC46F4976311ED292D'; Kind = 'portable'; Args = ''
       Exe = 'Anvir.exe'; Reg = 'AnVir*'; Paths = @("$toolsDir\AnVir Task Manager\*") },
    @{ Key = '3'; Name = 'Simple Unlocker'; File = 'SU.zip'; Url = ''
       Sha256 = 'FFCF3C4074FDFC137939DF51B29C788A584871B54436A691B6C4BFB1E566BDEF'; Kind = 'portable'; Args = ''
       Exe = 'SU.exe'; Reg = ''; Paths = @("$toolsDir\Simple Unlocker\*") },
    @{ Key = '4'; Name = 'Recovery Kit'; File = 'RecoveryKit.zip'; Url = ''
       Sha256 = 'CC0050962B6E0D03201A44A789CC06AE0336A565EF4BA019034FC13618E49857'; Kind = 'portable'; Args = ''
       Exe = 'RecoveryKit.exe'; Reg = ''; Paths = @("$toolsDir\Recovery Kit\*") }
)

$sections = @{
    apps  = @{ Title = 'Apps';      Items = $apps }
    utils = @{ Title = 'Utilities'; Items = $utils }
}

$installed = @{}    # item name -> where it was found (text) or $true
$scanned   = @{}    # section -> $true after the first quick check
$cache     = @{ Reg = $null }

# ---------------------------------------------------------------------------
# helpers
# ---------------------------------------------------------------------------
function Write-Log {
    param([string]$Message)
    try {
        if (-not (Test-Path $logDir)) { [void](New-Item -ItemType Directory -Path $logDir -Force) }
        Add-Content -Path $logFile -Value ((Get-Date -Format 'yyyy-MM-dd HH:mm:ss') + '  ' + $Message) -Encoding UTF8
    }
    catch {}
}

function Wait-AnyKey {
    Write-Host ""
    Write-Host "Press any key to go back to the menu..." -ForegroundColor DarkGray
    try { [void][Console]::ReadKey($true) } catch {}
}

function Get-MenuText {
    param($App)
    $t = 'Install ' + $App.Name
    if (-not $App.Id -and -not $App.Url -and -not $App.File) { $t += ' (no download set)' }
    return $t
}

function Get-AppUrl {
    param($App)
    if ($App.Url) { return $App.Url }
    if ($App.File) { return ($repoBase.TrimEnd('/') + '/' + $App.File) }
    return ''
}

# names from "Installed apps" (works for any drive the app was installed to)
function Get-InstalledNames {
    if ($null -eq $cache.Reg) {
        $keys = @('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*',
                  'HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*',
                  'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*')
        $list = @()
        foreach ($k in $keys) {
            $list += @(Get-ItemProperty -Path $k -ErrorAction SilentlyContinue |
                       ForEach-Object { $_.DisplayName } | Where-Object { $_ })
        }
        $cache.Reg = $list
    }
    return $cache.Reg
}

# Quick check: usual paths, then the registry (any drive), then winget's own list.
# Returns text about where it was found, or $null.
function Test-AppInstalled {
    param($App)
    foreach ($path in $App.Paths) {
        if (-not $path) { continue }
        $hit = Get-Item -Path $path -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($hit) { return $hit.FullName }
    }
    if ($App.Reg) {
        foreach ($n in (Get-InstalledNames)) {
            if ($n -like $App.Reg) { return ('registry: ' + $n) }
        }
    }
    if ($haveWinget -and $App.Id) {
        $null = winget list --id $App.Id -e --accept-source-agreements 2>$null
        if ($LASTEXITCODE -eq 0) { return 'winget list' }
    }
    return $null
}

# Small compiled helper that looks for files by name (much faster than Get-ChildItem
# -Recurse). Folders without access are skipped. maxDepth 0 = no depth limit.
function Initialize-AppFinder {
    if ('AppFinder' -as [type]) { return }
    Add-Type -TypeDefinition @'
using System;
using System.Collections.Generic;
using System.IO;

public static class AppFinder
{
    public static Dictionary<string, string> Find(string root, string[] names, int maxDepth, bool skipAppData)
    {
        var wanted = new Dictionary<string, bool>(StringComparer.OrdinalIgnoreCase);
        foreach (string n in names) { wanted[n] = true; }
        var result = new Dictionary<string, string>(StringComparer.OrdinalIgnoreCase);
        var skipRoot = Path.Combine(root, "Windows");
        var stack = new Stack<KeyValuePair<string, int>>();
        stack.Push(new KeyValuePair<string, int>(root, 0));
        while (stack.Count > 0 && result.Count < wanted.Count)
        {
            var cur = stack.Pop();
            string dir = cur.Key;
            int depth = cur.Value;
            try
            {
                foreach (string f in Directory.GetFiles(dir))
                {
                    string name = Path.GetFileName(f);
                    if (wanted.ContainsKey(name) && !result.ContainsKey(name)) { result[name] = f; }
                }
            }
            catch { }
            if (maxDepth > 0 && depth >= maxDepth) { continue; }
            try
            {
                foreach (string d in Directory.GetDirectories(dir))
                {
                    try
                    {
                        if ((File.GetAttributes(d) & FileAttributes.ReparsePoint) != 0) { continue; }
                    }
                    catch { continue; }
                    string leaf = Path.GetFileName(d);
                    if (leaf == "$Recycle.Bin" || leaf == "System Volume Information") { continue; }
                    if (leaf == "node_modules") { continue; }
                    // Git / MSYS / Cygwin keep their own su.exe in a "usr" folder
                    if (string.Equals(leaf, "usr", StringComparison.OrdinalIgnoreCase)) { continue; }
                    if (skipAppData && string.Equals(leaf, "AppData", StringComparison.OrdinalIgnoreCase)) { continue; }
                    if (string.Equals(d, skipRoot, StringComparison.OrdinalIgnoreCase)) { continue; }
                    stack.Push(new KeyValuePair<string, int>(d, depth + 1));
                }
            }
            catch { }
        }
        return result;
    }
}
'@
}

# Shallow search for the exe files of the given items: Desktop, Downloads, Documents,
# the Tools folder, Program Files and the top levels of every local drive.
# Returns a hashtable  exe name -> full path.
function Find-ExeShallow {
    param($Items)
    Initialize-AppFinder
    $roots = @()
    $roots += @{ Path = [Environment]::GetFolderPath('Desktop');     Depth = 5 }
    $roots += @{ Path = (Join-Path $env:USERPROFILE 'Downloads');    Depth = 5 }
    $roots += @{ Path = [Environment]::GetFolderPath('MyDocuments'); Depth = 5 }
    $roots += @{ Path = $toolsDir;                                   Depth = 5 }
    $roots += @{ Path = $env:ProgramFiles;                           Depth = 4 }
    $roots += @{ Path = ${env:ProgramFiles(x86)};                    Depth = 4 }
    $drives = @([System.IO.DriveInfo]::GetDrives() | Where-Object { $_.DriveType -eq 'Fixed' -and $_.IsReady })
    foreach ($d in $drives) { $roots += @{ Path = $d.RootDirectory.FullName; Depth = 3 } }

    $result = @{}
    foreach ($r in $roots) {
        if (-not $r.Path -or -not (Test-Path -Path $r.Path)) { continue }
        $names = @($Items | Where-Object { -not $result.ContainsKey($_.Exe) } | ForEach-Object { $_.Exe })
        if ($names.Count -eq 0) { break }
        $f = [AppFinder]::Find($r.Path, [string[]]$names, $r.Depth, $true)
        foreach ($k in $f.Keys) { $result[$k] = $f[$k] }
    }
    return $result
}

# quick check of one section, with progress on screen and in the log
function Invoke-SectionScan {
    param([string]$Section)
    $items = @($sections[$Section].Items)
    Write-Host ""
    Write-Host ("Checking which " + $sections[$Section].Title + " are already installed...") -ForegroundColor DarkGray
    $pending = @()
    foreach ($a in $items) {
        Write-Host ("  " + $a.Name + " ... ") -NoNewline -ForegroundColor DarkGray
        $where = Test-AppInstalled $a
        if ($where) {
            $installed[$a.Name] = $where
            Write-Host "installed" -ForegroundColor Green
            Write-Log ('FOUND  ' + $a.Name + '  ' + $where)
        }
        else {
            Write-Host "-" -ForegroundColor DarkGray
            $pending += $a
        }
    }

    # second step: look for the exe files of the rest in the usual folders and on every drive
    $search = @($pending | Where-Object { $_.Exe })
    if ($search.Count -gt 0) {
        Write-Host ("Looking for " + (($search | ForEach-Object { $_.Exe }) -join ', ') + " in your folders and drives...") -ForegroundColor DarkGray
        $found = Find-ExeShallow $search
        foreach ($a in $search) {
            if ($found.ContainsKey($a.Exe)) {
                $installed[$a.Name] = $found[$a.Exe]
                Write-Host ("  " + $a.Name + " found: " + $found[$a.Exe]) -ForegroundColor Green
                Write-Log ('FOUND  ' + $a.Name + '  ' + $found[$a.Exe] + '  (folder search)')
            }
        }
    }
    foreach ($a in $pending) {
        if (-not $installed[$a.Name]) {
            Write-Host ("  " + $a.Name + ": not found") -ForegroundColor DarkGray
            Write-Log ('MISSING ' + $a.Name)
        }
    }

    if ($deepScanOnStart) {
        Invoke-DeepScan $items
        Wait-AnyKey
    }
}

# Deep scan: walks every local fixed drive completely and looks for the exe files of
# the items that were not found yet (only items with an Exe name).
function Invoke-DeepScan {
    param($Items)
    Write-Host ""
    Write-Host "=== Deep scan of all local drives ===" -ForegroundColor Cyan
    $todo = @($Items | Where-Object { $_.Exe -and -not $installed[$_.Name] })
    if ($todo.Count -eq 0) {
        Write-Host "Nothing left to look for in this section." -ForegroundColor Yellow
        return
    }
    Write-Log ('DEEPSCAN start: ' + (($todo | ForEach-Object { $_.Name }) -join ', '))
    Initialize-AppFinder
    $drives = @([System.IO.DriveInfo]::GetDrives() | Where-Object { $_.DriveType -eq 'Fixed' -and $_.IsReady })
    foreach ($d in $drives) {
        $names = @($todo | Where-Object { -not $installed[$_.Name] } | ForEach-Object { $_.Exe })
        if ($names.Count -eq 0) { break }
        Write-Host ("Scanning " + $d.Name + "  (looking for: " + ($names -join ', ') + ") ...") -ForegroundColor DarkGray
        $found = [AppFinder]::Find($d.RootDirectory.FullName, [string[]]$names, 0, $false)
        foreach ($a in $todo) {
            if ($found.ContainsKey($a.Exe)) {
                $installed[$a.Name] = $found[$a.Exe]
                Write-Host ($a.Name + " found: " + $found[$a.Exe]) -ForegroundColor Green
                Write-Log ('FOUND  ' + $a.Name + '  ' + $found[$a.Exe] + '  (deep scan)')
            }
        }
    }
    foreach ($a in $todo) {
        if (-not $installed[$a.Name]) {
            Write-Host ($a.Name + ": not found on any drive") -ForegroundColor Yellow
            Write-Log ('MISSING ' + $a.Name + '  (deep scan)')
        }
    }
}

# --- installing -------------------------------------------------------------
function Install-FromWinget {
    param($App)
    if (-not $haveWinget) {
        Write-Host "winget was not found. Install 'App Installer' from the Microsoft Store and try again." -ForegroundColor Red
        Write-Log ('FAIL   ' + $App.Name + '  winget not found')
        return
    }
    Write-Host ("=== Installing " + $App.Name + " (winget) ===") -ForegroundColor Cyan
    Write-Log ('START  ' + $App.Name + '  winget id ' + $App.Id)
    winget install --id $App.Id -e --silent --accept-package-agreements --accept-source-agreements | Tee-Object -Variable wingetOut
    $code = $LASTEXITCODE
    # 0 = ok, the two big negatives = already installed / no newer version
    if ($code -eq 0 -or $code -eq -1978335189 -or $code -eq -1978335135) {
        $installed[$App.Name] = $true
        Write-Host ($App.Name + ": done") -ForegroundColor Green
        Write-Log ('OK     ' + $App.Name + '  exit code ' + $code)
    }
    else {
        Write-Host ($App.Name + ": failed (winget exit code " + $code + ")") -ForegroundColor Red
        $tail = @($wingetOut | ForEach-Object { ("" + $_).Trim() } |
                  Where-Object { $_ -match '[A-Za-z0-9]{3,}' } | Select-Object -Last 6) -join ' | '
        Write-Log ('FAIL   ' + $App.Name + '  exit code ' + $code + '  ' + $tail)
    }
}

function Install-FromUrl {
    param($App)
    $url = Get-AppUrl $App
    if (-not $url) {
        Write-Host ($App.Name + ": no download is set. Fill in Url or File for this item in the script.") -ForegroundColor Yellow
        Write-Log ('SKIP   ' + $App.Name + '  no Url/File set')
        return
    }
    if ($url -match 'YOUR_USER') {
        Write-Host 'Set $repoBase at the top of the script to your own GitHub repo first.' -ForegroundColor Yellow
        Write-Log ('SKIP   ' + $App.Name + '  repoBase not set')
        return
    }
    Write-Host ("=== Installing " + $App.Name + " (download) ===") -ForegroundColor Cyan
    Write-Log ('START  ' + $App.Name + '  ' + $url)
    try {
        [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
        $ProgressPreference = 'SilentlyContinue'
        $tmp = Join-Path $env:TEMP 'banner-installer'
        if (-not (Test-Path $tmp)) { [void](New-Item -ItemType Directory -Path $tmp -Force) }
        $fileName = [System.IO.Path]::GetFileName(([Uri]$url).LocalPath)
        $dest = Join-Path $tmp $fileName

        Write-Host ("Downloading " + $url) -ForegroundColor DarkGray
        Invoke-WebRequest -Uri $url -OutFile $dest -UseBasicParsing

        $hash = (Get-FileHash -Path $dest -Algorithm SHA256).Hash
        Write-Log ('       sha256 ' + $hash)
        if ($App.Sha256) {
            if ($hash -ne $App.Sha256) {
                Remove-Item -Path $dest -Force -ErrorAction SilentlyContinue
                Write-Host "SHA256 does NOT match - the file was deleted and not started." -ForegroundColor Red
                Write-Log ('FAIL   ' + $App.Name + '  sha256 mismatch, expected ' + $App.Sha256)
                return
            }
            Write-Host "SHA256 matches." -ForegroundColor Green
        }
        else {
            Write-Host ("No SHA256 is set for this item, so the file can not be verified. Its SHA256: " + $hash) -ForegroundColor Yellow
            Write-Host "Press Y to install anyway, any other key to cancel." -ForegroundColor Yellow
            $k = [Console]::ReadKey($true)
            if ($k.Key -ne 'Y') {
                Write-Host "Cancelled." -ForegroundColor Yellow
                Write-Log ('SKIP   ' + $App.Name + '  cancelled (no sha256 to verify)')
                return
            }
        }

        $ext = [System.IO.Path]::GetExtension($dest).ToLower()
        if ($App.Kind -eq 'portable') {
            $target = Join-Path $toolsDir $App.Name
            [void](New-Item -ItemType Directory -Path $target -Force)
            if ($ext -eq '.zip') { Expand-Archive -Path $dest -DestinationPath $target -Force }
            else { Copy-Item -Path $dest -Destination $target -Force }
            $installed[$App.Name] = $target
            Write-Host ($App.Name + ": unpacked to " + $target) -ForegroundColor Green
            Write-Log ('OK     ' + $App.Name + '  unpacked to ' + $target)
        }
        else {
            if ($ext -eq '.msi') {
                $msiArgs = '/qn'
                if ($App.Args) { $msiArgs = $App.Args }
                $p = Start-Process -FilePath 'msiexec.exe' -ArgumentList ('/i "' + $dest + '" ' + $msiArgs) -Wait -PassThru
            }
            elseif ($App.Args) {
                $p = Start-Process -FilePath $dest -ArgumentList $App.Args -Wait -PassThru
            }
            else {
                $p = Start-Process -FilePath $dest -Wait -PassThru
            }
            if ($p.ExitCode -eq 0 -or $p.ExitCode -eq 3010) {
                $installed[$App.Name] = $true
                Write-Host ($App.Name + ": done") -ForegroundColor Green
                Write-Log ('OK     ' + $App.Name + '  installer exit code ' + $p.ExitCode)
            }
            else {
                Write-Host ($App.Name + ": installer exit code " + $p.ExitCode) -ForegroundColor Red
                Write-Log ('FAIL   ' + $App.Name + '  installer exit code ' + $p.ExitCode)
            }
        }
    }
    catch {
        Write-Host ($App.Name + ": failed - " + $_.Exception.Message) -ForegroundColor Red
        Write-Log ('FAIL   ' + $App.Name + '  ' + $_.Exception.Message)
    }
}

function Install-Item {
    param($App)
    Write-Host ""
    if ($installed[$App.Name]) {
        $note = ''
        if ($installed[$App.Name] -is [string]) { $note = ' (' + $installed[$App.Name] + ')' }
        Write-Host ($App.Name + " is already installed" + $note + " - skipping.") -ForegroundColor Yellow
        Write-Log ('SKIP   ' + $App.Name + '  already installed' + $note)
        return
    }
    if ($App.Id) { Install-FromWinget $App } else { Install-FromUrl $App }
}

function Open-LogFolder {
    try {
        if (-not (Test-Path $logDir)) { [void](New-Item -ItemType Directory -Path $logDir -Force) }
        Start-Process -FilePath 'explorer.exe' -ArgumentList ('"' + $logDir + '"')
    }
    catch {}
}

# ---------------------------------------------------------------------------
# main
# ---------------------------------------------------------------------------
try {
    $haveWinget = [bool](Get-Command winget -ErrorAction SilentlyContinue)
    Write-Log ('SESSION start  PowerShell ' + $PSVersionTable.PSVersion + '  winget: ' + $haveWinget)
    Write-Log ('       log file ' + $logFile)

    $screen = 'main'

    while ($true) {
        # first time a section is opened: quick check of what is already installed
        if ($screen -ne 'main' -and -not $scanned[$screen]) {
            Invoke-SectionScan $screen
            $scanned[$screen] = $true
        }

        Wait-WindowStable
        try { Clear-Host } catch {}

        # build the menu (rebuilt every time, so the "installed" marks stay up to date)
        $menu = @()
        if ($screen -eq 'main') {
            $menu += @{ Key = '';  Text = 'Main menu:';      Done = $false }
            $menu += @{ Key = '1'; Text = 'Apps';            Done = $false }
            $menu += @{ Key = '2'; Text = 'Utilities';       Done = $false }
            $menu += @{ Key = 'L'; Text = 'Open log folder'; Done = $false }
            $menu += @{ Key = 'Q'; Text = 'Quit';            Done = $false }
            $valid = @('1', '2', 'L', 'Q')
        }
        else {
            $items = @($sections[$screen].Items)
            $menu += @{ Key = ''; Text = ($sections[$screen].Title + ':'); Done = $false }
            foreach ($a in $items) {
                $menu += @{ Key = $a.Key; Text = (Get-MenuText $a); Done = [bool]$installed[$a.Name] }
            }
            $menu += @{ Key = 'S'; Text = 'Deep scan all drives (slow)'; Done = $false }
            $menu += @{ Key = 'A'; Text = 'Install everything here';     Done = $false }
            $menu += @{ Key = 'B'; Text = 'Back';                        Done = $false }
            $valid = @('S', 'A', 'B', 'Q') + @($items | ForEach-Object { $_.Key })
        }
        $ctl.menu  = $menu
        $ctl.valid = $valid

        # take the biggest art that fits the window (banner + gap + menu)
        $maxW = [Console]::WindowWidth - 2
        $maxH = [Console]::WindowHeight - 5 - ($menu.Count + 1)
        $banner = $arts[0]
        foreach ($cand in $arts) {
            $cw = 0
            foreach ($l in $cand) { if ($l.Length -gt $cw) { $cw = $l.Length } }
            if ($cw -le $maxW -and $cand.Count -le $maxH) { $banner = $cand }
        }

        $banner = ConvertFrom-ArtCode $banner

        if ($banner.Count -gt $maxH) {
            Write-Host "Window is too small - maximize it (F11) to see the whole menu." -ForegroundColor Yellow
        }
        else {
            Write-Host ""                   # top margin
        }
        Show-BannerLoop -Lines $banner -Ctl $ctl
        if ($ctl.result -eq 'resize') { continue }

        $choice = $ctl.choice
        if (-not $choice) { break }
        Write-Log ('MENU   ' + $screen + ' -> ' + $choice)

        if ($screen -eq 'main') {
            if ($choice -eq 'Q') { break }
            elseif ($choice -eq '1') { $screen = 'apps' }
            elseif ($choice -eq '2') { $screen = 'utils' }
            elseif ($choice -eq 'L') { Open-LogFolder }
            continue
        }

        # inside a section (Esc counts as Back)
        if ($choice -eq 'B' -or $choice -eq 'Q') { $screen = 'main'; continue }

        if ($choice -eq 'S') { Invoke-DeepScan $items }
        elseif ($choice -eq 'A') {
            foreach ($a in $items) { Install-Item $a }
        }
        else {
            foreach ($a in $items) { if ($a.Key -eq $choice) { Install-Item $a } }
        }

        Wait-AnyKey
    }
    Write-Host ""
    Write-Log 'SESSION end'
}
catch {
    Write-Host ""
    Write-Host "ERROR:" -ForegroundColor Red
    Write-Host ($_ | Out-String) -ForegroundColor Red
    Write-Log ('ERROR  ' + ($_ | Out-String))
}
finally {
    try { [Console]::ResetColor() } catch {}
    try { [Console]::OutputEncoding = $oldOutEnc } catch {}
    $OutputEncoding = $oldPsEnc
}
}
