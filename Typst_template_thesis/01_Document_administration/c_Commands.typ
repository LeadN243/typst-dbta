// Port of c_Commands.tex — all additional commands and options.
// Everything that was a \newcommand in LaTeX is a #let function here.

#import "b_Meta.typ": meta, L, lang
#import "e_AbbreviationDefinitions.typ": abbrevs
#import "../05_Literature_and_Index/myindexstyle.typ": index-style

// ------------------------------
// COLORS (xcolor)
// ------------------------------
#let dbta-blue = rgb(51, 102, 153)
#let tub-red = rgb(197, 14, 31)

// ------------------------------
// MATH AND OPERATORS
// ------------------------------
#let diff = $upright(d)$            // differential d, e.g. in integrals
#let rot = math.op("rot")           // rot operator

// partial derivative: #pder($f$, $x$) or #pder($f$, $x$, n: 2)
#let pder(f, x, n: none) = if n == none {
  $frac(partial #f, partial #x)$
} else {
  $frac(partial^#n #f, partial #x^#n)$
}

#let roundbrack(x) = $lr(( #x ))$   // round brackets around argument
#let squarebrack(x) = $lr([ #x ])$  // square brackets around argument
#let ind(base, sub) = $upright(#base)_(#sub)$ // text index with math subscript

// ------------------------------
// UNITS (replaces siunitx)
// ------------------------------
// Units are plain upright strings, e.g. "J/(mol K)". The decimal marker
// follows the document language (period for English, comma for German).
#let num(n) = {
  let s = str(n)
  let mant = s
  let exp = none
  if s.contains("e") {
    let parts = s.split("e")
    mant = parts.at(0)
    exp = int(parts.at(1))
  }
  if lang == "de" { mant = mant.replace(".", ",") }
  if exp == none or exp == 0 {
    mant
  } else {
    $#mant times 10^(#exp)$
  }
}

#let unit(u) = text(style: "normal", u)
#let qty(n, u) = [#num(n)#h(0.17em)#text(style: "normal", u)]
// range with a single unit: 4 to 10 K (range-units=single)
#let qtyrange(a, b, u) = [#num(a) #L("to", "bis") #num(b)#h(0.17em)#text(style: "normal", u)]

// Own units (as declared with \DeclareSIUnit in the original)
#let torr = "Torr"
#let fahrenheit = "°F"
#let atm = "atm"
#let anno = "a"
#let bar = "bar"
#let kJmol = "kJ/mol"
#let kJmolK = "kJ/(mol K)"

// ------------------------------
// FIGURE NUMBERING (per chapter, as in the original template)
// ------------------------------
// Typst's string patterns ("1.1") do not nest figure counters under
// chapters, and the figure counter is flat. So a_Settings.typ stores
// chapter * 1000 into every figure counter at each numbered chapter; each
// figure then steps it by one, giving chapter * 1000 + index. The number
// is decoded here as a pure function of the counter value, so it renders
// identically in captions, lists, and references.
// Appendix chapters are stored with an offset of 100 so they can be
// recognized and printed as letters (A, B, ...) without any state.
#let in-appendix = state("in-appendix", false)
#let appendix-offset = 100
#let chapter-stride = 1000

#let figure-numbering(..nums) = {
  let n = nums.pos().at(0, default: 0)
  let enc = calc.floor(n / chapter-stride)
  let idx = calc.rem(n, chapter-stride)
  let cs = if enc >= appendix-offset {
    numbering("A", enc - appendix-offset)
  } else {
    str(enc)
  }
  cs + "." + str(idx)
}

// ------------------------------
// THEOREM ENVIRONMENTS (amsthm + mdframed)
// ------------------------------
// Implemented as figures with a custom kind: they are numbered per chapter
// (Theorem 1.1, ...), referenceable with @thm:label, and the number is
// localized. The optional title appears in the caption line.
#let thm-frame(color, linewidth, body) = block(
  width: 100%,
  inset: 10pt,
  radius: 2pt,
  stroke: linewidth + color,
  text(style: "italic", body),
)

#let theoremenv(title: none, body) = figure(
  kind: "theorem",
  supplement: L([Theorem], [Satz]),
  caption: if title != none { title } else { [] },
  thm-frame(black, 2pt, body),
)

#let lemmaenv(title: none, body) = figure(
  kind: "lemma",
  supplement: L([Lemma], [Hilfssatz]),
  caption: if title != none { title } else { [] },
  thm-frame(blue, 1pt, body),
)

#let remarkenv(title: none, body) = figure(
  kind: "remark",
  supplement: L([Remark], [Bemerkung]),
  caption: if title != none { title } else { [] },
  thm-frame(red, 0.5pt, body),
)

#let definition(title: none, body) = figure(
  kind: "definition",
  supplement: L([Definition], [Definition]),
  caption: if title != none { title } else { [] },
  thm-frame(black, 1pt, body),
)

// Proofs are not numbered (they follow a theorem or lemma)
#let proof(title: none, body) = block(width: 100%)[
  #emph[#L("Proof", "Beweis")#if title != none { [ (#title)] }:]
  #body #h(1fr) $qed$
]

// ------------------------------
// ALGORITHMS (replaces algorithm2e, ruled style)
// ------------------------------
#let algorithm-env(caption: none, body) = figure(
  kind: "algorithm",
  supplement: L([Algorithm], [Algorithmus]),
  caption: caption,
  block(
    width: 100%,
    stroke: (top: 1.5pt, bottom: 1.5pt),
    inset: (x: 6pt, y: 8pt),
    body,
  ),
)

// ------------------------------
// TODOS (replaces todonotes)
// ------------------------------
#let todo(body, color: red) = {
  [#metadata((body: body, color: color))<todo-entry>]
  box(
    fill: color.lighten(75%),
    inset: 4pt,
    radius: 2pt,
    text(size: 8pt, fill: color.darken(30%), body),
  )
}

#let missingfigure(body) = block(
  width: 100%,
  height: 5cm,
  stroke: (dash: "dashed", paint: luma(120), thickness: 1pt),
  inset: 10pt,
  align(center + horizon, text(fill: luma(100), body)),
)

// ------------------------------
// PAGE NUMBERS AS DISPLAYED (roman/arabic phases)
// ------------------------------
// Lowercase roman numerals (for the prematter phase)
#let roman(n) = {
  let vals = (
    (1000, "m"), (900, "cm"), (500, "d"), (400, "cd"),
    (100, "c"), (90, "xc"), (50, "l"), (40, "xl"),
    (10, "x"), (9, "ix"), (5, "v"), (4, "iv"), (1, "i"),
  )
  let out = ""
  for (v, s) in vals {
    while n >= v {
      out += s
      n -= v
    }
  }
  out
}

// Converts a physical page location into the number printed on that page.
// <roman-start> is placed in the first list heading, <arabic-start> at the
// first numbered chapter (see a_Settings.typ and main.typ).
#let display-page(loc) = context {
  let p = loc.page()
  let romans = query(<roman-start>)
  let arabics = query(<arabic-start>)
  let r0 = if romans.len() > 0 { romans.first().location().page() } else { 1000000 }
  let a0 = if arabics.len() > 0 { arabics.first().location().page() } else { 1000000 }
  if p >= a0 {
    str(p - a0 + 1)
  } else if p >= r0 {
    roman(p - r0 + 1)
  } else {
    none
  }
}

// List of ToDos (replaces \listoftodos)
#let list-of-todos() = context {
  let ts = query(<todo-entry>)
  if ts.len() == 0 {
    emph[L("No ToDos.", "Keine ToDos.")]
  } else {
    table(
      columns: (auto, auto, 1fr),
      stroke: none,
      inset: (x: 4pt, y: 3pt),
      ..ts.map(t => (
        display-page(t.location()),
        box(fill: t.value.color, inset: 4pt, radius: 2pt, text(size: 8pt, fill: white, "ToDo")),
        t.value.body,
      )).flatten(),
    )
  }
}

// ------------------------------
// ABBREVIATIONS (replaces the acro package)
// ------------------------------
#let ac-used = state("ac-used", ())

// First use: long form (italics) + short form; later uses: short form only.
// Plural: #ac("dae", plural: true)
#let ac(key, plural: false) = context {
  let e = abbrevs.at(key)
  let short = if plural { e.at("short-plural", default: e.short) } else { e.short }
  let long = if plural { e.at("long-plural", default: e.long) } else { e.long }
  if key in ac-used.get() {
    short
  } else {
    ac-used.update(u => u + (key,))
    [#emph(long) (#short)]
  }
}

// One table of abbreviations, optionally filtered by tag (replaces
// \printacronyms[include={...}]). Sorted by the short form.
#let abbreviation-list(tag: none) = {
  let items = abbrevs.pairs().filter(((k, v)) => tag == none or v.tag == tag)
  items = items.sorted(key: ((k, v)) => v.short)
  table(
    columns: (auto, 1fr),
    stroke: none,
    inset: (x: 4pt, y: 3pt),
    ..items.map(((k, v)) => (
      text(font: "Arial", weight: "bold", v.short),
      v.long,
    )).flatten(),
  )
}

// ------------------------------
// INDEX (replaces imakeidx + makeindex)
// ------------------------------
// Add a keyword to the index: #index("Thermodynamics")
// Subkeyword: #index("Thermodynamics!Equations of State")
#let index(term) = [#metadata((term: term))<index-entry>]

#let print-index() = context {
  let entries = query(<index-entry>)
  // Collect: main term -> sub term ("": direct pages) -> array of pages
  let groups = (:)
  for e in entries {
    let parts = e.value.term.split("!")
    let main = parts.at(0).trim()
    let sub = if parts.len() > 1 { parts.at(1).trim() } else { "" }
    let page = display-page(e.location())
    if page == none { page = str(e.location().page()) }
    if main not in groups { groups.insert(main, (:)) }
    let subs = groups.at(main)
    if sub not in subs { subs.insert(sub, ()) }
    let pages = subs.at(sub)
    if page not in pages { subs.insert(sub, pages + (page,)) }
    groups.insert(main, subs)
  }

  let sort-pages(pages) = pages.sorted(key: p => {
    if p.match(regex("^\d+$")) != none { int(p) } else { 0 }
  })

  if groups.len() == 0 {
    emph[L("No index entries.", "Keine Indexeinträge.")]
  } else {
    // first letter of each main term, uppercased (Typst has no str.upper)
    let lowers = "abcdefghijklmnopqrstuvwxyz"
    let uppers = "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
    let first-letter(k) = {
      let c = k.clusters().first()
      let idx = lowers.position(c)
      if idx != none { uppers.at(idx) } else { c }
    }
    let letters = groups.keys()
      .map(k => first-letter(k))
      .dedup()
      .sorted()
    columns(index-style.columns, gutter: 16pt, {
      for letter in letters {
        block(
          fill: index-style.heading-fill,
          width: 100%,
          inset: (x: 4pt, y: 2pt),
          text(fill: index-style.heading-text, weight: "bold", letter),
        )
        v(0.4em)
        let lines = ()
        for main in groups.keys().sorted().filter(k => first-letter(k) == letter) {
          let subs = groups.at(main)
          let direct = subs.at("", default: ())
          if direct.len() > 0 {
            lines.push([#main #h(0.3em) #box(width: 1fr, repeat(index-style.leader)) #h(0.3em) #sort-pages(direct).join(", ")])
          }
          for sub in subs.keys().sorted().filter(k => k != "") {
            lines.push(pad(left: 1em, [#sub #h(0.3em) #box(width: 1fr, repeat(index-style.leader)) #h(0.3em) #sort-pages(subs.at(sub)).join(", ")]))
          }
        }
        stack(dir: ttb, spacing: 0.4em, ..lines)
        v(0.8em)
      }
    })
  }
}

// ------------------------------
// REFERENCES AND CITATIONS
// ------------------------------
// Long-form reference (replaces \Autoref): pass the long supplement, e.g.
// #Autoref(<fig:template_figure>, supplement: [Figure])
#let Autoref(lbl, supplement: auto) = ref(lbl, supplement: supplement)

// Language-aware quotation marks (replaces csquotes' \enquote)
#let enquote(body) = ["#body"]

// Switch language for a block (replaces \begin{otherlanguage}{...})
#let otherlanguage(l, body) = text(lang: l, body)

// ------------------------------
// DEDICATION
// ------------------------------
#let dedication-env(body) = block(
  width: 100%,
  inset: (x: 2em),
  align(center, text(size: 14pt, style: "italic", body)),
)

// ------------------------------
// OWN COMMANDS
// ------------------------------
// You can use this area for additional own commands, just as in the
// original c_Commands.tex.
