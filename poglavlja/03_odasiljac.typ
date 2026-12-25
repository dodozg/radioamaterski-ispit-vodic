// poglavlja/03_odasiljac.typ — Poglavlje 3: Modulacija i odašiljač (teme 3.1 – 3.6)
#import "../template.typ": *

// =========================================================================
// TEMA 3.1: DECIBELI BEZ STRAHA
// =========================================================================
#zaglavlje-teme(
  poglavlje: "Poglavlje 3 · Modulacija i odašiljač",
  naslov: "Decibeli bez straha: stube snage i napona",
  razred: "A",
  uvod: [
    U radiotehnici često uspoređujemo goleme razlike — od mikrovolta na anteni do kilovata iz pojačala. *Decibel (dB)* pretvara množenje i dijeljenje u jednostavno *zbrajanje i oduzimanje*. Za ispit ti ne treba znanstveni kalkulator: dovoljno je zapamtiti četiri stube.
  ]
)

#vizualni-okvir(naslov: "Stube snage (+3, +6, +10, +20 dB) i formule za snagu i napon")[
  #image("../slike/decibeli.svg", width: 100%)
]

#v(8pt)

#okvir-primjer(naslov: "Izračun u glavi: koliko snage stiže do antene?")[
  Odašiljač daje *$100 "W"$*. Pojačalo doda *$+10 "dB"$*, a koaksijalni kabel izgubi *$-3 "dB"$*. Kolika snaga stiže u antenu?
  #v(3pt)
  1. *Zbroji decibele:* $+10 "dB" - 3 "dB" = +7 "dB"$ *(ili radi korak po korak!)*
  2. *Korak po korak:* $100 "W"$ uz $+10 "dB"$ ($10times$) daje $1000 "W"$; zatim kabel uz $-3 "dB"$ ($div 2$) prepolovi snagu → *$bold(500 "W")$*.
]

#v(8pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  okvir-zapamti[
    Zapamti razliku: za *snagu* ($P$) je *$+3 "dB" = 2times$*, a za *napon* ($U$) ili struju ($I$) je *$+6 "dB" = 2times$* (jer snaga raste s kvadratom napona).
  ],
  okvir-zamka[
    Decibel (dB) je *omjer*, ne apsolutna snaga! Kad vidiš *dBm*, referenca je $1 "mW"$ ($0 "dBm" = 1 "mW"$, $+30 "dBm" = 1 "W"$). Kad vidiš *dBW*, referenca je $1 "W"$.
  ]
)

#pagebreak()

// =========================================================================
// TEMA 3.2: CW, AM, SSB I FM NA SPEKTRU
// =========================================================================
#zaglavlje-teme(
  poglavlje: "Poglavlje 3 · Modulacija i odašiljač",
  naslov: "CW, SSB, AM i FM na spektru frekvencija",
  razred: "P + A",
  uvod: [
    Da bismo glas ili tekst poslali radiovalom, moramo ih „utisnuti” na *nosilac* (visokofrekvencijski signal). Taj postupak zove se *modulacija*. Različite vrste emisija zauzimaju različitu *širinu pojasa ($B$)* i različito iskorištavaju snagu odašiljača.
  ]
)

#vizualni-okvir(naslov: "Usporedba zauzete širine pojasa i ITU oznaka emisija")[
  #image("../slike/modulacije_spektar.svg", width: 100%)
]

#v(8pt)

#okvir-primjer(naslov: "Koliko CW veza stane u širinu jednog SSB kanala?")[
  Jedan SSB kanal (J3E) zauzima oko *$2","5 "kHz"$* ($2500 "Hz"$). Ako jedna telegrafska CW veza (A1A) zauzima *$500 "Hz"$*, koliko CW postaja stane u isti prostor?
  #v(3pt)
  $ (2500 "Hz") / (500 "Hz") = bold(5 "CW veza") $
  #v(2pt)
  *Pravilo na KV pojasu:* do $10 "MHz"$ (pojasevi $160, 80, 40 "m"$) u pravilu se koristi donji bočni pojas (*LSB*), a iznad $10 "MHz"$ ($20, 15, 10 "m"$) gornji bočni pojas (*USB*).
]

#v(8pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  okvir-zapamti[
    Redoslijed od najužeg do najšireg signala: *CW* ($approx 100$–$500 "Hz"$) → *SSB* ($approx 2","7 "kHz"$) → *AM* ($approx 6 "kHz"$) → *NFM* ($approx 12","5$–$16 "kHz"$).
  ],
  okvir-zamka[
    U *AM* modulaciji (A3E) nosilac sam troši oko *dvije trećine* snage, a ne nosi nikakvu informaciju. *SSB* (J3E) uklanja nosilac i jedan bočni pojas — sva snaga ide u korisni govor!
  ]
)

#pagebreak()

// =========================================================================
// TEMA 3.3: BLOK-SHEMA CW I FM ODAŠILJAČA
// =========================================================================
#zaglavlje-teme(
  poglavlje: "Poglavlje 3 · Modulacija i odašiljač",
  naslov: "Blok-shema CW i FM odašiljača: prstom po signalu",
  razred: "P + A",
  uvod: [
    Iako se razlikuju po tome što CW šalje Morseove znakove, a FM govor, oba odašiljača imaju gotovo istu strukturu. Kreni prstom od oscilatora (1) do antene (5) i provjeri ulogu svakog sklopa — posebno *odvojnog stupnja* i *izlaznog niskopropusnog filtra*.
  ]
)

#vizualni-okvir(naslov: "Put signala kroz CW (A1A) i FM (F3E) odašiljač")[
  #image("../slike/odasiljac_cw_fm.svg", width: 100%)
]

#v(8pt)

#okvir-primjer(naslov: "Račun na umnoživaču frekvencije (sklop 3)")[
  FM odašiljač ima oscilator na *$12","0 "MHz"$* s početnom devijacijom *$Delta f_"ul" = 0","4 "kHz"$*. Signal prolazi kroz umnoživač frekvencije s faktorom *$n = 12$* ($2 times 2 times 3$). Što izlazi prema izlaznom pojačalu?
  #v(3pt)
  - *Izlazna frekvencija:* $f_"iz" = 12 dot 12","0 "MHz" = bold(144","0 "MHz")$ *(pojas 2 m)*
  - *Izlazna devijacija:* $Delta f_"iz" = 12 dot 0","4 "kHz" = bold(4","8 "kHz")$ *(umnožava se jednako kao i frekvencija!)*
]

#v(8pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  okvir-zapamti[
    *Odvojni stupanj (buffer)* štiti oscilator od promjene frekvencije. Suvremene postaje umjesto običnog oscilatora koriste *PLL (fazno zatvorenu petlju)* ili *DDS*, a *djelotvornost* izlaznog pojačala je $eta = (P_"iz" / P_"ul") dot 100%$.
  ],
  okvir-zamka[
    Nikad ne preskači *niskopropusni filtar (LPF)* na izlazu odašiljača! Izlazno pojačalo u *klasi C* ima veliku učinkovitost, ali nužno stvara jake harmonike koje LPF mora ukloniti.
  ]
)

#pagebreak()

// =========================================================================
// TEMA 3.4: BLOK-SHEMA SSB ODAŠILJAČA (RAZRED A)
// =========================================================================
#zaglavlje-teme(
  poglavlje: "Poglavlje 3 · Modulacija i odašiljač",
  naslov: "Blok-shema SSB odašiljača (filtarska metoda)",
  razred: "A",
  uvod: [
    Stvaranje čistog *SSB* signala složenije je od CW-a ili FM-a jer moramo *ukloniti i nosilac i jedan bočni pojas*, a zatim signal preseliti na željenu radnu frekvenciju bez promjene njegove širine pojasa. Najčešći način je *filtarska metoda* prikazana ispod.
  ]
)

#vizualni-okvir(naslov: "Od mikrofona do antene kroz balansni modulator, kristalni filtar i mješač")[
  #image("../slike/odasiljac_ssb.svg", width: 100%)
]

#v(8pt)

#okvir-primjer(naslov: "Koja dva signala nastaju u mješaču (sklop 4)?")[
  Nakon kristalnog filtra imamo gotov SSB signal na stalnoj frekvenciji *$f_"MF" = 9","0 "MHz"$*. Ako lokalni oscilator (VFO) radi na *$f_"LO" = 5","2 "MHz"$*, koje frekvencije izlaze iz mješača?
  #v(3pt)
  - *Zbroj:* $9","0 "MHz" + 5","2 "MHz" = bold(14","2 "MHz")$ *(pojas 20 m — željeni signal!)*
  - *Razlika:* $9","0 "MHz" - 5","2 "MHz" = 3","8 "MHz"$ *(pojasni filtar ovaj signal odbacuje)*
]

#v(8pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  okvir-zapamti[
    Redoslijed triju ključnih sklopova: *balansni modulator* (potiskuje nosilac → daje DSB) → *kristalni filtar* (briše drugi bočni pojas → daje SSB) → *mješač* (diže na radni pojas).
  ],
  okvir-zamka[
    Za pojačanje SSB signala *moraš* koristiti *linearno pojačalo (klasa A ili AB)*. Ako SSB pustiš kroz klasu C ili umnoživač, signal se potpuno izobliči i širi po cijelom pojasu!
  ]
)

#pagebreak()

// =========================================================================
// TEMA 3.5: IZOBLIČENJA, HARMONICI I ŠIRINA POJASA
// =========================================================================
#zaglavlje-teme(
  poglavlje: "Poglavlje 3 · Modulacija i odašiljač",
  naslov: "Izobličenja, harmonici i čistoća signala",
  razred: "P + A",
  uvod: [
    Dobar radioamater ne prepoznaje se po tome koliko ima vata, nego po tome koliko mu je *signal čist*. Kad se odašiljač nepravilno podesi ili preoptereti, stvara neželjeno zračenje izvan svoje frekvencije — *harmonike* i *splatter* (prštanje po susjednim kanalima).
  ]
)

#vizualni-okvir(naslov: "Harmonici (2f₀, 3f₀, 4f₀) i posljedice prevelike pobude")[
  #image("../slike/harmonici_izoblicenja.svg", width: 100%)
]

#v(8pt)

#okvir-primjer(naslov: "Izračun harmonika i provjera smeta li drugom pojasu")[
  Odašilješ na *$f_0 = 7","050 "MHz"$* (pojas $40 "m"$). Koji harmonici nastaju ako izlazni LPF ne radi ispravno?
  #v(3pt)
  - *2. harmonik:* $2 dot 7","050 = bold(14","100 "MHz")$ *(upada izravno u pojas 20 m!)*
  - *3. harmonik:* $3 dot 7","050 = bold(21","150 "MHz")$ *(upada u pojas 15 m!)*
  - *4. harmonik:* $4 dot 7","050 = bold(28","200 "MHz")$ *(upada u pojas 10 m!)*
]

#v(8pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  okvir-zapamti[
    Kod *SSB* rada prati kazaljku *ALC* na uređaju: ona mora tek blago reagirati na vrhove glasa. Ako previše pojačaš mikrofon (MIC gain) ili kompresor, signal postaje „prljav”.
  ],
  okvir-zamka[
    Kod *FM* rada omjer devijacije i modulacijske frekvencije zove se *indeks modulacije* ($m = (Delta f) / f_"mod"$). Prevelika devijacija uzrokuje da tvoj signal „ispadne” iz filtra prijamnika druge postaje pa se čuje *isprekidano*.
  ]
)

#pagebreak()

// =========================================================================
// TEMA 3.6: DIGITALNI NAČINI RADA
// =========================================================================
#zaglavlje-teme(
  poglavlje: "Poglavlje 3 · Modulacija i odašiljač",
  naslov: "Digitalni načini rada: FT8, APRS i DMR",
  razred: "P + A",
  uvod: [
    Suvremeni radioamaterizam spaja radio i računalo. Digitalni načini rada omogućuju pouzdane veze oko cijelog svijeta s malom snagom i jednostavnom antenom, slanje GPS pozicije uživo te kristalno čist govor preko lokalnih i međunarodnih mreža.
  ]
)

#vizualni-okvir(naslov: "Spoj računala i primopredajnika te tri najpoznatija digitalna načina")[
  #image("../slike/digitalni_rad.svg", width: 100%)
]

#v(8pt)

#okvir-primjer(naslov: "Tri pravila za čist i uspješan rad na FT8")[
  1. *Točno vrijeme (UTC):* FT8 ciklusi traju točno $15$ sekundi — ako ti sat na računalu odstupa više od *$1$–$2$ sekunde*, nećeš dekodirati druge postaje. Uključi NTP sinkronizaciju!
  2. *Uobičajeni način rada:* primopredajnik uvijek postavi na *USB* (čak i na pojasevima $80 "m"$ i $40 "m"$!) i isključi procesor govora.
  3. *Smanji snagu i pobudu:* FT8 je *100 % radni ciklus* — postaja odašilje punom snagom neprekidno $12","6$ sekundi. Postavi snagu na $30$–$50\%$ nazivne i drži *ALC na nuli*.
]

#v(8pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  okvir-zapamti[
    U Europi je standardna frekvencija za *APRS* *$144","800 "MHz"$* (FM). Za ispit zapamti i starije digitalne pojmove: *RTTY* (radioteleprinter, standardna brzina *$45","45 "Bd"$*), *SSTV* (prijenos nepokretne slike) i *Packet Radio* (paketni prijenos s provjerom pogrešaka).
  ],
  okvir-zamka[
    Kod digitalnih veza (*FT8, RTTY*) odašiljač se *puno brže grije* nego kod SSB govora jer nema prirodnih stanki između riječi — pazi na hlađenje i ne pregrijavaj izlazni stupanj!
  ]
)
