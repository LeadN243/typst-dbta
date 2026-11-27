// Port of g_Nomenclature.tex — definitions of all symbols.
// Rendered by nomenclature-list() from d_NomenclatureCommands.typ
// (called in main.typ). Groups: L Latin, G Greek, X Superscripts,
// Z Subscripts, C Constants, D Dimensionless numbers, O Operators, I Indices.

#import "../01_Document_administration/c_Commands.typ": num, rot

#let nomenclature-entries = (
  // ------------------------------
  // GREEK SYMBOLS
  // ------------------------------
  (group: "G", symbol: $Delta$, description: [Differenz], unit: [verschieden]),
  (group: "G", symbol: $alpha$, description: [Parameter in Gleichung für Verdampfungsenthapie], unit: [J/mol]),
  (group: "G", symbol: $alpha$, description: [Non-randomness factor in NRTL-Modell], unit: $1$),
  (group: "G", symbol: $alpha$, description: [Trennfaktor für binäre VLEs], unit: $1$),
  // ------------------------------
  // INDICES
  // ------------------------------
  (group: "I", symbol: $i$, description: [Index für Komponenten], unit: []),
  (group: "I", symbol: $j$, description: [Index für Komponenten], unit: []),
  (group: "I", symbol: $k$, description: [Index der Strukturgruppe], unit: []),
  // ------------------------------
  // CONSTANTS
  // ------------------------------
  (group: "C", symbol: $R$, description: [Universelle Gaskonstante = #num(8.31446)], unit: [J/(mol K)]),
  (group: "C", symbol: $pi$, description: [Kreiszahl = #num(3.14159)…], unit: $1$),
  (group: "C", symbol: $upright(e)$, description: [Euler'sche Zahl = #num(2.71828)…], unit: $1$),
  // ------------------------------
  // LATIN SYMBOLS
  // ------------------------------
  (group: "L", symbol: $A$, description: [Parameter in Antoine-Gleichung], unit: $1$),
  (group: "L", symbol: $A$, description: [Porter-Parameter], unit: $1$),
  (group: "L", symbol: $B$, description: [Parameter in Antoine-Gleichung], unit: [K]),
  (group: "L", symbol: $B$, description: [Zweiter Virialkoeffizient (Leiden-Form)], unit: [m³/mol]),
  (group: "L", symbol: $B'$, description: [Zweiter Virialkoeffizient (Berlin-Form)], unit: [1/Pa]),
  // ------------------------------
  // DIMENSIONLESS NUMBERS
  // ------------------------------
  (group: "D", symbol: $italic("Re")$, description: [Reynoldszahl], unit: $frac(w d rho, eta)$),
  // ------------------------------
  // OPERATORS
  // ------------------------------
  (group: "O", symbol: $nabla$, description: [Nabla-Operator], unit: $[partial / (partial x_1), dots, partial / (partial x_n)]^T$),
  (group: "O", symbol: $rot$, description: [Rotationsoperator], unit: $rot arrow(g) = nabla times arrow(g)$),
  // ------------------------------
  // SUPERSCRIPTS
  // ------------------------------
  (group: "X", symbol: $upright(E)$, description: [Exzess], unit: []),
  (group: "X", symbol: $upright(I)$, description: [Phase/Zustand 1], unit: []),
  (group: "X", symbol: $upright("II")$, description: [Phase/Zustand 2], unit: []),
  (group: "X", symbol: $upright("III")$, description: [Phase/Zustand 3], unit: []),
  // ------------------------------
  // SUBSCRIPTS
  // ------------------------------
  (group: "Z", symbol: $0$, description: [Reinstoff], unit: []),
  (group: "Z", symbol: $0$, description: [zu Beginn der Reaktion], unit: []),
  (group: "Z", symbol: $upright(c)$, description: [Kritisch], unit: []),
)
