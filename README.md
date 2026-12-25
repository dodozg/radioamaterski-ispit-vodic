# Radioamaterski ispit: vizualni vodič (9A)

Vizualni priručnik za pripremu hrvatskog radioamaterskog ispita (**P razred** i **A razred**) prema važećem **Pravilniku o amaterskim radijskim komunikacijama (NN 150/22)**, CEPT preporuci **T/R 61-02 (HAREC)** i **ERC Report 32**.

## Značajke priručnika
- **59 A4 stranica** po pravilu **1 tema = točno 1 stranica** (bez prelijevanja).
- **Čiste vektorske SVG sheme** s formulama postavljenima izravno uz komponente i numeriranim putem signala (*„prstom po signalu”*).
- **Dodatak A:** 100 službeno usklađenih ispitnih pitanja s odgovorima i objašnjenjima + simulacija ispita za P i A razred.
- **Dodatak B:** 16 referentnih A6 kartica spremnih za ispis i izrezivanje.

## Struktura projekta
- `knjiga.pdf` — gotov, preveden PDF priručnik (59 stranica)
- `knjiga.typ` — glavna Typst datoteka koja spaja sva poglavlja
- `template.typ` — dizajnerski sustav (paleta boja, oznake razreda, okviri)
- `poglavlja/` — uvod, 7 poglavlja, Dodatak A (pitanja) i Dodatak B (kartice)
- `slike/` — sve vektorske SVG sheme
- `fonts/` — ugrađeni fontovi (`Inter` i `JetBrains Mono`)

## Kako prevesti PDF lokalno
Potreban je [Typst](https://typst.app/):

```powershell
typst compile --font-path fonts knjiga.typ
```
