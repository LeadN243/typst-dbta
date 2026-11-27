// Port of Guidelines.tex — the style guide chapter.
// The writing rules are taken over verbatim from the original; all
// LaTeX-specific instructions (packages, biber, makeindex, Texmaker, ...)
// are adapted to their Typst equivalents.

#import "../01_Document_administration/b_Meta.typ": meta, L
#import "../01_Document_administration/c_Commands.typ": *
#import "../01_Document_administration/f_CodeLanguageSpecifications.typ": code-listing

// ------------------------------
// CHAP: GUIDELINES
// ------------------------------
= Guidelines <ch:styleguide>

This chapter introduces the guidelines for writing a thesis at the Process Dynamics and Operations Group. It is recommended to use Typst as the code of this style guide can directly be used for the thesis. In the template, the correct fonts, font sizes, citation style, and so forth are already set. This document is a Typst port of the original LaTeX template (version #meta.version).

// ------------------------------
// SEC: MOST IMPORTANT STYLE FACTS
// ------------------------------
== Most Important Style Specifications <sec:stylefacts>

#block(
  fill: dbta-blue,
  stroke: 4pt + tub-red,
  radius: 10pt,
  inset: 12pt,
  width: 100%,
  text(fill: white)[
    #list(indent: 4mm)[
      - page format: A4, double page, justification, 11 pt for standard font size;
      - line spacing: set in `a_Settings.typ` (approx. one-and-a-half spacing) and may not be changed;
      - fonts: the font types are specified within this template and may not be changed (serif: New Computer Modern, headings: Arial, code: Courier New);
      - margins: 38 mm (top), 45 mm (bottom), 20 mm (inside), 35 mm (outside); binding correction: 20 mm (already included in the inside margin); exception: front page;
      - maximum number of pages (only content, excluding lists of … and appendix): 80 pages (bachelor thesis), 100 pages (master thesis);
      - the layout of the front page is fixed and must not be changed;
      - of course, adding own functions and packages in Typst for functionality is fine.
    ]
    #block(
      fill: white,
      stroke: 4pt + dbta-blue,
      radius: 10pt,
      inset: 10pt,
      width: 100%,
      text(fill: black)[*Attention:* If these specifications are (partially) ignored, it will have an impact on the evaluation.],
    )
  ],
)

// ------------------------------
// SEC: FIRST STEPS
// ------------------------------
== First Steps

+ *Carefully read this whole chapter.* It might look like there is a lot to read but you will get additional information on how to use the template and how to avoid issues with it.
+ Install Typst#footnote[#link("https://typst.app/"), November 2026] — either the web app, the VS Code extension _Tinymist_, or the command line compiler (`winget install Typst.Typst` on Windows, `brew install typst` on macOS, or your package manager on Linux).
+ Install a suitable editor. We recommend VS Code with the Tinymist extension (autocomplete, live preview, error diagnostics) or the official web app at typst.app.
+ Install a suitable program for your literature. We recommend JabRef#footnote[#link("http://www.jabref.org/"), November 2026]. It generates appropriate `.bib` files, which Typst reads natively — no `biber` or `bibtex` run is necessary. A short introduction to JabRef is given in @subsec:references.
+ Set the language of the document in `01_Document_administration/b_Meta.typ` (`language: "de"` or `"en"`). This replaces the `babel` package of the original and controls localized headings, quotation marks, hyphenation, and the decimal marker (see @sec:language).
+ Change the necessary entries in `b_Meta.typ` (e.g., your name, matriculation number, etc.) and set the right value of `is-diss` and `is-mt`.
+ Check whether you can compile this document without errors (see @subsec:compiling). A single `typst compile main.typ` is enough — references, bibliography, list of symbols, and index are all resolved automatically in one tool.
+ Remove the Guidelines chapter from this document by deleting it and removing it from the `0_Text.typ` file in the folder `03_Content`.
+ Add your own `.bib` file for your references or use the present one (it is recommended to simply use the given one).
+ Start writing your thesis — good luck!
+ Note that not all of the shown items in the following sections _must_ be part of your thesis. If a certain aspect does not apply to you, for example a List of Algorithms, just remove it from the thesis.

// ------------------------------
// SEC: GENERAL INFORMATION
// ------------------------------
== General Information

+ The current #enquote[Prüfungsordnung] overrides the following rules if they contradict the #enquote[Prüfungsordnung].
+ The thesis must be written in German or English.
+ A thesis is a scientific-technical documentation that must satisfy requirements regarding structure and form. It should be precisely formulated and well-written, i.e., no orthographic or grammar mistakes, etc.
+ The thesis should be logically structured.
+ The thesis should present its scientific-technical content while remaining comprehensible. Germans tend to formulate complex phrases with many sub-clauses. This should be avoided. Hence, the author should repeatedly put him- or herself into the position of the reader and evaluate the thesis in this regard.
+ The Figure, i.e., picture, diagram, photo, is preferred to long explanations.
+ Results must be tractable. Hence, the applied methods, assumptions, boundary conditions, experiments, and computer codes must be pointed out and explained in sufficient detail.
+ Calculations should be documented. This is of course difficult for large models. In this case, the code should be attached to the printed or digital appendix.
+ The thesis should focus on the central themes and aspects. Other information should be referenced appropriately, but does not have to be repeated extensively.

// ------------------------------
// SEC: FORM
// ------------------------------
== Form

+ Physical units must always be given and are preferably stated in SI units. Units must not be stated in brackets:
  - _WRONG:_ Pressure $P$ [Pa];
  - _RIGHT:_ Pressure $P$ in Pa.

  The only correct use of square brackets is shown here for the voltage: $[U] = "V"$, i.e., the unit of the voltage is Volt.
+ A List of Symbols and a List of Abbreviations must be included. This is done with `g_Nomenclature.typ` and `e_AbbreviationDefinitions.typ` in this template. In addition, symbols should be explained in the text after their first appearance. A List of Algorithms or other lists can be added if necessary.
+ Figures, tables, and equations must be numerated and referenced in the text. This is automatically done by Typst's `figure` and `math.equation` numbering (see @sec:templates) and the `@label` reference syntax (@subsec:autorefs). For example, a Figure is named Fig. chapter.number (Fig. 2.1). The numeration is done automatically in this template. In addition, figures and tables must also be explained and discussed in the text.
+ Figures should be chosen to support comprehension. In particular, the most important details and relevant labels must be _readable_.
+ Extensive tables or figures that are repeatedly referenced in the text should be put in the appendix.
+ Information or data not generated by the author must always be referenced. Citations/references are used to
  - document and justify one's own statements,
  - differ between one's own statements and those made by others,
  - help the reader to assess the origin of a statement.

  All information not generated by the author must be marked with a short reference, which is accompanied by the extensive reference in the bibliography. It is not important if this information appears directly or indirectly in the text. We use the author-year short citation. \
  The most important rule is: The references must be complete and follow a consistent format. This is more important than following a specific citation style. If possible, the DOI/ISBN of an article/book should be part of the citation. The commands and some examples are shown in @subsec:references.

== Appearence

+ The format of the page numbering and the appendix chapters is already specified and may not be changed.
+ There is a maximum of four indenture levels (chapter, section, subsection, paragraph) in the text and a maximum of three levels in the table of contents. The subsubsection should not be used as four numbers are bad style for structuring a text.
+ Important aspects can be emphasized with _italics_, *bold writing*, or using the `_emphasize_` markup. Underlining words should be avoided.
+ Paragraphs should not start in the last two lines of a page (#enquote[Schusterjunge] or orphan) or end in the first two lines of a page (#enquote[Hurenkind] or widow). This is automatically achieved with the widow/orphan costs in `a_Settings.typ`.

// ------------------------------
// SEC: TEMPLATE STRUCTURE
// ------------------------------
== Template Structure

This template contains several features given in @tab:template_features. The structure of the template is described in @tab:template_structure. Questions, problems, or additional feature requests can be posted on the gitlab webpage of the original template.#footnote[#link("https://git.tu-berlin.de/dbta/templates/Thesis_template/issues"), November 2026]

#figure(
  kind: table,
  caption: [Template features],
  table(
    columns: (auto, 1fr),
    align: (right, left),
    table.hline(stroke: 1pt),
    [No.], [Feature],
    table.hline(stroke: 0.5pt),
    [1)], [Valid for theses or dissertations],
    [2)], [Usable in German or English depending on the `language` setting in `b_Meta.typ`],
    [3)], [Ready for use in the Typst web app (see @subsec:overleaf)],
    [4)], [List of Algorithms using figures of kind `algorithm`],
    [5)], [List of Codes using figures of kind `code`],
    [6)], [List of Symbols (Latin, Greek, etc.) using `g_Nomenclature.typ`],
    [7)], [List of Abbreviations using `e_AbbreviationDefinitions.typ`],
    [8)], [List of References using Typst's native bibliography (`.bib` or `.yml`)],
    [10)], [Index with the `#index()` command],
    [11)], [ToDos and missing figures using `#todo()` and `#missingfigure()`],
    [12)], [Extra features, such as automatic formatting with `typstyle`],
    [13)], [Various templates for typical elements of a thesis (figure, table, …)],
    table.hline(stroke: 1pt),
  ),
) <tab:template_features>

#figure(
  kind: table,
  caption: [File structure of template. Folder names are printed bold],
  table(
    columns: (0.28fr, 0.72fr),
    align: left,
    table.hline(stroke: 1pt),
    [File name \ (without extension)], [Description],
    table.hline(stroke: 0.5pt),
    [`main`], [Must be compiled; can be chosen as master document],
    table.cell(colspan: 2)[*00_Arara_and_Latexindent*],
    [`README`], [Note on the LaTeX-only tooling of the original template and its Typst equivalent (`typstyle`)],
    table.cell(colspan: 2)[*01_Document_administration*],
    [`a_Settings`], [All document-wide settings (replaces `a_Packages.tex`); sorted based on application],
    [`b_Meta`], [Meta information regarding author, title, keywords, etc.; booleans for dissertation/thesis, master/bachelor, and embargo notice],
    [`c_Commands`], [Commands regarding format and look of the document (theorems, units, todos, index, abbreviations, …)],
    [`d_NomenclatureCommands`], [Structure of the List of Symbols; the group of a symbol is set via its `group` field (Latin, Greek, …)],
    [`e_AbbreviationDefinitions`], [Definitions of abbreviations in the text; abbreviations can be subdivided into classes (tags)],
    [`f_CodeLanguageSpecifications`], [Code listing style and the `code-listing` float (replaces `listings`)],
    table.cell(colspan: 2)[*02_Prematter*],
    [`a_Cover`], [Cover page. Depending on `is-diss`/`is-sg` in `b_Meta.typ`, the correct cover is printed. The covers for both thesis and dissertation are shown in @fig:covers.],
    [`b_Declaration`], [Declaration that the thesis was written honestly],
    [`c_Dedication`], [Dedication; only included if `is-diss` is true],
    [`c_Task`], [Scan of the task description (SVG, converted from PDF); only included if `is-diss` is false],
    [`d_Acknowledgements`], [Thanks to important people],
    [`e_Abstract`], [Summary in German and English],
    [`f_Publications`], [Publications in preparation of the dissertation; only included if `is-diss` is true],
    [`g_Nomenclature`], [Definitions of symbols],
    [`h_Abbreviations`], [Inclusion of abbreviations],
    table.cell(colspan: 2)[*03_Content*],
    [`0_Text`], [Loads all chapters],
    [`X_…`], [Single chapter],
    table.cell(colspan: 2)[*04_Appendix*],
    [`0_Appendix`], [Loads all appendix chapters],
    [`X_Appendix`], [Xth appendix],
    table.cell(colspan: 2)[*05_Literature_and_Index*],
    [`Bibliography`], [Literature database (`.bib`, read natively by Typst)],
    [`myindexstyle`], [Style settings for the Index (see @subsec:index)],
    table.cell(colspan: 2)[*Figures*],
    [—], [All figures; PDF figures of the original were converted to SVG because Typst cannot embed PDF images],
    table.hline(stroke: 1pt),
  ),
) <tab:template_structure>

#figure(
  kind: image,
  caption: [Covers of this template. These were slightly adapted over the years with newer versions],
  grid(
    columns: (1fr, 1fr),
    gutter: 1em,
    align(center)[
      #image("../Figures/Cover_dissertation.svg", width: 100%)
      #text(size: 9pt)[(a) Cover in diss. mode (`is-diss = true`)]
    ],
    align(center)[
      #image("../Figures/Cover_thesis.svg", width: 100%)
      #text(size: 9pt)[(b) Cover in thesis mode (`is-diss = false`)]
    ],
  ),
) <fig:covers>

=== Figures
This folder contains all figures in this template. In Typst, image paths are relative to the file that includes them, so figures in this folder are included as `image("../Figures/name.svg")` from the content folders. You may of course create additional folders for your own figures.

// ------------------------------
// SEC: LANGUAGE
// ------------------------------
== Language: English or German? <sec:language>

The language of this document is set with `language: "de"` or `"en"` in `b_Meta.typ` (replacing the `babel` package). It controls the localized names for tables and figures, the quotation marks, the hyphenation, and the decimal marker of the `num`/`qty` commands. Single blocks in the other language are wrapped with `#otherlanguage("en")[...]` or `#otherlanguage("de")[...]`, as done in the declaration and the abstract.

// ------------------------------
// SEC: EDITOR SETTINGS AND MAINTENANCE
// ------------------------------
== Typst Editor Settings and Maintenance

=== Bibliography and Index Setup <subsec:biblatexmakeindex>

Unlike LaTeX, Typst needs *no external tools*: there is no `biber` and no `makeindex` to configure. The bibliography is read directly from `05_Literature_and_Index/Bibliography.bib`, and the index and the list of symbols are resolved internally. The figure below shows the Texmaker configuration of the original LaTeX template for historical reference.

#figure(
  kind: image,
  caption: [Setting up `biber` and `makeindex` in Texmaker — only needed for the original LaTeX template, not for Typst. Zoom in if you need more details],
  image("../Figures/Settings_BiblatexMakeindex.JPG", width: 100%),
) <fig:biblatexmakindex>

=== Compiling the Document <subsec:compiling>

The following commands compile the document completely — a single run is enough, Typst resolves all references, citations, and lists automatically:

#code-listing(caption: [Compiling and watching the document], ```bash
typst compile main.typ          # creates main.pdf
typst watch main.typ            # recompiles on every save
```) <code:compiling>

In VS Code with Tinymist, the preview updates live while you type. In the web app, compilation happens automatically.

=== Updating Typst <subsec:update_packages>

Typst is a single binary without a package distribution to maintain. Update it via your package manager (`winget upgrade Typst.Typst`, `brew upgrade typst`, …) or use the always up-to-date web app. If you use community packages from the Typst Universe (e.g. for diagrams), they are downloaded and cached automatically on first compile.

== Extra Features

The following sections introduce a few extra features. None of them are necessary for a thesis, but they might be of use for some people.

=== Compatibility with PDF/A

Dissertations are stored as PDF/A at the university library. *Typst cannot currently produce PDF/A-conformant output.* If you write a dissertation that must be submitted as PDF/A, either convert the final PDF with a tool such as Callas pdfaPilot / the TU Berlin conversion service#footnote[#link("https://conversion.ub.tu-berlin.de/"), November 2026], or use the original LaTeX template for the final submission. Check the current Typst roadmap for native PDF/A support.

=== Support for Online Editors <subsec:overleaf>

This template is compatible with the official Typst web app#footnote[#link("https://typst.app/"), November 2026]: create an empty project and upload the content of the `Typst_template_thesis` folder. (Overleaf does not support Typst.) *Note that this is not advised if you have sensitive data, for example from a company. In this case, your data should remain on your or your company's computer!*

=== Automatic Formatting of .typ Files <subsec:automatic_indenting_latexindent>

Indenting _can_ be used for structuring one's document but is certainly _not_ a must-have for a thesis. If you do not need automatic formatting, you can skip this section. \
The Typst equivalent of `latexindent`/`arara` is `typstyle`#footnote[#link("https://github.com/Enter-tainer/typstyle"), November 2026], the official opinionated Typst formatter. Install it with `cargo install typstyle` or download a release binary, then run it on a file or a whole folder:

#code-listing(caption: [Automatic formatting with typstyle], ```bash
typstyle -i main.typ                       # format one file in place
typstyle -i 03_Content/                    # format a whole folder
```) <code:typstyle>

The before/after screenshots below show the `latexindent` workflow of the original LaTeX template for historical reference.

#figure(
  kind: image,
  caption: [Before (left) and after (right) automatic indenting with `latexindent` in the original LaTeX template],
  grid(
    columns: (1fr, 1fr),
    gutter: 1em,
    align(center)[
      #image("../Figures/Example_latexindent_before.JPG", width: 100%)
      #text(size: 9pt)[(a) Before]
    ],
    align(center)[
      #image("../Figures/Example_latexindent_after.JPG", width: 100%)
      #text(size: 9pt)[(b) After]
    ],
  ),
) <fig:automatic_indenting_latexindent>

=== Index <subsec:index>

If you want to give the reader the possibility to quickly scan your document for the interesting keywords, you can generate an Index at the end of your thesis. This is certainly not necessary for a bachelor or master thesis, but can be used for a dissertation. In this template, the `#index("term")` command from `c_Commands.typ` is used (replacing `imakeidx` + `makeindex`). If you do not want an Index, remove the index block at the end of `main.typ`.

The Index works as follows: You simply write your text and add the keyword to the index with `#index("keyword")`#index("Commands!index"). You can combine keywords to categories, e.g., Thermodynamics might be one keyword#index("Thermodynamics"). Now you can add other keywords to this category with `#index("keyword!subkeyword")`. This could be equations of state#index("Thermodynamics!Equations of State") or activity models#index("Thermodynamics!Activity models"). The results are shown in the Index at the end of this document (page #ref(<ch:index>, form: "page")).

=== Software for Vector Graphics

Figures are an important part of every thesis. Normally, these figures are generated by the author, who is hence responsible for their quality. Vector graphics are generally preferred to raster graphics (JPG, PNG, …) as their quality does not depend on the resolution. Typst includes SVG and PDF-exported graphics; for drawing _within_ Typst, the community packages `cetz` (general drawing) and `fletcher` (diagrams with arrows) are the equivalents of TikZ/Asymptote. External tools:

#figure(
  kind: image,
  caption: [Image generated with Asymptote],
  image("../Figures/Example_asymptote_figure.svg"),
) <fig:Example_asymptote_figure>

/ Asymptote: A powerful vector graphics program#footnote[#link("http://asymptote.sourceforge.net/"), November 2026]. It can directly generate a PDF output; export to SVG (e.g. with `pdftocairo -svg`) to include it in Typst. An example is shown in @fig:Example_asymptote_figure.
/ TikZ: Another vector graphics tool for LaTeX#footnote[#link("https://www.ctan.org/pkg/pgf"), November 2026]. Export TikZ figures to SVG/PDF for Typst, or redraw them with `cetz`.
/ Inkscape: A graphics tool similar to Visio or Powerpoint in its use#footnote[#link("https://inkscape.org/de/"), November 2026]. Export as SVG (plain or with LaTeX text exported separately) — Typst embeds SVG natively.
/ Draw.io: An open source program for drawing flowcharts or pipe & instrumentation diagrams#footnote[#link("https://www.drawio.com/"), November 2026]. It contains many shapes for process engineering. Figures can be exported as SVG/PDF.
/ mathcha.io: An online LaTeX-based editor for small sketches#footnote[#link("https://www.mathcha.io"), November 2026]. Designed graphs can be exported as images or TikZ.

// ------------------------------
// SEC: TEMPLATES
// ------------------------------
== Templates for Typical Elements of a Thesis <sec:templates>

This section introduces templates for the typical elements of a thesis, such as tables, figures, equations, etc.

=== Tables

A template for a Table is given in @tab:template_table. #Autoref(<tab:template_table>, supplement: L([Table], [Tabelle])) should not be abbreviated at the beginning of a sentence. Footnotes within tables can be placed as a note row below the table (see @tab:threeparttable — the equivalent of `threeparttable`). Normal Typst tables automatically break over several pages; a repeating header is defined with `table.header(..)` (see @app:longtable). Typst has no built-in wrapped tables (the `wrapfig` package of the original); place small tables as normal floats instead.

#figure(
  kind: table,
  caption: [This is the caption of the Table in the text. It is placed _above_ the table. It can be longer and contain additional information. Vertical lines should be avoided in tables],
  table(
    columns: 5,
    align: (center, center, center, center, center),
    table.hline(stroke: 1pt),
    [Entry 1], [Entry 2], [Entry 3], [Unit column], [_Italics_],
    [Unit 1], [Unit 2], [Unit 3], [Some text], [_Some text_],
    table.hline(stroke: 0.5pt),
    [#num(1)], [#num(2)], [#num(3)], [J], [bla],
    [#num(4)], [#num(5)], [#num(6)], [Pa/m²], [bla bla],
    table.hline(stroke: 1pt),
  ),
) <tab:template_table>

#figure(
  kind: table,
  caption: [Exemplary table with an annotation],
  {
    table(
      columns: 3,
      align: center,
      table.hline(stroke: 1pt),
      [Variable], [Mean], [Std. Dev.],
      table.hline(stroke: 0.5pt),
      $a$, [#num(4)], [±#num(0.1)#super("*")],
      table.hline(stroke: 1pt),
    )
    text(size: 8pt)[\* This standard deviation is only true if I measured correctly]
  },
) <tab:threeparttable>

=== Figures

A template for a Figure is given in @fig:template_figure. #Autoref(<fig:template_figure>, supplement: L([Figure], [Abbildung])) should not be abbreviated at the beginning of a sentence. Note that the bare `#ref(<label>)` command is not used here. Instead, @subsec:autorefs introduces the `@label` syntax with automatic supplements.

#figure(
  kind: image,
  caption: [This is the caption of the Figure in the text. It is placed _below_ the Figure. It can be longer here and contain additional information, such as references or keys for the graphs. Note that one-line captions are justified],
  image("../Figures/Logo_dbta.svg", width: 100%),
) <fig:template_figure>

Although it is not seen on a regular basis in theses or dissertations, a Figure may also be surrounded by text in the original template (`wrapfig`); Typst has no built-in equivalent, so use normal floats. Another possibility is putting descriptive text in an otherwise raw figure (the `overpic` package of the original). In Typst, this can be achieved by overlaying text with `place()` inside a `box`, as illustrated in @fig:example_raw_figure.

#figure(
  kind: image,
  caption: [Example of a raw figure with overlaid text (the Typst equivalent of the `overpic` environment)],
  box(width: 80%)[
    #image("../Figures/Example_raw_figure.svg", width: 100%)
    #place(top + left, dx: 14%, dy: 40%)[Text]
    #place(top + left, dx: 75%, dy: 40%)[Other text]
    #place(top + left, dx: 42%, dy: 12%)[Third text]
  ],
) <fig:example_raw_figure>

=== Numbers and Units

Numbers and units are very important, and there are some rules when typesetting them. For example, units are never written in italics. They should also have the right space between them. For this purpose, the `num`, `unit`, `qty`, and `qtyrange` commands from `c_Commands.typ` are used (replacing `siunitx`):

- numbers (`#num(3.14159)`): #num(3.14159)
- exponentials (`#num("1.3e6")`): #num("1.3e6")
- units (`#unit("J/(mol K)")`): #unit("J/(mol K)")
- numbers+units (`#qty(8.314, "J/(mol K)")`): #qty(8.314, "J/(mol K)")
- ranges (`#qtyrange(4, 10, "K")`): #qtyrange(4, 10, "K")
- uncertainty (`#num("410.33(55)")`): #num("410.33(55)")
- uncertainty with units (`#qty("410.33(55)", "J")`): #qty("410.33(55)", "J")
- own units can also be defined as has been done for #unit(kJmol) and #unit(kJmolK) in `c_Commands.typ`

=== Equations

An exemplary Equation is given in @eq:template_equation. #Autoref(<eq:template_equation>, supplement: L([Equation], [Gleichung])) should not be abbreviated at the beginning of a sentence. The partial derivative is generated with the `pder` command from `c_Commands.typ` (the equivalent of the `xparse`-based command of the original).

$ roundbrack(pder(f, x, n: 2)) = squarebrack(pder(g, x, n: 4)). $ <eq:template_equation>

For important equations, you might want to use a box:

$ #box(stroke: 0.5pt, inset: 4pt, $E = m c^2$) $ <eqn:Gleichung>

=== Optimization problems

In many applications, optimization problems must be stated in theses and dissertations. In Typst, they are simply typeset as aligned math (replacing the `optidef` package):

$ min_(omega) quad & f(omega) \
  "s.t." quad & 0 >= g(omega) quad "(Constraints)" \
  & omega in Omega $ <prob:nlp>

=== Acronyms and Abbreviations

Abbreviations are defined in `e_AbbreviationDefinitions.typ` (replacing the `acro` package). New abbreviations must typically be explained at their first appearance in the text. The `#ac("key")` command uses the defined acronyms (see List of Abbreviations) for doing that. For example, the #ac("sundials") is explained here, but not afterwards because #ac("sundials") was already defined. It seems to be more to write, but thus you make sure that an abbreviation is explained only at its first appearance … even if you change your text completely. Plurals are available with `#ac("dae", plural: true)` → #ac("dae", plural: true). Note that expressions, such as e.g., or i.e., _should not_ be added to the List of Abbreviations. \
You can define several tags as has here been done for #ac("dae") or #ac("ab").

=== References <subsec:references>

Typst includes literature if it is stored as `.bib` (BibTeX) or `.yml` (Hayagriva) file — no external program is needed. It is however not recommended to manually write `.bib` files, but one should use a program for administrating literature, e.g. JabRef (@fig:jabref) or Zotero. In JabRef, one can add literature via the DOI or the ISBN. Furthermore, it offers templates for all standard document classes.

In the following, a few examples of the author-year short reference are stated (style `apa`, the closest built-in equivalent of the original `authoryear-comp`). Typst is UTF-8 native, so Umlaute such as ä do not have to be rewritten.

*Note that references to books should contain the page number.*

- book: #cite(<Coker2007>, supplement: [p. 221]), #cite(<Coker2007>, form: "prose", supplement: [p. 221])
- article: @Abrams1975, #cite(<Abrams1975>, form: "prose")
- conference paper: @Penteado2018, #cite(<Penteado2018>, form: "prose")
- online: @benzene_nist2017, #cite(<benzene_nist2017>, form: "prose")
- dissertation: @Cuda2012, #cite(<Cuda2012>, form: "prose")
- bachelor/master thesis: @Hoffmann2015, #cite(<Hoffmann2015>, form: "prose")

These commands are used as
- `#cite(<key>, form: "prose")`: \
  #enquote[#cite(<Abrams1975>, form: "prose") stated that thermodynamics are great.]
- `@key` (parenthetical): \
  #enquote[Thermodynamics are great @Abrams1975.]

Another helpful method of the original were shorthands (e.g. for norms such as DIN 1319-4). Typst's bibliography does not support the BibTeX `shorthand` field; cite such entries normally: @DIN1319_4.

#figure(
  kind: image,
  caption: [JabRef],
  image("../Figures/Example_jabref.jpg", width: 80%),
) <fig:jabref>

=== Chemistry and Chemical Reactions

Sometimes, it is necessary to state chemical reactions or molecules. Typst has no built-in equivalent of `chemfig`/`chemmacros`; the community package `chemy` can draw molecules, or you include an externally generated SVG. @fig:template_chemical_reaction shows the hydroformylation scheme of the original as a simple typeset reaction. Molecular formulas should not be written in italic math mode, but with upright element symbols, e.g. $"H"_2"O"$. Note that chemical formulae, e.g. $"CO"_2$ for carbon dioxide, _should not_ be added to the List of Symbols or the List of Abbreviations, while abbreviations, e.g. MEA for monoethanolamine, _should_ be added to the List of Abbreviations. Greek letters in chemicals are not typeset in italics: #otherlanguage("en")[$upright(gamma)$-Aluminium] instead of $gamma$-Aluminium.

#figure(
  kind: image,
  caption: [Hydroformylation reaction scheme (typeset replacement for the `chemfig` figure of the original template)],
  align(center)[
    #grid(
      columns: (auto, auto, auto, auto, auto),
      align: center + horizon,
      gutter: 0.8em,
      [olefin \ $"R-CH=CH"_2$],
      [+],
      [synthesis gas \ $"CO"/"H"_2$],
      [$arrow.long^"catalyst"$],
      [linear aldehyde \ $"R-CH"_2"-CH"_2"-CHO"$ \ or \ branched aldehyde \ $"R-CH(CH"_3")-CHO"$],
    )
  ],
) <fig:template_chemical_reaction>

=== Theorems, Lemmas, Proofs, Remarks, Definitions, and Algorithms

All of these items are introduced in the following. Note that frames and their colors are arbitrary. You might want to change the color or the linewidth. You can do this in the `c_Commands.typ` file.

*Theorems:* Theorems are defined with `theoremenv` (replacing `amsthm` + `mdframed`). An exemplary Theorem is given in @thm:template_theorem.

#theoremenv(title: [What is theoremed])[
  Let $f$ be a function whose derivative exists in every point, then $f$ is a continuous function.
] <thm:template_theorem>

*Lemmas:* Lemmas are defined with `lemmaenv`. An exemplary Lemma is given in @lem:template_lemma.

#lemmaenv(title: [What needs to be lemma'd])[
  Given two line segments whose lengths are $a$ and $b$, respectively, there is a real number $r$ such that $b = r a$.
] <lem:template_lemma>

*Proofs:* Proofs are defined with `proof`. They are typically not numerated as they follow a certain Theorem or Lemma.

#proof(title: [What needs to be proven])[
  To prove it by contradiction, try and assume that the statement is false, proceed from there, and at some point, you will arrive at a contradiction.
]

*Remarks:* Remarks are defined with `remarkenv`. An exemplary Remark is given in @rem:template_remark.

#remarkenv(title: [What the remarker remarks])[
  This statement is true, I guess.
] <rem:template_remark>

*Definitions:* Definitions are defined with `definition`. An exemplary Definition is given in @def:template_definition. @eq:template_equation_in_env can also be referenced.

#definition(title: [What the definition defines])[
  This is a definition. It defines itself.
  $ c = infinity $ <eq:template_equation_in_env>
] <def:template_definition>

*Algorithms:* Algorithms are displayed with `algorithm-env` (replacing `algorithm2e`). An example is shown in @alg:template_algorithm.

#algorithm-env(caption: [How to write algorithms])[
  #set align(left)
  *Data:* this text \
  *Result:* how to write algorithm \
  initialization\;
  #v(0.3em)
  #block(stroke: (left: 0.5pt), inset: (left: 8pt, y: 2pt))[
    *while* not at end of this document *do* \
    read current\;
    #block(stroke: (left: 0.5pt), inset: (left: 8pt, y: 2pt))[
      *if* understand *then* \
      go to next section\;
      current section becomes this one\;
      *else* \
      go back to the beginning of current section\;
    ]
    *end*
  ]
] <alg:template_algorithm>

=== Autorefs <subsec:autorefs>

Typst's `@label` reference automatically prints the localized supplement (Fig., Tab., Eq., …) — the equivalent of `hyperref`'s `\autoref`. As stated above, the long version of an item should be used at the beginning of a sentence; the `#Autoref(<label>, supplement: [...])` command was defined for this purpose. Some short forms are equal to their long forms as there is not really a good abbreviation:

+ German …
  #otherlanguage("de")[
    - …, siehe @ch:styleguide. #Autoref(<ch:styleguide>, supplement: [Kapitel]) zeigt, dass …
    - …, siehe @sec:templates. #Autoref(<sec:templates>, supplement: [Abschnitt]) zeigt, dass …
    - …, siehe @subsec:biblatexmakeindex. #Autoref(<subsec:biblatexmakeindex>, supplement: [Abschnitt]) zeigt, dass …
    - …, siehe @fig:template_figure. #Autoref(<fig:template_figure>, supplement: [Abbildung]) zeigt, dass …
    - …, siehe @tab:template_table. #Autoref(<tab:template_table>, supplement: [Tabelle]) zeigt, dass …
    - …, siehe @eq:template_equation. #Autoref(<eq:template_equation>, supplement: [Gleichung]) zeigt, dass …
    - …, siehe @thm:template_theorem. #Autoref(<thm:template_theorem>, supplement: [Satz]) zeigt, dass …
    - …, siehe @lem:template_lemma. #Autoref(<lem:template_lemma>, supplement: [Hilfssatz]) zeigt, dass …
    - …, siehe @rem:template_remark. #Autoref(<rem:template_remark>, supplement: [Bemerkung]) zeigt, dass …
    - …, siehe @def:template_definition. #Autoref(<def:template_definition>, supplement: [Definition]) zeigt, dass …
    - …, siehe @alg:template_algorithm. #Autoref(<alg:template_algorithm>, supplement: [Algorithmus]) zeigt, dass …
  ]
+ English …
  #otherlanguage("en")[
    - …, see @ch:styleguide. #Autoref(<ch:styleguide>, supplement: [Chapter]) shows that …
    - …, see @sec:templates. #Autoref(<sec:templates>, supplement: [Section]) shows that …
    - …, see @subsec:biblatexmakeindex. #Autoref(<subsec:biblatexmakeindex>, supplement: [Section]) shows that …
    - …, see @fig:template_figure. #Autoref(<fig:template_figure>, supplement: [Figure]) shows that …
    - …, see @tab:template_table. #Autoref(<tab:template_table>, supplement: [Table]) shows that …
    - …, see @eq:template_equation. #Autoref(<eq:template_equation>, supplement: [Equation]) shows that …
    - …, see @thm:template_theorem. #Autoref(<thm:template_theorem>, supplement: [Theorem]) shows that …
    - …, see @lem:template_lemma. #Autoref(<lem:template_lemma>, supplement: [Lemma]) shows that …
    - …, see @rem:template_remark. #Autoref(<rem:template_remark>, supplement: [Remark]) shows that …
    - …, see @def:template_definition. #Autoref(<def:template_definition>, supplement: [Definition]) shows that …
    - …, see @alg:template_algorithm. #Autoref(<alg:template_algorithm>, supplement: [Algorithm]) shows that …
  ]

=== ToDos

In your thesis, you always have parts where you will have to do something more later on. You can mark these sections with the `#todo[color]{text}` command#todo(color: red)[change that asap!]. #todo(color: green)[change that later at some point]Something that should be done later might be green. You can also include a #enquote[missing figure] if you currently do not have it. When you do not have any more ToDos, remove the List of ToDos from `main.typ`.

#missingfigure[I want to add the results of my current experiment here]
