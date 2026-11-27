// Port of d_NomenclatureCommands.tex
// Structure and rendering of the List of Symbols (replaces the nomencl
// package + makeindex). The symbols themselves are defined in
// 02_Prematter/g_Nomenclature.typ as an array of entries:
//   (group: "L", symbol: $A$, description: [...], unit: [...])
// Groups: L Latin, G Greek, X Superscripts, Z Subscripts,
//         C Constants, D Dimensionless numbers, O Operators, I Indices

#import "b_Meta.typ": L

// Group titles and the header of the last column, in output order
// (the original template sorts the groups alphabetically by their prefix)
#let nom-groups = (
  C: (L("Constants", "Konstanten"), L("Unit", "Einheit")),
  D: (L("Dimensionless Numbers", "Dimensionslose Kennzahlen"), L("Definition", "Definition")),
  G: (L("Greek Symbols", "Griechische Symbole"), L("Unit", "Einheit")),
  I: (L("Indices", "Indizes"), none),
  L: (L("Latin Symbols", "Lateinische Symbole"), L("Unit", "Einheit")),
  O: (L("Operators", "Operatoren"), L("Definition", "Definition")),
  X: (L("Superscripts", "Superskripte"), none),
  Z: (L("Subscripts", "Subskripte"), none),
)

// Renders the complete list of symbols, grouped like \printnomenclature
#let nomenclature-list(entries) = {
  for key in nom-groups.keys() {
    let es = entries.filter(e => e.group == key)
    if es.len() == 0 { continue }
    let (title, last-col) = nom-groups.at(key)
    v(1.5em)
    text(size: 14pt, weight: "bold", font: "Arial", title)
    v(0.3em)
    table(
      columns: if last-col != none { (auto, 1fr, auto) } else { (auto, 1fr) },
      stroke: none,
      inset: (x: 4pt, y: 3pt),
      align: (x, y) => if y == 0 { left } else { left + horizon },
      ..if last-col != none {
        ([*#L("Symbol", "Symbol")*], [*#L("Description", "Beschreibung")*], [*#last-col*])
      } else {
        ([*#L("Symbol", "Symbol")*], [*#L("Description", "Beschreibung")*])
      },
      table.hline(stroke: 0.5pt),
      ..es.map(e => if last-col != none {
        (e.symbol, e.description, e.unit)
      } else {
        (e.symbol, e.description)
      }).flatten(),
    )
  }
}
