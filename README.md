# Avventura 1 (fantasy) – Recomp

![Avventura 1 (fantasy) Recomp](docs/cover.png)

Il gioco per Commodore 64 *Avventura 1 (fantasy)* di A. Castellari ricompilato come **app nativa per PC**
(Windows e Linux). Comprende l'**Espansione**, una mod originale del progetto in stile C64, e gli strumenti
di reverse engineering usati per realizzarla.

**Nessun dato del gioco originale è incluso o distribuito.** Ogni utente fornisce la propria copia `.tap`.
Gli strumenti ricavano tutto in `build/` e `dati/`, che sono esclusi dal versionamento. Il repository contiene
solo codice e annotazioni nostri.

## Giocare

Scarica l'ultima versione dalle [Release](https://github.com/SirL0LL0/Avventura1_C64_Recomp/releases):

| Sistema | Pacchetto |
|---------|-----------|
| Windows 10/11 a 64 bit | `Avventura1-Recomp-<versione>-win64.zip` |
| Linux x86-64 (Ubuntu 22.04, Debian 12, Mint 21, Fedora 35 o più recenti) | `Avventura1-Recomp-<versione>-linux-x86_64.tar.gz` |

1. Estrai l'archivio dove vuoi, anche su una chiavetta USB.
2. Avvia `avventura1.exe` (su Linux `./avventura1`).
3. Clicca **FORNISCI COPIA (.TAP)** oppure trascina il file `.tap` sulla finestra.
4. Parte con l'**Espansione**; con **VERSIONE** puoi scegliere l'Originale.
5. Clicca **GIOCA**.

Nessuna installazione e nessuna libreria aggiuntiva: un solo eseguibile con SDL3 statica, più la cartella `mods`.

## L'Espansione

Una mod che amplia il gioco **seguendo le regole che il gioco già usa** (tiri di dado, duelli, mischie).
È scritta in BASIC C64 (`mods/espansione/*.bas`), compilata in P-code e agganciata alle righe del
programma originale, che resta invariato.

**Grafica e suono**
- Pannello laterale con l'illustrazione di ogni scena: oltre 50 immagini 128×128 con la tavolozza del C64 e
  personaggi a mezzobusto, generate da codice (`tools/art`).
- Scheda del personaggio sempre visibile, con arma e armatura e i loro bonus. Le armi magiche sono in giallo,
  quelle benedette evidenziate in bianco.
- Icone cliccabili per **Filtro magico (F1)** e **Pane elfico (F3)**.
- Due SID emulati: colonna sonora di cinque brani tranquilli generati, che si ricompongono a ogni giro;
  fanfara per le vittorie e tema della morte.

**Nuove terre e missioni**
- In taverna l'opzione 6 propone ogni volta, a sorte, una delle nuove avventure: **Kho**, **Kebir**, la **scorta del pellegrino**, le **Montagne del Tuono** o la **Palude dei Non Morti** (la Carovana resta l'opzione 3, il salvataggio la 9).
- **Per mare**: paghi il passaggio o ti arruoli nella ciurma; con la ciurma scegli una manovra navale
  (virare, balista, speronare) decisa dal tiro di dado.
- **Tempio di LYSS** a Kho: riti della dea e tre missioni della sacerdotessa. C'è anche il Guaritore.
- **Kebir**: Arena dei campioni, Mercato delle spezie e tre imprese del Sultano.
- La missione segreta del **Barone Gudrund** contro il **Conte Movas**.
- **Montagne del Tuono**: il Passo dei Grifoni, il Troll delle nevi e i congegni di **Delfo**, il vecchio
  saggio: chi completa i suoi incarichi riceve la **miscela al 2000%** e viaggia al doppio della velocità.
- **Palude dei Non Morti**: la strega Malva e mostri che si battono solo con l'oggetto giusto (una mazza,
  un arco, la Lanterna lunare).

**Mostri, armi e regole**
- Mostri nuovi: Spettri, Idra, Basilisco, Mummie, Scorpione gigante, Djinn, strega del Lago. Alcuni lanciano
  maledizioni che tolgono Forza e Destrezza.
- Fino a quattro armi, una per tipo (lama, mazza, arco, asta), scudi e rinforzi; mazze e archi si possono
  incantare. Armaiolo e spade magiche con nome (Lama di Fiamma, Spada del Vento,
  Spada dei Re). L'arma benedetta respinge le maledizioni.

**Comodità**
- Elenchi dei salvataggi scorrevoli nel launcher e nel nastro in gioco.
- I salvataggi dell'Espansione sono compatibili con quelli dell'originale.

Dettagli e stato in [docs/ESPANSIONE.md](docs/ESPANSIONE.md).

## Reverse engineering

Requisiti: Python 3 e Node.js, senza dipendenze esterne.

```powershell
python -I tools\build.py "originali\avventura-1-(fantasy)-versione-commerciale.tap"
```

Il comando produce in `build/`:

| File | Contenuto |
|------|-----------|
| `extract/` | file estratti dal nastro (Kernal e Turbo Tape, checksum verificati) |
| `avventura1.prg` | immagine di memoria dopo il boot (de-offuscata) |
| `avventura1.asm` | disassemblato annotato del runtime e dei dati (sintassi 64tass) |
| `rebuilt.prg` | riassemblato da `avventura1.asm`, **verificato identico byte per byte** |
| `pcode.txt` | listato del programma BASIC compilato, con i nomi originali delle variabili |

### Risultati dell'analisi

* **Nastro**: boot Kernal → schermata → turbo loader a `$C9E8` → programma in Turbo Tape (`$0801-$80F4`).
  Sul nastro i byte sono offuscati con −1.
* **Non è assembly scritto a mano**: è un **programma BASIC compilato in P-code**, con un runtime
  di circa 3,7 KB che usa la ROM BASIC.
* Il P-code (circa 25 KB) si decodifica **al 100%**. Contiene 120 variabili con i nomi originali
  (`TK`, `BT`, `P$`, `NP$`, …), 3 array, 48 voci `DATA` (nomi dei mostri), 905 stringhe di testo,
  237 `GOSUB` e 224 `GOTO`.
* Il gioco salva e carica il personaggio su un file (`OPEN`/`PRINT#`).

Dettagli in [docs/PCODE.md](docs/PCODE.md).

## Struttura

```
tools/
  tap.py          decodifica TAP: Kernal ROM e Turbo Tape 64
  make_image.py   replica la sequenza di boot (de-offuscamento +1, entry $0B41)
  opcodes.py      tabella opcode 6502
  disasm.py       disassembler ricorsivo guidato dal file annotazioni
  asm6502.py      mini-assembler (sottoinsieme 64tass) per il controllo del round-trip
  pcode.py        decodificatore del P-code
  explore.py      traccia veloce del codice raggiungibile (esplorazione)
  build.py        pipeline completa
  avv.js          decompilatore e ricompilatore P-code, compilatore delle mod
  selftest.js     test del motore JS
  checklen.js     controlla che i testi delle mod stiano nei 39 caratteri
  gen_font.js     genera il font C64 per l'app nativa
  art/            generatore delle illustrazioni del pannello e della copertina (cover.js)
  linux/          compilazione per Linux in Docker (Ubuntu 22.04)
annotations/
  avventura1.ann  etichette, commenti e regioni (solo metadati nostri)
native/           app C++17 + SDL3: VM del P-code, schermo, launcher, pannello, due SID, musica
mods/espansione/  sorgenti BASIC dell'Espansione (compilati in mods/espansione.avm)
docs/
  PCODE.md        specifica del formato P-code e mappa di memoria
  ESPANSIONE.md   studio del gioco e stato dell'Espansione
```

## Stato del lavoro

| Parte | Stato |
|-------|-------|
| Estrazione TAP, disassemblato annotato del runtime | fatto, round-trip byte-identico |
| Decompilatore P-code → BASIC (`node tools/avv.js decompile`) | fatto |
| Ricompilatore BASIC → P-code/PRG (`node tools/avv.js compile`) | fatto, `verify` identico byte per byte |
| Motore JS (interprete BASIC + schermo C64), test con `node tools/selftest.js` | funzionante |
| App nativa `native/` (C++17 + SDL3 statica): VM del P-code originale, schermo, launcher, salvataggi | fatto |
| Sistema di mod: modulo P-code separato, agganci alle righe originali, registri per musica e immagini | fatto |
| Espansione: pannello, illustrazioni, musica, nuove terre, missioni, mostri, armi | beta (0.2.0) |
| Versione Linux x86-64 | fatto |

## Compilare

Windows, con clang, CMake e SDL3 statica (`<toolchain>` è la cartella della toolchain):

```powershell
$env:PATH="<toolchain>\bin;$env:PATH"
node tools\gen_font.js
node tools\art\build.js
node tools\avv.js mod "originali\avventura-1-(fantasy)-versione-commerciale.tap" mods\espansione mods\espansione.avm
cmake -S native -B build\native -G "MinGW Makefiles" -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_PREFIX_PATH="<toolchain>\deps"
cmake --build build\native -j 8
.\build\native\vmtest.exe "originali\avventura-1-(fantasy)-versione-commerciale.tap" SPACE 2 1
```

Linux: `tools/linux/build-linux.sh` compila in un container Docker Ubuntu 22.04 con SDL3 statica, così
l'eseguibile funziona con glibc 2.34 o più recente.

### Versione portable

L'app scrive tutto nella cartella `dati\` accanto a `avventura1.exe`:

| File | Contenuto |
|------|-----------|
| `dati\config.ini` | opzioni |
| `dati\gioco.bin` | dati ricavati dalla tua copia `.tap` (non distribuire) |
| `dati\saves\*.sav` | avventure salvate sul nastro virtuale |

Basta copiare la cartella per spostare il gioco con i salvataggi. Al primo avvio vengono importati i dati
di una versione precedente da `%APPDATA%\Avventura1Recomp`. Se la cartella non è scrivibile, per esempio
dentro Programmi, l'app usa `%APPDATA%` e lo segnala nel launcher.

## Note legali

Il gioco è un'opera commerciale protetta da copyright. Questo progetto contiene solo strumenti
originali e metadati descrittivi; l'Espansione contiene solo codice e grafica nuovi e funziona unicamente
con la copia originale. File generati come `build/*.asm`, `build/pcode.txt` o `dati\gioco.bin` contengono
dati derivati dall'originale e **non vanno distribuiti**.
