// poglavlja/06_mjerenja_sigurnost.typ — Poglavlje 6: Mjerenja, smetnje (EMC) i sigurnost (teme 6.1 – 6.6)
#import "../template.typ": *

// =========================================================================
// TEMA 6.1: GDJE SE SPAJA KOJI INSTRUMENT
// =========================================================================
#zaglavlje-teme(
  poglavlje: "Poglavlje 6 · Mjerenja, smetnje i sigurnost",
  naslov: "Gdje se spaja koji instrument",
  razred: "P + A",
  uvod: [
    Svaki mjerni instrument mora biti spojen na točno određen način — u suprotnom dobivaš pogrešno očitanje ili možeš uništiti i instrument i uređaj koji mjeriš. Na ispitu se posebno često provjeravaju *voltmetar*, *ampermetar*, *ommetar* i *umjetna antena*.
  ]
)

#vizualni-okvir(naslov: "Pravilno spajanje voltmetra, ampermetra i ommetra te uloga umjetne antene")[
  #image("../slike/instrumenti.svg", width: 100%)
]

#v(8pt)

#okvir-primjer(naslov: "Zašto se umjetna antena (dummy load) stalno koristi u radionici?")[
  Umjetna antena je neinduktivni otpornik od točno *$50 Omega$* dovoljne snage (npr. $100 "W"$). Kad ugađaš odašiljač ili mjeriš izlaznu snagu, spajaš ga *umjesto prave antene* — tako nikoga ne ometaš u eteru i ne zračiš nepotrebno!
  #v(2pt)
  *Provjera snage:* Ako na $50 Omega$ umjetnoj anteni izmjeriš efektivni VF napon $U = 50 "V"$, izlazna snaga je $P = U^2 / R = 2500 / 50 = bold(50 "W")$.
]

#v(8pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  okvir-zapamti[
    *Voltmetar (V)* ide *paralelno* s elementom (velik otpor). *Ampermetar (A)* ide *serijski* u prekinutu žicu (malen otpor). *Ommetar ($Omega$)* koristi se *isključivo bez napona*.
  ],
  okvir-zamka[
    Ako ampermetar slučajno spojiš *paralelno* na izvor napona (kao voltmetar), izazvat ćeš *kratki spoj* i odmah pregorjeti osigurač u multimetru!
  ]
)

#pagebreak()

// =========================================================================
// TEMA 6.2: OTKLANJANJE SMETNJI (TVI / BCI)
// =========================================================================
#zaglavlje-teme(
  poglavlje: "Poglavlje 6 · Mjerenja, smetnje i sigurnost",
  naslov: "Otklanjanje smetnji (TVI/BCI) po redu",
  razred: "P + A",
  uvod: [
    Ako te susjed zamoli da provjeriš zašto mu televizor ili zvučnici „bruje” kad odašilješ, nemoj nagađati — idi *sustavno po redu*. Često nije kriv odašiljač, nego loše oklopljen potrošački uređaj kojem jaki lokalni signal ulazi kroz žice.
  ]
)

#vizualni-okvir(naslov: "Dijagram toka za sustavno rješavanje smetnji (EMC)")[
  #image("../slike/tvi_dijagram.svg", width: 100%)
]

#v(8pt)

#okvir-primjer(naslov: "Brzi test: je li kriv tvoj odašiljač ili susjedov uređaj?")[
  1. Privremeno spoji odašiljač na *umjetnu antenu ($50 Omega$)* i odašilji kratko.
  2. *Ako smetnja nestane:* signal ulazi zrakom preko tvoje antene — provjeri *SWR, balun 1:1* na kabelu i *LPF filtar*.
  3. *Ako smetnja i dalje postoji:* provjeri napojni kabel, uzemljenje i moguća curenja kroz kućnu instalaciju.
]

#v(8pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  okvir-zapamti[
    Prvi korak za *RF ulazak u USB, zvučnike ili mikrofon* je namotati nekoliko zavoja tog kabela kroz *feritnu jezgru* (prigušnica za zajednički način / common-mode choke).
  ],
  okvir-zamka[
    Ako tvoj KV odašiljač smeta *na svim kanalima* odjednom, najčešće se radi o *preopterećenju* susjedova prijamnika (rješenje: *HPF* na ulazu TV-a). Ako smeta *samo na jednom kanalu*, provjeri vlastite *harmonike* (*LPF* na izlazu odašiljača).
  ]
)

#pagebreak()

// =========================================================================
// TEMA 6.3: ELEKTRIČNA SIGURNOST
// =========================================================================
#zaglavlje-teme(
  poglavlje: "Poglavlje 6 · Mjerenja, smetnje i sigurnost",
  naslov: "Električna sigurnost u radiopostaji",
  razred: "P + A",
  uvod: [
    U radiopostaji istodobno rade niskonaponski uređaji ($13","8 "V"$), gradska mreža ($230 "V"$ AC), a kod cijevnih pojačala i visoki naponi od *$1000$ do $3000 "V"$*. Poznavanje osnovnih pravila sigurnosti važnije je od svakog tehničkog znanja.
  ]
)

#vizualni-okvir(naslov: "Učinci struje na tijelo i četiri zlatna pravila za visoki napon")[
  #image("../slike/elektricna_sigurnost.svg", width: 100%)
]

#v(8pt)

#okvir-primjer(naslov: "Prva pomoć kod strujnog udara u 3 koraka")[
  1. *Najprije prekini struju!* Isključi glavni prekidač ili izvuci utikač — *nikad* ne dodiruj osobu dok je pod naponom.
  2. *Pozovi hitnu pomoć (112)* i provjeri svijest i disanje unesrećene osobe.
  3. Ako osoba ne diše, odmah započni *reanimaciju (masažu srca)* i ne prestaj do dolaska hitne pomoći.
]

#v(8pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  okvir-zapamti[
    Zaštitna *FID/RCD sklopka ($30 "mA"$)* značajno smanjuje rizik pri dodiru faze prema zemlji ili metalnom kućištu, *ali NE štiti* ako istodobno dodirneš *fazu i nulu* (tada struja kroz tijelo izgleda kao normalno trošilo).
  ],
  okvir-zamka[
    Nikad ne pretpostavljaj da je uređaj siguran čim pritisneš gumb *POWER OFF*! Veliki *elektrolitski kondenzatori* u ispravljačima i linearnim pojačalima mogu zadržati smrtonosan napon ako otpornik za pražnjenje (bleeder) ne radi.
  ]
)

#pagebreak()

// =========================================================================
// TEMA 6.4: ZAŠTITA OD MUNJE I UZEMLJENJE
// =========================================================================
#zaglavlje-teme(
  poglavlje: "Poglavlje 6 · Mjerenja, smetnje i sigurnost",
  naslov: "Zaštita od munje i uzemljenje",
  razred: "P + A",
  uvod: [
    U radioamaterskoj praksi često se brkaju *zaštitno uzemljenje* ($50 "Hz"$), *RF uzemljenje* (visoka frekvencija) i *gromobranska zaštita*. Svako od njih ima svoju ulogu, a zajedno štite i ljude i opremu.
  ]
)

#vizualni-okvir(naslov: "Razlika između zaštitnog, RF uzemljenja i zaštite od munje")[
  #image("../slike/uzemljenje_munja.svg", width: 100%)
]

#v(8pt)

#okvir-primjer(naslov: "Što učiniti kad čuješ prvu grmljavinu?")[
  1. Prekini vezu i reci sugovorniku da ideš u sigurnost (*„QRT zbog grmljavine”*).
  2. *Fizički odspoji* sve koaksijalne kabele s uređaja i pomakni ih podalje od postaje.
  3. *Izvuci mrežne utikače* ispravljača i računala iz utičnica — prenaponski val često dolazi i kroz električnu mrežu!
]

#v(8pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  okvir-zapamti[
    Za *RF uzemljenje* koristi *široku bakrenu traku ili pletenicu* (što kraću!), a ne tanku dugačku žicu — zbog induktiviteta dugačka žica na kratkom valu uopće ne djeluje kao uzemljenje!
  ],
  okvir-zamka[
    Nikad se ne uzemlji na *plinske cijevi* ili plastične vodovodne cijevi! I običan koaksijalni preklopnik u položaju „uzemljeno” nije zamjena za fizičko odspajanje kabela tijekom oluje.
  ]
)

#pagebreak()

// =========================================================================
// TEMA 6.5: ZAŠTITA OD RF ZRAČENJA
// =========================================================================
#zaglavlje-teme(
  poglavlje: "Poglavlje 6 · Mjerenja, smetnje i sigurnost",
  naslov: "Zaštita od RF zračenja: sigurna udaljenost",
  razred: "P + A",
  uvod: [
    Radiovalovi su *neionizirajuće zračenje* — ne oštećuju DNK kao rendgen, ali pri velikoj snazi i maloj udaljenosti mogu *zagrijavati tkivo* (osobito oči). Zato je važno držati sigurnu udaljenost od antene tijekom odašiljanja.
  ]
)

#vizualni-okvir(naslov: "Četiri faktora koji određuju sigurnu udaljenost od antene")[
  #image("../slike/rf_zracenje.svg", width: 100%)
]

#v(8pt)

#okvir-primjer(naslov: "Koliko pada jačina polja kad se odmakneš dvostruko dalje?")[
  Zbog *zakona kvadrata udaljenosti*, gustoća snage pada s $1 / r^2$:
  - Na *$2times$ većoj udaljenosti* (npr. s $2 "m"$ na $4 "m"$) → snaga zračenja pada *$bold(4times)$*.
  - Na *$3times$ većoj udaljenosti* (npr. s $2 "m"$ na $6 "m"$) → snaga zračenja pada *$bold(9times)$*.
]

#v(8pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  okvir-zapamti[
    Osobito oprezno kod *A razreda (do $1500 "W"$)* i usmjerenih Yagi antena: nikad ne odašilji dok netko radi na krovu ili stoji ispred glavne latice antene!
  ],
  okvir-zamka[
    Kod ručne VHF/UHF stanice ($5 "W"$) drži antenu barem nekoliko centimetara od očiju dok odašilješ i koristi najmanju snagu dovoljnu za pouzdanu vezu.
  ]
)

#pagebreak()

// =========================================================================
// TEMA 6.6: SIGURAN RAD NA VISINI I NA TERENU
// =========================================================================
#zaglavlje-teme(
  poglavlje: "Poglavlje 6 · Mjerenja, smetnje i sigurnost",
  naslov: "Siguran rad na visini i na terenu",
  razred: "P + A",
  uvod: [
    Postavljanje antena na krovove, stupove ili planinske vrhove donosi najveći dio užitka u radioamaterizmu — ali i najveći fizički rizik. Najvažnija pravila staju u tri jednostavne kartice.
  ]
)

#vizualni-okvir(naslov: "Sigurnost kod dalekovoda, na stupu i na terenu (SOTA / POTA)")[
  #image("../slike/sigurnost_teren.svg", width: 100%)
]

#v(8pt)

#okvir-primjer(naslov: "Brza provjera prije podizanja prijenosnog stupa")[
  1. Pogledaj iznad glave u krugu dvostruke duljine stupa — ima li *dalekovoda* ili zračnih vodova?
  2. Provjeri vremensku prognozu: približava li se *grmljavina* ili jak vjetar?
  3. Jesu li sidra i klinovi dobro učvršćeni kako stup ne bi pao na ljude, šatore ili vozila?
]

#v(8pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  okvir-zapamti[
    Nijedan stup, antena ni SOTA aktivacija nisu važniji od zdravlja. Ako je vrijeme loše ili nisi siguran u sidrenje — *odgodi podizanje*.
  ],
  okvir-zamka[
    Kod rada s *LiPo / LiFePO₄* baterijama na terenu nikad ne ostavljaj neizolirane stezaljke u ruksaku s metalnim ključevima ili alatom — kratki spoj može izazvati požar!
  ]
)
