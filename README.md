# Typst Thesis Template (dbta, TU Berlin)

This is an unofficial Typst port of the dbta thesis template:
https://git.tu-berlin.de/dbta/templates/Thesis_template
Converted with assistance from Claude Code and Pandoc.
Original copyright © 2022 dbta / Templates and Websites.
The original template is licensed under the BSD 2-Clause License.
This project is not an official TU Berlin template or endorsed by TU Berlin.

## Compiling

```bash
typst compile main.typ     # creates main.pdf
typst watch main.typ       # recompiles on every save (live preview)
```

Or open the folder in VS Code with the **Tinymist** extension, or upload it to
the Typst web app (typst.app). No `biber`, `makeindex`, or multi-pass runs are
needed — Typst resolves references, citations, the index, and all lists in one
tool.

Install Typst on Windows with `winget install Typst.Typst`.

## First steps

1. Read the **Guidelines** chapter in the compiled PDF (ported from
   `03_Content/Guidelines.tex`; LaTeX-specific instructions were adapted to
   Typst, the writing rules are unchanged).
2. Edit `01_Document_administration/b_Meta.typ`: title, author, matriculation
   number, `is-diss`, `is-mt`, `contains-en`, and `language` (`"de"` or `"en"`,
   replaces `babel`).
3. Remove the Guidelines chapter from `03_Content/0_Text.typ` when you start
   writing.

## Folder mapping (LaTeX → Typst)

| Original | Port | Notes |
|---|---|---|
| `main.tex` | `main.typ` | document assembly, page-number phases |
| `01_Document_administration/a_Packages.tex` | `a_Settings.typ` | Typst has no packages; set/show rules instead |
| `b_Meta.tex` | `b_Meta.typ` | metadata dictionary + booleans |
| `c_Commands.tex` | `c_Commands.typ` | theorems, units, todos, index, acronyms, … |
| `d_NomenclatureCommands.tex` | `d_NomenclatureCommands.typ` | list-of-symbols renderer |
| `e_AbbreviationDefinitions.tex` | `e_AbbreviationDefinitions.typ` | abbreviation dictionary |
| `f_CodeLanguageSpecifications.tex` | `f_CodeLanguageSpecifications.typ` | code listings |
| `02_Prematter/*.tex` | `02_Prematter/*.typ` | cover, declaration, abstract, … |
| `02_Prematter/c_Task.pdf` | `c_Task.svg` (+ original PDF) | Typst cannot embed PDF pages |
| `03_Content/*.tex` | `03_Content/*.typ` | chapters incl. Guidelines |
| `04_Appendix/*.tex` | `04_Appendix/*.typ` | appendices |
| `05_Literature_and_Index/Bibliography.bib` | unchanged | Typst reads BibTeX natively |
| `05_Literature_and_Index/myindexstyle.ist` | `myindexstyle.typ` | index style settings |
| `Figures/*.pdf` | `Figures/*.svg` (+ original PDFs) | converted with `pdftocairo -svg`; crops applied via SVG viewBox |
| `Figures/*.jpg, *.png` | unchanged | |
| `00_Arara_and_Latexindent/localSettings.yaml` | `README.md` | LaTeX-only tooling; Typst equivalent: `typstyle` |
| `main.aux`, `main.log`, … | — | LaTeX build artifacts, not ported |

## Command mapping (selection)

| LaTeX | Typst |
|---|---|
| `\chapter{…}\label{ch:x}` | `= … <ch:x>` |
| `\autoref{fig:x}` | `@fig:x` (automatic supplement) |
| `\Autoref{fig:x}` | `#Autoref(<fig:x>, supplement: [Figure])` |
| `\parencite{key}` / `\textcite{key}` | `@key` / `#cite(<key>, form: "prose")` |
| `\printpublication{key}` | `#cite(<key>, form: "full")` |
| `\ac{key}` | `#ac("key")` (first-use expansion via state) |
| `\nomenclature[G]{…}{…}{}{…}` | entry in `g_Nomenclature.typ` |
| `\index{term!sub}` | `#index("term!sub")` |
| `\todo[color=red]{…}` | `#todo(color: red)[…]` |
| `\missingfigure{…}` | `#missingfigure[…]` |
| `\num{}` / `\qty{}{}` / `\qtyrange` | `#num()` / `#qty()` / `#qtyrange()` |
| `\pder[f][2]{x}` | `#pder(f, x, n: 2)` |
| `\begin{theoremenv}[…]` | `#theoremenv(title: […])[…]` |
| `\begin{lstlisting}[caption=…]` | `#code-listing(caption: […], ```lang … ```)` |
| `\begin{longtable}` | `table` (breaks pages natively, `table.header` repeats) |
| `\blindtext` | `#lorem(80)` |
| `\enquote{…}` | `#enquote[…]` (language-aware smart quotes) |
| `\begin{otherlanguage}{en}` | `#otherlanguage("en")[…]` |
| `\includepdf{…}` | SVG conversion + `image` / `page` |
| `\KOMAoptions{paper=a3,…}` | `#page(paper: "a3", flipped: true)[…]` |

## Known differences / limitations

- **PDF/A**: Typst cannot produce PDF/A output (required for dissertations at
  the TU Berlin library). Convert the final PDF externally or use the original
  LaTeX template for submission. See the Guidelines chapter.
- **Citation style**: `apa` is the closest built-in author-year style to the
  original `authoryear-comp`. BibTeX `shorthand` fields (e.g. DIN 1319-4) are
  not supported by Typst's bibliography.
- **chemfig/chemmacros**: no native equivalent; the reaction scheme is typeset
  manually (community package `chemy` exists for molecules).
- **wrapfig/overpic**: no built-in wrapped floats; `overpic` is replaced by a
  `place()` overlay example.
- **subcaption**: subfigures are realized as a `grid` with manual (a)/(b)
  captions.
- **Captions**: the automatic trailing full stop of the `caption` package
  (`textformat=period`) is not reproduced.
- **Equation references**: `@eq:label` prints `Gl. 1` rather than `Gl. (1)` —
  Typst strips the parentheses of the equation numbering in references (the
  equations themselves are still numbered `(1)`).
- **Index/symbol list**: implemented with Typst introspection (`metadata` +
  `query`) instead of `makeindex`; page numbers follow the roman/arabic phases.
- **Figure numbering**: Typst does not nest figure counters under chapters
  automatically, so `c_Commands.typ`/`a_Settings.typ` encode the chapter into
  the figure counter (chapter × 1000 + index) to reproduce `Fig. 1.1`, `Tab.
  A.1`, `Satz 1.1`, etc.
- **Page layout**: every chapter and every list starts on a fresh odd page
  (`open=right`), so the document has more blank verso pages than the original,
  where the lists flowed continuously.
- `Figures/Example_large_figure.png` of the original was actually a JPEG; it is
  renamed to `Example_large_figure.jpg` here (Typst selects the decoder by
  extension).
- The `00_Arara_and_Latexindent` folder only contains a README — use `typstyle`
  for automatic formatting of `.typ` files.

## Verification

The template compiles cleanly with the Typst compiler bundled in the Tinymist
VS Code extension (0.15.12). Cover, declaration, all lists, the Guidelines
examples (theorems, equations, units, acronyms, citations), the bibliography,
the index, and the DIN A3 appendix figures were checked in the rendered PDF.
