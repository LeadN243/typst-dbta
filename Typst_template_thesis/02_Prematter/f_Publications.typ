// Port of f_Publications.tex — only included for dissertations (meta.is-diss).
// #cite(<key>, form: "full") is the equivalent of \printpublication{key}:
// it prints the full reference here. Entries cited this way do NOT appear
// in the List of References unless they are also cited in the text —
// exactly the behavior of the original template's "inbib" category.

#import "../01_Document_administration/b_Meta.typ": L

#heading(level: 1, numbering: none, L("Publications", "Publikationen"))

This thesis is partially based on already published contributions. In the following, these are divided into Journal articles, papers within conference proceedings, oral presentations without papers, and a list of all supervised theses.

*This is only needed for dissertations and automatically removed if `is-diss` is false.*

The following items do _not_ appear in the references at the end of this dissertation if the `#cite(<key>, form: "full")` command is used! If you cite the reference in the text as well, it also appears at the end.

Theses and dissertations are cited using the entry type `@thesis` in the `.bib` file (fields: author, title, school, year, type), which is part of this template.

#heading(level: 2, numbering: none, L("Journal Articles", "Zeitschriftenbeiträge"))
- #cite(<Esche2017>, form: "full")

#heading(level: 2, numbering: none, L("Conference Papers", "Konferenzbeiträge"))
- #cite(<Penteado2018>, form: "full")

#heading(level: 2, numbering: none, L("Oral Presentations and Posters Without Proceedings", "Vorträge ohne Proceedings"))
- #cite(<Godini2017>, form: "full")

#heading(level: 2, numbering: none, L("Supervised Theses", "Betreute Abschlussarbeiten"))
- #cite(<Hoffmann2015>, form: "full")
- #cite(<Hoffmann2013>, form: "full")
