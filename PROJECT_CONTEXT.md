# Radioamaterski ispit: vizualni vodič (Hrvatska, 9A)

## Pravila projekta
- **Jezik:** Standardni hrvatski jezik (ijekavica, bez srbizama i suvišnih anglicizama). Stručni nazivi: prijamnik, odašiljač, titrajni krug, napojni vod, mješač, međufrekvencija.
- **Propisi:** Usklađeno s Pravilnikom o amaterskim radijskim komunikacijama (NN 150/22). P razred: 100 W; A razred: 1500 W.
- **Pedagoško pravilo:** 1 tema = točno 1 A4 stranica (`#pagebreak()` nakon svake teme). Formula uvijek stoji izravno na SVG shemi uz komponentu na koju se odnosi.
- **Dizajn (`template.typ`):**
  - Koristi postojeće funkcije: `zaglavlje-teme`, `vizualni-okvir`, `okvir-primjer`, `okvir-zapamti`, `okvir-zamka`.
  - Paleta boja u SVG-ovima mora odgovarati `template.typ`: tamni antracit `#0F172A`, P-razred/signal `#0B5394`, A-razred/formule `#D97706`, primjeri/NF `#15803D`, zamke/upozorenja `#B91C1C`.
  - Sve sheme su čisti SVG (`slike/*.svg`), bez bitmap slika.

## Trenutačni status izrade (DOVRŠENO I VIZUALNO PROVJERENO — 59 STRANICA)
- [x] `fonts/` (`Inter-Regular.ttf` i `JetBrainsMono-Regular.ttf` — kompilacija bez ijednog upozorenja)
- [x] `poglavlja/00_uvod.typ` (4 str.: Naslovnica, Kazalo sadržaja, Kako učiti, P vs. A razred)
- [x] `poglavlja/01_struja.typ` (6 str.: teme 1.1 – 1.6)
- [x] `poglavlja/02_komponente.typ` (7 str.: teme 2.1 – 2.7 + varikap, ZE/ZB/ZC, fazni pomak 90°)
- [x] `poglavlja/03_odasiljac.typ` (6 str.: teme 3.1 – 3.6 + PLL, η, indeks modulacije, RTTY/SSTV/Packet)
- [x] `poglavlja/04_prijamnik.typ` (5 str.: teme 4.1 – 4.5)
- [x] `poglavlja/05_antene.typ` (8 str.: teme 5.1 – 5.8 + MUF, službeni 2 m kanali V40/V16/RV48/RV60)
- [x] `poglavlja/06_mjerenja_sigurnost.typ` (6 str.: teme 6.1 – 6.6)
- [x] `poglavlja/07_propisi_rad.typ` (7 str.: teme 7.1 – 7.7 + ITU S25, Rez. 640, SWL 9A RS, QTH JN75XT, pravila dnevnika, posebne snage, svi službeni Q-kodovi i kratice)
- [x] `poglavlja/08_dodatak_pitanja.typ` (6 str.: 100 službenih ispitnih pitanja + Simulacija ispita za P i A razred)
- [x] `poglavlja/09_dodatak_kartice.typ` (4 str.: 16 referentnih A6 kartica za ispis)

## Naredba za kompilaciju
```powershell
typst compile --font-path fonts knjiga.typ Radioamaterski-ispit-vizualni-vodic-9A.pdf
```
