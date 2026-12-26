// template.typ — Izdavački dizajnerski sustav za Radioamaterski vizualni vodič

#let c-tekst   = rgb("#0F172A") // Duboki antracit (oštriji tisak)
#let c-muted   = rgb("#64748B") // Sekundarni tekst
#let c-p       = rgb("#0B5394") // Duboka radio-plava (P razred / glavni signal)
#let c-p-light = rgb("#EFF6FF")
#let c-a       = rgb("#D97706") // Jantar-narančasta (A razred / formule)
#let c-a-light = rgb("#FFFBEB")
#let c-ok      = rgb("#15803D") // Smaragdna (riješeni primjeri)
#let c-ok-bg   = rgb("#F0FDF4")
#let c-warn    = rgb("#B91C1C") // Ciglasto-crvena (ispitne zamke / sigurnost)
#let c-warn-bg = rgb("#FEF2F2")
#let c-bg      = rgb("#F8FAFC")
#let c-border  = rgb("#CBD5E1")

// Stanje za bočni jezičac poglavlja i oznaku tiskarskog izdanja
#let thumb-tab = state("thumb-tab", none)
#let je-tisak = state("je-tisak", false)

#let c-tab     = rgb("#334155") // Neutralna škriljeva za bočne jezičke poglavlja
#let c-tab-alt = rgb("#1E293B") // Tamnija neutralna za uvod/dodatke

#let odredi-tab(poglavlje) = {
  if poglavlje.starts-with("Poglavlje 1") { (oznaka: "1 · STRUJA", idx: 1, boja: c-tab) }
  else if poglavlje.starts-with("Poglavlje 2") { (oznaka: "2 · KOMP.", idx: 2, boja: c-tab) }
  else if poglavlje.starts-with("Poglavlje 3") { (oznaka: "3 · TX", idx: 3, boja: c-tab) }
  else if poglavlje.starts-with("Poglavlje 4") { (oznaka: "4 · RX", idx: 4, boja: c-tab) }
  else if poglavlje.starts-with("Poglavlje 5") { (oznaka: "5 · ANTENE", idx: 5, boja: c-tab) }
  else if poglavlje.starts-with("Poglavlje 6") { (oznaka: "6 · SIGURN.", idx: 6, boja: c-tab) }
  else if poglavlje.starts-with("Poglavlje 7") { (oznaka: "7 · PROPISI", idx: 7, boja: c-tab) }
  else if poglavlje.starts-with("Dodatak A") { (oznaka: "DOD. A", idx: 8, boja: c-tab-alt) }
  else if poglavlje.starts-with("Uvod") or poglavlje.starts-with("Sadržaj") { (oznaka: "UVOD", idx: 0, boja: c-tab-alt) }
  else { none }
}

#let postavi-dokument(doc, tisak: false) = {
  je-tisak.update(tisak)
  set document(
    title: "Radioamaterski ispit: vizualni vodič",
    author: "Domagoj Zoričić",
  )
  set page(
    paper: "a4",
    margin: if tisak {
      (top: 17mm, bottom: 17mm, inside: 20mm, outside: 13mm)
    } else {
      (top: 17mm, bottom: 17mm, left: 15mm, right: 15mm)
    },
    foreground: context {
      let pg = counter(page).get().first()
      let t = thumb-tab.get()
      if pg > 1 and t != none {
        let je-lijevo = tisak and calc.even(pg)
        place(
          if je-lijevo { top + left } else { top + right },
          dy: 22mm + t.idx * 26mm,
          box(
            width: 7.5mm,
            height: 24mm,
            fill: t.boja,
            radius: if je-lijevo { (right: 4pt) } else { (left: 4pt) },
            align(center + horizon)[
              #rotate(if je-lijevo { 90deg } else { -90deg }, reflow: true)[
                #text(fill: white, size: 6.4pt, weight: "bold", tracking: 0.5pt)[#t.oznaka]
              ]
            ]
          )
        )
      }
    },
    footer: context {
      if counter(page).get().first() > 1 [
        #line(length: 100%, stroke: 0.5pt + c-border)
        #v(4pt)
        #set text(size: 8.2pt, fill: c-muted)
        Radioamaterski ispit: vizualni vodič · Pravilnik NN 150/22 · CEPT T/R 61-02 & ERC 32
        #h(1fr)
        #text(weight: "bold", fill: c-tekst)[#counter(page).display()]
      ]
    }
  )
  set text(
    font: ("Inter", "Arial"),
    size: 9.8pt,
    fill: c-tekst,
    lang: "hr",
  )
  set par(leading: 0.62em, spacing: 0.85em)
  show raw: set text(font: ("JetBrains Mono", "DejaVu Sans Mono"), size: 8.8pt)
  doc
}

// Naslovnica knjige
#let naslovnica(naslov: "", podnaslov: "", autor: "Domagoj Zoričić", izdanje: "Izdanje 2027. · NN 150/22 & HRS · CC BY 4.0 · DOI: 10.5281/zenodo.25639855") = {
  set page(margin: 0mm, footer: none)
  box(width: 100%, height: 100%, fill: c-tekst)[
    #place(top + left, rect(width: 100%, height: 14mm, fill: c-p))
    #place(top + left, dx: 20mm, dy: 28mm)[
      #box(
        fill: c-a,
        inset: (x: 10pt, y: 5pt),
        radius: 3pt,
        text(fill: white, weight: "bold", size: 9pt, tracking: 1.2pt)[P I A RAZRED · HRVATSKA (9A) · CEPT HAREC & NOVICE]
      )
    ]

    #place(top + left, dx: 20mm, dy: 56mm, block(width: 170mm)[
      #text(fill: white, size: 38pt, weight: "bold", tracking: -0.5pt)[#naslov]
      #v(10pt)
      #line(length: 62mm, stroke: 3pt + c-a)
      #v(14pt)
      #text(fill: rgb("#CBD5E1"), size: 13.5pt)[#podnaslov]
      #v(14pt)
      #text(fill: rgb("#94A3B8"), size: 9pt, tracking: 0.8pt)[AUTOR I UREDNIK]\
      #v(2pt)
      #text(fill: white, size: 13pt, weight: "bold")[#autor]
    ])

    // Dekorativna vektorska traka spektra na naslovnici
    #place(top + left, dx: 20mm, dy: 170mm, block(width: 170mm)[
      #grid(
        columns: (1fr, 1fr, 1fr, 1fr),
        gutter: 8pt,
        rect(width: 100%, height: 3pt, fill: c-p, radius: 2pt),
        rect(width: 100%, height: 3pt, fill: c-a, radius: 2pt),
        rect(width: 100%, height: 3pt, fill: c-ok, radius: 2pt),
        rect(width: 100%, height: 3pt, fill: c-warn, radius: 2pt),
      )
    ])

    #place(bottom + left, dx: 20mm, dy: -62mm, block(width: 170mm)[
      #grid(
        columns: (1fr, 1fr, 1fr),
        gutter: 12pt,
        rect(width: 100%, fill: rgb("#1E293B"), stroke: (top: 3pt + c-p), radius: 4pt, inset: 12pt)[
          #text(fill: rgb("#93C5FD"), size: 8.2pt, weight: "bold")[METODA UČENJA]\
          #v(4pt)
          #text(fill: white, size: 10.5pt, weight: "bold")[1 tema = 1 stranica]\
          #v(2pt)
          #text(fill: rgb("#94A3B8"), size: 8.3pt)[Bez listanja naprijed-natrag.]
        ],
        rect(width: 100%, fill: rgb("#1E293B"), stroke: (top: 3pt + c-a), radius: 4pt, inset: 12pt)[
          #text(fill: rgb("#FCD34D"), size: 8.2pt, weight: "bold")[FORMULE NA CRTEŽU]\
          #v(4pt)
          #text(fill: white, size: 10.5pt, weight: "bold")[Prstom po signalu]\
          #v(2pt)
          #text(fill: rgb("#94A3B8"), size: 8.3pt)[Svaki račun uz svoj sklop.]
        ],
        rect(width: 100%, fill: rgb("#1E293B"), stroke: (top: 3pt + c-ok), radius: 4pt, inset: 12pt)[
          #text(fill: rgb("#86EFAC"), size: 8.2pt, weight: "bold")[SLUŽBENI ISPITI]\
          #v(4pt)
          #text(fill: white, size: 10.5pt, weight: "bold")[100 pitanja + kartice]\
          #v(2pt)
          #text(fill: rgb("#94A3B8"), size: 8.3pt)[Usklađeno s P i A programom.]
        ]
      )
    ])

    #place(bottom + left, dx: 20mm, dy: -22mm)[
      #text(fill: rgb("#94A3B8"), size: 9.2pt)[#izdanje]
    ]
  ]
  pagebreak()
}

// Značka razreda (P, A ili P + A)
#let znacka(razred) = {
  let boja = if razred == "P" { c-p } else if razred == "A" { c-a } else { c-tekst }
  box(
    fill: boja,
    inset: (x: 8pt, y: 4pt),
    radius: 4pt,
    text(fill: white, weight: "bold", size: 8.2pt, tracking: 0.5pt)[RAZRED #razred]
  )
}

// Zaglavlje tematske stranice
#let zaglavlje-teme(poglavlje: "", naslov: "", razred: "P + A", uvod: "") = {
  thumb-tab.update(odredi-tab(poglavlje))
  grid(
    columns: (1fr, auto),
    gutter: 10pt,
    align: (left + bottom, right + bottom),
    [
      #text(size: 8.2pt, weight: "bold", fill: c-p, tracking: 0.8pt)[#upper(poglavlje)]
      #v(2pt)
      #text(size: 17pt, weight: "bold", fill: c-tekst)[#naslov]
    ],
    znacka(razred)
  )
  v(4pt)
  line(length: 100%, stroke: 1.5pt + c-p)
  v(7pt)
  text(size: 9.9pt, fill: c-tekst)[#uvod]
  v(9pt)
}

// Okvir za vizualno središte (SVG shema)
#let vizualni-okvir(naslov: none, sadrzaj) = {
  block(
    width: 100%,
    fill: white,
    stroke: 1pt + c-border,
    radius: 6pt,
    inset: 8pt,
    breakable: false,
  )[
    #if naslov != none [
      #text(size: 8.2pt, weight: "bold", fill: c-muted, tracking: 0.5pt)[#upper(naslov)]
      #v(4pt)
    ]
    #align(center)[#sadrzaj]
  ]
}

// Okvir za riješeni primjer (zelena)
#let okvir-primjer(naslov: "Izračunati primjer", sadrzaj) = {
  block(
    width: 100%,
    fill: c-ok-bg,
    stroke: (left: 3.5pt + c-ok, rest: 0.5pt + rgb("#BBF7D0")),
    radius: (right: 5pt),
    inset: 10pt,
    breakable: false,
  )[
    #text(size: 9.3pt, weight: "bold", fill: c-ok)[#naslov]
    #v(4pt)
    #sadrzaj
  ]
}

// Okvir za sažetak (plava)
#let okvir-zapamti(sadrzaj) = {
  block(
    width: 100%,
    fill: c-p-light,
    stroke: (left: 3.5pt + c-p, rest: 0.5pt + rgb("#BFDBFE")),
    radius: (right: 5pt),
    inset: 9.5pt,
    breakable: false,
  )[
    #text(size: 8.8pt, weight: "bold", fill: c-p)[ZAPAMTI OVO]
    #v(3pt)
    #sadrzaj
  ]
}

// Okvir za ispitnu zamku (crvena)
#let okvir-zamka(sadrzaj) = {
  block(
    width: 100%,
    fill: c-warn-bg,
    stroke: (left: 3.5pt + c-warn, rest: 0.5pt + rgb("#FECACA")),
    radius: (right: 5pt),
    inset: 9.5pt,
    breakable: false,
  )[
    #text(size: 8.8pt, weight: "bold", fill: c-warn)[ČESTA ZAMKA NA ISPITU]
    #v(3pt)
    #sadrzaj
  ]
}

// Kartica za stazu učenja (uvod)
#let kartica-profil(boja: c-p, oznaka: "", naslov: "", opis: "") = {
  block(
    width: 100%,
    fill: c-bg,
    stroke: (left: 4pt + boja, rest: 0.75pt + c-border),
    radius: (right: 5pt),
    inset: 11pt,
    breakable: false,
  )[
    #text(size: 8pt, weight: "bold", fill: boja, tracking: 0.8pt)[#upper(oznaka)]
    #v(2pt)
    #text(size: 11pt, weight: "bold", fill: c-tekst)[#naslov]
    #v(3.5pt)
    #text(size: 9.3pt, fill: c-tekst)[#opis]
  ]
}
