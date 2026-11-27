// ------------------------------
// Typst port of the dbta thesis template (main.tex)
// Original by Dr.-Ing. Christian Hoffmann, Fachgebiet dbta,
// Technische Universität Berlin
// ------------------------------
// Compile with:  typst compile main.typ
// Live preview:  typst watch main.typ
// ------------------------------

#import "01_Document_administration/a_Settings.typ": thesis-settings, thesis-header, thesis-footer
#import "01_Document_administration/b_Meta.typ": meta, L
#import "01_Document_administration/c_Commands.typ": list-of-todos, print-index, in-appendix
#import "01_Document_administration/d_NomenclatureCommands.typ": nomenclature-list
#import "02_Prematter/g_Nomenclature.typ": nomenclature-entries

// ------------------------------
// PREAMBLE (all settings live in 01_Document_administration)
// ------------------------------
#show: thesis-settings

// The bibliography heading is unnumbered but appears in the table of
// contents (replaces bibliography=totoc)
#show bibliography: it => {
  set heading(numbering: none)
  it
}

// ------------------------------
// COVER (no page numbers, no header — \pagenumbering{gobble})
// ------------------------------
#set page(numbering: none, header: none, footer: none)
#set heading(numbering: none) // prematter uses \chapter* / \section*
#include "02_Prematter/a_Cover.typ"

// ------------------------------
// DECLARATION (affidavit)
// ------------------------------
#include "02_Prematter/b_Declaration.typ"

// ------------------------------
// DEDICATION (dissertation) OR THESIS TASK (thesis)
// ------------------------------
#if meta.is-diss {
  include "02_Prematter/c_Dedication.typ"
} else {
  // Scan of the task description (c_Task.svg, converted from c_Task.pdf;
  // Typst cannot embed PDF pages directly — replaces \includepdf)
  page(margin: 0mm, header: none, footer: none, image("02_Prematter/c_Task.svg", width: 100%))
}

// ------------------------------
// PREMATTER
// ------------------------------
#include "02_Prematter/d_Acknowledgements.typ"
#include "02_Prematter/e_Abstract.typ"

// ONLY for dissertations: list of publications
#if meta.is-diss {
  include "02_Prematter/f_Publications.typ"
}

// ------------------------------
// TABLE OF CONTENTS
// ------------------------------
#outline(title: L("Table of Contents", "Inhaltsverzeichnis"), depth: 3, indent: auto)

// ------------------------------
// LISTS OF... (small roman page numbers, header/footer active)
// ------------------------------
// Start the roman phase on a fresh odd page and reset the page counter so
// the table of contents, footers, and PDF page labels all agree.
#pagebreak(to: "odd")
#set page(numbering: "i", header: thesis-header, footer: thesis-footer)
#counter(page).update(1)

// The <roman-start> marker tells display-page() where roman numbering begins
#outline(
  title: [#metadata("roman-start")<roman-start>#L("List of Figures", "Abbildungsverzeichnis")],
  target: figure.where(kind: image),
  indent: auto,
)
#outline(title: L("List of Tables", "Tabellenverzeichnis"), target: figure.where(kind: table), indent: auto)
#outline(title: L("List of Algorithms", "Algorithmenverzeichnis"), target: figure.where(kind: "algorithm"), indent: auto)
#outline(title: L("List of Codes", "Codeverzeichnis"), target: figure.where(kind: "code"), indent: auto)

// List of symbols (replaces \printnomenclature)
#heading(level: 1, numbering: none, L("List of Symbols", "Symbolverzeichnis"))
#nomenclature-list(nomenclature-entries)

// List of abbreviations
#include "02_Prematter/h_Abbreviations.typ"

// List of ToDos (replaces \listoftodos + \todototoc)
#heading(level: 1, numbering: none, L("List of ToDos", "ToDo-Verzeichnis"))
#list-of-todos()

// ------------------------------
// TEXT (arabic page numbers, reset to 1 on a fresh odd page)
// ------------------------------
#pagebreak(to: "odd")
#set page(numbering: "1")
#counter(page).update(1)
#set heading(numbering: "1.1.1")
#include "03_Content/0_Text.typ"

// ------------------------------
// REFERENCES (author-year style; only works cited in the text appear here)
// ------------------------------
#bibliography(
  "05_Literature_and_Index/Bibliography.bib",
  style: "apa",
  title: L("List of References", "Literaturverzeichnis"),
)

// ------------------------------
// APPENDIX (chapters numbered A, B, ... with the word Appendix/Anhang)
// ------------------------------
// \appendix resets the chapter counter in LaTeX — do the same here
#counter(heading).update(0)
#in-appendix.update(true)
#set heading(numbering: (..nums) => {
  if nums.pos().len() == 1 {
    L([Appendix], [Anhang]) + " " + numbering("A", ..nums)
  } else {
    numbering("A.1", ..nums)
  }
})
#include "04_Appendix/0_Appendix.typ"

// ------------------------------
// INDEX
// ------------------------------
#heading(level: 1, numbering: none, L("Index", "Indexverzeichnis")) <ch:index>
#print-index()
