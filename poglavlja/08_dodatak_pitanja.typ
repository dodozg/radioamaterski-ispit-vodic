// poglavlja/08_dodatak_pitanja.typ — Dodatak A: 100 službenih ispitnih pitanja + Simulacija ispita (P i A razred)
#import "../template.typ": *

#let pitanje(br: 1, r: "P", tekst: "", odg: "", obj: "") = {
  let boja = if r == "A" { c-a } else { c-p }
  block(
    width: 100%,
    inset: (x: 6pt, y: 3.6pt),
    stroke: (bottom: 0.4pt + c-border),
    breakable: false,
  )[
    #grid(
      columns: (20pt, 1fr, auto),
      gutter: 5pt,
      text(weight: "bold", fill: boja, size: 8.2pt)[#br.],
      [
        #set text(size: 8pt)
        *#tekst* #h(3pt) #text(fill: c-ok, weight: "bold")[→ #odg] #text(fill: c-muted)[(#obj)]
      ],
      box(fill: boja, inset: (x: 4pt, y: 1.5pt), radius: 2.5pt, text(fill: white, size: 6.3pt, weight: "bold")[#r])
    )
  ]
}

// =========================================================================
// DODATAK A — STRANICA 1: PITANJA 1–20 (POGLAVLJA 1 I 2)
// =========================================================================
#zaglavlje-teme(
  poglavlje: "Dodatak A · Službena provjera znanja (1/6)",
  naslov: "Pitanja 1 – 20: Elektrotehnika i komponente",
  razred: "P + A",
  uvod: [
    Ova zbirka od *100 pitanja* usklađena je sa službenim ispitnim bankama HRS-a (P i A razred) i Pravilnikom NN 150/22. Oznaka *P* vrijedi za oba razreda, a *A* označava dodatno gradivo za A razred.
  ]
)

#text(size: 8.6pt, weight: "bold", fill: c-p)[POGLAVLJE 1 · ELEKTRIČNA TEORIJA I STRUJNI KRUGOVI]
#v(2pt)
#pitanje(br: 1, r: "P", tekst: "Najmanji dio materije koji zadržava svojstva elementa je:", odg: "Atom", obj: "Sastoji se od protona, neutrona i elektrona.")
#pitanje(br: 2, r: "P", tekst: "Koji je materijal dobar vodič, a koji poluvodič?", odg: "Bakar (vodič), silicij (poluvodič)", obj: "Keramika i guma su izolatori.")
#pitanje(br: 3, r: "P", tekst: "Na 12 V spojen je otpornik od 240 Ω. Kolika je struja?", odg: "50 mA (0,05 A)", obj: "I = U / R = 12 / 240.")
#pitanje(br: 4, r: "P", tekst: "Koliko je 2,5 kΩ izraženo u omima?", odg: "2500 Ω", obj: "Prefiks k = ×1000.")
#pitanje(br: 5, r: "P", tekst: "Postaja troši 60 W na 12 V. Kolika struja teče kabelom?", odg: "5 A", obj: "I = P / U = 60 / 12.")
#pitanje(br: 6, r: "P", tekst: "Ako se struja kroz isti otpornik udvostruči, snaga se poveća:", odg: "4 puta", obj: "P = I² · R.")
#pitanje(br: 7, r: "P", tekst: "Dva otpornika od 100 Ω spojena paralelno daju:", odg: "50 Ω", obj: "Jednaki paralelno: R / 2.")
#pitanje(br: 8, r: "P", tekst: "Ukupni otpor serijski spojenih 30 Ω i 70 Ω je:", odg: "100 Ω", obj: "U seriji se zbrajaju.")
#pitanje(br: 9, r: "P", tekst: "Period AC signala je 0,02 s. Kolika je frekvencija?", odg: "50 Hz", obj: "f = 1 / T = 1 / 0,02.")
#pitanje(br: 10, r: "P", tekst: "Koliki je približni vršni napon mreže od 230 V ef?", odg: "325 V", obj: "U_max = 230 × 1,414.")

#v(6pt)
#text(size: 8.6pt, weight: "bold", fill: c-p)[POGLAVLJE 2 · KOMPONENTE, TITRAJNI KRUG I FILTRI]
#v(2pt)
#pitanje(br: 11, r: "P", tekst: "Kako se ponaša kondenzator prema istosmjernoj struji (DC)?", odg: "Blokira je", obj: "Kad se napuni, struja prestaje.")
#pitanje(br: 12, r: "P", tekst: "Dva kondenzatora od 100 pF spojena paralelno daju:", odg: "200 pF", obj: "Paralelno se kapaciteti zbrajaju.")
#pitanje(br: 13, r: "P", tekst: "Dva kondenzatora od 100 pF spojena serijski daju:", odg: "50 pF", obj: "Obrnuto od otpornika.")
#pitanje(br: 14, r: "P", tekst: "Transformator radi isključivo na:", odg: "Izmjeničnoj struji (AC)", obj: "Potrebna je promjena magnetskog polja.")
#pitanje(br: 15, r: "A", tekst: "U čistoj zavojnici na AC, što prednjači za 90°?", odg: "Napon prednjači struji", obj: "U kondenzatoru struja prednjači naponu.")
#pitanje(br: 16, r: "A", tekst: "Kako se mijenjaju X_L i X_C kad frekvencija raste?", odg: "X_L raste, X_C pada", obj: "X_L = 2πfL; X_C = 1 / (2πfC).")
#pitanje(br: 17, r: "P", tekst: "Koja dioda mijenja kapacitet ovisno o zapornom naponu?", odg: "Varikap dioda", obj: "Koristi se za ugađanje VCO/PLL.")
#pitanje(br: 18, r: "P", tekst: "Tri nožice bipolarnog tranzistora (BJT) su:", odg: "Baza, Kolektor, Emiter", obj: "FET ima Gate, Drain, Source.")
#pitanje(br: 19, r: "P", tekst: "Ako povećamo C u titrajnom krugu 4 puta, rezonantna f₀:", odg: "Pada 2 puta (na polovicu)", obj: "f₀ ~ 1 / √C.")
#pitanje(br: 20, r: "P", tekst: "Koji filtar stavljaš na izlaz KV odašiljača protiv harmonika?", odg: "Niskopropusni (LPF)", obj: "Propušta radnu f₀, guši 2f₀, 3f₀...")

#pagebreak()

// =========================================================================
// DODATAK A — STRANICA 2: PITANJA 21–40 (POGLAVLJA 3 I 4)
// =========================================================================
#zaglavlje-teme(
  poglavlje: "Dodatak A · Službena provjera znanja (2/6)",
  naslov: "Ispitna pitanja 21 – 40: Odašiljači i prijamnici",
  razred: "P + A",
  uvod: [
    Provjera poznavanja decibela, vrsta modulacija (CW, SSB, AM, FM), blok-shema odašiljača i superheterodinskog prijamnika, zrcalne frekvencije i digitalnih načina rada.
  ]
)

#text(size: 8.6pt, weight: "bold", fill: c-p)[POGLAVLJE 3 · MODULACIJA, ODAŠILJAČ I DIGITALNI RAD]
#v(2pt)
#pitanje(br: 21, r: "A", tekst: "Povećanje snage za +3 dB i +10 dB znači povećanje od:", odg: "2× (+3 dB) i 10× (+10 dB)", obj: "+20 dB = 100× snaga.")
#pitanje(br: 22, r: "A", tekst: "Koji omjer napona odgovara dobitku od +6 dB?", odg: "2 puta", obj: "20 · log₁₀(2) ≈ 6 dB.")
#pitanje(br: 23, r: "A", tekst: "Odašiljač troši 200 W DC i daje 100 W RF. Djelotvornost η je:", odg: "50 %", obj: "η = (P_iz / P_ul) × 100 %.")
#pitanje(br: 24, r: "P", tekst: "Koja vrsta emisije zauzima najužu širinu pojasa?", odg: "CW (A1A)", obj: "Približno 100–500 Hz.")
#pitanje(br: 25, r: "P", tekst: "Koji se bočni pojas uobičajeno koristi na 40 m i 80 m?", odg: "LSB (donji)", obj: "Iznad 10 MHz i na UKV koristi se USB.")
#pitanje(br: 26, r: "P", tekst: "Čemu služi odvojni stupanj (buffer) iza oscilatora?", odg: "Stabilizira frekvenciju oscilatora", obj: "Sprječava pomak pod opterećenjem.")
#pitanje(br: 27, r: "A", tekst: "Koji sklop u SSB odašiljaču potiskuje nosilac?", odg: "Balansni modulator", obj: "Kristalni filtar zatim briše drugi pojas.")
#pitanje(br: 28, r: "A", tekst: "Koja klasa pojačala je nužna za čisti SSB signal?", odg: "Linearna (klasa A ili AB)", obj: "Klasa C stvara jake harmonike i splatter.")
#pitanje(br: 29, r: "P", tekst: "Standardna brzina RTTY-a i značenje kratice SSTV:", odg: "45,45 Bd · nepokretna slika", obj: "Službena pitanja iz P i A banke.")
#pitanje(br: 30, r: "P", tekst: "Što je Packet Radio i koja je EU APRS frekvencija na 2 m?", odg: "Paketni prijenos · 144,800 MHz", obj: "Koristi provjeru pogrešaka (CRC).")

#v(6pt)
#text(size: 8.6pt, weight: "bold", fill: c-p)[POGLAVLJE 4 · SUPERHETERODINSKI PRIJAMNIK]
#v(2pt)
#pitanje(br: 31, r: "P", tekst: "Koji sklop pretvara ulazni signal u stalnu međufrekvenciju?", odg: "Mješač + lokalni oscilator", obj: "f_MF = |f_LO − f_ul|.")
#pitanje(br: 32, r: "P", tekst: "f_ul = 7,1 MHz, f_LO = 16,1 MHz. Kolika je MF?", odg: "9,0 MHz", obj: "16,1 − 7,1 = 9,0 MHz.")
#pitanje(br: 33, r: "A", tekst: "Za f_ul = 14,2 MHz i MF = 455 kHz (f_LO > f_ul), zrcalna je:", odg: "15,110 MHz", obj: "f_ul + 2 · f_MF.")
#pitanje(br: 34, r: "P", tekst: "Stariji naziv za demodulator na ispitima je:", odg: "Detektor", obj: "Izdvaja govor/ton iz nosioca.")
#pitanje(br: 35, r: "P", tekst: "Za prijam CW i SSB signala neophodan je:", odg: "BFO (produkt detektor)", obj: "Vraća potisnuti nosilac.")
#pitanje(br: 36, r: "P", tekst: "Koji sklop u FM prijamniku uklanja smetnje amplitude?", odg: "Limiter (ograničivač)", obj: "Stoji ispred diskriminatora.")
#pitanje(br: 37, r: "P", tekst: "Sposobnost odvajanja željene postaje od jakog susjeda je:", odg: "Selektivnost", obj: "Ovisi ponajviše o MF filtru.")
#pitanje(br: 38, r: "P", tekst: "Koji prijamnik je osjetljiviji: 0,15 µV ili 0,5 µV?", odg: "0,15 µV", obj: "Manji potreban napon = bolja osjetljivost.")
#pitanje(br: 39, r: "P", tekst: "Čemu služe AGC i squelch u prijamniku?", odg: "Stalna glasnoća · prigušenje šuma", obj: "Squelch gasi zvučnik kad nema FM signala.")
#pitanje(br: 40, r: "P", tekst: "Jedan S-stupanj na S-metru približno iznosi:", odg: "6 dB", obj: "4× veća snaga, 2× veći napon.")

#pagebreak()

// =========================================================================
// DODATAK A — STRANICA 3: PITANJA 41–60 (POGLAVLJA 5 I 6)
// =========================================================================
#zaglavlje-teme(
  poglavlje: "Dodatak A · Službena provjera znanja (3/6)",
  naslov: "Ispitna pitanja 41 – 60: Antene, širenje i sigurnost",
  razred: "P + A",
  uvod: [
    Valna duljina, dipol, Yagi, SWR, ionosfera, 2 m kanali i repetitori te najvažnija pitanja iz mjerenja, EMC smetnji i električne sigurnosti.
  ]
)

#text(size: 8.6pt, weight: "bold", fill: c-p)[POGLAVLJE 5 · ANTENE, VODOVI, ŠIRENJE I REPETITORI]
#v(2pt)
#pitanje(br: 41, r: "P", tekst: "Kolika je približna valna duljina signala od 14 MHz?", odg: "21,4 m (pojas 20 m)", obj: "λ = 300 / 14.")
#pitanje(br: 42, r: "P", tekst: "Približna ukupna duljina dipola za 7,1 MHz iznosi:", odg: "20,1 m", obj: "L = 142,5 / 7,1.")
#pitanje(br: 43, r: "P", tekst: "Gdje je na poluvalnom dipolu najveća struja?", odg: "U sredini (napojna točka)", obj: "Na krajevima je najveći napon.")
#pitanje(br: 44, r: "P", tekst: "Najdulji element na Yagi anteni je:", odg: "Reflektor", obj: "Direktori su najkraći.")
#pitanje(br: 45, r: "P", tekst: "Čemu služi balun 1:1 na sredini dipola?", odg: "Prilagođava nesimetrični kabel", obj: "Sprječava RF struju po plaštu.")
#pitanje(br: 46, r: "P", tekst: "Na 50 Ω kabel spojena je čista antena od 150 Ω. SWR je:", odg: "3:1", obj: "150 / 50 = 3:1.")
#pitanje(br: 47, r: "P", tekst: "Koji sloj ionosfere danju guši 80 m i 160 m, a noću nestaje?", odg: "D sloj", obj: "F sloj omogućuje daleke DX skokove.")
#pitanje(br: 48, r: "A", tekst: "Što označava kratica MUF kod širenja valova?", odg: "Najveća uporabljiva frekvencija", obj: "Iznad MUF val prolazi kroz ionosferu.")
#pitanje(br: 49, r: "P", tekst: "Frekvencija simpleksnog kanala V40 (S20) i V16 (S8) na 2 m:", odg: "145,500 MHz i 145,200 MHz", obj: "Službena pitanja iz banke.")
#pitanje(br: 50, r: "P", tekst: "Izlaz repetitora RV48 (R0) i ulaz repetitora RV60 (R6):", odg: "145,600 MHz · 145,150 MHz", obj: "Pomak na 2 m je −600 kHz.")

#v(6pt)
#text(size: 8.6pt, weight: "bold", fill: c-p)[POGLAVLJE 6 · MJERENJA, SMETNJE (EMC) I SIGURNOST]
#v(2pt)
#pitanje(br: 51, r: "P", tekst: "Kako se spajaju voltmetar, ampermetar i ommetar?", odg: "V paralelno, A serijski, Ω bez nap.", obj: "Ampermetar paralelno = kratki spoj!")
#pitanje(br: 52, r: "P", tekst: "Koji je prvi korak kod sumnje na TVI smetnje susjedu?", odg: "Provjeriti vlastitu postaju", obj: "Test s umjetnom antenom 50 Ω.")
#pitanje(br: 53, r: "P", tekst: "Koji filtar ide na ulaz TV prijamnika kod KV smetnji?", odg: "Visokopropusni (HPF)", obj: "Blokira niske KV frekvencije.")
#pitanje(br: 54, r: "P", tekst: "Koja vrijednost AC struje kroz srce je smrtonosna?", odg: "Iznad 50 mA", obj: "FID/RCD sklopka isključuje na 30 mA.")
#pitanje(br: 55, r: "P", tekst: "Što je nužno učiniti prije rada u cijevnom pojačalu?", odg: "Izvući utikač i isprazniti kond.", obj: "Kondenzatori drže visoki napon.")
#pitanje(br: 56, r: "P", tekst: "Zašto se za RF uzemljenje koristi široka bakrena traka?", odg: "Ima manji induktivitet na VF", obj: "Tanka žica ima velik otpor na RF.")
#pitanje(br: 57, r: "P", tekst: "Kad se udvostruči udaljenost od antene, gustoća RF pada:", odg: "4 puta", obj: "Zakon kvadrata udaljenosti (1/r²).")
#pitanje(br: 58, r: "P", tekst: "Kod strujnog udara, koji je apsolutno prvi korak pomoći?", odg: "Prekinuti napajanje", obj: "Tek onda prići unesrećenom i zvati 112.")
#pitanje(br: 59, r: "P", tekst: "Koliki razmak treba držati od zračnih dalekovoda pri montaži?", odg: "Najmanje 2× duljina stupa/antene", obj: "Antena nikad ne smije pasti na vod.")
#pitanje(br: 60, r: "P", tekst: "Čemu služi umjetna antena (dummy load) od 50 Ω?", odg: "Testiranje odašiljača bez zračenja", obj: "Ne ometa druge postaje u eteru.")

#pagebreak()

// =========================================================================
// DODATAK A — STRANICA 4: PITANJA 61–80 (PROPISI I PRAVILA RADA)
// =========================================================================
#zaglavlje-teme(
  poglavlje: "Dodatak A · Službena provjera znanja (4/6)",
  naslov: "Pitanja 61 – 80: Službeni propisi (RH i ITU)",
  razred: "P + A",
  uvod: [
    Pitanja izravno usklađena sa službenim bankama `RA_ispiti_8` i `RA_ispiti_11` (Hrvatski i međunarodni propisi) te Pravilnikom NN 150/22.
  ]
)

#text(size: 8.6pt, weight: "bold", fill: c-p)[POGLAVLJE 7 · HRVATSKI I MEĐUNARODNI PROPISI]
#v(2pt)
#pitanje(br: 61, r: "P", tekst: "Radioamater je fizička osoba koja se bavi radiotehnikom:", odg: "Isključivo iz osobnih razloga, bez naknade", obj: "Zabranjen je komercijalni rad.")
#pitanje(br: 62, r: "P", tekst: "U kojoj se ITU/IARU regiji nalazi Republika Hrvatska?", odg: "Regija 1", obj: "Međunarodni prefiks: 9A.")
#pitanje(br: 63, r: "P", tekst: "Koja ustanova izdaje dozvole i nadzire spektar u RH?", odg: "HAKOM", obj: "HRS je krovna udruga radioamatera.")
#pitanje(br: 64, r: "P", tekst: "S čime je usklađen ispitni program za P, a s čime za A razred?", odg: "ERC Report 32 (P) · CEPT T/R 61-02 (A)", obj: "Službeno ispitno pitanje.")
#pitanje(br: 65, r: "P", tekst: "Koja CEPT preporuka uređuje privremeni rad A razreda vani?", odg: "CEPT T/R 61-01", obj: "Za P razred: ECC/REC/(05)06.")
#pitanje(br: 66, r: "P", tekst: "Najveća dopuštena vršna snaga (PEP) za P i A razred:", odg: "100 W (P) · 1500 W (A, uz iznimke)", obj: "Prema Pravilniku NN 150/22.")
#pitanje(br: 67, r: "A", tekst: "Maksimalna snaga za A razred na 135,7–137,8 kHz (2200 m):", odg: "1 W EIRP (bez fonije!)", obj: "Samo A razred.")
#pitanje(br: 68, r: "A", tekst: "Maksimalna snaga za A razred na 70 MHz (4 m) i 50 MHz (6 m):", odg: "10 W (4 m) · 500 W / 100 W (6 m)", obj: "NN 150/22: 500 W (50–50,5), 100 W (50,5–51,9); stara banka: 100 W.")
#pitanje(br: 69, r: "A", tekst: "Smije li se na 30 m (10,100–10,150 MHz) raditi telefonijom?", odg: "Ne! (samo CW i uski digitalni)", obj: "Isto vrijedi i za 2200 m.")
#pitanje(br: 70, r: "P", tekst: "Koliki je rok čekanja za ponovni izlazak na nepoloženi ispit?", odg: "Najmanje 2 mjeseca", obj: "Jednako za P i A razred.")
#pitanje(br: 71, r: "P", tekst: "Od čega se sastoji pozivna oznaka radioamatera slušatelja?", odg: "Oznake „9A RS” i serijskog broja", obj: "SWL — samo prijam.")
#pitanje(br: 72, r: "P", tekst: "Koliko često treba odašiljati pozivni znak tijekom veze?", odg: "Na početku, kraju i svakih 10 min", obj: "Na običnom jeziku ili CW.")
#pitanje(br: 73, r: "P", tekst: "Koji dodatak stavljaš za rad iz vozila, s broda i s terena?", odg: "/M (vozilo), /MM (brod), /P (prijenosna)", obj: "/AM za zrakoplov.")
#pitanje(br: 74, r: "P", tekst: "Kako se NE smiju unositi podaci u papirnati dnevnik postaje?", odg: "Običnom olovkom (niti s praznim retcima)", obj: "Mora biti uvezana bilježnica ili PC.")
#pitanje(br: 75, r: "P", tekst: "Koji članak ITU RR-a i koja Rezolucija uređuju hitni rad?", odg: "Članak S25 · Rezolucija br. 640", obj: "Prirodne katastrofe i nesreće.")
#pitanje(br: 76, r: "P", tekst: "Jesu li radioamaterski pojasevi uvijek isključivo amaterski?", odg: "Ne (dijele se na primarne i sekundarne)", obj: "Na sekundarnim ne smijemo smetati primarnim.")
#pitanje(br: 77, r: "P", tekst: "Je li radioamater obvezan sudjelovati u natjecanjima?", odg: "Ne (dobrovoljno je)", obj: "Službeno pitanje iz pravila.")
#pitanje(br: 78, r: "P", tekst: "Koji je primjer ispravnog Maidenhead QTH lokatora za Zagreb?", odg: "JN75XT", obj: "2 slova + 2 znamenke + 2 slova.")
#pitanje(br: 79, r: "P", tekst: "Što radiš ako čuješ poziv pogibelji MAYDAY ili SOS?", odg: "Odmah prekidaš rad, slušaš i pomažeš", obj: "Obavijesti službu 112.")
#pitanje(br: 80, r: "P", tekst: "Ako je u Hrvatskoj zimi 20:00 (CET), koliko je po UTC-u?", odg: "19:00 UTC", obj: "Zimi −1 h; ljeti (CEST) −2 h.")

#pagebreak()

// =========================================================================
// DODATAK A — STRANICA 5: PITANJA 81–100 (OPERATIVA, Q-KODOVI I PREFIKSI)
// =========================================================================
#zaglavlje-teme(
  poglavlje: "Dodatak A · Službena provjera znanja (5/6)",
  naslov: "Ispitna pitanja 81 – 100: Q-kodovi, kratice i prefiksi",
  razred: "P + A",
  uvod: [
    Završnih 20 pitanja izravno pokriva operativna pravila, službene Q-kodove, kratice i međunarodne pozivne prefikse iz `RA_ispiti_7` i `RA_ispiti_10`.
  ]
)

#text(size: 8.6pt, weight: "bold", fill: c-p)[OPERATIVNA PRAVILA, Q-KODOVI I PREFIKSI]
#v(2pt)
#pitanje(br: 81, r: "P", tekst: "Što znači QRL? prije nego što uputiš opći poziv CQ?", odg: "Je li frekvencija zauzeta?", obj: "Uvijek slušaj i provjeri!")
#pitanje(br: 82, r: "P", tekst: "Razlika između QRM i QRN je:", odg: "QRM = druge postaje · QRN = atmosfera", obj: "Man-made vs. Nature.")
#pitanje(br: 83, r: "P", tekst: "Koji Q-kod znači „Smanji snagu odašiljača”?", odg: "QRP", obj: "QRO = povećaj snagu.")
#pitanje(br: 84, r: "P", tekst: "Što znače QRG? i QTR? na službenom ispitu?", odg: "Točna frekvencija? · Koliko je sati?", obj: "Službeni Q-kodovi.")
#pitanje(br: 85, r: "P", tekst: "Što znače QRK? i QRS?", odg: "Čitljivost signala? · Šaljite sporije", obj: "QRK ide od 1 do 5.")
#pitanje(br: 86, r: "P", tekst: "Što znače QRZ? i QRU?", odg: "Tko me zove? · Imaš li što za mene?", obj: "QRT = prekidam rad.")
#pitanje(br: 87, r: "P", tekst: "Što znače QSB i QSY?", odg: "Feding signala · Promijeni frekvenciju", obj: "QSL = potvrda prijama.")
#pitanje(br: 88, r: "P", tekst: "Što označavaju kratice TX, RX i RPT?", odg: "Odašiljač · Prijamnik · Ponovite (Repeat)", obj: "Službena HRS banka (repetitor je RPTR).")
#pitanje(br: 89, r: "P", tekst: "Kojom kraticom označavamo operaterku (ženu), a kojom operatora?", odg: "YL (operaterka) · OM (operator)", obj: "Pitanje iz službene banke.")
#pitanje(br: 90, r: "P", tekst: "Što znače kratice AR, BK i PSE u telegrafiji?", odg: "Kraj odašiljanja · Prekid · Molim", obj: "VA/SK = završetak rada.")
#pitanje(br: 91, r: "P", tekst: "Koliko znamenki ima izvješće u foniji (RS), a koliko u CW (RST)?", odg: "2 znamenke (59) · 3 znamenke (599)", obj: "T = kvaliteta tona u CW.")
#pitanje(br: 92, r: "P", tekst: "Kako se po ICAO/ITU fonetskoj abecedi slovka „9A3QZ”?", odg: "Nine Alfa Three Quebec Zulu", obj: "Uvijek službena abeceda.")
#pitanje(br: 93, r: "P", tekst: "Kojim državama pripadaju prefiksi S5, E7 i YU?", odg: "Slovenija · BiH · Srbija", obj: "4O = Crna Gora.")
#pitanje(br: 94, r: "P", tekst: "Kojim državama pripadaju prefiksi OE, HA i DL?", odg: "Austrija · Mađarska · Njemačka", obj: "I = Italija, F = Francuska.")
#pitanje(br: 95, r: "P", tekst: "Koji je dio 2-metarskog područja dodijeljen radioamaterima u RH?", odg: "144 – 146 MHz", obj: "70 cm je 430 – 440 MHz.")
#pitanje(br: 96, r: "P", tekst: "Koji je dio 80 m i 40 m pojasa dodijeljen u RH?", odg: "3,5 – 3,8 MHz · 7,0 – 7,2 MHz", obj: "20 m: 14,0–14,35 MHz (P: 14,04–14,15 i 14,28–14,35).")
#pitanje(br: 97, r: "P", tekst: "Koji je dio 15 m i 10 m pojasa dodijeljen u RH?", odg: "21,0 – 21,45 MHz · 28,0 – 29,7 MHz", obj: "Oba dostupna za P i A razred.")
#pitanje(br: 98, r: "A", tekst: "Koji je dio 17 m i 23 cm pojasa dodijeljen A razredu u RH?", odg: "18,068–18,168 MHz · 1240–1300 MHz", obj: "17 m je WARC pojas.")
#pitanje(br: 99, r: "P", tekst: "Što znači pozdrav 73 na kraju radioveze?", odg: "Srdačni pozdravi", obj: "Nikad se ne govori u množini.")
#pitanje(br: 100, r: "P", tekst: "Što je najvažnije pravilo prije svakog odašiljanja?", odg: "Slušaj frekvenciju i ne ometaj druge!", obj: "Temelj radioamaterske etike.")

#pagebreak()

// =========================================================================
// DODATAK A — STRANICA 6: SIMULACIJA SLUŽBENOG ISPITA (P I A RAZRED)
// =========================================================================
#zaglavlje-teme(
  poglavlje: "Dodatak A · Završni test (6/6)",
  naslov: "Simulacija službenog ispita (P razred i A razred)",
  razred: "P + A",
  uvod: [
    Testiraj se bez gledanja u knjigu! Ovaj mini-test ima 10 zadataka (15 min, cilj *≥ 8/10*), dok službeni HRS ispit traje *90 min* za P razred (*60 pitanja, prag ≥ 60%* po cjelini, *0 €*) i *105 min* za A razred (*80 pitanja, prag ≥ 70%* po cjelini, *30 €*).
  ]
)

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  block(fill: c-p-light, stroke: 0.8pt + c-p, radius: 6pt, inset: 10pt)[
    #text(size: 10pt, weight: "bold", fill: c-p)[MINI ISPIT · P RAZRED (10 PITANJA)]
    #v(5pt)
    #set text(size: 8.2pt)
    *1.* Na $12 "V"$ spojen je otpornik od $60 Omega$. Kolika struja teče?\
    *2.* Koliki je ukupni kapacitet dvaju kondenzatora od $50 "pF"$ u paraleli?\
    *3.* Koja modulacija zauzima najmanju širinu pojasa (CW, SSB, AM, FM)?\
    *4.* Kako se spaja ampermetar u strujni krug?\
    *5.* Izračunaj valnu duljinu za frekvenciju $145 "MHz"$ ($2 "m"$).\
    *6.* Koji je pomak frekvencije za $2 "m"$ FM repetitore u Europi?\
    *7.* Što znači Q-kod `QRN`, a što `QRM`?\
    *8.* Kolika je najveća dopuštena snaga (PEP) za P razred?\
    *9.* S čime je usklađen ispitni program za P razred?\
    *10.* Što znači međunarodni poziv `MAYDAY`?
  ],
  block(fill: c-a-light, stroke: 0.8pt + c-a, radius: 6pt, inset: 10pt)[
    #text(size: 10pt, weight: "bold", fill: c-a)[MINI ISPIT · A RAZRED (10 PITANJA)]
    #v(5pt)
    #set text(size: 8.2pt)
    *1.* Povećanje snage s $10 "W"$ na $200 "W"$ iznosi koliko dB?\
    *2.* Kolika je reaktancija zavojnice $L = 1 mu"H"$ na $10 "MHz"$?\
    *3.* U čistom kondenzatoru na AC: prednjači li struja ili napon za $90 degree$?\
    *4.* Koja klasa pojačala je obvezna za SSB i koji sklop potiskuje nosilac?\
    *5.* $f_"ul" = 14","2 "MHz"$, $f_"MF" = 455 "kHz"$, $f_"LO" > f_"ul"$. Kolika je $f_"zrc"$?\
    *6.* Ako je $P_"ul" = 250 "W"$ DC, a $P_"iz" = 150 "W"$ RF, kolika je $eta$?\
    *7.* Što označava kratica `MUF` u širenju kratkih valova?\
    *8.* Smije li se na $30 "m"$ ($10","1$–$10","15 "MHz"$) raditi fonijom?\
    *9.* Kolika je maks. snaga A razreda na $70 "MHz"$ i na $135","7 "kHz"$?\
    *10.* S kojom CEPT preporukom je usklađen ispit A razreda (HAREC)?
  ],
)

#v(12pt)

#okvir-primjer(naslov: "Ključ rješenja (provjeri tek kad završiš test!)")[
  #set text(size: 8.3pt)
  *P razred:* *1.* $0","2 "A"$ ($200 "mA"$) · *2.* $100 "pF"$ · *3.* CW (A1A) · *4.* Serijski · *5.* $approx 2","07 "m"$ · *6.* $-600 "kHz"$ · *7.* QRN = atmosferske, QRM = druge postaje · *8.* $100 "W"$ PEP · *9.* ERC Report 32 · *10.* Poziv pogibelji u foniji (najviši prioritet).
  #v(4pt)
  *A razred:* *1.* $+13 "dB"$ ($+10 + 3 "dB"$) · *2.* $approx 62","8 Omega$ · *3.* Struja prednjači naponu · *4.* Linearna (A/AB) i balansni modulator · *5.* $15","110 "MHz"$ · *6.* $60%$ · *7.* Najveća uporabljiva frekvencija · *8.* Ne! · *9.* $10 "W"$ ($70 "MHz"$) i $1 "W"$ EIRP ($135","7 "kHz"$) · *10.* CEPT T/R 61-02 (rad vani: T/R 61-01).
]

#v(8pt)

#okvir-zapamti[
  *Čestitamo!* Ako si bez pomoći riješio najmanje 8/10 pitanja i možeš prstom proći kroz sheme prijamnika i odašiljača, potpuno si spreman za uspješan izlazak na radioamaterski ispit i dobivanje svoje *9A* pozivne oznake. *Vidimo se na pojasevima — 73!*
]
