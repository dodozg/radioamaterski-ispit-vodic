// poglavlja/01_struja.typ — Poglavlje 1: Struja bez tajni (teme 1.1 – 1.6)
#import "../template.typ": *

// =========================================================================
// TEMA 1.1: NAPON, STRUJA I OTPOR
// =========================================================================
#zaglavlje-teme(
  poglavlje: "Poglavlje 1 · Struja bez tajni",
  naslov: "Napon, struja i otpor (i prefiksi bez muke)",
  razred: "P + A",
  uvod: [
    Svaki elektronički sklop, od baterijske svjetiljke do kratkovalnog odašiljača, počiva na trima veličinama. Najlakše ih je zamisliti kao vodu u cijevi: *napon* stvara tlak, *struja* je količina vode koja teče, a *otpor* je suženje koje taj protok koči.
  ]
)

#vizualni-okvir(naslov: "Od slike u glavi do mjernih jedinica")[
  #image("../slike/napon_struja_otpor.svg", width: 100%)
]

#v(8pt)

#okvir-primjer(naslov: "Pretvaranje jedinica u 3 sekunde")[
  U radiotehnici stalno susrećemo vrlo male (pF, µH, mA) i vrlo velike (kΩ, MHz, GHz) brojeve. Svaki skok na gornjoj ljestvici pomiče decimalni zarez za *tri mjesta*:
  #v(3pt)
  - *$2","5 "k"Omega$* u ome (jedan korak ulijevo prema osnovnoj → množimo s $1000$): *$2500 Omega$*
  - *$350 "mA"$* u ampere (jedan korak udesno prema osnovnoj → dijelimo s $1000$): *$0","35 "A"$*
  - *$7","1 "MHz"$* u kiloherce (jedan korak ulijevo → množimo s $1000$): *$7100 "kHz"$*
]

#v(8pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  okvir-zapamti[
    *Napon ($U$)* mjerimo u *voltima ($"V"$)*, *struju ($I$)* u *amperima ($"A"$)*, a *otpor ($R$)* u *omima ($Omega$)*. Ako je krug prekinut (otvoren prekidač), napon i dalje postoji na stezaljkama baterije, ali struja je nula.
  ],
  okvir-zamka[
    Pazi na veliko i malo slovo! Malo *`m`* je *mili* ($10^{-3}$, tisućinka), a veliko *`M`* je *mega* ($10^{6}$, milijun). Razlika između `1 mW` i `1 MW` je milijardu puta!
  ]
)

#pagebreak()

// =========================================================================
// TEMA 1.2: OHMOV ZAKON
// =========================================================================
#zaglavlje-teme(
  poglavlje: "Poglavlje 1 · Struja bez tajni",
  naslov: "Ohmov zakon na jednom otporniku",
  razred: "P + A",
  uvod: [
    Ohmov zakon matematički povezuje napon, struju i otpor. Ako znaš bilo koje dvije veličine u krugu, treću uvijek dobivaš jednim dijeljenjem ili množenjem — bez učenja triju formula napamet.
  ]
)

#vizualni-okvir(naslov: "Prati brojeve na krugu i odaberi formulu")[
  #image("../slike/ohmov_zakon.svg", width: 100%)
]

#v(10pt)

#okvir-primjer(naslov: "Tipičan ispitni zadatak: kolika je struja?")[
  Na izvor napajanja od *$12 "V"$* spojen je otpornik od *$240 Omega$*. Kolika struja teče kroz krug?
  #v(4pt)
  1. *Zapiši poznato:* $U = 12 "V"$, $R = 240 Omega$, traži se $I$.
  2. *Pokrij $I$ na trokutu:* ostaje $U$ iznad $R$, dakle $I = U / R$.
  3. *Uvrsti u osnovnim jedinicama:*
     $ I = (12 "V") / (240 Omega) = 0","05 "A" = bold(50 "mA") $
]

#v(10pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  okvir-zapamti[
    Veći napon daje *veću* struju, a veći otpor *manju* struju. Udvojiš li otpor na istom naponu, struja pada točno na polovicu.
  ],
  okvir-zamka[
    Nikad ne uvrštavaj *miliampere* ($"mA"$) ili *kiloome* ($"k"Omega$) izravno u formulu bez pretvaranja! Prvo sve pretvori u osnovne jedinice: $"V"$, $"A"$ i $Omega$.
  ]
)

#pagebreak()

// =========================================================================
// TEMA 1.3: ELEKTRIČNA SNAGA I ENERGIJA
// =========================================================================
#zaglavlje-teme(
  poglavlje: "Poglavlje 1 · Struja bez tajni",
  naslov: "Električna snaga, grijanje i trajanje baterije",
  razred: "P + A",
  uvod: [
    *Snaga ($P$)* pokazuje koliko brzo električna energija obavlja rad — koliko jako grije otpornik ili koliko snažan signal šalje odašiljač. Mjeri se u *vatima ($"W"$)* i jednaka je umnošku napona i struje.
  ]
)

#vizualni-okvir(naslov: "Trokut snage i proračun terenske radiopostaje")[
  #image("../slike/elektricna_snaga.svg", width: 100%)
]

#v(8pt)

#okvir-primjer(naslov: "Dva najčešća zadatka sa snagom")[
  *Zadatak A (struja iz akumulatora):* Prijenosna radiopostaja pri odašiljanju troši $60 "W"$ iz akumulatora napona $12 "V"$. Kolika struja teče kabelom?\
  $ I = P / U = (60 "W") / (12 "V") = bold(5 "A") $

  #v(4pt)
  *Zadatak B (grijanje otpornika / umjetne antene):* Kroz otpornik od $50 Omega$ teče struja od $2 "A"$. Koliku snagu otpornik mora podnijeti da ne pregori?\
  $ P = I^2 dot R = (2 "A")^2 dot 50 Omega = 4 dot 50 = bold(200 "W") $
]

#v(8pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  okvir-zapamti[
    *Snaga ($"W"$)* je trenutna potrošnja, a *energija ($"Wh"$ ili $"kWh"$)* je snaga pomnožena s vremenom rada ($E = P dot t$). Kapacitet baterije u $"Ah"$ podijeljen sa strujom u $"A"$ daje sate rada.
  ],
  okvir-zamka[
    U formuli $P = I^2 dot R$ struja je na *kvadrat*! Ako udvostručiš struju kroz isti otpornik (npr. s $1 "A"$ na $2 "A"$), toplina na njemu neće biti dvaput, nego *četiri puta* veća.
  ]
)

#pagebreak()

// =========================================================================
// TEMA 1.4: SERIJSKI I PARALELNI SPOJ OTPORNIKA
// =========================================================================
#zaglavlje-teme(
  poglavlje: "Poglavlje 1 · Struja bez tajni",
  naslov: "Serijski i paralelni spoj otpornika",
  razred: "P + A",
  uvod: [
    Kad u radionici nemaš točno onu vrijednost otpornika koja ti treba, spajaš dva ili više otpornika. U *serijskom spoju* struja ima samo jedan put pa se otpori zbrajaju; u *paralelnom spoju* struja dobiva dodatne trake pa ukupni otpor pada.
  ]
)

#vizualni-okvir(naslov: "Usporedba: zbrajanje u nizu naspram grananja u paraleli")[
  #image("../slike/serijski_paralelni.svg", width: 100%)
]

#v(8pt)

#okvir-primjer(naslov: "Brzi računi za paralelni spoj (bez zbrajanja razlomaka)")[
  - *Dva jednaka otpornika paralelno:* samo podijeli vrijednost s 2! Dva otpornika od $100 Omega$ daju točno *$50 Omega$* (klasičan način za izradu umjetne antene).
  - *Dva različita otpornika paralelno:* koristi prečac „umnožak kroz zbroj”. Za $R_1 = 60 Omega$ i $R_2 = 30 Omega$:
    $ R_"uk" = (R_1 dot R_2) / (R_1 + R_2) = (60 dot 30) / (60 + 30) = 1800 / 90 = bold(20 Omega) $
]

#v(8pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  okvir-zapamti[
    *Brza provjera točnosti:* kod serijskog spoja rezultat mora biti *veći* od najvećeg otpornika. Kod paralelnog spoja rezultat mora biti *manji* od najmanjeg otpornika (u gornjem primjeru $20 Omega < 30 Omega$).
  ],
  okvir-zamka[
    Kod paralelnog spoja dvaju jednakih otpornika od $100 Omega$ i snage po $50 "W"$, otpor se *prepolovi* na $50 Omega$, ali dopuštena snaga se *udvostruči* na $100 "W"$ (svaki preuzima polovicu topline).
  ]
)

#pagebreak()

// =========================================================================
// TEMA 1.5: ISTOSMJERNA (DC) I IZMJENIČNA (AC) STRUJA
// =========================================================================
#zaglavlje-teme(
  poglavlje: "Poglavlje 1 · Struja bez tajni",
  naslov: "Istosmjerna (DC) i izmjenična (AC) struja",
  razred: "P + A",
  uvod: [
    Baterija daje *istosmjernu struju (DC)* koja uvijek teče u istom smjeru. Električna mreža i radiovalovi koriste *izmjeničnu struju (AC)* koja ritmično mijenja smjer i iznos u obliku *sinusoide* — od pozitivnog vrha do negativnog i natrag.
  ]
)

#vizualni-okvir(naslov: "Usporedba DC napona i AC sinusoide s ključnim veličinama")[
  #image("../slike/dc_ac_sinusoida.svg", width: 100%)
]

#v(8pt)

#okvir-primjer(naslov: "Dva brza računa s izmjeničnom strujom")[
  *1. Frekvencija iz perioda:* Jedan puni titraj signala traje $T = 0","02 "s"$ ($20 "ms"$). Kolika je frekvencija?\
  $ f = 1 / T = 1 / (0","02 "s") = bold(50 "Hz") $ *(točno frekvencija gradske električne mreže u Europi)*

  #v(4pt)
  *2. Vršni napon iz efektivnog:* Multimetar na utičnici pokazuje efektivni napon $U_"ef" = 230 "V"$. Do kojeg vrha ($U_"max"$) napon zaista skače u svakom polutitraju?\
  $ U_"max" = U_"ef" dot sqrt(2) approx 230 "V" dot 1","414 approx bold(325 "V") $
]

#v(8pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  okvir-zapamti[
    *Efektivna vrijednost ($U_"ef"$)* odgovara istosmjernom naponu koji bi na istom otporniku razvio *jednaku toplinu*. Zato multimetri i nazivi poput „230 V” uvijek iskazuju efektivnu vrijednost.
  ],
  okvir-zamka[
    Kod odabira probojnog napona kondenzatora ili dioda u ispravljaču nikad ne gledaj samo $U_"ef"$ — komponente moraju izdržati *vršni napon ($U_"max"$)*, koji je $41%$ viši!
  ]
)

#pagebreak()

// =========================================================================
// TEMA 1.6: IZVORI NAPAJANJA, BATERIJE I OSIGURAČI
// =========================================================================
#zaglavlje-teme(
  poglavlje: "Poglavlje 1 · Struja bez tajni",
  naslov: "Izvori napajanja, baterije i osigurači",
  razred: "P + A",
  uvod: [
    Većina suvremenih primopredajnika radi na istosmjernom naponu od *$13","8 "V"$* (napon napunjenog automobilskog akumulatora). Da bismo ih napajali iz kućne utičnice ili na terenu, trebamo pouzdan ispravljač, pravilno spojene baterije i ispravan osigurač.
  ]
)

#vizualni-okvir(naslov: "Put od gradske mreže do radiopostaje i pravila spajanja baterija")[
  #image("../slike/izvori_napajanja.svg", width: 100%)
]

#v(8pt)

#okvir-primjer(naslov: "Odabir osigurača za radiopostaju")[
  Tvoja kratkovalna radiopostaja pri punoj snazi od $100 "W"$ iz ispravljača ($13","8 "V"$) povuče struju od oko $20 "A"$. Kakav osigurač stavljaš u napojni kabel?
  #v(3pt)
  - *Gdje se spaja:* Uvijek *serijski* u krug napajanja, što bliže izvoru (akumulatoru ili ispravljaču).
  - *Koja vrijednost:* Nešto veća od najveće radne struje (npr. *$25 "A"$*), kako ne bi pregorio pri normalnom odašiljanju, ali će trenutačno prekinuti krug pri kratkom spoju.
]

#v(8pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  okvir-zapamti[
    *Serijski spoj baterija* ($+$ na $-$) zbraja *napone* (kapacitet ostaje isti). *Paralelni spoj* ($+$ na $+$, $-$ na $-$) zbraja *kapacitet* (napon ostaje isti) — spajaj samo jednake i jednako napunjene baterije!
  ],
  okvir-zamka[
    Nikad ne stavljaj jači osigurač od propisanog (niti „krpaj” osigurač žicom)! Osigurač ne štiti samo radiopostaju nego ponajprije sprječava da se kabel užari i izazove *požar*.
  ]
)
