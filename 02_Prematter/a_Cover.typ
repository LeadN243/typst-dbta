// Port of a_Cover.tex — cover page.
// Depending on meta.is-sg / meta.is-diss the correct cover is printed,
// exactly as with the \ifthenelse constructs of the original.

#import "../01_Document_administration/b_Meta.typ": meta, L, month-year, eng-subtitle, ger-subtitle, author-line

#if meta.is-sg {
  // ------------------------------
  // STYLEGUIDE COVER
  // ------------------------------
  align(center)[
    #grid(
      columns: (1fr, 2.5fr),
      align: center + horizon,
      image("../Figures/Logo_tub.svg", height: 2.1cm),
      image("../Figures/Logo_dbta.svg", height: 2.1cm),
    )
    #v(1fr)
    #text(size: 24pt, weight: "bold", font: "Arial")[Styleguide for Dissertations and Theses] \
    #v(0.5em)
    #text(size: 18pt, font: "Arial")[Documentation of the Typst Template]
    #v(1fr)
    Under the scientific supervision of \
    #strong(meta.supervisor)
    #v(1fr)
    Version #meta.version \
    #meta.place, #month-year
    #v(1fr)
    #meta.university \
    #meta.faculty \
    #meta.institute \
    #meta.department
  ]
} else if meta.is-diss {
  // ------------------------------
  // DISSERTATION COVER
  // ------------------------------
  align(center)[
    #align(right)[
      #box(width: 30%)[
        #image("../Figures/Logo_tub.svg", width: 100%)
      ]
    ]
    #v(1fr)
    #text(size: 20pt, weight: "bold", meta.title)
    #v(1fr)
    #text(size: 14pt)[vorgelegt von] \
    #author-line \
    ORCID: #meta.orcid
    #v(1fr)
    an der #meta.faculty \
    der Technischen Universität Berlin \
    zur Erlangung des akademischen Grades
    #v(0.5cm)
    Doktor der Ingenieurwissenschaften \
    - Dr.-Ing. -
    #v(0.5cm)
    genehmigte Dissertation
    #v(1fr)
  ]
  // Doctoral board
  [
    Promotionsausschuss:
    #v(1em)
    #table(
      columns: (auto, auto),
      stroke: none,
      inset: (x: 0pt, y: 2pt),
      align: left,
      [Vorsitzende:], meta.chairman,
      [Gutachter:], meta.first-reviewer,
      [Gutachter:], meta.second-reviewer,
    )
    #v(1.5em)
    Tag der wissenschaftlichen Aussprache: #meta.day-of-defense
  ]
  v(1fr)
  align(center)[#meta.place #datetime.today().year()]
} else {
  // ------------------------------
  // THESIS COVER
  // ------------------------------
  align(center)[
    #grid(
      columns: (1fr, 2.5fr),
      align: center + horizon,
      image("../Figures/Logo_tub.svg", height: 2.1cm),
      image("../Figures/Logo_dbta.svg", height: 2.1cm),
    )
    #v(1fr)
    #text(size: 20pt, weight: "bold", meta.title) \
    #v(0.5em)
    #text(size: 14pt, L(eng-subtitle, ger-subtitle))
    #v(1fr)
    #L("submitted by", "vorgelegt von") \
    #author-line
    #v(1fr)
    #L("Matriculation number", "Matrikelnummer") \
    #meta.matriculation-number
    #v(1fr)
    #L("Under the scientific supervision of", "Unter der wissenschaftlichen Leitung von") \
    #strong(meta.supervisor)
    #v(1fr)
    #L("Under the scientific guidance of", "Unter der wissenschaftlichen Betreuung von") \
    #strong(meta.advisor)
    #v(1fr)
    #meta.place, #month-year
    #v(1fr)
    #meta.university \
    #meta.faculty \
    #meta.institute \
    #meta.department
    #v(1em)
    #if meta.contains-en {
      strong[Achtung, diese Arbeit enthält einen Sperrvermerk aufgrund einer Geheimhaltungsvereinbarung mit der Firma #meta.company-name]
    }
  ]
}
