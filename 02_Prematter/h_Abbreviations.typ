// Port of h_Abbreviations.tex — prints the List of Abbreviations.
// The abbreviations themselves are defined in
// 01_Document_administration/e_AbbreviationDefinitions.typ.
// In Typst the column widths adapt automatically — no \settowidth needed.

#import "../01_Document_administration/b_Meta.typ": L
#import "../01_Document_administration/c_Commands.typ": abbreviation-list

#heading(level: 1, numbering: none, L("List of Abbreviations", "Abkürzungsverzeichnis"))

The abbreviations are defined in `01_Document_administration/e_AbbreviationDefinitions.typ` and used in the text with `#ac("key")`. They can be subdivided into classes (tags):

#heading(level: 2, numbering: none)[Numerics]
#abbreviation-list(tag: "Numerics")

#heading(level: 2, numbering: none)[Software]
#abbreviation-list(tag: "Software")

Alternatively, you can only have one list of abbreviations without further classification:

#abbreviation-list()
