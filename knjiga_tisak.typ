// knjiga_tisak.typ — Izdanje za obostrani tisak i uvez (zrcalne margine: inside 22 mm, outside 16 mm)
#import "template.typ": *
#show: doc => postavi-dokument(doc, tisak: true)

// Uvodni dio (Naslovnica + Kazalo + Kako učiti + Karta radioveze + P i A razred)
#include "poglavlja/00_uvod.typ"
#pagebreak()

// Poglavlje 1: Struja bez tajni (teme 1.1 – 1.6)
#include "poglavlja/01_struja.typ"
#pagebreak()

// Poglavlje 2: Komponente koje oblikuju signal (teme 2.1 – 2.8)
#include "poglavlja/02_komponente.typ"
#pagebreak()

// Poglavlje 3: Modulacija i odašiljač (teme 3.1 – 3.8)
#include "poglavlja/03_odasiljac.typ"
#pagebreak()

// Poglavlje 4: Prijamnik — od antene do zvučnika (teme 4.1 – 4.5)
#include "poglavlja/04_prijamnik.typ"
#pagebreak()

// Poglavlje 5: Antene, napojni vodovi i širenje valova (teme 5.1 – 5.8)
#include "poglavlja/05_antene.typ"
#pagebreak()

// Poglavlje 6: Mjerenja, smetnje (EMC) i sigurnost (teme 6.1 – 6.6)
#include "poglavlja/06_mjerenja_sigurnost.typ"
#pagebreak()

// Poglavlje 7: Propisi, pravila rada i prva radioveza (teme 7.1 – 7.7)
#include "poglavlja/07_propisi_rad.typ"
#pagebreak()

// Dodatak A: Službena provjera znanja (100 pitanja + simulacija ispita)
#include "poglavlja/08_dodatak_pitanja.typ"
#pagebreak()

// Prazna stranica (str. 60) da izrezivanje A6 kartica (str. 61+) ne ošteti Simulaciju ispita (str. 59)
#thumb-tab.update(none)
#v(1fr)
#align(center)[
  #text(size: 9pt, fill: c-muted, style: "italic")[
    Ova je stranica namjerno ostavljena praznom kako biste bez oštećenja simulacije ispita\
    mogli izrezati referentne A6 kartice na sljedećim listovima.
  ]
]
#v(1fr)
#pagebreak()

// Dodatak B: Kartice za radiopostaju (16 A6 kartica, 105 × 148 mm)
#include "poglavlja/09_dodatak_kartice.typ"
