// Port of a_Packages.tex + the layout parts of c_Commands.tex.
// Typst has no packages: everything the LaTeX template achieved with
// KOMA script, scrlayer-scrpage, setspace, caption, enumitem, nowidow,
// hyperref, ... is configured here with set/show rules.
//
// Applied once in main.typ with:  #show: thesis-settings

#import "b_Meta.typ": meta, L, lang
#import "c_Commands.typ": display-page, figure-numbering, in-appendix, appendix-offset, chapter-stride

// Fonts (the original uses Computer Modern + Helvetica + Courier;
// New Computer Modern is bundled with Typst, Arial/Courier New are
// available on Windows and match the Word version of the style guide)
#let serif-font = "New Computer Modern"
#let sans-font = "Arial"
#let mono-font = "Courier New"

// ------------------------------
// HEADER (scrlayer-scrpage, automark, ilines)
// ------------------------------
// Even pages: chapter mark on the left; odd pages: section mark on the
// right; both in small caps. Pages on which a chapter starts use the
// plain style (no header), as with KOMA's \chapterpagestyle{plain}.
#let heading-mark(head) = context {
  if head.numbering != none {
    let nums = counter(heading).at(head.location())
    [#numbering(head.numbering, ..nums)#h(0.5em)#head.body]
  } else {
    head.body
  }
}

#let thesis-header = context {
  let pn = here().page()
  let chapters = query(heading.where(level: 1)).filter(h => h.location().page() <= pn)
  if chapters.len() > 0 and chapters.last().location().page() == pn {
    // chapter starts on this page -> plain style
    none
  } else {
    let chap = if chapters.len() > 0 { chapters.last() } else { none }
    let sections = query(heading.where(level: 2)).filter(h => h.location().page() <= pn)
    let sec = if sections.len() > 0 { sections.last() } else { none }
    // right mark = current section, falling back to the chapter
    let rmark = if sec != none and chap != none and sec.location().page() >= chap.location().page() {
      sec
    } else {
      chap
    }
    if calc.even(pn) {
      if chap != none { align(left, smallcaps(heading-mark(chap))) }
    } else {
      if rmark != none { align(right, smallcaps(heading-mark(rmark))) }
    }
  }
}

// ------------------------------
// FOOTER (page number on the outer side)
// ------------------------------
#let thesis-footer = context {
  let pn = here().page()
  align(if calc.even(pn) { left } else { right }, display-page(here()))
}

// ------------------------------
// STATE: first numbered chapter marks the start of arabic page numbers
// ------------------------------
#let first-chapter-seen = state("first-chapter-seen", false)

// ------------------------------
// THE DOCUMENT SETTINGS
// ------------------------------
#let thesis-settings(body) = {
  // PDF metadata (replaces pdfx/hyperref + main.xmpdata).
  // Note: Typst cannot produce PDF/A — see README.md for dissertations.
  set document(
    title: meta.title,
    author: meta.author,
    keywords: (meta.english-keywords, meta.german-keywords),
    description: meta.document-type,
  )

  // Font and language (replaces fontenc, babel, 11pt option)
  set text(font: serif-font, size: 11pt, lang: lang)
  set smartquote(enabled: true)

  // Paragraph layout (replaces parskip=half, onehalfspacing, nowidow)
  set par(
    justify: true,
    leading: 1em,          // approx. onehalfspacing
    spacing: 1.2em,        // approx. parskip=half
    first-line-indent: 0pt,
  )
  set text(costs: (widow: 10000%, orphan: 10000%))

  // Page layout (replaces paper=a4, twoside, BCOR=20mm, DIV=11):
  // inside = 20mm margin + 20mm binding correction, outside = 35mm,
  // top = 38mm, bottom = 45mm (the margins documented in the Guidelines)
  set page(
    paper: "a4",
    margin: (top: 38mm, bottom: 45mm, inside: 40mm, outside: 35mm),
    header: thesis-header,
    footer: thesis-footer,
    header-ascent: 14mm,
    footer-descent: 12mm,
  )

  // Headings (replaces scrreprt headings, secnumdepth, headings=optiontohead)
  set heading(numbering: "1.1.1", supplement: auto)
  show heading: set text(font: sans-font)
  show heading.where(level: 1): set text(size: 20pt, weight: "bold")
  show heading.where(level: 2): set text(size: 14pt, weight: "bold")
  show heading.where(level: 3): set text(size: 12pt, weight: "bold")
  show heading.where(level: 4): set text(size: 11pt, weight: "bold")

  // Chapters always start on a right (odd) page — open=right.
  // The first numbered chapter also marks the start of arabic numbering.
  show heading.where(level: 1): it => {
    // weak: skipped when already at the top of a page, so the explicit
    // phase-boundary page breaks in main.typ do not produce double blanks
    pagebreak(weak: true, to: "odd")
    if it.numbering != none {
      // Numbered chapters store chapter * 1000 into the figure counters of
      // every kind; each figure steps it by one (chapter * 1000 + index),
      // so figures/tables/theorems/... are numbered per chapter.
      // Appendix chapters get an offset so they print as letters.
      context {
        let chap = counter(heading).at(here()).at(0, default: 0)
        let enc = if in-appendix.get() {
          (appendix-offset + chap) * chapter-stride
        } else {
          chap * chapter-stride
        }
        counter(figure.where(kind: image)).update(enc)
        counter(figure.where(kind: table)).update(enc)
        counter(figure.where(kind: "theorem")).update(enc)
        counter(figure.where(kind: "lemma")).update(enc)
        counter(figure.where(kind: "remark")).update(enc)
        counter(figure.where(kind: "definition")).update(enc)
        counter(figure.where(kind: "algorithm")).update(enc)
        counter(figure.where(kind: "code")).update(enc)
      }
      context {
        if not first-chapter-seen.get() {
          first-chapter-seen.update(true)
          [#metadata("arabic-start")<arabic-start>]
        }
      }
    }
    it
  }

  // Localized reference supplements (replaces the \autoref names of
  // hyperref: Fig./Abb., Tab., Chap./Kap., Sec./Abschn.)
  show heading.where(level: 1): set heading(supplement: L([Chap.], [Kap.]))
  show heading.where(level: 2): set heading(supplement: L([Sec.], [Abschn.]))
  show heading.where(level: 3): set heading(supplement: L([Sec.], [Abschn.]))
  show heading.where(level: 4): set heading(supplement: L([Sec.], [Abschn.]))
  show figure.where(kind: image): set figure(supplement: L([Fig.], [Abb.]))
  show figure.where(kind: table): set figure(supplement: L([Tab.], [Tab.]))

  // Figures and tables (replaces caption package: small caption, bold label)
  set figure(numbering: figure-numbering, gap: 0.8em)
  set figure.caption(separator: ": ")
  show figure.caption: it => {
    set text(size: 9pt)
    set align(left)
    it
  }
  // Captions above tables and theorem-like environments, below figures
  show figure.where(kind: table): set figure.caption(position: top)
  show figure.where(kind: "theorem"): set figure.caption(position: top)
  show figure.where(kind: "lemma"): set figure.caption(position: top)
  show figure.where(kind: "remark"): set figure.caption(position: top)
  show figure.where(kind: "definition"): set figure.caption(position: top)
  show figure.where(kind: "algorithm"): set figure.caption(position: top)
  show figure.where(kind: "code"): set figure.caption(position: top)

  // Equations (amsmath; numbered continuously as in the original)
  set math.equation(numbering: "(1)", supplement: L([Eq.], [Gl.]))

  // Lists (enumitem: itemize label --, enumerate label 1))
  set list(marker: ([--], [$circle.stroked$]), indent: 1em, spacing: 0.5em)
  set enum(numbering: "1)", indent: 1em, spacing: 0.5em)

  // Code (listings: \ttfamily\footnotesize)
  show raw: set text(font: mono-font, size: 9pt)

  // Tables: no vertical lines, booktabs-style rules are added per table
  set table(stroke: none, inset: (x: 5pt, y: 4pt))

  body
}
