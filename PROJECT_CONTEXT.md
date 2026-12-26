# Radioamaterski ispit: vizualni vodič (Hrvatska, 9A)

## Pravila projekta
- **Jezik:** Standardni hrvatski jezik (ijekavica, bez srbizama i suvišnih anglicizama). Stručni nazivi: prijamnik, odašiljač, titrajni krug, napojni vod, mješač, međufrekvencija.
- **Propisi:** Usklađeno s Pravilnikom o amaterskim radijskim komunikacijama (NN 150/22). P razred: 100 W; A razred: 1500 W.
- **Pedagoško pravilo:** 1 tema = točno 1 A4 stranica (`#pagebreak()` nakon svake teme). Formula uvijek stoji izravno na SVG shemi uz komponentu na koju se odnosi.
- **Dizajn (`template.typ`):**
  - Koristi postojeće funkcije: `zaglavlje-teme`, `vizualni-okvir`, `okvir-primjer`, `okvir-zapamti`, `okvir-zamka`.
  - Paleta boja u SVG-ovima mora odgovarati `template.typ`: tamni antracit `#0F172A`, P-razred/signal `#0B5394`, A-razred/formule `#D97706`, primjeri/NF `#15803D`, zamke/upozorenja `#B91C1C`.
  - Sve sheme su čisti SVG (`slike/*.svg`), bez bitmap slika.

## Trenutačni status izrade (IZDANJE v2.1.0 — SPREMNO ZA TISAK I EKRAN)
- [x] `fonts/` (`Inter-Regular.ttf` i `JetBrainsMono-Regular.ttf` — 0 upozorenja)
- [x] `Radioamaterski-ispit-vizualni-vodic-9A.pdf` (**63 str.**, 1 tema = 1 stranica, neutralni bočni jezičci, prave A6 kartice 105×148 mm)
- [x] `Radioamaterski-ispit-vizualni-vodic-9A-TISAK.pdf` (**64 str.**, zrcalne margine za dvostrani tisak i uvez + prazna str. 60 prije A6 kartica)
- [x] `Zbirka-sluzbenih-pitanja-P-i-A.pdf` (**43 str.**, 502 jedinstvena službena pitanja, 65 crteža, ključ na kraju)
- [x] `Zbirka-sluzbenih-pitanja-P-i-A-RIJESENO.pdf` (**43 str.**, 502 riješena pitanja s označenim odgovorima ✓)
- [x] `poglavlja/00_uvod.typ` (5 str.: Naslovnica, Kazalo, Kako učiti, Karta radioveze, P vs. A razred)
- [x] `poglavlja/01_struja.typ` (6 str.: teme 1.1 – 1.6)
- [x] `poglavlja/02_komponente.typ` (8 str.: teme 2.1 – 2.8, uklj. Elektronska cijev)
- [x] `poglavlja/03_odasiljac.typ` (8 str.: teme 3.1 – 3.8, uklj. PLL/DDS i DSP)
- [x] `poglavlja/04_prijamnik.typ` (5 str.: teme 4.1 – 4.5)
- [x] `poglavlja/05_antene.typ` (8 str.: teme 5.1 – 5.8)
- [x] `poglavlja/06_mjerenja_sigurnost.typ` (6 str.: teme 6.1 – 6.6)
- [x] `poglavlja/07_propisi_rad.typ` (7 str.: teme 7.1 – 7.7)
- [x] `poglavlja/08_dodatak_pitanja.typ` (6 str.: 100 službenih pitanja + Simulacija ispita)
- [x] `poglavlja/09_dodatak_kartice.typ` (4 str.: 16 pravih A6 kartica 105×148 mm)

## Naredbe za kompilaciju
```powershell
typst compile --font-path fonts knjiga.typ Radioamaterski-ispit-vizualni-vodic-9A.pdf
typst compile --font-path fonts knjiga_tisak.typ Radioamaterski-ispit-vizualni-vodic-9A-TISAK.pdf
typst compile --font-path fonts zbirka.typ Zbirka-sluzbenih-pitanja-P-i-A.pdf
typst compile --font-path fonts zbirka_rijeseno.typ Zbirka-sluzbenih-pitanja-P-i-A-RIJESENO.pdf
```
