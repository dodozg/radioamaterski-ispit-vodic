// poglavlja/09_dodatak_kartice.typ — Dodatak B: Referentne kartice za radiopostaju (16 kartica, 4 po A4 stranici)
#import "../template.typ": *

#let kartica(boja: c-p, oznaka: "", naslov: "", tijelo) = {
  block(
    width: 100%,
    height: 117mm,
    fill: white,
    stroke: (dash: "dashed", paint: c-border, thickness: 0.9pt),
    radius: 5pt,
    inset: 9.5pt,
    breakable: false,
  )[
    #rect(width: 100%, fill: boja, radius: 3pt, inset: (x: 7pt, y: 4pt))[
      #text(fill: white, weight: "bold", size: 7.5pt, tracking: 0.6pt)[#upper(oznaka)]
      #h(1fr)
      #text(fill: white, weight: "bold", size: 7.5pt)[9A]
    ]
    #v(5pt)
    #text(size: 11pt, weight: "bold", fill: c-tekst)[#naslov]
    #v(3pt)
    #line(length: 100%, stroke: 0.8pt + boja)
    #v(5pt)
    #set text(size: 8.4pt)
    #tijelo
  ]
}

// --- STRANICA 1: KARTICE 1–4 ---
#text(size: 8pt, weight: "bold", fill: c-muted, tracking: 0.6pt)[DODATAK B · KARTICE ZA RADIOPOSTAJU (1/4 — ISPIŠI I IZREŽI PO ISPREKIDANOJ LINIJI)]
#v(6pt)
#grid(
  columns: (1fr, 1fr),
  gutter: 8pt,
  kartica(boja: c-p, oznaka: "Kartica 01 · Formule", naslov: "Ohmov zakon, snaga i η")[
    - *$U = I dot R$* (napon u voltima, V)
    - *$I = U / R$* (struja u amperima, A)
    - *$R = U / I$* (otpor u omima, $Omega$)
    - *$P = U dot I = I^2 dot R = U^2 / R$* (snaga, W)
    #v(3pt)
    *Energija:* $E = P dot t$ (Wh, kWh)\
    *Djelotvornost:* $eta = (P_"iz" / P_"ul") dot 100%$\
    *AC:* $U_"max" = U_"ef" dot sqrt(2) approx 1","41 dot U_"ef"$
    #v(3pt)
    *Osnovne jedinice:* $1 "k"Omega = 1000 Omega$ · $1 "mA" = 0","001 "A"$
  ],
  kartica(boja: c-a, oznaka: "Kartica 02 · Formule", naslov: "Spojevi R, C, L i rezonancija")[
    *Otpornici (R) i zavojnice (L):*\
    - Serijski: $R_"uk" = R_1 + R_2$
    - Paralelno: $R_"uk" = (R_1 dot R_2) / (R_1 + R_2)$
    #v(3pt)
    *Kondenzatori (C) — obrnuto!*\
    - Paralelno: $C_"uk" = C_1 + C_2$
    - Serijski: $1/C_"uk" = 1/C_1 + 1/C_2$
    #v(3pt)
    *Reaktancija, faza i rezonancija (A):*\
    - $X_L = 2 pi f L$ · $X_C = 1 / (2 pi f C)$
    - $f_0 = 1 / (2 pi sqrt(L C))$ · $Q = f_0 / B$
    - *Faza:* u L *napon* prednjači $90 degree$; u C *struja* prednjači $90 degree$.
  ],
  kartica(boja: c-ok, oznaka: "Kartica 03 · Antene", naslov: "Valna duljina, dipol i SWR")[
    - *Valna duljina:* $lambda ["m"] = 300 / f ["MHz"]$
    - *Poluvalni dipol:* $L ["m"] = (142","5) / f ["MHz"]$
    - *Jedan krak:* $L/2 = (71","25) / f ["MHz"]$
    - *Vertikala ($lambda/4$):* $L approx (71","2) / f ["MHz"]$
    #v(4pt)
    *SWR (čisti otpor):* veći / manji\
    - 1:1 – 1,5:1 → odlično · 1,5:1 – 2:1 → dobro
    - > 3:1 → provjeri antenu/kabel!
    #v(4pt)
    *Dobitak:* $"dBi" approx "dBd" + 2","15$
  ],
  kartica(boja: c-a, oznaka: "Kartica 04 · Decibeli", naslov: "Decibeli napamet (P i U)")[
    #table(
      columns: (1fr, 1fr, 1fr),
      inset: 4.5pt,
      stroke: 0.4pt + c-border,
      [*dB*], [*Snaga (P)*], [*Napon (U)*],
      [0 dB], [1×], [1×],
      [+3 dB], [*2×*], [1,41×],
      [+6 dB], [4×], [*2×*],
      [+10 dB], [*10×*], [3,16×],
      [+20 dB], [*100×*], [*10×*],
      [−3 dB], [½], [0,707],
      [−10 dB], [1/10], [0,316],
    )
    #v(4pt)
    *S-metar:* 1 S-stupanj = *6 dB* (4× snaga).\
    *0 dBm* = 1 mW · *+30 dBm* = 1 W.
  ],
)

#pagebreak()

// --- STRANICA 2: KARTICE 5–8 ---
#text(size: 8pt, weight: "bold", fill: c-muted, tracking: 0.6pt)[DODATAK B · KARTICE ZA RADIOPOSTAJU (2/4)]
#v(6pt)
#grid(
  columns: (1fr, 1fr),
  gutter: 8pt,
  kartica(boja: c-p, oznaka: "Kartica 05 · Operativa", naslov: "Fonetska abeceda (A–M)")[
    #table(
      columns: (18%, 32%, 18%, 32%),
      inset: 4.5pt, stroke: 0.4pt + c-border,
      [*A*], [Alfa], [*H*], [Hotel],
      [*B*], [Bravo], [*I*], [India],
      [*C*], [Charlie], [*J*], [Juliett],
      [*D*], [Delta], [*K*], [Kilo],
      [*E*], [Echo], [*L*], [Lima],
      [*F*], [Foxtrot], [*M*], [Mike],
      [*G*], [Golf], [—], [—],
    )
    #v(5pt)
    *Primjer:* `9A` = Devet Alfa
  ],
  kartica(boja: c-p, oznaka: "Kartica 06 · Operativa", naslov: "Fonetska abeceda (N–Z)")[
    #table(
      columns: (18%, 32%, 18%, 32%),
      inset: 4.5pt, stroke: 0.4pt + c-border,
      [*N*], [November], [*U*], [Uniform],
      [*O*], [Oscar], [*V*], [Victor],
      [*P*], [Papa], [*W*], [Whiskey],
      [*Q*], [Quebec], [*X*], [X-ray],
      [*R*], [Romeo], [*Y*], [Yankee],
      [*S*], [Sierra], [*Z*], [Zulu],
      [*T*], [Tango], [—], [—],
    )
    #v(5pt)
    *Kosa crta `/P`:* stroke / portable Papa
  ],
  kartica(boja: c-ok, oznaka: "Kartica 07 · Operativa", naslov: "Službeni Q-kodovi (1/2)")[
    - *QRG* — točna frekvencija
    - *QRK* — čitljivost signala (1–5)
    - *QRL* — zauzeto (je li slobodno?)
    - *QRM* — smetnje od postaja (*Man*)
    - *QRN* — atmosferske smetnje (*Nature*)
    - *QRO / QRP* — pojačaj / smanji snagu
    - *QRS* — šalji polaganije (CW)
    - *QRT* — zaustavi odašiljanje / kraj
    - *QRU* — imaš li što za mene? (nemam)
    - *QRV* — spreman za rad
    - *QRX* — pričekaj, zvat ću te opet
    - *QRZ* — tko me poziva?
  ],
  kartica(boja: c-a, oznaka: "Kartica 08 · Operativa", naslov: "Q-kodovi (2/2) i RST sustav")[
    - *QSB* — feding (blijedi signal)
    - *QSL* — potvrđujem prijam / kartica
    - *QSO* — izravna radioveza
    - *QSY* — promijeni frekvenciju
    - *QTH* — lokacija (npr. `JN75XT`)
    - *QTR* — točno vrijeme (UTC)
    #v(5pt)
    *RST izvješće:*\
    *R (1–5):* čitljivost · *S (1–9):* jačina · *T (1–9, CW):* ton\
    *Fonija:* `59` · *CW:* `599`
  ],
)

#pagebreak()

// --- STRANICA 3: KARTICE 9–12 ---
#text(size: 8pt, weight: "bold", fill: c-muted, tracking: 0.6pt)[DODATAK B · KARTICE ZA RADIOPOSTAJU (3/4)]
#v(6pt)
#grid(
  columns: (1fr, 1fr),
  gutter: 8pt,
  kartica(boja: c-p, oznaka: "Kartica 09 · Propisi", naslov: "Razred P vs. Razred A (NN 150/22)")[
    - *P razred:* do *100 W* PEP · *ERC Report 32*
      - Pojasevi: 80, 40, 20, 15, 10 m, 2 m, 70 cm
      - CEPT Novice: *ECC/REC/(05)06*
    #v(3pt)
    - *A razred:* do *1500 W* PEP\* · *CEPT T/R 61-02*
      - Svi dodijeljeni pojasevi (uklj. 2200 m, 160 m, WARC, 6 m, 4 m, mikrovalove)
      - Puna CEPT dozvola: *T/R 61-01*
    #v(3pt)
    - *ITU:* Regija 1 · Prefiks: *9A* · SWL: *9A RS* + broj
    - *Regulator:* HAKOM · *Savez:* HRS · *Ponovni ispit:* 2 mj.
  ],
  kartica(boja: c-ok, oznaka: "Kartica 10 · Frekvencije", naslov: "Službeni 2 m i 70 cm kanali")[
    *2 m (144 – 146 MHz, pomak −600 kHz):*
    - SSB DX poziv: `144,300 MHz` (USB)
    - APRS (EU): `144,800 MHz` (FM)
    - Simpleks *V16 (S8)*: `145,200 MHz`
    - Simpleks *V40 (S20)*: `145,500 MHz` (glavni poziv!)
    - Repetitor *RV48 (R0)*: izlaz `145,600` / ulaz `145,000`
    - Repetitor *RV60 (R6)*: izlaz `145,750` / ulaz `145,150`
    #v(3pt)
    *70 cm (430 – 440 MHz, pomak −7,6 MHz):*
    - Simpleks FM poziv: `433,500 MHz`
  ],
  kartica(boja: c-a, oznaka: "Kartica 11 · Prijamnik / Odašiljač", naslov: "Ključni sklopovi i emisije")[
    *Superhet prijamnik:*\
    1. Antena → 2. Ulazni krug → 3. Mješač + LO → 4. MF filtar → 5. Demodulator → 6. NF pojač. → 7. Zvučnik
    #v(3pt)
    - *MF:* $f_"MF" = |f_"LO" - f_"ul"|$
    - *Zrcalna (ako $f_"LO" > f_"ul"$):* $f_"zrc" = f_"ul" + 2 f_"MF"$
    - *FM indeks:* $m = (Delta f) / f_"mod"$
    #v(3pt)
    *ITU emisije:* `A1A` = CW · `J3E` = SSB · `A3E` = AM · `F3E` = FM · *RTTY:* `45,45 Bd` · *SSTV:* nepokretna slika
  ],
  kartica(boja: c-warn, oznaka: "Kartica 12 · Sigurnost i EMC", naslov: "TVI smetnje i prva pomoć")[
    *Redoslijed za TVI/BCI:*
    1. Vlastita postaja (umjetna antena 50 $Omega$)
    2. SWR, balun 1:1, feriti, *LPF* na izlazu TX
    3. *HPF* na ulazu TV-a i provjera kabela
    #v(3pt)
    *Strujni udar:*
    - > 50 mA smrtna opasnost · FID/RCD: 30 mA
    - Najprije prekini napon, zatim zovi *112*!
    #v(3pt)
    *Hitni pozivi (ITU Rez. 640):* *MAYDAY* (fonija) · *SOS* (CW)
  ],
)

#pagebreak()

// --- STRANICA 4: KARTICE 13–16 ---
#text(size: 8pt, weight: "bold", fill: c-muted, tracking: 0.6pt)[DODATAK B · KARTICE ZA RADIOPOSTAJU (4/4)]
#v(6pt)
#grid(
  columns: (1fr, 1fr),
  gutter: 8pt,
  kartica(boja: c-p, oznaka: "Kartica 13 · Kratice", naslov: "Službene operativne kratice")[
    - *AR* — završetak odašiljanja (CW)
    - *BK* — prekid odašiljanja u tijeku (break)
    - *CQ* — opći poziv svim postajama
    - *DE* — od („ovdje”) · *K* — poziv za odašiljanje
    - *MSG* — poruka · *PSE* — molim, izvolite
    - *R* — primljeno (Roger) · *UR* — vaš
    - *RX / TX* — prijamnik / odašiljač · *RPT* — repetitor
    - *VA / SK* — završetak rada
    - *YL / OM* — operaterka / operator
    - *73* — srdačni pozdravi
  ],
  kartica(boja: c-warn, oznaka: "Kartica 14 · Posebni pojasevi", naslov: "Iznimke snaga i zabrane (A)")[
    - *2200 m (135,7–137,8 kHz):* samo A, maks. *1 W EIRP*, *bez fonije*!
    - *30 m (10,100–10,150 MHz):* samo CW i uski digitalni, *bez fonije*!
    - *6 m (50–51,9 MHz):* A razred, do *100 W*
    - *4 m (70 MHz):* A razred, maks. *10 W*
    - *12 m (24,890–24,990 MHz):* WARC pojas (A razred)
    #v(4pt)
    *FT8 frekvencije (uvijek USB):*\
    80 m: `3,573` · 40 m: `7,074` · 20 m: `14,074` · 15 m: `21,074` · 10 m: `28,074 MHz`
  ],
  kartica(boja: c-ok, oznaka: "Kartica 15 · Dnevnik i UTC", naslov: "Pravila vođenja dnevnika (Log)")[
    - Vrijeme se uvijek upisuje u *UTC*:
      - Zimi (CET): `UTC = lokalno − 1 h`
      - Ljeti (CEST): `UTC = lokalno − 2 h`
    - *Papirnati dnevnik:* mora biti *uvezana bilježnica* (ne slobodni listovi).
    - *Zabranjeno:* pisanje *običnom olovkom* i ostavljanje *praznih redaka*.
    - *Identifikacija:* na početku, na kraju i svakih *10 minuta*.
    - *QTH lokator (primjer Zagreb):* `JN75XT`
  ],
  kartica(boja: c-a, oznaka: "Kartica 16 · Ispitni podsjetnik", naslov: "Česte zamke na P i A ispitu")[
    - *Vodiči / poluvodiči / izolatori:* bakar / silicij / keramika.
    - *Tri spoja tranzistora:* ZE (pojačava U i I), ZC (sljedilo napona), ZB (visoke frekv.).
    - *Varikap dioda:* mijenja *kapacitet* naponom (u VCO/PLL).
    - *MUF:* najviša uporabljiva frekvencija za ionosfersku vezu.
    - *KV fonija:* ispod 10 MHz *LSB*; iznad 10 MHz i VHF *USB*.
    - *Potvrda o sigurnosti:* za efektivnu izračenu snagu iznad propisanog praga (ERP).
  ],
)
