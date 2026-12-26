// poglavlja/00_uvod.typ
#import "../template.typ": *

// --- STRANICA 1: NASLOVNICA ---
#naslovnica(
  naslov: [Radioamaterski ispit:\ vizualni vodič],
  podnaslov: [Od prvog strujnog kruga do prve radioveze — sheme, formule, službena ispitna pitanja i pravila rada objašnjeni tako da ih možeš naglas ponoviti.]
)

// --- STRANICA 2: KAZALO SADRŽAJA ---
#zaglavlje-teme(
  poglavlje: "Sadržaj priručnika",
  naslov: "Kazalo poglavlja i brz pregled gradiva",
  razred: "P + A",
  uvod: [
    Priručnik prati službeni *Obvezni dio ispitnog programa* (CEPT T/R 61-02 za A razred i ERC Report 32 za P razred) te *Pravilnik o amaterskim radijskim komunikacijama (NN 150/22)*. Svaka tema zauzima točno jednu A4 stranicu.
  ]
)

#table(
  columns: (20%, 66%, 14%),
  inset: 6.5pt,
  stroke: 0.5pt + c-border,
  fill: (_, y) => if y == 0 { c-tekst } else if calc.odd(y) { c-bg } else { white },
  text(fill: white, weight: "bold")[Poglavlje],
  text(fill: white, weight: "bold")[Teme unutar poglavlja],
  text(fill: white, weight: "bold")[Str.],

  [*Uvod*], [Kazalo, Kako učiti (3 staze), Karta jedne radioveze, P vs. A razred (NN 150/22)], [*2 – 5*],
  [*Poglavlje 1*], [*Struja bez tajni:* Napon/struja/otpor, Ohmov zakon, Snaga, Serijski i paralelni spoj, DC/AC sinusoida, Izvori napajanja i baterije], [*6 – 11*],
  [*Poglavlje 2*], [*Komponente:* Kondenzator, Zavojnica i transformator, Reaktancija (A), Dioda, Tranzistor, Titrajni krug, Filtri, Elektronska cijev (A)], [*12 – 19*],
  [*Poglavlje 3*], [*Modulacija i odašiljač:* Decibeli (A), CW/SSB/AM/FM, CW/FM TX, SSB TX (A), Harmonici, Digitalni rad, PLL/DDS (A), Osnove DSP-a (A)], [*20 – 27*],
  [*Poglavlje 4*], [*Prijamnik:* Superheterodin (1→7), Mješač i zrcalna frekvencija (A), Demodulatori, Osjetljivost/selektivnost, AGC i squelch], [*28 – 32*],
  [*Poglavlje 5*], [*Antene i širenje valova:* Valna duljina, Poluvalni dipol, GP i Yagi, Napojni vodovi i balun, SWR i ATU, Polarizacija, Ionosfera, Repetitori], [*33 – 40*],
  [*Poglavlje 6*], [*Mjerenja, smetnje i sigurnost:* Instrumenti, TVI/BCI po redu, Električna sigurnost, Munja i uzemljenje, RF zračenje, Rad na terenu], [*41 – 46*],
  [*Poglavlje 7*], [*Propisi i prva veza:* ITU/CEPT/HAKOM/HRS, Bandplan i snage, 9A pozivne oznake, Fonetska abeceda, RST i Q-kodovi, Tijek QSO-a, Log/UTC/MAYDAY], [*47 – 53*],
  [*Dodatak A*], [*Službena provjera znanja:* 100 ispitnih pitanja s objašnjenjima + simulacija ispita (P i A razred) prema službenim ispitnim pitanjima], [*54 – 59*],
  [*Dodatak B*], [*Kartice za radiopostaju:* 16 referentnih kartica u točnom A6 formatu (105 × 148 mm) — ispiši na 100 % bez smanjivanja i izreži], [#context if je-tisak.get() [*61 – 64*] else [*60 – 63*]],
)

#v(5pt)

#okvir-zapamti[
  *Službeni ispit u RH (HRS / HAKOM 2026.):* tri cjeline — *(a) Tehnički sadržaj*, *(b) Propisi* i *(c) Operativna pravila*. *P razred:* 60 pitanja (20+20+20), 3×30 min, prolaz *≥ 60% iz svakog područja*, *besplatno (0 €)*. *A razred:* 80 pitanja (40+20+20), 45+30+30 min, prolaz *≥ 70% iz svakog područja*, naknada *30 €* (popravni *11 €*; −30% za HRVI i osobe s invaliditetom). Maloljetnici (< 18 g.) prilažu odobrenje roditelja; kod pada ponovno se rješavaju sva tri područja (najranije nakon 2 mj.).
]

#v(6pt)
#block(width: 100%, fill: c-bg, stroke: 0.5pt + c-border, radius: 4pt, inset: (x: 8pt, y: 5pt))[
  #set text(size: 7.5pt, fill: c-muted)
  *Impresum:* Autor i urednik: *Domagoj Zoričić* (u suradnji s Google Antigravity / Gemini) · Izdanje *v2.1.1* (2026./2027.) · Priprema i prijelom: Typst + SVG · Izvori: Pravilnik NN 150/22, HRS, HAKOM · Licenca: *CC BY 4.0* · DOI: `10.5281/zenodo.25639855`.
]

#pagebreak()

// --- STRANICA 3: KAKO KORISTITI OVU KNJIGU ---
#zaglavlje-teme(
  poglavlje: "Uvod · Brzi početak",
  naslov: "Kako učiti iz ove knjige (i uštedjeti tjedne)",
  razred: "P + A",
  uvod: [
    Ova knjiga nije suhoparna skripta koju čitaš od korica do korica dok ti se ne pomiješaju sve formule. Svaka tema stane na *jednu stranicu*, a svaka formula stoji izravno uz dio na crtežu na koji se odnosi.
  ]
)

#kartica-profil(
  boja: c-p,
  oznaka: "Staza 1 · Potpuni početnik",
  naslov: "Učiš za P razred bez predznanja iz elektrotehnike",
  opis: [Kreni redom od *Poglavlja 1 (Struja bez tajni)*. Preskoči stranice koje u gornjem desnom kutu imaju samo narančastu oznaku *RAZRED A*. Kad na shemi prijamnika uspiješ prstom proći od antene do zvučnika i naglas reći što radi svaki sklop, spreman si za ispit.]
)
#v(8pt)
#kartica-profil(
  boja: c-a,
  oznaka: "Staza 2 · Nadogradnja",
  naslov: "Već imaš P razred i pripremaš A razred",
  opis: [Pravila rada i osnove već poznaješ. Na sljedećoj stranici usporedi razlike u snagama i pojasevima, a zatim se fokusiraj na stranice s oznakom *RAZRED A*: reaktanciju, decibele, mješač i zrcalnu frekvenciju, SSB odašiljač te posebne snage pojaseva.]
)
#v(8pt)
#kartica-profil(
  boja: c-ok,
  oznaka: "Staza 3 · Tehnička struka",
  naslov: "Dolaziš iz elektronike, IT-a ili energetike",
  opis: [Ohmov zakon i komponente bit će ti brzo ponavljanje. Najviše vremena posveti *Poglavlju 5 (Antene i širenje valova)*, *Poglavlju 7 (Propisi, bandplan i Q-kodovi)* te *Dodatku A (100 službenih pitanja)* — upravo tu kandidati iz struke najčešće gube bodove.]
)

#v(14pt)

#okvir-zapamti[
  *Pravilo boja kroz cijelu knjigu:* #text(fill: c-p, weight: "bold")[Plava] označava P razred i put glavnog signala. #text(fill: c-a, weight: "bold")[Narančasta] označava A razred, lokalne oscilatore i formule. #text(fill: c-ok, weight: "bold")[Zelena] označava riješene primjere i čujni govor (NF). #text(fill: c-warn, weight: "bold")[Crvena] upozorava na sigurnost i česte ispitne zamke.
]

#pagebreak()

// --- STRANICA 4: KARTA JEDNE RADIOVEZE ---
#zaglavlje-teme(
  poglavlje: "Uvod · Velika slika",
  naslov: "Karta jedne radioveze: od mikrofona do zvučnika",
  razred: "P + A",
  uvod: [
    Prije nego što zaroniš u formule i komponente, pogledaj cijelo putovanje radijskog signala na jednoj karti. Svaki sklop na crtežu odgovara točno jednom poglavlju ove knjige — kad god učiš novu temu, vrati se ovamo i vidi gdje se uklapa!
  ]
)

#vizualni-okvir(naslov: "Cijeli put signala od Operatora A kroz prostor do Operatora B")[
  #image("../slike/karta_radioveze.svg", width: 100%)
]

#v(8pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  okvir-zapamti[
    *Zašto ova karta štedi vrijeme:* radioamaterska tehnika nije skup nepovezanih definicija. *Odašiljač* utiskuje tvoj glas na visokofrekvencijski nosilac, *antena* ga pretvara u elektromagnetski val, a *prijamnik* na drugoj strani svijeta radi točno obrnuto!
  ],
  okvir-zamka[
    Veza je uspješna tek kad rade *sve karike lanca*: savršen odašiljač ne vrijedi bez usklađene antene (nizak SWR), dobrog širenja valova i poštovanja pravila rada u eteru!
  ]
)

#pagebreak()

// --- STRANICA 5: P RAZRED VS. A RAZRED ---
#zaglavlje-teme(
  poglavlje: "Uvod · Propisi u Hrvatskoj",
  naslov: "P razred i A razred na jednom mjestu",
  razred: "P + A",
  uvod: [
    U Republici Hrvatskoj radioamaterski rad uređuje *Pravilnik o amaterskim radijskim komunikacijama (NN 150/22)*. Postoje dva operatorska razreda: početni *P razred* (ERC Report 32) i puni *A razred* (CEPT HAREC, T/R 61-02).
  ]
)

#vizualni-okvir(naslov: "Maksimalna dopuštena izlazna snaga (PEP)")[
  #grid(
    columns: (1fr, 1fr),
    gutter: 20pt,
    align: left,
    [
      #znacka("P") #h(6pt) #text(size: 16pt, weight: "bold", fill: c-p)[100 W]
      #v(4pt)
      #rect(width: 28%, height: 12pt, fill: c-p, radius: 3pt)
      #v(4pt)
      #text(size: 8.8pt, fill: c-muted)[Dovoljno za rad s cijelom Europom i svijetom na kratkom valu te sve lokalne repetitore.]
    ],
    [
      #znacka("A") #h(6pt) #text(size: 16pt, weight: "bold", fill: c-a)[1500 W]
      #v(4pt)
      #rect(width: 100%, height: 12pt, fill: c-a, radius: 3pt)
      #v(4pt)
      #text(size: 8.8pt, fill: c-muted)[Puna snaga za zahtjevne DX veze, natjecanja i rad odbijanjem od Mjeseca (EME).]
    ]
  )
]

#v(10pt)

#table(
  columns: (28%, 36%, 36%),
  inset: 7.5pt,
  stroke: 0.6pt + c-border,
  fill: (_, y) => if y == 0 { c-tekst } else if calc.odd(y) { c-bg } else { white },
  text(fill: white, weight: "bold")[Kriterij],
  text(fill: rgb("#93C5FD"), weight: "bold")[P razred (Početni)],
  text(fill: rgb("#FCD34D"), weight: "bold")[A razred (CEPT HAREC)],

  [*Najveća snaga*], [Do *100 W* PEP (na većini pojaseva)], [Do *1500 W* PEP (uz iznimke po pojasevima)],
  [*Međunarodni program*], [Usklađen s *ERC Report 32*], [Usklađen s *CEPT T/R 61-02* (HAREC)],
  [*Rad u inozemstvu*], [CEPT Novice (*ECC/REC/(05)06*)], [*Puna CEPT dozvola* (*T/R 61-01*)],
  [*Frekvencijski pojasevi*], [80, 40, *dio 20 m* (14,04–14,15 i 14,28–14,35 MHz), 15, 10 m, 2 m, 70 cm te 23 cm i viši mikrovalovi], [*Svi* dodijeljeni pojasevi (uklj. 2200 m, 630 m, 160 m, 60 m, 30 m, WARC, 6 m, 4 m i mikrovalove)],
  [*Samogradnja uređaja*], [Dopuštena uz uvjerenje HRS-a o tehničkoj sukladnosti (NN 150/22)], [Dopuštena uz uvjerenje HRS-a o tehničkoj sukladnosti (i prilagodba uređaja)],
  [*Ispit, prag i naknada*], [60 pit. (3×30 min) · *≥ 60%* po cjelini · *0 €* (ponovni nakon 2 mj.)], [80 pit. (45+30+30 min) · *≥ 70%* po cjelini · *30 €* (popravni 11 €, nakon 2 mj.)],
)

#v(8pt)

#okvir-zamka[
  Maksimalna snaga od *100 W* (P) ili *1500 W* (A) *ne vrijedi* na svakom pojasu! Za A razred (NN 150/22) vrijede iznimke: *2200 m i 630 m (1 W EIRP)*, *60 m (15 W EIRP)*, *30 m (250 W, bez fonije)*, *6 m (500 W na 50–50,5 MHz; 100 W iznad)*, *4 m (10 W)* i *≥ 2,3 GHz (150 W)*.
]
