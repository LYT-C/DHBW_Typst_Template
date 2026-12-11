// ============================================================================
// Hauptdatei der Arbeit (entspricht master.tex in LaTeX)
// ============================================================================
// Hinweise für LaTeX-Umsteiger:
// - Persönliche Angaben und Optionen (z. B. Sprache, Verzeichnisse): -> metadata.typ
// - Layout, Schriftarten und Formatierung (entspricht config.tex):  -> template.typ
// - Kapitel einbinden: #include "chapters/..." (entspricht \input{...})
// - Seitenumbruch:     #pagebreak()            (entspricht \cleardoublepage)
// ============================================================================

#import "metadata.typ": thesis
#import "template.typ": *

// PDF-Metadaten und globales Grundlayout setzen
#set document(title: thesis.title, author: str(thesis.author.text))
#show: base-layout
#set text(lang: thesis.lang)

// Titelseite (keine Seitenzahl)
#cover(thesis)

// ============================================================================
// Vorspann (Front Matter): Römische Seitenzahlen (i, ii, ...), beginnend bei i
// ============================================================================
#set page(numbering: "i", number-align: right, header: running-header(lang: thesis.lang, chapter-label: false), footer-descent: 6.5mm, header-ascent: 15.5mm)
#counter(page).update(1)

#unnumbered([Ehrenwörtliche Erklärung], listed: false)
#include "frontmatter/declaration.typ"
#pagebreak()

#if thesis.confidential {
  unnumbered([Sperrvermerk], listed: false)
  include "frontmatter/confidentiality.typ"
  pagebreak()
}
#if thesis.acknowledgements {
  unnumbered([Danksagung], listed: false)
  include "frontmatter/acknowledgements.typ"
  pagebreak()
}

// Inhaltsverzeichnis (\tableofcontents)
#v(52pt, weak: false)
#unnumbered(if thesis.lang == "de" { [Inhaltsverzeichnis] } else { [Contents] }, listed: false)
#{
  show outline.entry.where(level: 1): set outline.entry(fill: none)
  show outline.entry.where(level: 1): set block(above: 18pt, below: 3pt)
  show outline.entry.where(level: 1): it => {
    if it.element.numbering == "A.1" and counter(heading).at(it.element.location()).first() == 1 {
      block(above: 10pt, below: 10pt)[*Anhang*]
    }
    it
  }
  outline(title: none, depth: 3)
}
#pagebreak()

// Optionale Verzeichnisse (Ein-/Ausschalten in metadata.typ)
#if thesis.list-figures {
  v(52pt, weak: false)
  unnumbered(if thesis.lang == "de" { [Abbildungsverzeichnis] } else { [List of Figures] })
  outline(title: none, target: figure.where(kind: image))
  pagebreak()
}
#if thesis.list-tables {
  v(52pt, weak: false)
  unnumbered(if thesis.lang == "de" { [Tabellenverzeichnis] } else { [List of Tables] })
  outline(title: none, target: figure.where(kind: table))
  pagebreak()
}
#if thesis.list-code {
  unnumbered(if thesis.lang == "de" { [Quelltextverzeichnis] } else { [Listings] })
  outline(title: none, target: figure.where(kind: raw))
  pagebreak()
}
#if thesis.list-algorithms {
  unnumbered(if thesis.lang == "de" { [Algorithmenverzeichnis] } else { [List of Algorithms] })
  outline(title: none, target: figure.where(kind: "algorithm"))
  pagebreak()
}

#unnumbered([Abkürzungsverzeichnis])
#include "acronyms.typ"
#pagebreak()

// Kurzfassung / Abstract (1,5-facher Zeilenabstand wie im Hauptteil)
#set par(leading: 9.5pt, spacing: 7.2pt)
#unnumbered([Kurzfassung (Abstract)])
#include "frontmatter/abstract.typ"
#pagebreak()

// ============================================================================
// Hauptteil (Main Body): Arabische Seitenzahlen (1, 2, ...), Kapitel ab 1
// ============================================================================
#set page(numbering: "1", header: running-header(lang: thesis.lang), number-align: right, footer-descent: 6.5mm, header-ascent: 15.5mm)
#counter(page).update(1)
#counter(heading).update(0)

// Tipp: Vor jedem neuen Kapitel #pagebreak() und #reset-chapter-counters() aufrufen,
// damit Abbildungs-, Tabellen- und Gleichungszähler pro Kapitel neu starten.
#reset-chapter-counters()
#include "chapters/01-introduction.typ"
#pagebreak()
#reset-chapter-counters()
#include "chapters/02-background.typ"
#pagebreak()
#reset-chapter-counters()
#include "chapters/03-methodology.typ"
#pagebreak()
#reset-chapter-counters()
#include "chapters/04-conclusion.typ"

// ============================================================================
// Anhang (Appendices): Nummerierung A, B, ... (Ein-/Ausschalten in metadata.typ)
// ============================================================================
#if thesis.appendices {
  pagebreak()
  set page(header: running-header(lang: thesis.lang, chapter-label: false))
  set heading(numbering: "A.1")
  counter(heading).update(0)
  reset-chapter-counters()
  include "appendices/appendix-a.typ"
  pagebreak()
  reset-chapter-counters()
  include "appendices/appendix-b.typ"
}

// ============================================================================
// Literaturverzeichnis & Index (\printbibliography, \printindex)
// ============================================================================
#pagebreak()
#set page(header: running-header(lang: thesis.lang, chapter-label: false))
#set par(leading: 6.1pt, spacing: 7.2pt)
#unnumbered(if thesis.lang == "de" { [Literaturverzeichnis] } else { [Bibliography] })
#bibliography("bibliography.bib", title: none, style: "ieee")

#if thesis.index {
  pagebreak()
  unnumbered([Index])
  index-list()
}
