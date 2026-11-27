// Port of e_AbbreviationDefinitions.tex
// Definitions of all abbreviations (replaces the acro package).
// Use them in the text with #ac("key") (defined in c_Commands.typ):
// the first appearance prints the long form in italics followed by the
// short form, all later appearances print only the short form.
// The list of abbreviations is printed in 02_Prematter/h_Abbreviations.typ.

#let abbrevs = (
  // -----------------------------
  // NUMERICS
  // -----------------------------
  ab: (
    short: "ab",
    long: [#strong[a]ctive #strong[b]ound],
    short-plural: "abs",
    long-plural: [#strong[a]ctive #strong[b]ounds],
    tag: "Numerics",
  ),
  dae: (
    short: "DAE",
    long: [#strong[D]ifferential-#strong[a]lgebraic #strong[e]quation (system)],
    short-plural: "DAEs",
    long-plural: [#strong[D]ifferential-#strong[a]lgebraic #strong[e]quation (systems)],
    tag: "Numerics",
  ),
  // -----------------------------
  // SOFTWARE
  // -----------------------------
  sundials: (
    short: "SUNDIALS",
    long: [#strong[Su]ite of #strong[n]onlinear and #strong[di]fferential-#strong[al]gebraic equation #strong[s]olvers],
    tag: "Software",
  ),
)
