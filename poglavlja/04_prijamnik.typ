// poglavlja/04_prijamnik.typ — Poglavlje 4: Prijamnik — od antene do zvučnika (teme 4.1 – 4.5)
#import "../template.typ": *

// =========================================================================
// TEMA 4.1: SUPERHETERODINSKI PRIJAMNIK
// =========================================================================
#zaglavlje-teme(
  poglavlje: "Poglavlje 4 · Od antene do zvučnika",
  naslov: "Superheterodinski prijamnik: prstom po signalu",
  razred: "P + A",
  uvod: [
    Umjesto da pojačava svaku frekvenciju posebno, superheterodinski prijamnik *svaki* dolazni signal pretvara u jednu stalnu *međufrekvenciju (MF)*. Tako se filtri ugađaju samo jednom u tvornici, a prijamnik postiže vrhunsku osjetljivost i selektivnost na svim pojasevima.
  ]
)

#vizualni-okvir(naslov: "Stavi prst na antenu (1) i naglas objasni svaki sklop do zvučnika (7)")[
  #image("../slike/superhet_prijamnik.svg", width: 100%)
]

#v(8pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  [
    #set text(size: 9.2pt)
    *1. Antena:* hvata elektromagnetske valove i pretvara ih u slabe VF napone.\
    *2. Ulazni krug:* titrajni krug izdvaja željenu frekvenciju ($f_0$) i prigušuje ostale.\
    *3. Mješač + LO:* kombinira ulazni signal s lokalnim oscilatorom i stvara novu frekvenciju (MF).\
    *4. MF filtar i pojačalo:* usko filtrira i snažno pojačava stalnu međufrekvenciju.
  ],
  [
    #set text(size: 9.2pt)
    *5. Demodulator („detektor”):* izdvaja korisni govorni signal iz visokofrekvencijskog nosioca.\
    *6. NF pojačalo:* pojačava slabi govorni signal do snage dovoljne za pogon zvučnika.\
    *7. Zvučnik:* pretvara električne titraje u zvučne valove koje čujemo.
  ]
)

#v(8pt)

#okvir-primjer(naslov: "Račun na mješaču (sklop 3): kolika je međufrekvencija?")[
  Slušaš postaju na *$7","100 "MHz"$*, a lokalni oscilator radi na *$16","100 "MHz"$*. Što izlazi iz mješača?
  #v(3pt)
  - *Razlika:* $f_"MF" = f_"LO" - f_"ul" = 16","100 "MHz" - 7","100 "MHz" = bold(9","000 "MHz")$ *(prolazi kroz MF filtar)*
  - *Zbroj:* $16","100 "MHz" + 7","100 "MHz" = 23","200 "MHz"$ *(MF filtar ovaj signal odbacuje)*
]

#v(8pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  okvir-zapamti[
    Dva susjedna sklopa imaju dva različita računa: na *ulaznom krugu (2)* tražiš rezonanciju ($f_0$), a na *mješaču (3)* samo zbrajaš i oduzimaš frekvencije.
  ],
  okvir-zamka[
    U ispitnim pitanjima sklop 5 često se zove *„detektor”*. To je stariji naziv za *demodulator* — ne znači da sklop samo „otkriva” ima li signala, nego iz njega izdvaja govor ili ton.
  ]
)

#pagebreak()

// =========================================================================
// TEMA 4.2: MJEŠAČ I ZRCALNA FREKVENCIJA
// =========================================================================
#zaglavlje-teme(
  poglavlje: "Poglavlje 4 · Od antene do zvučnika",
  naslov: "Mješač i zrcalna frekvencija: neželjeni blizanac",
  razred: "A",
  uvod: [
    Budući da mješač stvara razliku $|f_"LO" - f_"ul"|$, postoje *dvije* različite ulazne frekvencije koje daju istu međufrekvenciju: željena postaja i njezina *zrcalna frekvencija ($f_"zrc"$)* — kao odraz u zrcalu s druge strane lokalnog oscilatora.
  ]
)

#vizualni-okvir(naslov: "Zašto obje frekvencije prolaze kroz isti MF filtar i kako potisnuti zrcalnu")[
  #image("../slike/mjesac_zrcalna.svg", width: 100%)
]

#v(8pt)

#okvir-primjer(naslov: "Izračunaj zrcalnu frekvenciju (tipično pitanje za A razred)")[
  Prijamnik sluša na *$f_"ul" = 14","200 "MHz"$*, a međufrekvencija je *$f_"MF" = 455 "kHz"$* ($0","455 "MHz"$). Lokalni oscilator je iznad ulazne frekvencije ($f_"LO" = f_"ul" + f_"MF"$). Kolika je zrcalna frekvencija?
  #v(3pt)
  $ f_"zrc" = f_"ul" + 2 dot f_"MF" = 14","200 + 2 dot 0","455 = 14","200 + 0","910 = bold(15","110 "MHz") $
]

#v(8pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  okvir-zapamti[
    Zrcalna frekvencija je uvijek udaljena od željene točno za *$2 dot f_"MF"$*. Zato moderni prijamnici koriste *visoku MF* (npr. $9 "MHz"$ ili $45 "MHz"$): zrcalna je tada daleko izvan pojasa i lako se odfiltrira.
  ],
  okvir-zamka[
    Ako je lokalni oscilator *ispod* ulazne frekvencije ($f_"LO" < f_"ul"$), onda se $2 dot f_"MF"$ *oduzima*: $f_"zrc" = f_"ul" - 2 dot f_"MF"$. Uvijek provjeri s koje strane je $f_"LO"$!
  ]
)

#pagebreak()

// =========================================================================
// TEMA 4.3: DEMODULATOR ZA AM, SSB I FM
// =========================================================================
#zaglavlje-teme(
  poglavlje: "Poglavlje 4 · Od antene do zvučnika",
  naslov: "Demodulator („detektor”): za AM, SSB i FM",
  razred: "P + A",
  uvod: [
    Kad je signal pojačan i usko filtriran na međufrekvenciji, treba iz njega izvući korisni govor ili Morseov ton. Svaka vrsta modulacije zahtijeva *svoj* demodulator — zato na prednjoj ploči postaje biraš način rada (*AM, LSB/USB, CW, FM*).
  ]
)

#vizualni-okvir(naslov: "Tri osnovna demodulatora i uloga BFO oscilatora i limitera")[
  #image("../slike/demodulatori.svg", width: 100%)
]

#v(8pt)

#okvir-primjer(naslov: "Zašto se CW signal na običnom AM prijamniku čuje samo kao tiho kuckanje?")[
  CW signal je samo čisti nosilac koji se uključuje i isključuje. Kad uđe u *produkt detektor*, lokalni *BFO oscilator* pomakne se za oko *$700 "Hz"$* od frekvencije MF signala.
  #v(3pt)
  Na izlazu nastaje razlika frekvencija: $f_"ton" = |f_"MF" - f_"BFO"| = bold(700 "Hz")$ — upravo onaj ugodan zvižduk Morseovih točkica i crtica koji čujemo u slušalicama!
]

#v(8pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  okvir-zapamti[
    *Diodni detektor* služi za AM, *produkt detektor + BFO* služi za CW i SSB, a *limiter + diskriminator* služi za FM prijam.
  ],
  okvir-zamka[
    Ako na SSB prijamniku slušaš govor s pogrešnim bočnim pojasom (npr. *LSB* umjesto *USB*), zvuk će biti nerazumljiv i „izvrnut” (kao da netko govori unatrag ili pod vodom).
  ]
)

#pagebreak()

// =========================================================================
// TEMA 4.4: OSJETLJIVOST, SELEKTIVNOST I DINAMIČKI RASPON
// =========================================================================
#zaglavlje-teme(
  poglavlje: "Poglavlje 4 · Od antene do zvučnika",
  naslov: "Osjetljivost, selektivnost i dinamički raspon",
  razred: "P + A",
  uvod: [
    Što razlikuje prosječan prijamnik od vrhunskog? Tri svojstva: može li čuti *vrlo slab* signal (osjetljivost), može li ga *odvojiti od jakog susjeda* (selektivnost) i može li podnijeti *jak lokalni signal bez gušenja* (dinamički raspon).
  ]
)

#vizualni-okvir(naslov: "Usporedba uskog i širokog filtra uz susjednu jaku postaju")[
  #image("../slike/selektivnost.svg", width: 100%)
]

#v(8pt)

#okvir-primjer(naslov: "Koji je prijamnik osjetljiviji: 0,15 µV ili 0,5 µV?")[
  Što je *manji* napon na ulazu dovoljan za čitljiv signal (npr. omjer signal/šum $10 "dB"$), to je prijamnik *osjetljiviji*!
  #v(3pt)
  Dakle, prijamnik od *$bold(0","15 mu"V")$* znatno je osjetljiviji od onoga s $0","5 mu"V"$ — čuje slabije postaje koje drugi prijamnik gubi u vlastitom šumu.
]

#v(8pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  okvir-zapamti[
    Na kratkom valu (osobito $80$ i $40 "m"$) vanjski atmosferski šum često je jači od šuma prijamnika — zato su *selektivnost* i *dinamički raspon* važniji od same osjetljivosti!
  ],
  okvir-zamka[
    Uključeno *pretpojačalo (PREAMP)* na prepunom KV pojasu ponekad *pogorša* prijam: pojača i smetnje i preoptereti mješač. Tada ga isključi ili uključi *prigušivač (ATT)*.
  ]
)

#pagebreak()

// =========================================================================
// TEMA 4.5: AGC I SQUELCH
// =========================================================================
#zaglavlje-teme(
  poglavlje: "Poglavlje 4 · Od antene do zvučnika",
  naslov: "AGC i squelch: ugodan i miran prijam",
  razred: "P + A",
  uvod: [
    U eteru jedna postaja jedva šapće, a sekundu kasnije susjedna „zagrmi” punom snagom. Bez automatskog upravljanja slušanje bi bilo zamorno i opasno za sluh. Zato prijamnik ima *AGC* (automatsku regulaciju pojačanja) i *squelch* (prigušivač šuma).
  ]
)

#vizualni-okvir(naslov: "Kako AGC ujednačuje glasnoću, a squelch gasi prazan šum na FM-u")[
  #image("../slike/agc_squelch.svg", width: 100%)
]

#v(8pt)

#okvir-primjer(naslov: "Koji gumb okrećeš u ove tri situacije?")[
  1. *Na FM repetitoru te živcira stalno šištanje kad nitko ne govori:* polako okreći *SQUELCH (SQL)* dok šum ne utihne.
  2. *Slušaš slab DX signal na $40 "m"$ koji nestaje i vraća se (feding):* ostavi *AGC* na *SLOW* kako bi glasnoća ostala ujednačena.
  3. *Slušaš brzu CW telegrafiju:* prebaci *AGC* na *FAST* kako jaka postaja ne bi na trenutak „oglušila” prijamnik za slabiju.
]

#v(8pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  okvir-zapamti[
    *S-metar* pokazuje jačinu primljenog signala: svaki jedan *S-stupanj* odgovara razlici od *$6 "dB"$* (dvostruko veći napon, četiri puta veća snaga). Iznad S9 čita se u decibelima (npr. S9 + 20 dB).
  ],
  okvir-zamka[
    Kod slabih signala na VHF/UHF FM-u uvijek povremeno pritisni tipku *MONI* (ili spusti squelch na nulu) — *squelch* može potpuno sakriti slabu postaju koja te zove!
  ]
)
