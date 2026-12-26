// poglavlja/09_dodatak_kartice.typ — Dodatak B: Referentne A6 kartice (točan format 105 × 148 mm, 4 po A4 stranici)
#import "../template.typ": *

#thumb-tab.update(none)
#set page(paper: "a4", margin: 0mm, footer: none, foreground: none)

#let kartica(boja: c-p, oznaka: "", naslov: "", napomena: none, tijelo) = {
  box(
    width: 105mm,
    height: 148mm,
    fill: white,
    stroke: (dash: "dashed", paint: c-border, thickness: 0.7pt),
    inset: 8mm,
  )[
    #rect(width: 100%, fill: boja, radius: 3pt, inset: (x: 8pt, y: 5pt))[
      #text(fill: white, weight: "bold", size: 8.5pt, tracking: 0.6pt)[#upper(oznaka)]
      #h(1fr)
      #text(fill: white, weight: "bold", size: 8.5pt)[9A · A6]
    ]
    #v(7pt)
    #text(size: 13pt, weight: "bold", fill: c-tekst)[#naslov]
    #v(4pt)
    #line(length: 100%, stroke: 1pt + boja)
    #v(7pt)
    #set text(size: 9.8pt)
    #set par(leading: 0.72em, spacing: 0.75em)
    #tijelo
    #if napomena != none [
      #place(bottom + left)[
        #text(size: 7.2pt, fill: c-muted)[#napomena]
      ]
    ]
  ]
}

// --- STRANICA 1: KARTICE 1–4 ---
#grid(
  columns: (105mm, 105mm),
  rows: (148mm, 148mm),
  gutter: 0mm,
  kartica(boja: c-p, oznaka: "Kartica 01 · Formule", naslov: "Ohmov zakon, snaga i η", napomena: "Ispiši na 100 % bez smanjivanja — točan A6 format (105 × 148 mm) · reži po isprekidanoj liniji.")[
    #set text(size: 10.2pt)
    - $U = I dot R$ #h(6pt) $display(I = U / R)$ #h(6pt) $display(R = U / I)$
    #v(6pt)
    - $P = U dot I = I^2 dot R = display(U^2 / R)$
    #v(6pt)
    - *Energija:* $E = P dot t$ *(Wh, kWh)*
    #v(5pt)
    - *Djelotvornost:* $display(eta = P_"iz" / P_"ul" dot 100%)$
    #v(5pt)
    - *AC vršni:* $U_"max" = U_"ef" dot sqrt(2) approx 1","41 dot U_"ef"$
    #v(7pt)
    #text(size: 8.8pt, fill: c-muted)[Jedinice: $U$ [V], $I$ [A], $R$ [$Omega$], $P$ [W] · $1 "k"Omega = 1000 Omega$ · $1 "mA" = 0","001 "A"$]
  ],
  kartica(boja: c-a, oznaka: "Kartica 02 · Formule", naslov: "Spojevi R, C, L i rezonancija")[
    *Otpornici (R) i zavojnice (L):*\
    #v(2pt)
    - Serijski: $R_"uk" = R_1 + R_2$
    - Paralelno: $display(R_"uk" = (R_1 dot R_2) / (R_1 + R_2))$
    #v(6pt)
    *Kondenzatori (C) — obrnuto!*\
    #v(2pt)
    - Paralelno: $C_"uk" = C_1 + C_2$
    - Serijski: $display(1/C_"uk" = 1/C_1 + 1/C_2)$
    #v(6pt)
    *Reaktancija, rezonancija i faza (A):*\
    #v(2pt)
    - $X_L = 2 pi f L$ #h(8pt) $display(X_C = 1 / (2 pi f C))$
    #v(4pt)
    - $display(f_0 = 1 / (2 pi sqrt(L C)))$ #h(8pt) $display(Q = f_0 / B)$
    #v(4pt)
    - *Faza:* u L *napon* prednjači $90 degree$; u C *struja* prednjači $90 degree$.
  ],
  kartica(boja: c-ok, oznaka: "Kartica 03 · Antene", naslov: "Valna duljina, dipol i SWR")[
    #set text(size: 10.2pt)
    - *Valna duljina:* #h(4pt) $display(lambda = 300 / f)$
    #v(6pt)
    - *Poluvalni dipol:* #h(4pt) $display(L = (142","5) / f)$ #h(6pt) *(krak: $display((71","25) / f)$)*
    #v(6pt)
    - *Vertikala ($lambda/4$):* #h(4pt) $display(L approx (71","2) / f)$
    #v(4pt)
    #text(size: 8.6pt, fill: c-muted)[Jedinice u gornjim formulama: $f$ u *MHz*, a $lambda$ i $L$ u *metrima* (m).]
    #v(7pt)
    *SWR (čisti otpor):* veći / manji\
    - 1:1 – 1,5:1 → odlično · 1,5:1 – 2:1 → dobro
    - > 3:1 → provjeri antenu/kabel!
    #v(5pt)
    *Dobitak:* $"dBi" approx "dBd" + 2","15$
  ],
  kartica(boja: c-a, oznaka: "Kartica 04 · Decibeli", naslov: "Decibeli napamet (P i U)")[
    #table(
      columns: (1fr, 1fr, 1fr),
      inset: 5pt,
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
    #v(5pt)
    *S-metar:* 1 S-stupanj = *6 dB* (4× snaga).\
    *0 dBm* = 1 mW · *+30 dBm* = 1 W.
  ],
)

#pagebreak()

// --- STRANICA 2: KARTICE 5–8 ---
#grid(
  columns: (105mm, 105mm),
  rows: (148mm, 148mm),
  gutter: 0mm,
  kartica(boja: c-p, oznaka: "Kartica 05 · Operativa", naslov: "Fonetska abeceda (A–M)")[
    #table(
      columns: (18%, 32%, 18%, 32%),
      inset: 5pt, stroke: 0.4pt + c-border,
      [*A*], [Alfa], [*H*], [Hotel],
      [*B*], [Bravo], [*I*], [India],
      [*C*], [Charlie], [*J*], [Juliett],
      [*D*], [Delta], [*K*], [Kilo],
      [*E*], [Echo], [*L*], [Lima],
      [*F*], [Foxtrot], [*M*], [Mike],
      [*G*], [Golf], [—], [—],
    )
    #v(6pt)
    *Primjer:* `9A` = Devet Alfa
  ],
  kartica(boja: c-p, oznaka: "Kartica 06 · Operativa", naslov: "Fonetska abeceda (N–Z)")[
    #table(
      columns: (18%, 32%, 18%, 32%),
      inset: 5pt, stroke: 0.4pt + c-border,
      [*N*], [November], [*U*], [Uniform],
      [*O*], [Oscar], [*V*], [Victor],
      [*P*], [Papa], [*W*], [Whiskey],
      [*Q*], [Quebec], [*X*], [X-ray],
      [*R*], [Romeo], [*Y*], [Yankee],
      [*S*], [Sierra], [*Z*], [Zulu],
      [*T*], [Tango], [—], [—],
    )
    #v(6pt)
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
    #v(6pt)
    *RST izvješće:*\
    *R (1–5):* čitljivost · *S (1–9):* jačina · *T (1–9, CW):* ton\
    *Fonija:* `59` · *CW:* `599`
  ],
)

#pagebreak()

// --- STRANICA 3: KARTICE 9–12 ---
#grid(
  columns: (105mm, 105mm),
  rows: (148mm, 148mm),
  gutter: 0mm,
  kartica(boja: c-p, oznaka: "Kartica 09 · Propisi", naslov: "Razred P vs. Razred A (NN 150/22)")[
    - *P razred:* do *100 W* PEP · *ERC Report 32* · *0 €*
      - 80, 40, dio 20 m, 15, 10 m, 2 m, 70 cm, ≥ 23 cm
      - Ispit: 60 pit. (3×30 min, ≥ 60%) · *ECC/REC/(05)06*
    #v(4pt)
    - *A razred:* do *1500 W* PEP\* · *T/R 61-02* · *30 €*
      - Svi pojasevi (2200/630/60 m, WARC, 6/4 m, SHF)
      - Ispit: 80 pit. (45+30+30 min, ≥ 70%) · *T/R 61-01*
    #v(4pt)
    - *ITU:* Regija 1 · *9A* · *SWL:* `9A RS` + br. · *Ponovni:* 2 mj.
  ],
  kartica(boja: c-ok, oznaka: "Kartica 10 · Frekvencije", naslov: "Službeni 2 m i 70 cm kanali")[
    *2 m (144 – 146 MHz, pomak −600 kHz):*
    - SSB DX poziv: `144,300 MHz` (USB)
    - APRS (EU): `144,800 MHz` (FM)
    - Simpleks *V16 (S8)*: `145,200 MHz`
    - Simpleks *V40 (S20)*: `145,500 MHz` (glavni poziv!)
    - Repetitor *RV48 (R0)*: izlaz `145,600` / ulaz `145,000`
    - Repetitor *RV60 (R6)*: izlaz `145,750` / ulaz `145,150`
    #v(4pt)
    *70 cm (430 – 440 MHz, pomak −7,6 MHz):*
    - Simpleks FM poziv: `433,500 MHz`
  ],
  kartica(boja: c-a, oznaka: "Kartica 11 · Prijamnik / Odašiljač", naslov: "Ključni sklopovi i emisije")[
    *Superhet prijamnik:*\
    1. Antena → 2. Ulazni krug → 3. Mješač + LO → 4. MF filtar → 5. Demodulator → 6. NF pojač. → 7. Zvučnik
    #v(4pt)
    - *MF:* $f_"MF" = |f_"LO" - f_"ul"|$
    - *Zrcalna (ako $f_"LO" > f_"ul"$):* $f_"zrc" = f_"ul" + 2 f_"MF"$
    - *FM indeks:* $m = (Delta f) / f_"mod"$
    #v(4pt)
    *ITU emisije:* `A1A` = CW · `J3E` = SSB · `A3E` = AM · `F3E` = FM · *RTTY:* `45,45 Bd` · *SSTV:* nepokretna slika
  ],
  kartica(boja: c-warn, oznaka: "Kartica 12 · Sigurnost i EMC", naslov: "TVI smetnje i prva pomoć")[
    *Redoslijed za TVI/BCI:*
    1. Vlastita postaja (umjetna antena 50 $Omega$)
    2. SWR, balun 1:1, feriti, *LPF* na izlazu TX
    3. *HPF* na ulazu TV-a i provjera kabela
    #v(4pt)
    *Strujni udar:*
    - > 50 mA smrtna opasnost · FID/RCD: 30 mA (ne štiti kod istodobnog dodira faze i nule!)
    - Najprije prekini napon, zatim zovi *112*!
    #v(4pt)
    *Hitni pozivi (ITU Rez. 640):* *MAYDAY* (fonija) · *SOS* (CW)
  ],
)

#pagebreak()

// --- STRANICA 4: KARTICE 13–16 ---
#grid(
  columns: (105mm, 105mm),
  rows: (148mm, 148mm),
  gutter: 0mm,
  kartica(boja: c-p, oznaka: "Kartica 13 · Kratice", naslov: "Službene operativne kratice")[
    - *AR* — završetak odašiljanja (CW)
    - *BK* — prekid odašiljanja u tijeku (break)
    - *CQ* — opći poziv svim postajama
    - *DE* — od („ovdje”) · *K* — poziv za odašiljanje
    - *MSG* — poruka · *PSE* — molim, izvolite
    - *R* — primljeno (Roger) · *UR* — vaš
    - *RX / TX* — prijamnik / odašiljač · *RPT* — ponovite (Repeat)
    - *VA / SK* — završetak rada
    - *YL / OM* — operaterka / operator
    - *73* — srdačni pozdravi
  ],
  kartica(boja: c-warn, oznaka: "Kartica 14 · Posebni pojasevi", naslov: "Iznimke snaga i zabrane (NN 150/22)")[
    - *2200 m* i *630 m (472–479 kHz):* maks. *1 W EIRP*, bez fonije!
    - *60 m (5351,5–5366,5 kHz):* maks. *15 W EIRP* (samo A)
    - *30 m (10,1–10,15 MHz):* maks. *250 W*, samo A1A/F1B!
    - *6 m:* *500 W* (50–50,5 MHz) / *100 W* (50,5–51,9 MHz)
    - *4 m (70–70,45 MHz):* maks. *10 W* · *≥ 2,3 GHz:* *150 W* (A)
    #v(4pt)
    *FT8 frekvencije (uvijek USB):*\
    80 m: `3,573` · 40 m: `7,074` · 20 m: `14,074` · 15 m: `21,074` · 10 m: `28,074 MHz`
  ],
  kartica(boja: c-ok, oznaka: "Kartica 15 · Dnevnik i UTC", naslov: "Pravila vođenja dnevnika (Log)")[
    - Vrijeme u *UTC* (početak i kraj veze):
      - Zimi (CET): `−1 h` · Ljeti (CEST): `−2 h`
    - *Obvezni podaci:* datum, poč./kraj UTC, frekv., emisija i snaga, pozivna oznaka/lokacija, operator.
    - *Papirnati:* uvezan, bez olovke i praznih redaka (ili PC s ispisom); *čuvati min. 12 mjeseci*!
    - *Identifikacija:* početak, kraj i svakih *10 min* · *QTH:* `JN75XT`
  ],
  kartica(boja: c-a, oznaka: "Kartica 16 · Ispitni podsjetnik", naslov: "Česte zamke na P i A ispitu")[
    - *Vodiči / poluvodiči / izolatori:* bakar / silicij / keramika.
    - *Tri spoja tranzistora:* ZE (pojačava U i I), ZC (sljedilo napona), ZB (visoke frekv.).
    - *Varikap dioda:* mijenja *kapacitet* naponom (u VCO/PLL).
    - *MUF:* najviša uporabljiva frekvencija za ionosfersku vezu.
    - *KV fonija:* ispod 10 MHz *LSB*; iznad 10 MHz i VHF *USB*.
    - *Potvrda o sigurnosti:* za efektivnu izračenu snagu *ERP ≥ 100 W* (NN 150/22).
  ],
)
