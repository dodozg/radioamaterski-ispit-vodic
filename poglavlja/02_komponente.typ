// poglavlja/02_komponente.typ — Poglavlje 2: Komponente koje oblikuju signal (teme 2.1 – 2.7)
#import "../template.typ": *

// =========================================================================
// TEMA 2.1: KONDENZATOR
// =========================================================================
#zaglavlje-teme(
  poglavlje: "Poglavlje 2 · Komponente koje oblikuju signal",
  naslov: "Kondenzator: spremnik električnog polja",
  razred: "P + A",
  uvod: [
    Kondenzator čine dvije vodljive ploče odvojene izolatorom (*dielektrikom*). On sprema energiju u električnom polju, a u radiopostaji ima ključnu ulogu: *blokira istosmjernu struju (DC)*, dok *izmjenični signal (AC)* propušta tim lakše što je frekvencija viša.
  ]
)

#vizualni-okvir(naslov: "Građa, ponašanje na DC/AC i pravila spajanja kondenzatora")[
  #image("../slike/kondenzator.svg", width: 100%)
]

#v(8pt)

#okvir-primjer(naslov: "Od čega ovisi kapacitet C (Farad, F)?")[
  Kapacitet je veći ako su ploče *veće površine*, ako su *bliže jedna drugoj* i ako je između njih bolji izolator (keramika, folija, elektrolit). Budući da je $1 "F"$ golem kapacitet, u radiotehnici gotovo uvijek radimo s *$mu"F"$*, *$"nF"$* i *$"pF"$*.
  #v(3pt)
  *Primjer spajanja:* Trebaš kapacitet od $150 "pF"$, a imaš kondenzatore od $100 "pF"$ i $50 "pF"$. Spajaš ih *paralelno*:
  $ C_"uk" = 100 "pF" + 50 "pF" = bold(150 "pF") $
]

#v(8pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  okvir-zapamti[
    Kondenzatori se zbrajaju *točno obrnuto od otpornika*: u *paralelnom* spoju kapacitet raste (kao da si povećao površinu ploča), a u *serijskom* spoju pada.
  ],
  okvir-zamka[
    *Elektrolitski kondenzatori* (velikog kapaciteta, u ispravljačima) imaju označen polaritet ($+$ i $-$). Ako ih spojiš naopako ili na izmjenični napon, mogu se pregrijati i *eksplodirati*!
  ]
)

#pagebreak()

// =========================================================================
// TEMA 2.2: ZAVOJNICA I TRANSFORMATOR
// =========================================================================
#zaglavlje-teme(
  poglavlje: "Poglavlje 2 · Komponente koje oblikuju signal",
  naslov: "Zavojnica i transformator: snaga magnetskog polja",
  razred: "P + A",
  uvod: [
    Zavojnica je namotana žica koja sprema energiju u *magnetskom polju*. Ponaša se suprotno kondenzatoru: istosmjernu struju propušta bez otpora, ali se snažno opire brzim promjenama (visokim frekvencijama). Dvije zavojnice na zajedničkoj jezgri čine *transformator*.
  ]
)

#vizualni-okvir(naslov: "Zavojnica na DC/AC signalu i prijenos napona transformatorom")[
  #image("../slike/zavojnica_transformator.svg", width: 100%)
]

#v(8pt)

#okvir-primjer(naslov: "Izračun sekundarnog napona transformatora")[
  Mrežni transformator ima *$N_1 = 1000$ zavoja* na primaru (spojen na $230 "V"$ AC) i *$N_2 = 100$ zavoja* na sekundaru. Koliki je napon na sekundaru?
  #v(3pt)
  $ U_2 = U_1 dot N_2 / N_1 = 230 "V" dot 100 / 1000 = bold(23 "V") $
  #v(2pt)
  *Napomena:* Induktivitet zavojnice ($L$) raste ako povećamo broj zavoja ili u nju umetnemo *feritnu / željeznu jezgru*. Serijskim spajanjem zavojnica induktiviteti se zbrajaju ($L_"uk" = L_1 + L_2$).
]

#v(8pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  okvir-zapamti[
    Transformator *galvanski odvaja* primar (opasnih $230 "V"$) od sekundara: energija se prenosi isključivo magnetskim poljem kroz jezgru, bez izravnog dodira žica.
  ],
  okvir-zamka[
    Transformator radi *isključivo na izmjeničnoj struji (AC)*! Ako na primar spojiš istosmjernu bateriju (DC), nema promjene magnetskog polja — na sekundaru je $0 "V"$, a primar se može pregrijati.
  ]
)

#pagebreak()

// =========================================================================
// TEMA 2.3: REAKTANCIJA I IMPEDANCIJA (RAZRED A)
// =========================================================================
#zaglavlje-teme(
  poglavlje: "Poglavlje 2 · Komponente koje oblikuju signal",
  naslov: "Reaktancija i impedancija: otpor koji ovisi o frekvenciji",
  razred: "A",
  uvod: [
    Običan otpornik ($R$) pruža jednak otpor na svakoj frekvenciji. Kod zavojnice i kondenzatora prividni otpor — nazvan *reaktancija ($X$)* — mijenja se ovisno o frekvenciji signala. Kombinacija radnog otpora i reaktancije daje ukupni izmjenični otpor: *impedanciju ($Z$)*.
  ]
)

#vizualni-okvir(naslov: "Krivulje reaktancije X_L i X_C te formule za A razred")[
  #image("../slike/reaktancija.svg", width: 100%)
]

#v(8pt)

#okvir-primjer(naslov: "Koliki je induktivni otpor zavojnice na 10 MHz?")[
  Zavojnica induktiviteta *$L = 1 mu"H"$* ($10^(-6) "H"$) nalazi se u krugu frekvencije *$f = 10 "MHz"$* ($10^7 "Hz"$). Izračunaj njezinu reaktanciju $X_L$:
  #v(3pt)
  $ X_L = 2 pi dot f dot L = 6","28 dot 10^7 "Hz" dot 10^(-6) "H" = 6","28 dot 10 approx bold(62","8 Omega) $
  #v(2pt)
  *Usporedba:* Na dvostruko višoj frekvenciji ($20 "MHz"$) ista bi zavojnica pružala dvostruko veći otpor ($125","6 Omega$).
]

#v(8pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  okvir-zapamti[
    Prati crtež lijevo: na *točki sjecišta* vrijedi $X_L = X_C$ (rezonancija). Zapamti i *faznu razliku* na AC: u zavojnici *napon* prednjači struji za $90 degree$, a u kondenzatoru *struja* prednjači naponu za $90 degree$.
  ],
  okvir-zamka[
    Kod računanja $X_L$ i $X_C$ uvijek pazi na potencije broja 10: $"MHz" = 10^6$, $mu"H" = 10^(-6)$ (oni se u umnošku $f dot L$ krate!), a $"pF" = 10^(-12)$.
  ]
)

#pagebreak()

// =========================================================================
// TEMA 2.4: DIODA I ISPRAVLJANJE
// =========================================================================
#zaglavlje-teme(
  poglavlje: "Poglavlje 2 · Komponente koje oblikuju signal",
  naslov: "Dioda i ispravljanje: jednosmjerni ventil za struju",
  razred: "P + A",
  uvod: [
    Dioda je najjednostavnija poluvodička komponenta: dopušta struji prolazak u *jednom smjeru* (od anode *A* prema katodi *K*), a u suprotnom je blokira. U radiopostaji pretvara izmjenični napon iz mreže u istosmjerni za napajanje uređaja, a u prijamniku služi i za demodulaciju AM signala.
  ]
)

#vizualni-okvir(naslov: "Propusni/zaporni smjer, posebne diode i pretvaranje AC napona u DC")[
  #image("../slike/dioda_ispravljanje.svg", width: 100%)
]

#v(8pt)

#okvir-primjer(naslov: "Koliki napon dobiješ nakon ispravljača s kondenzatorom?")[
  Na sekundaru transformatora mjeriš efektivni napon *$U_"ef" = 12 "V"$* (izmjenično, $50 "Hz"$). Spojiš punovalni ispravljač (Graetzov spoj od $4$ diode) i veliki elektrolitski kondenzator za zaglađivanje.
  #v(3pt)
  - *Vršni napon bez opterećenja:* $U_"vrš" approx 1","41 dot U_"ef" = 1","41 dot 12 "V" approx bold(16","9 "V")$ *(zbog pada napona na dvije silicijeve diode oduzimamo oko $1","4 "V"$ → realno oko $15","5 "V"$)*
  - *Frekvencija valovitosti (brujanja):* $f_"val" = 2 dot 50 "Hz" = bold(100 "Hz")$ *(dvostruko lakše za zaglađivanje nego $50 "Hz"$ kod poluvalnog ispravljača!)*
]

#v(8pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  okvir-zapamti[
    *Anoda (A)* je pozitivna strana, a *katoda (K)* strana s prstenom. *Zener dioda* u zapornom smjeru stabilizira napon, *LED* emitira svjetlost, a *varikap dioda* (kapacitivna) mijenja kapacitet ovisno o zapornom naponu (koristi se u VCO i PLL oscilatorima).
  ],
  okvir-zamka[
    U ispravljaču nikad ne očekuj točno $12 "V"$ DC nakon ispravljanja $12 "V"$ AC! Zbog kondenzatora koji se puni do *vršne vrijednosti* ($sqrt(2) approx 1","41$), napon poraste — zato se nakon ispravljača dodaje *stabilizator* (npr. na $13","8 "V"$).
  ]
)

#pagebreak()

// =========================================================================
// TEMA 2.5: TRANZISTOR KAO SKLOPKA I POJAČALO
// =========================================================================
#zaglavlje-teme(
  poglavlje: "Poglavlje 2 · Komponente koje oblikuju signal",
  naslov: "Tranzistor kao sklopka i pojačalo",
  razred: "P + A",
  uvod: [
    Tranzistor je *srce suvremene radiotehnike*: bez ijednog pokretnog dijela može pomoću sićušnog ulaznog signala upravljati znatno većom strujom i naponom. Ima tri nožice i u radiopostaji obavlja dvije temeljne uloge — radi kao *pojačalo* ili kao brza elektronička *sklopka*.
  ]
)

#vizualni-okvir(naslov: "Simboli NPN/PNP tranzistora, usporedba s FET-om i princip pojačanja")[
  #image("../slike/tranzistor.svg", width: 100%)
]

#v(8pt)

#okvir-primjer(naslov: "Izračun struje kolektora (pojačanje tranzistora)")[
  NPN tranzistor ima faktor strujnog pojačanja *$beta = h_"FE" = 120$*. Ako kroz njegovu bazu pustiš slabu upravljačku struju *$I_B = 0","5 "mA"$*, kolika će struja teći kroz kolektor?
  #v(3pt)
  $ I_C = beta dot I_B = 120 dot 0","5 "mA" = bold(60 "mA") $
  #v(2pt)
  *U praksi:* Toliko mala struja baze može izravno uključiti relej, LED indikator ili pojačati slab govorni signal iz mikrofona dovoljno da ga čuješ u zvučniku.
]

#v(8pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  okvir-zapamti[
    Tri nožice BJT-a su *Baza (B)*, *Kolektor (C)* i *Emiter (E)*. Na ispitu za A razred zapamti tri osnovna spoja: *zajednički emiter (ZE)* pojačava i napon i struju, *zajednički kolektor (ZC)* služi za prilagođenje impedancije, a *zajednička baza (ZB)* za visoke frekvencije.
  ],
  okvir-zamka[
    Tranzistor *ne stvara* energiju ni iz čega! On samo oblikuje struju koju dobiva iz *izvora napajanja* (npr. $12 "V"$) prema slabom ulaznom signalu. Za rad u *pojačalu* mora ostati u aktivnom području — ako se „pretjera”, signal se izobliči.
  ]
)

#pagebreak()

// =========================================================================
// TEMA 2.6: TITRAJNI KRUG I REZONANCIJA
// =========================================================================
#zaglavlje-teme(
  poglavlje: "Poglavlje 2 · Komponente koje oblikuju signal",
  naslov: "Titrajni krug i rezonancija: birač jedne frekvencije",
  razred: "P + A",
  uvod: [
    Kad spojiš *zavojnicu ($L$)* i *kondenzator ($C$)*, dobiješ *titrajni krug* — najvažniji sklop svakog prijamnika i odašiljača. Na jednoj točno određenoj *rezonantnoj frekvenciji ($f_0$)* reaktancije se izjednačuju ($X_L = X_C$), a energija se stalno prelijeva iz električnog u magnetsko polje.
  ]
)

#vizualni-okvir(naslov: "Serijski i paralelni titrajni krug, Thomsonova formula i faktor dobrote Q")[
  #image("../slike/titrajni_krug.svg", width: 100%)
]

#v(8pt)

#okvir-primjer(naslov: "U koji smjer ide rezonancija ako promijenimo C ili L?")[
  Prema Thomsonovoj formuli $f_0 = 1 / (2 pi sqrt(L C))$ vrijedi jednostavno pravilo za brzo rješavanje ispita bez kalkulatora:
  #v(3pt)
  - *Povećaš li kapacitet $C$ četiri puta* (npr. s $100 "pF"$ na $400 "pF"$), $sqrt(4) = 2$ → rezonantna frekvencija $f_0$ pada *dvostruko* (na polovicu).
  - *Primjer s Q-faktorom:* Titrajni krug ugođen je na *$f_0 = 7","0 "MHz"$* i ima širinu pojasa *$B = 100 "kHz"$* ($0","1 "MHz"$). Faktor dobrote je:
    $ Q = f_0 / B = (7","0 "MHz") / (0","1 "MHz") = bold(70) $
]

#v(8pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  okvir-zapamti[
    Na rezonanciji $f_0$ vrijedi *$X_L = X_C$*. U *serijskom* krugu ukupna impedancija je *najmanja* (struja najveća), a u *paralelnom* krugu ukupna impedancija je *najveća* (napon na krugu najveći).
  ],
  okvir-zamka[
    Česta pogreška na ispitu: ako *udvostručiš* $C$, frekvencija $f_0$ *ne pada na polovicu*, nego se smanji za $sqrt(2) approx 1","41$ puta! Za točno dvostruko nižu frekvenciju $L$ ili $C$ treba povećati *četiri puta*.
  ]
)

#pagebreak()

// =========================================================================
// TEMA 2.7: FILTRI
// =========================================================================
#zaglavlje-teme(
  poglavlje: "Poglavlje 2 · Komponente koje oblikuju signal",
  naslov: "Filtri: vrata koja puštaju samo željene frekvencije",
  razred: "P + A",
  uvod: [
    U eteru istodobno postoje tisuće radijskih signala. *Filtar* je kombinacija zavojnica i kondenzatora (ili kristala) koja radi kao pametna vrata na osi frekvencija: željene signale propušta gotovo bez gubitaka, a neželjene smetnje i harmonike snažno prigušuje.
  ]
)

#vizualni-okvir(naslov: "Četiri osnovne vrste filtara, njihove krivulje i tipična primjena")[
  #image("../slike/filtri.svg", width: 100%)
]

#v(8pt)

#okvir-primjer(naslov: "Koji filtar odabrati u stvarnoj radiopostaji?")[
  Zamisli tri česte situacije na ispitu i u praksi — odgovor uvijek vidiš izravno na gornjim krivuljama:
  #v(3pt)
  1. *Odašiljač na $14 "MHz"$ stvara smetnje na $28 "MHz"$ i $42 "MHz"$ (harmonici):* na izlaz stavljaš *niskopropusni filtar (LPF)* s graničnom frekvencijom oko $15 "MHz"$.
  2. *Snažan kratkovalni signal smeta susjedovom TV prijamniku:* na ulaz TV-a stavljaš *visokopropusni filtar (HPF)* koji propušta visoke TV frekvencije, a blokira KV.
  3. *Susjedna postaja ili zvižduk smeta u prijamniku:* koristiš *pojasni filtar (BPF)* da čuješ samo svoj kanal ili *nepropusni (notch) filtar* da „izrežeš” samo tu jednu smetajuću frekvenciju.
]

#v(8pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  okvir-zapamti[
    *Granična frekvencija ($f_g$)* je točka na kojoj je signal oslabljen za *$3 "dB"$* (snaga je pala točno na *polovicu* početne vrijednosti, a napon na $0","707$ maksimalnog).
  ],
  okvir-zamka[
    Nikad ne miješaj *LPF* i *HPF* kod otklanjanja TVI smetnji: na *izlaz kratkovalnog odašiljača* ide *niskopropusni (LPF)* filtar (da zaustavi visoke harmonike), a na *ulaz TV prijamnika* ide *visokopropusni (HPF)* filtar (da zaustavi niske KV signale).
  ]
)

#pagebreak()

// =========================================================================
// TEMA 2.8: ELEKTRONSKA CIJEV I LINEARNO POJAČALO (A RAZRED)
// =========================================================================
#zaglavlje-teme(
  poglavlje: "Poglavlje 2 · Komponente koje oblikuju signal",
  naslov: "Elektronska cijev i linearno pojačalo",
  razred: "A",
  uvod: [
    Iako su tranzistori zamijenili cijevi u gotovo svim prijamnicima, *elektronske cijevi (triode i tetrode)* i danas su srce snažnih kratkovalnih linearnih pojačala (do $1500 "W"$). Izdržljive su na kratkotrajne prenapone i loš SWR, ali rade s *visokim anodnim naponom* i velikom izlaznom impedancijom.
  ]
)

#vizualni-okvir(naslov: "Građa triode/tetrode te izlazni stupanj s Pi-članom za prilagodbu na 50 Ω")[
  #image("../slike/elektronska_cijev.svg", width: 100%)
]

#v(8pt)

#okvir-primjer(naslov: "Kako radi elektronska cijev i zašto treba Pi-član na izlazu?")[
  1. *Upravljanje strujom elektrona:* užarena *katoda (K)* emitira elektrone prema pozitivnoj *anodi (A)*. Malom promjenom negativnog napona na *upravljačkoj rešetki ($G_1$)* upravljaš snažnom anodnom strujom — to je pojačanje!
  2. *Uloga zaštitne rešetke ($G_2$) u tetrodi:* smanjuje parazitni kapacitet između anode i upravljačke rešetke pa sprječava neželjeno samoosciliranje na visokim frekvencijama.
  3. *Prilagodba impedancije (Pi-član):* cijev ima visoku izlaznu impedanciju ($2000$–$3000 Omega$), a antena ima *$50 Omega$*. Pi-član ($C_1$–$L$–$C_2$) istodobno *prilagođava impedanciju* i djeluje kao *niskopropusni filtar (LPF)* protiv harmonika!
]

#v(8pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  okvir-zapamti[
    Za čisti *SSB* signal linearno pojačalo mora raditi u *klasi AB* (ili B), dok je *klasa C* (veća djelotvornost, ali izobličuje amplitudu) dopuštena samo za *CW* i *FM*.
  ],
  okvir-zamka[
    Anodni napon u cijevnom pojačalu iznosi *$1500$–$3000 "V"$ DC*! Prije otvaranja kućišta uvijek izvuci mrežni utikač, pričekaj i *provjeri jesu li visokonaponski kondenzatori ispražnjeni*.
  ]
)
