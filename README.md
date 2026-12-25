# Radioamaterski ispit: vizualni vodič (9A)

[![License: CC BY 4.0](https://img.shields.io/badge/License-CC%20BY%204.0-lightgrey.svg)](https://creativecommons.org/licenses/by/4.0/)
[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25639855.svg)](https://doi.org/10.5281/zenodo.25639855)

Vizualni priručnik za pripremu hrvatskog radioamaterskog ispita (**P razred** i **A razred**) prema važećem **Pravilniku o amaterskim radijskim komunikacijama (NN 150/22)**, CEPT preporuci **T/R 61-02 (HAREC)** i **ERC Report 32**.

## Značajke priručnika
- **59 A4 stranica** po pravilu **1 tema = točno 1 stranica** (bez prelijevanja).
- **Čiste vektorske SVG sheme** s formulama postavljenima izravno uz komponente i numeriranim putem signala (*„prstom po signalu”*).
- **Dodatak A:** 100 službeno usklađenih ispitnih pitanja s odgovorima i objašnjenjima + simulacija ispita za P i A razred.
- **Dodatak B:** 16 referentnih A6 kartica spremnih za ispis i izrezivanje.

## Struktura projekta
- `Radioamaterski-ispit-vizualni-vodic-9A.pdf` — glavni vizualni priručnik (59 stranica)
- `Zbirka-sluzbenih-pitanja-P-i-A.pdf` — prateća zbirka svih 502 jedinstvena službena pitanja za P i A razred (uključujući A-tehnički dio) za samoprovjeru (ključ odgovora na kraju, 40 stranica)
- `Zbirka-sluzbenih-pitanja-P-i-A-RIJESENO.pdf` — riješeno izdanje zbirke za brzo učenje (svih 502 pitanja s označenim točnim odgovorima ✓, 41 stranica)
- `knjiga.typ` / `zbirka.typ` / `zbirka_rijeseno.typ` — glavne Typst datoteke
- `template.typ` — dizajnerski sustav (paleta boja, oznake razreda, okviri)
- `poglavlja/` — uvod, 7 poglavlja, Dodatak A (100 pitanja + simulacija) i Dodatak B (16 kartica)
- `slike/` i `slike_zbirka/` — vektorske SVG sheme i crteži za ispitna pitanja
- `fonts/` — ugrađeni fontovi (`Inter` i `JetBrains Mono`)

## Kako prevesti PDF lokalno
Potreban je [Typst](https://typst.app/):

```powershell
typst compile --font-path fonts knjiga.typ Radioamaterski-ispit-vizualni-vodic-9A.pdf
typst compile --font-path fonts zbirka.typ Zbirka-sluzbenih-pitanja-P-i-A.pdf
typst compile --font-path fonts zbirka_rijeseno.typ Zbirka-sluzbenih-pitanja-P-i-A-RIJESENO.pdf
```

## Licenca i citiranje
Ovaj priručnik objavljen je pod licencom **[Creative Commons Attribution 4.0 International (CC BY 4.0)](LICENSE)** — slobodno ga dijeli, ispisuj i prilagođavaj uz navođenje izvora.

**Autor i urednik:** Domagoj Zoričić  
**DOI:** [10.5281/zenodo.25639855](https://doi.org/10.5281/zenodo.25639855)

Metapodaci za citiranje nalaze se u datotekama `CITATION.cff` i `.zenodo.json`.

