// Port of e_Abstract.tex — summary in German and English.

#import "../01_Document_administration/b_Meta.typ": meta, L
#import "../01_Document_administration/c_Commands.typ": otherlanguage

#heading(level: 1, numbering: none, L("Abstract", "Zusammenfassung"))

// ------------------------------
// GERMAN
// ------------------------------
#otherlanguage("de")[
  == Deutsch
  // ------------------------------
  // ENTER TEXT HERE (lorem replaces \blindtext)
  // ------------------------------
  #lorem(80)

  #lorem(80)

  #v(1em)
  *Schlüsselwörter:* #emph(meta.german-keywords)
]

// ------------------------------
// ENGLISH
// ------------------------------
#otherlanguage("en")[
  == English
  // ------------------------------
  // ENTER TEXT HERE
  // ------------------------------
  #lorem(80)

  #lorem(80)

  #v(1em)
  *Keywords:* #emph(meta.english-keywords)
]
