// poglavlja/05_antene.typ — Poglavlje 5: Antene, napojni vodovi i širenje valova (teme 5.1 – 5.8)
#import "../template.typ": *

// =========================================================================
// TEMA 5.1: OD FREKVENCIJE DO VALNE DULJINE
// =========================================================================
#zaglavlje-teme(
  poglavlje: "Poglavlje 5 · Antene i širenje valova",
  naslov: "Od frekvencije do valne duljine",
  razred: "P + A",
  uvod: [
    Svaki radioval ima svoju *frekvenciju ($f$)* i svoju *valnu duljinu ($lambda$)*. Povezuje ih brzina svjetlosti — otprilike $300 000 "km/s"$. Zbog toga je dovoljno zapamtiti samo broj *300*: kad podijeliš 300 s frekvencijom u MHz, odmah znaš duljinu jednog punog vala u metrima.
  ]
)

#vizualni-okvir(naslov: "Formula λ = 300 / f i skala glavnih amaterskih pojaseva")[
  #image("../slike/valna_duljina.svg", width: 100%)
]

#v(8pt)

#okvir-primjer(naslov: "Tri brza izračuna napamet")[
  - *Pojas 20 m ($14","2 "MHz"$):* $lambda = 300 / (14","2) approx bold(21","1 "m")$
  - *Pojas 2 m ($145 "MHz"$):* $lambda = 300 / 145 approx bold(2","07 "m")$
  - *Pojas 70 cm ($435 "MHz"$):* $lambda = 300 / 435 approx bold(0","69 "m") = 69 "cm"$
]

#v(8pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  okvir-zapamti[
    Što je *viša frekvencija*, to je *kraća valna duljina* (i antena je manja!). Zato je na kratkom valu dipol dugačak $10$–$40 "m"$, a na UHF-u stane u dlan.
  ],
  okvir-zamka[
    U formuli $lambda = 300 / f$ jedinice su *čvrsto vezane*: $f$ mora biti u *MHz*, a $lambda$ izlazi u *metrima*! Ako dobiješ frekvenciju u kHz (npr. $3500 "kHz"$), prvo je pretvori u MHz ($3","5 "MHz"$).
  ]
)

#pagebreak()

// =========================================================================
// TEMA 5.2: POLUVALNI DIPOL
// =========================================================================
#zaglavlje-teme(
  poglavlje: "Poglavlje 5 · Antene i širenje valova",
  naslov: "Poluvalni dipol: od formule do žice",
  razred: "P + A",
  uvod: [
    *Poluvalni dipol ($lambda/2$)* osnovna je i najpouzdanija radioamaterska antena. Sastoji se od dviju jednakih žica duljine po $lambda/4$, napajanih u sredini. Zbog *faktora skraćenja* (oko $0","95$), stvarna žica je za oko $5\%$ kraća od teorijskog polutitraja u vakuumu.
  ]
)

#vizualni-okvir(naslov: "Građa poluvalnog dipola, raspodjela struje i napona te formula za izradu")[
  #image("../slike/dipol.svg", width: 100%)
]

#v(8pt)

#okvir-primjer(naslov: "Izradi dipol za 7,1 MHz (pojas 40 m)")[
  Želiš srezati žicu za sredinu govornog dijela pojasa $40 "m"$ (*$7","1 "MHz"$*):
  #v(3pt)
  1. *Ukupna duljina:* $L = (142","5) / (7","1) approx bold(20","07 "m")$
  2. *Jedan krak:* $L / 2 = (20","07) / 2 approx bold(10","04 "m")$ *(uvijek ostavi po $20$–$30 "cm"$ viška za podvijanje i ugađanje SWR-a!)*
]

#v(8pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  okvir-zapamti[
    U *sredini* dipola je *najveća struja*, najmanji napon i impedancija oko *$73 Omega$* (u slobodnom prostoru). Na *krajevima* je *najveći napon* — zato su ondje obvezni dobri izolatori!
  ],
  okvir-zamka[
    Ako ti je najniži SWR na *nižoj* frekvenciji od željene, dipol je *predugačak* — *oba kraka jednako skrati* (ili podvij). Nikad ne skraćuj samo jednu stranu jer time rušiš simetriju!
  ]
)

#pagebreak()

// =========================================================================
// TEMA 5.3: VERTIKALNA (GP) I YAGI ANTENA
// =========================================================================
#zaglavlje-teme(
  poglavlje: "Poglavlje 5 · Antene i širenje valova",
  naslov: "Vertikalna antena (Ground Plane) i Yagi",
  razred: "P + A",
  uvod: [
    Kad želiš čuti sve smjerove jednako (lokalni FM i repetitori), biraš *vertikalnu GP antenu*. Kad želiš dosegnuti jednu daleku zemlju i prigušiti smetnje s boka i straga, biraš *usmjerenu Yagi-Uda antenu*.
  ]
)

#vizualni-okvir(naslov: "Usporedba kružnog i usmjerenog dijagrama zračenja te dijelova Yagi antene")[
  #image("../slike/gp_yagi.svg", width: 100%)
]

#v(8pt)

#okvir-primjer(naslov: "Izračun duljine vertikalne antene za 145 MHz (pojas 2 m)")[
  $ L approx (71","2) / 145 approx bold(0","49 "m") = 49 "cm" $
  #v(2pt)
  *Usporedba dobitka:* Ako Yagi antena ima dobitak *$6 "dBd"$* (u odnosu na dipol), njezin dobitak u odnosu na izotropnu antenu iznosi $6 + 2","15 = bold(8","15 "dBi")$.
]

#v(8pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  okvir-zapamti[
    Redoslijed elemenata Yagi antene od najduljeg prema najkraćem: *Reflektor* (straga, odbija val naprijed) → *Zračilo* (spojeno na kabel) → *Direktori* (usmjeravaju val prema meti).
  ],
  okvir-zamka[
    Usmjerena antena *ne stvara* novu snagu — ona samo *skuplja energiju* u uži snop (kao reflektor na svjetiljci). Zato povećava i *predaju* i *prijam*, a odnos naprijed/natrag (*F/B*) mjeri koliko dobro prigušuje signale s leđa.
  ]
)

#pagebreak()

// =========================================================================
// TEMA 5.4: NAPOJNI VODOVI I BALUN
// =========================================================================
#zaglavlje-teme(
  poglavlje: "Poglavlje 5 · Antene i širenje valova",
  naslov: "Napojni vodovi i balun: kako signal stiže do antene",
  razred: "P + A",
  uvod: [
    *Napojni vod* spaja radiopostaju s antenom. Najčešći je *koaksijalni kabel od $50 Omega$*. No koaksijalni kabel je *nesimetričan*, dok je dipol *simetričan* — zato ih na mjestu spoja često razdvajamo *balunom*.
  ]
)

#vizualni-okvir(naslov: "Presjek koaksijalnog kabela, gušenje i uloga baluna 1:1 / 4:1")[
  #image("../slike/napojni_vodovi.svg", width: 100%)
]

#v(8pt)

#okvir-primjer(naslov: "Koliko snage nestane u lošem kabelu na 70 cm?")[
  Šalješ *$100 "W"$* kroz $20 "m"$ tankog kabela RG-58 na $435 "MHz"$, gdje je gušenje oko *$3 "dB"$*.
  #v(3pt)
  *$-3 "dB"$* znači da se snaga *prepolovi*: u antenu stiže samo *$bold(50 "W")$*, a drugih $50 "W"$ grije kabel! Na istoj duljini, kvalitetan kabel s manjim gušenjem (npr. $1 "dB"$) prenese oko *$80 "W"$*.
]

#v(8pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  okvir-zapamti[
    Gušenje u koaksijalnom kabelu *uvijek raste* s *duljinom* kabela i s *frekvencijom*. Najbolja antena uzalud je ako pola snage izgubiš u tankom i starom kabelu.
  ],
  okvir-zamka[
    Nikad ne ostavljaj *nebrtvljene vanjske konektore* na kiši! Voda koja uđe u koaksijalni kabel drastično povećava gušenje i može potpuno uništiti kabel u jednoj sezoni.
  ]
)

#pagebreak()

// =========================================================================
// TEMA 5.5: SWR I ATU
// =========================================================================
#zaglavlje-teme(
  poglavlje: "Poglavlje 5 · Antene i širenje valova",
  naslov: "SWR (omjer stojnih valova) i ATU",
  razred: "P + A",
  uvod: [
    Kad je impedancija antene jednaka impedanciji kabela i odašiljača ($50 Omega$), sva energija odlazi u antenu i *SWR je 1:1*. Ako nisu prilagođeni, dio snage odbija se natrag prema odašiljaču i stvara *stojne valove*.
  ]
)

#vizualni-okvir(naslov: "Ispravan redoslijed spajanja i ljestvica SWR-a")[
  #image("../slike/swr_atu.svg", width: 100%)
]

#v(8pt)

#okvir-primjer(naslov: "Izračunaj SWR bez kalkulatora")[
  Na koaksijalni kabel od *$50 Omega$* spojiš čist otpor (antenu) od *$150 Omega$*. Koliki je SWR?
  #v(3pt)
  $ "SWR" = (150 Omega) / (50 Omega) = bold(3":"1) $
  #v(2pt)
  A ako je antena *$25 Omega$* na kabelu od $50 Omega$? Opet dijeliš *veći s manjim*: $50 / 25 = bold(2":"1)$.
]

#v(8pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  okvir-zapamti[
    Redoslijed na stolu je uvijek: *Odašiljač → SWR-metar → ATU → Kabel → Antena*. *SWR 1:1* do *1,5:1* je idealno, a iznad *3:1* većina tranzistorskih postaja sama smanjuje snagu radi zaštite.
  ],
  okvir-zamka[
    *ATU (antenski tuner) ne „popravlja” lošu antenu!* On samo štiti odašiljač tako da mu prikaže $50 Omega$ — gubici u kabelu između ATU-a i neprilagođene antene i dalje ostaju jednako veliki!
  ]
)

#pagebreak()

// =========================================================================
// TEMA 5.6: ELEKTROMAGNETSKI VAL I POLARIZACIJA
// =========================================================================
#zaglavlje-teme(
  poglavlje: "Poglavlje 5 · Antene i širenje valova",
  naslov: "Elektromagnetski val i polarizacija",
  razred: "P + A",
  uvod: [
    Radioval se sastoji od *električnog polja ($E$)* i *magnetskog polja ($H$)* koja titraju okomito jedno na drugo i na smjer širenja. *Polarizacija* opisuje smjer električnog polja — najčešće je određena time stoji li antena okomito ili vodoravno.
  ]
)

#vizualni-okvir(naslov: "Prikaz E i H polja te usporedba vertikalne i horizontalne polarizacije")[
  #image("../slike/polarizacija.svg", width: 100%)
]

#v(8pt)

#okvir-primjer(naslov: "Što se događa ako jedna postaja ima vertikalnu, a druga horizontalnu antenu?")[
  - *Na VHF/UHF (izravni val):* gubiš oko *$20 "dB"$* signala — što je kao da si snagu smanjio *100 puta*!
  - *Na kratkom valu (ionosferski odraz):* ionosfera *rotira* polarizaciju vala pa smjer antene nije toliko kritičan za prijam.
]

#v(8pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  okvir-zapamti[
    Pravilo u praksi: *lokalni FM i repetitori* koriste *vertikalnu* polarizaciju. *VHF/UHF SSB, CW i DX* koriste *horizontalnu* polarizaciju (manje gradskog šuma).
  ],
  okvir-zamka[
    Kod *satelitske* komunikacije koristi se *kružna polarizacija* (RHCP/LHCP) jer se satelit u letu neprestano okreće pa bi linearna polarizacija uzrokovala česte nestanke signala.
  ]
)

#pagebreak()

// =========================================================================
// TEMA 5.7: ŠIRENJE VALOVA I IONOSFERA
// =========================================================================
#zaglavlje-teme(
  poglavlje: "Poglavlje 5 · Antene i širenje valova",
  naslov: "Širenje valova: površinski val i ionosfera",
  razred: "P + A",
  uvod: [
    Kratkovalni signali mogu obići cijeli planet jer se *odbijaju od ionosfere* — ioniziranih slojeva na visini od $60$ do $400 "km"$ koje stvara Sunčevo zračenje. Budući da se Sunčeva aktivnost stalno mijenja, mijenjaju se i uvjeti na pojasevima.
  ]
)

#vizualni-okvir(naslov: "Slojevi ionosfere (D, E, F), površinski i prostorni val te zona šutnje")[
  #image("../slike/ionosfera.svg", width: 100%)
]

#v(8pt)

#okvir-primjer(naslov: "Koji pojas odabrati u podne, a koji u ponoć?")[
  - *Danju (jako Sunce):* *D sloj* upija niže frekvencije ($160, 80 "m"$), ali *F2 sloj* odlično odbija više pojaseve — biraj *$20 "m", 15 "m"$ ili $10 "m"$*.
  - *Noću (nema Sunca):* *D sloj nestaje* pa se otvaraju *$80 "m"$ i $40 "m"$* za daleke veze po cijeloj Europi i svijetu, dok $10 "m"$ često „utihne”.
]

#v(8pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  okvir-zapamti[
    *Zona šutnje (skip zone)* je područje između površinskog vala i prvog odbijenog vala. *MUF (najveća uporabljiva frekvencija)* je gornja granica koju ionosfera još uspijeva odbiti prema željenoj točki — iznad nje val odlazi u svemir.
  ],
  okvir-zamka[
    Veći broj *Sunčevih pjega* (viši SFI) donosi *bolje* širenje na višim KV pojasevima ($20$–$10 "m"$). Iznenadna *Sunčeva baklja* može na trenutak uzrokovati nagli prekid veza na osvijetljenoj strani Zemlje.
  ]
)

#pagebreak()

// =========================================================================
// TEMA 5.8: VHF/UHF ŠIRENJE I REPETITORI
// =========================================================================
#zaglavlje-teme(
  poglavlje: "Poglavlje 5 · Antene i širenje valova",
  naslov: "VHF/UHF širenje i repetitori",
  razred: "P + A",
  uvod: [
    Signali na VHF ($2 "m"$) i UHF ($70 "cm"$) pojasevima prolaze kroz ionosferu u svemir umjesto da se odbiju. Zato njihov domet ovisi ponajviše o *optičkoj vidljivosti* i visini antene. Tu pomažu *repetitori* postavljeni na vrhovima planina.
  ]
)

#vizualni-okvir(naslov: "Princip rada repetitora, pomak (shift) i CTCSS subton")[
  #image("../slike/repetitor.svg", width: 100%)
]

#v(8pt)

#okvir-primjer(naslov: "Postavljanje stanice za lokalni 2 m repetitor")[
  Repetitor emitira na *$145","600 "MHz"$*, ima standardni negativni pomak *$-0","600 "MHz"$* i traži CTCSS ton *$88","5 "Hz"$*.
  #v(3pt)
  - *Prijamna frekvencija (RX):* $bold(145","600 "MHz")$
  - *Predajna frekvencija (TX):* $145","600 - 0","600 = bold(145","000 "MHz")$ + uključen *CTCSS 88,5 Hz*
]

#v(8pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  okvir-zapamti[
    U Europi je pomak za *2 m* *$-600 "kHz"$*, a za *70 cm* *$-7","6 "MHz"$*. Službeni 2 m kanali na ispitu: simpleks *V40 (S20) = 145,500 MHz*, *V16 (S8) = 145,200 MHz*; repetitori *RV48 (R0)* izlaz `145,600`, *RV60 (R6)* izlaz `145,750` (ulaz `145,150 MHz`).
  ],
  okvir-zamka[
    Kod rada preko repetitora uvijek *ostavi kratku stanku* (1–2 sekunde) prije nego što pritisneš PTT — tako daješ priliku drugima (ili hitnom pozivu) da se uključe!
  ]
)
