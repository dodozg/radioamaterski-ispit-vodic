// poglavlja/07_propisi_rad.typ — Poglavlje 7: Propisi, pravila rada i prva radioveza (teme 7.1 – 7.7)
#import "../template.typ": *

// =========================================================================
// TEMA 7.1: MEĐUNARODNI I HRVATSKI OKVIR
// =========================================================================
#zaglavlje-teme(
  poglavlje: "Poglavlje 7 · Propisi i pravila rada",
  naslov: "Međunarodni i hrvatski pravni okvir",
  razred: "P + A",
  uvod: [
    Radiovalovi ne poznaju državne granice — zato radioamaterski rad uređuju i svjetski i hrvatski propisi. Najvažnije je razlikovati tko donosi *dozvolu* i *nadzor* (HAKOM) od udruge koja okuplja radioamatere i vodi QSL biro (HRS).
  ]
)

#vizualni-okvir(naslov: "Od ITU Regije 1 i CEPT-a do HAKOM-a i Hrvatskog radioamaterskog saveza")[
  #image("../slike/propisi_okvir.svg", width: 100%)
]

#v(8pt)

#okvir-primjer(naslov: "Putovanje s radiopostajom u inozemstvo (CEPT T/R 61-01 i HAREC)")[
  Ako imaš *A razred* (*T/R 61-01*) i putuješ na kraći boravak (do *90 dana*) u CEPT ili pridruženu ne-CEPT državu (npr. SAD, Kanada, Australija):
  #v(2pt)
  1. Ne trebaš novu lokalnu dozvolu ni naknadu za spektar — ponesi HR dozvolu i osobnu iskaznicu.
  2. Ispred pozivne oznake stavljaš *prefiks domaćina* (npr. *$mono("DL/9A3ABC")$*) i poštuješ lokalna pravila.
  3. Za boravak *dulji od 3 mjeseca / preseljenje* služi *HAREC (T/R 61-02)* — izdavanje nacionalne dozvole bez ponovnog ispita.
]

#v(6pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  okvir-zapamti[
    Hrvatska je u *ITU Regiji 1* (*9A*), a rad uređuju *Članak S25*, *Rezolucija 640* i *NN 150/22*. Bez dozvole rade samo *SWL* i *ARG*; promjene podataka/uređaja prijavljuju se HAKOM-u u roku *15 dana*; za *ERP ≥ 100 W* potrebna je potvrda o sigurnosti.
  ],
  okvir-zamka[
    Radioamaterske veze služe isključivo za *osobno usavršavanje i komunikaciju bez naknade*. Zabranjen je *komercijalni promet*, oglašavanje, glazba i šifriranje! P razred na klupskoj postaji smije raditi kao A razred *samo uz nadzor* odgovornog A operatora.
  ]
)

#pagebreak()

// =========================================================================
// TEMA 7.2: PLANOVI POJASEVA (BANDPLAN) I DOPUŠTENE SNAGE
// =========================================================================
#zaglavlje-teme(
  poglavlje: "Poglavlje 7 · Propisi i pravila rada",
  naslov: "Planovi pojaseva (Bandplan) i dopuštene snage",
  razred: "P + A",
  uvod: [
    Da si telegrafisti (CW), digitalci (FT8) i govorne postaje (SSB) ne bi smetali jedni drugima, svaki je pojas podijeljen na namjenske dijelove — to zovemo *bandplan*. Poštovanje bandplana temelj je radioamaterske kulture.
  ]
)

#vizualni-okvir(naslov: "Primjer podjele pojasa 40 m te pregled pojaseva i snaga za P i A razred")[
  #image("../slike/bandplan.svg", width: 100%)
]

#v(8pt)

#okvir-primjer(naslov: "Gdje tražiš sugovornike na VHF (2 m) i UHF (70 cm)?")[
  - *$144","300 "MHz"$ (USB):* međunarodna pozivna frekvencija za SSB DX na $2 "m"$.
  - *$145","500 "MHz"$ (FM):* glavna simpleksna pozivna frekvencija na $2 "m"$.
  - *$144","800 "MHz"$ (FM):* europska APRS frekvencija (položaj i poruke).
  - *$433","500 "MHz"$ (FM):* glavna simpleksna pozivna frekvencija na $70 "cm"$.
]

#v(8pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  okvir-zapamti[
    U pravilu je *najniži dio* svakog pojasa rezerviran za najuže emisije (*CW*), slijede *digitalni načini*, a *gornji dio* pripada *foniji (SSB / FM)*.
  ],
  okvir-zamka[
    Bez fonije na *30 m* (maks. *250 W*, samo A1A/F1B), *2200 m* i *630 m* (maks. *1 W EIRP*). Posebne snage (A, NN 150/22): *60 m* (*15 W EIRP*), *6 m* (*500 W* na 50–50,5 MHz; *100 W* iznad), *4 m* (70–70,45 MHz, *10 W*), *≥ 2,3 GHz* (*150 W*).
  ]
)

#pagebreak()

// =========================================================================
// TEMA 7.3: POZIVNE OZNAKE I PREFIKSI
// =========================================================================
#zaglavlje-teme(
  poglavlje: "Poglavlje 7 · Propisi i pravila rada",
  naslov: "Pozivne oznake i prefiksi (9A)",
  razred: "P + A",
  uvod: [
    Pozivna oznaka jedinstveno je ime tvoje postaje u cijelom svijetu — kao registarska pločica vozila. Sastoji se od *prefiksa države*, *znamenke* i *sufiksa*, a po potrebi joj dodaješ oznaku za rad izvan stalne lokacije.
  ]
)

#vizualni-okvir(naslov: "Građa hrvatske pozivne oznake i značenje dodataka (/P, /M, /MM, /AM)")[
  #image("../slike/pozivna_oznaka.svg", width: 100%)
]

#v(8pt)

#okvir-primjer(naslov: "Najčešći susjedni i svjetski prefiksi na ispitu")[
  #table(
    columns: (1fr, 1fr, 1fr, 1fr),
    inset: 6.5pt,
    stroke: 0.5pt + c-border,
    fill: (_, y) => if y == 0 { c-tekst } else if calc.odd(y) { c-bg } else { white },
    text(fill: white, weight: "bold")[Prefiks], text(fill: white, weight: "bold")[Država],
    text(fill: white, weight: "bold")[Prefiks], text(fill: white, weight: "bold")[Država],
    [*9A*], [Hrvatska], [*I / IK / IZ*], [Italija],
    [*S5*], [Slovenija], [*DL / DJ / DK*], [Njemačka],
    [*E7*], [Bosna i Hercegovina], [*OE*], [Austrija],
    [*YU / YT*], [Srbija], [*HA / HG*], [Mađarska],
    [*4O*], [Crna Gora], [*G / M*], [Ujedinjeno Kraljevstvo],
    [*F*], [Francuska], [*W / K / N*], [SAD],
  )
]

#v(8pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  okvir-zapamti[
    Svoju pozivnu oznaku *moraš* izgovoriti na *početku* i na *kraju* svake veze, te najmanje svakih *10 minuta* tijekom duljeg razgovora. Za rad na plovilu (`/MM`) ili zrakoplovu (`/AM`) potrebno je *prethodno odobrenje zapovjednika*.
  ],
  okvir-zamka[
    Nikad ne upotrebljavaj *tuđu* pozivnu oznaku. Oznake s znamenkama *0* i *1* (npr. `9A1ABC`) u pravilu pripadaju *klubovima*, a pozivna oznaka *radioamatera slušatelja (SWL)* sastoji se od oznake *9A RS* i serijskog broja.
  ]
)

#pagebreak()

// =========================================================================
// TEMA 7.4: MEĐUNARODNA FONETSKA ABECEDA
// =========================================================================
#zaglavlje-teme(
  poglavlje: "Poglavlje 7 · Propisi i pravila rada",
  naslov: "Međunarodna fonetska abeceda (ICAO / ITU)",
  razred: "P + A",
  uvod: [
    Kad je veza slaba ili puna šuma, slova poput *B, D, P, T* ili *M, N* zvuče gotovo jednako. Zato se u cijelom svijetu pozivne oznake i imena slovkaju pomoću *standardne međunarodne fonetske abecede*.
  ]
)

#table(
  columns: (11%, 22.3%, 11%, 22.3%, 11%, 22.4%),
  inset: 7.5pt,
  stroke: 0.5pt + c-border,
  fill: (x, y) => if y == 0 { c-p } else if calc.even(x) { c-p-light } else { white },
  text(fill: white, weight: "bold")[Slovo], text(fill: white, weight: "bold")[Izgovor (fonetik)],
  text(fill: white, weight: "bold")[Slovo], text(fill: white, weight: "bold")[Izgovor (fonetik)],
  text(fill: white, weight: "bold")[Slovo], text(fill: white, weight: "bold")[Izgovor (fonetik)],
  [*A*], [Alfa], [*J*], [Juliett], [*S*], [Sierra],
  [*B*], [Bravo], [*K*], [Kilo], [*T*], [Tango],
  [*C*], [Charlie], [*L*], [Lima], [*U*], [Uniform],
  [*D*], [Delta], [*M*], [Mike], [*V*], [Victor],
  [*E*], [Echo], [*N*], [November], [*W*], [Whiskey],
  [*F*], [Foxtrot], [*O*], [Oscar], [*X*], [X-ray],
  [*G*], [Golf], [*P*], [Papa], [*Y*], [Yankee],
  [*H*], [Hotel], [*Q*], [Quebec], [*Z*], [Zulu],
  [*I*], [India], [*R*], [Romeo], [*—*], [—],
)

#v(10pt)

#okvir-primjer(naslov: "Kako slovkati hrvatsku pozivnu oznaku 9A3ABC/P?")[
  Izgovaraš jasno, mirno i bez žurbe:
  #v(3pt)
  *„Devet – Alfa – Tri – Alfa – Bravo – Charlie – kosa crta – Papa”*\
  *(na engleskom: „Nine – Alfa – Three – Alfa – Bravo – Charlie – stroke/portable – Papa”)*
]

#v(10pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  okvir-zapamti[
    Koristi isključivo *službenu ICAO/ITU abecedu* — u međunarodnom eteru sugovornik u Japanu ili SAD-u razumjet će *„Sierra”* i *„Quebec”*, ali neće razumjeti lokalne gradove ili imena.
  ],
  okvir-zamka[
    Kod slovkanja izbjegavaj kreativne zamjene poput *„America”* umjesto *Alfa* ili *„Spain”* umjesto *Sierra*. Uvijek je najbrže kad svi govore isti standard!
  ]
)

#pagebreak()

// =========================================================================
// TEMA 7.5: RST SUSTAV I NAJVAŽNIJI Q-KODOVI
// =========================================================================
#zaglavlje-teme(
  poglavlje: "Poglavlje 7 · Propisi i pravila rada",
  naslov: "RST sustav i najvažniji Q-kodovi",
  razred: "P + A",
  uvod: [
    Umjesto dugih rečenica, radioamateri diljem svijeta koriste *RST ljestvicu* za ocjenu signala i *Q-kodove* (skraćenice od 3 slova koje počinju slovom Q) — svi ih razumiju bez obzira na materinji jezik.
  ]
)

#grid(
  columns: (1fr, 1fr, 1fr),
  gutter: 8pt,
  block(fill: c-p-light, stroke: 0.7pt + c-p, radius: 5pt, inset: 8pt)[
    #text(weight: "bold", fill: c-p, size: 9pt)[R · Čitljivost (1–5)]\
    #set text(size: 8.3pt)
    *1* nečitljivo\
    *2* jedva čitljivo\
    *3* čitljivo uz teškoće\
    *4* čitljivo bez teškoća\
    *5* savršeno čitljivo
  ],
  block(fill: c-ok-bg, stroke: 0.7pt + c-ok, radius: 5pt, inset: 8pt)[
    #text(weight: "bold", fill: c-ok, size: 9pt)[S · Jačina (1–9)]\
    #set text(size: 8.3pt)
    *1* jedva zamjetljivo\
    *3* slab signal\
    *5* umjereno jak\
    *7* umjereno snažan\
    *9* izrazito jak signal
  ],
  block(fill: c-a-light, stroke: 0.7pt + c-a, radius: 5pt, inset: 8pt)[
    #text(weight: "bold", fill: c-a, size: 9pt)[T · Ton (samo CW, 1–9)]\
    #set text(size: 8.3pt)
    *1* grub, hrapav AC ton\
    *5* moduliran ton\
    *7* gotovo čist ton\
    *8* čist s malim tragom\
    *9* savršeno čist ton
  ],
)

#v(10pt)

#table(
  columns: (13%, 37%, 13%, 37%),
  inset: 6.5pt,
  stroke: 0.5pt + c-border,
  fill: (_, y) => if y == 0 { c-tekst } else if calc.odd(y) { c-bg } else { white },
  text(fill: white, weight: "bold")[Kod], text(fill: white, weight: "bold")[Značenje (izjava / s ? pitanje)],
  text(fill: white, weight: "bold")[Kod], text(fill: white, weight: "bold")[Značenje (izjava / s ? pitanje)],
  [*QRL*], [Frekvencija je zauzeta (je li slobodna?)], [*QSB*], [Signal blijedi / oscilira (feding)],
  [*QRM*], [Smetnje od drugih postaja], [*QSL*], [Potvrđujem prijam / QSL kartica],
  [*QRN*], [Atmosferske smetnje (grmljavina, šum)], [*QSO*], [Radioveza (spajanje dviju postaja)],
  [*QRO*], [Povećaj izlaznu snagu], [*QSY*], [Promijeni frekvenciju],
  [*QRP*], [Smanji snagu (rad malom snagom)], [*QTH*], [Moja lokacija (grad/mjesto)],
  [*QRZ*], [Tko me zove?], [*QRT*], [Prekidam rad / gasim postaju],
  [*QRV*], [Spreman sam za rad / prijam], [*QRX*], [Pričekaj trenutak, zvat ću te opet],
)

#v(8pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  okvir-zapamti[
    U *foniji (SSB/FM)* daju se *dvije* znamenke (*RS*, npr. *59*). U *telegrafiji (CW)* daju se *tri* znamenke (*RST*, npr. *599*).
  ],
  okvir-zamka[
    Ne miješaj *QRM* i *QRN*! *QRM* = *Man-made* (ljudi i druge postaje); *QRN* = *Nature* (priroda, grmljavina i atmosferski šum).
  ]
)

#pagebreak()

// =========================================================================
// TEMA 7.6: TIJEK JEDNE RADIOVEZE (QSO)
// =========================================================================
#zaglavlje-teme(
  poglavlje: "Poglavlje 7 · Propisi i pravila rada",
  naslov: "Tijek jedne radioveze (QSO) bez treme",
  razred: "P + A",
  uvod: [
    Prva radioveza uvijek donosi malo treme, ali obrazac je jednostavan i isti diljem svijeta. Ako slijediš pet koraka ispod, zvučat ćeš sigurno i profesionalno već prvog dana.
  ]
)

#vizualni-okvir(naslov: "Korak po korak od slušanja frekvencije do završnog pozdrava 73")[
  #image("../slike/tijek_qso.svg", width: 100%)
]

#v(8pt)

#okvir-primjer(naslov: "Najčešći kratki izrazi i brojevi u radiovezi")[
  - *CQ:* opći poziv · *DE:* „ovdje” / „od” · *K:* poziv za odašiljanje · *BK:* prekid u tijeku.
  - *AR / VA:* završetak odašiljanja / završetak rada · *PSE:* molim · *MSG:* poruka · *UR:* vaš.
  - *RPT:* ponovite (Repeat; repetitor je *RPTR*) · *YL / OM:* operaterka / operator · *73:* srdačni pozdravi.
  - *Dodatni Q-kodovi sa službenog ispita:* *QRG* (točna frekvencija), *QRK* (čitljivost), *QRS* (šalji sporije), *QTR* (točno vrijeme), *QRU* (imaš li što za mene).
]

#v(8pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  okvir-zapamti[
    Prvo pravilo dobrog operatora je *„slušaj, slušaj, slušaj!”*. Prije poziva provjeri da frekvencija nije zauzeta (osobito zbog postaja koje možda ne čuješ).
  ],
  okvir-zamka[
    Kod *repetitora* nemoj vikati „CQ” — dovoljno je reći svoju pozivnu oznaku i da si na prijamu, npr. *„9A3ABC, slušam na repetitoru”*.
  ]
)

#pagebreak()

// =========================================================================
// TEMA 7.7: DNEVNIK VEZA (LOG), UTC I HITNE SITUACIJE
// =========================================================================
#zaglavlje-teme(
  poglavlje: "Poglavlje 7 · Propisi i pravila rada",
  naslov: "Dnevnik veza (Log), UTC vrijeme i hitni pozivi",
  razred: "P + A",
  uvod: [
    Svaka održana veza bilježi se u *dnevnik veza (log)* prema jedinstvenom svjetskom vremenu (*UTC*) kako ne bi došlo do zabune zbog vremenskih zona. U slučaju prave opasnosti za ljudski život vrijede posebna pravila hitnog prometa.
  ]
)

#table(
  columns: (13%, 15%, 13%, 13%, 14%, 11%, 21%),
  inset: 6pt,
  stroke: 0.5pt + c-border,
  fill: (_, y) => if y == 0 { c-p } else { white },
  text(fill: white, weight: "bold")[Datum], text(fill: white, weight: "bold")[UTC (poč–kraj)],
  text(fill: white, weight: "bold")[Postaja], text(fill: white, weight: "bold")[Frekv.],
  text(fill: white, weight: "bold")[Način / P], text(fill: white, weight: "bold")[RS(T)],
  text(fill: white, weight: "bold")[Lokacija / Op.],
  [2026-12-25], [18:42–18:48], [`DL2XYZ`], [7,125 MHz], [LSB / 50 W], [59 / 59], [München · 9A3ABC],
  [2026-12-25], [19:05–19:09], [`S51AA`], [145,600], [FM / 10 W], [59 / 58], [Ljubljana · 9A3ABC],
  [2026-12-25], [19:15–19:17], [`I2KLM`], [14,074], [FT8 / 25 W], [-08 / -12], [Milano · 9A3ABC],
)

#v(10pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  block(fill: c-a-light, stroke: (left: 3.5pt + c-a, rest: 0.5pt + rgb("#FCD34D")), radius: (right: 5pt), inset: 10pt)[
    #text(weight: "bold", fill: c-a, size: 9.5pt)[SVJETSKO VRIJEME (UTC)]\
    #v(3pt)
    Hrvatska zimi (CET) = *UTC + 1 h*\
    Hrvatska ljeti (CEST) = *UTC + 2 h*\
    #v(2pt)
    *Primjer:* U 20:00 zimi po hrvatskom vremenu u log upisuješ *19:00 UTC*.
  ],
  block(fill: c-warn-bg, stroke: (left: 3.5pt + c-warn, rest: 0.5pt + rgb("#FECACA")), radius: (right: 5pt), inset: 10pt)[
    #text(weight: "bold", fill: c-warn, size: 9.5pt)[HITNA POGIBELJ (NAJVIŠI PRIORITET)]\
    #v(3pt)
    *Fonija:* *MAYDAY, MAYDAY, MAYDAY*\
    *Telegrafija (CW):* *SOS* (`...---...`)\
    #v(2pt)
    Svi ostali odmah *prekidaju rad* i slušaju kako bi pomogli!
  ],
)

#v(10pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  okvir-zapamti[
    *Pravila dnevnika (NN 150/22 čl. 20.):* obvezan za nepokretne postaje i plovila (uvezana bilježnica bez olovke/praznih redaka ili PC s mogućnošću ispisa) i *čuva se najmanje 12 mjeseci* od zadnjeg zapisa. QTH lokator (npr. `JN75XT` za Zagreb) precizno označava lokaciju.
  ],
  okvir-zamka[
    Kod *hitnog poziva (MAYDAY / SOS)* najvažnije je zapisati *točnu lokaciju, prirodu opasnosti i broj ugroženih osoba* te odmah obavijestiti nadležnu službu (*112*).
  ]
)
