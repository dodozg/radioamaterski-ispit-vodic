// knjiga.typ — Glavna datoteka: Radioamaterski ispit: vizualni vodič
#import "template.typ": *
#show: postavi-dokument

// Uvodni dio (Naslovnica + Kako učiti + P i A razred)
#include "poglavlja/00_uvod.typ"
#pagebreak()

// Poglavlje 1: Struja bez tajni (teme 1.1 – 1.6)
#include "poglavlja/01_struja.typ"
#pagebreak()

// Poglavlje 2: Komponente koje oblikuju signal (teme 2.1 – 2.7)
#include "poglavlja/02_komponente.typ"
#pagebreak()

// Poglavlje 3: Modulacija i odašiljač (teme 3.1 – 3.6)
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

// Dodatak A: Zbirka za provjeru znanja (70 pitanja s objašnjenjima)
#include "poglavlja/08_dodatak_pitanja.typ"
#pagebreak()

// Dodatak B: Kartice za radiopostaju (12 kartica za ispis)
#include "poglavlja/09_dodatak_kartice.typ"
