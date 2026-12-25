// poglavlja/04_superhet_primjer.typ — Ogledna stranica za Poglavlje 4: Superheterodinski prijamnik
#import "../template.typ": *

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
  Slušaš postaju na *$7","100\ "MHz"$*, a lokalni oscilator radi na *$16","100\ "MHz"$*. Što izlazi iz mješača?

  #v(3pt)
  Na izlazu mješača nastaju *razlika* i *zbroj* ulaznih frekvencija:
  - *Razlika:* $f_"MF" = f_"LO" - f_"ul" = 16","100\ "MHz" - 7","100\ "MHz" = bold(9","000\ "MHz")$ *(prolazi kroz MF filtar)*
  - *Zbroj:* $16","100\ "MHz" + 7","100\ "MHz" = 23","200\ "MHz"$ *(MF filtar ovaj signal odbacuje)*
]

#v(8pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  okvir-zapamti[
    Dva susjedna sklopa imaju dva potpuno različita računa: na *ulaznom krugu (2)* tražiš rezonanciju ($f_0$), a na *mješaču (3)* samo zbrajaš i oduzimaš frekvencije.
  ],
  okvir-zamka[
    U ispitnim pitanjima sklop 5 često se zove *„detektor”*. To je stariji naziv za *demodulator* — ne znači da sklop samo „otkriva” ima li signala, nego iz njega izdvaja govor ili ton.
  ]
)
