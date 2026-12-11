// Native Typst implementation of the supplied DHBW Mannheim LaTeX layout.
// Font: Latin Modern Sans, an approximation of the original CM-Super Sans.
#let body-font = "Latin Modern Sans"
#let chapter-size = 24.8pt
#let base-layout(body) = {
  set page(paper: "a4", margin: (left: 25.4mm, right: 25.6mm, top: 27.5mm, bottom: 22mm), numbering: none)
  set text(font: body-font, size: 12pt)
  set par(justify: true, first-line-indent: 0pt, spacing: 7.2pt, leading: 6.1pt)
  set heading(numbering: "1.1")
  show heading.where(level: 1): set text(size: chapter-size, weight: "bold")
  show heading.where(level: 1): set block(above: 0pt, below: 38pt)
  show heading.where(level: 2): set text(size: 17.2pt, weight: "bold")
  show heading.where(level: 2): set block(above: 18pt, below: 9pt)
  show heading.where(level: 3): set text(size: 14.3pt, weight: "bold")
  show heading.where(level: 3): set block(above: 15pt, below: 8pt)
  show heading.where(level: 4): set text(size: 12pt, weight: "bold")
  set figure(numbering: n => {
    let c = counter(heading).get().first()
    [#c.#n]
  })
  set math.equation(numbering: n => {
    let c = counter(heading).get().first()
    [(#c.#n)]
  })
  show figure.caption: set text(size: 12pt)
  show figure.caption: set par(justify: false)
  show outline.entry.where(level: 1): set text(weight: "bold")
  body
}

#let cover(info) = page(
  margin: (top: 0pt, bottom: 0pt, left: 0pt, right: 0pt),
  numbering: none,
  header: none,
  footer: none,
)[
  #place(top + left, dx: 72pt, dy: 18.6pt, image("img/firmenlogo.jpg", width: 77.3pt))
  #place(top + right, dx: -72.6pt, dy: 14pt, image("img/logo.jpg", width: 133.2pt))
  #place(top + center, dy: 127.4pt, block(width: 159mm)[
    #align(center)[
      #set par(justify: false)
      #set text(hyphenate: false)
      #text(size: 14.3pt)[Duale Hochschule Baden-Württemberg Mannheim]
      #v(44pt)
      #text(size: 14.3pt, weight: "bold", info.type)
      #v(15pt)
      #text(size: 17.2pt, weight: "bold", info.title)
      #v(40pt)
      #text(size: 14.3pt, weight: "bold")[Studiengang #info.program]
      #v(16pt)
      #text(weight: "bold")[Studienrichtung #info.specialization]
    ]
  ])
  #place(top + left, dx: 96.5pt, dy: 450pt, block(width: 426pt)[
    #set par(justify: false, spacing: 0pt)
    #grid(columns: (193.9pt, 1fr), row-gutter: 10.4pt,
      [Verfasser(in):], info.author,
      [Matrikelnummer:], info.student-id,
      [Firma:], info.company,
      [Abteilung:], info.department,
      [Kurs:], info.course,
      [Studiengangsleiter:], info.program-director,
      [Wissenschaftliche(r) Betreuer(in):], info.academic-supervisor,
      [Firmenbetreuer(in):], info.company-supervisor,
      [Bearbeitungszeitraum:], info.period,
    )
  ])
]

#let unnumbered(title, listed: true) = heading(level: 1, numbering: none, outlined: listed, title)

// Restart chapter-based counters; call before each main chapter and appendix.
#let reset-chapter-counters() = {
  counter(figure.where(kind: image)).update(0)
  counter(figure.where(kind: table)).update(0)
  counter(figure.where(kind: raw)).update(0)
  counter(math.equation).update(0)
}

// Header only on continuation pages of a chapter, as in the reference PDF.
#let running-header(lang: "en", chapter-label: true) = context {
  let physical-page = here().page()
  let prev = query(heading.where(level: 1)).filter(h => h.location().page() <= physical-page)
  if prev.len() > 0 {
    let h = prev.last()
    if h.location().page() != here().page() {
      let left-label = if chapter-label and h.numbering != none {
        let prefix = if lang == "de" { "Kapitel" } else { "Chapter" }
        [#prefix #counter(heading).at(h.location()).first()]
      } else { [] }
      set text(size: 12pt, weight: "regular")
      grid(columns: (28%, 72%), align: (left, right), left-label, h.body)
    }
  }
}

#let index-entry(term) = [#metadata(term) <thesis-index-entry>]
#let index-list() = context {
  let entries = query(<thesis-index-entry>)
  if entries.len() == 0 { [No index entries yet.] } else {
    for term in entries.map(e => e.value).dedup().sorted() {
      let pages = entries.filter(e => e.value == term).map(e => counter(page).at(e.location()).first()).dedup().sorted()
      [#term #h(1fr) #pages.map(str).join(", ") \ ]
    }
  }
}
