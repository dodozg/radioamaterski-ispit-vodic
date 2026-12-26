# Radioamaterski ispit: vizualni vodič (9A)

[![License: CC BY 4.0](https://img.shields.io/badge/License-CC%20BY%204.0-lightgrey.svg)](https://creativecommons.org/licenses/by/4.0/)
[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25639855.svg)](https://doi.org/10.5281/zenodo.25639855)

Vizualni priručnik za pripremu hrvatskog radioamaterskog ispita (**P razred** i **A razred**) prema važećem **Pravilniku o amaterskim radijskim komunikacijama (NN 150/22)**, CEPT preporuci **T/R 61-02 (HAREC)**, **ERC Report 32** i službenim odlukama **HAKOM-a / HRS-a (2026.)**.

## Značajke priručnika (v2.1.1)
- **63 A4 stranice** po pravilu **1 tema = točno 1 stranica** (bez prelijevanja), s bočnim jezičcima poglavlja (*thumb tabs*) za brzo listanje.
- **Čiste vektorske SVG sheme** s formulama postavljenima izravno uz komponente i numeriranim putem signala (*„prstom po signalu”*), uključujući *Kartu jedne radioveze*, *Elektronsku cijev i Pi-član (A)*, *PLL i DDS sintezu (A)* te *Osnove DSP-a i Nyquistov teorem (A)*.
- **Dodatak A:** 100 službeno usklađenih ispitnih pitanja s odgovorima i objašnjenjima + simulacija ispita za P i A razred.
- **Dodatak B:** 16 referentnih kartica u **točnom A6 formatu (105 × 148 mm)** na stranicama bez margina (ispiši na 100 % bez smanjivanja i izreži).

## Struktura projekta
- `Radioamaterski-ispit-vizualni-vodic-9A.pdf` — glavni vizualni priručnik za ekran i jednostrani ispis (63 stranice)
- `Radioamaterski-ispit-vizualni-vodic-9A-TISAK.pdf` — izdanje za **obostrani tisak i uvez** sa zrcalnim marginama (`inside: 20 mm`, `outside: 13 mm`), vanjskim bočnim jezičcima i praznom str. 60 prije A6 kartica (64 stranice)
- `Zbirka-sluzbenih-pitanja-P-i-A.pdf` — prateća zbirka svih 502 jedinstvena službena pitanja za P i A razred (65 crteža) za samoprovjeru (ključ odgovora na kraju, 42 stranice)
- `Zbirka-sluzbenih-pitanja-P-i-A-RIJESENO.pdf` — riješeno izdanje zbirke za brzo učenje (svih 502 pitanja s označenim točnim odgovorima ✓, 43 stranice)
- `knjiga.typ` / `knjiga_tisak.typ` / `zbirka.typ` / `zbirka_rijeseno.typ` — glavne Typst datoteke
- `template.typ` — dizajnerski sustav (paleta boja, oznake razreda, bočni jezičci, okviri)
- `poglavlja/` — uvod, 7 poglavlja, Dodatak A (100 pitanja + simulacija) i Dodatak B (16 A6 kartica)
- `slike/` i `slike_zbirka/` — vektorske SVG sheme i crteži za ispitna pitanja
- `fonts/` — ugrađeni fontovi (`Inter` i `JetBrains Mono`)

## Kako prevesti PDF lokalno
Potreban je [Typst](https://typst.app/):

```powershell
typst compile --font-path fonts knjiga.typ Radioamaterski-ispit-vizualni-vodic-9A.pdf
typst compile --font-path fonts knjiga_tisak.typ Radioamaterski-ispit-vizualni-vodic-9A-TISAK.pdf
typst compile --font-path fonts zbirka.typ Zbirka-sluzbenih-pitanja-P-i-A.pdf
typst compile --font-path fonts zbirka_rijeseno.typ Zbirka-sluzbenih-pitanja-P-i-A-RIJESENO.pdf
```

## Licenca, autorska prava i citiranje
Radi potpune pravne jasnoće, licenciranje je podijeljeno na dva dijela:

1. **Vizualni vodič (`Radioamaterski-ispit-vizualni-vodic-9A.pdf`, `poglavlja/`, `slike/`, `template.typ`):** sav autorski tekst, vektorske SVG sheme, grafički dizajn i A6 kartice objavljeni su pod licencom **[Creative Commons Attribution 4.0 International (CC BY 4.0)](LICENSE)** — slobodno ih dijeli, ispisuj i prilagođavaj uz navođenje autora.
2. **Zbirke ispitnih pitanja (`Zbirka-sluzbenih-pitanja-P-i-A*.pdf`, `zbirka*.typ`, `slike_zbirka/`):** temelje se na javno dostupnim službenim ispitnim pitanjima **Hrvatskog radioamaterskog saveza (HRS)** i propisima **HAKOM-a** (*Pravilnik NN 150/22*). Licenca **CC BY 4.0** odnosi se isključivo na prijelom, grafički dizajn, organizaciju, tehničke ispravke i uredničke napomene te **ne prisvaja autorska prava** na izvorna službena ispitna pitanja HRS-a.

**Autor i urednik:** Domagoj Zoričić *(u suradnji s Google Antigravity / Gemini)*  
**DOI:** [10.5281/zenodo.25639855](https://doi.org/10.5281/zenodo.25639855)

Metapodaci za citiranje nalaze se u datotekama `CITATION.cff` i `.zenodo.json`.
