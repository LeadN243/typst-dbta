// Port of 5_Appendix.tex — auto-completion.
// The original listed Texmaker auto-complete commands for LaTeX; this is
// the Typst equivalent: recommended snippets for VS Code / Tinymist.

= Auto-completion <app:autocomplete>

VS Code with the Tinymist extension (and most other Typst editors) offers snippets and automatic completion for Typst markup. In addition, you can define your own snippets under _File → Preferences → Configure Snippets_. The commands which are assumed to be used on a regular basis in a thesis are stated in @tab:auto_commands. Adding them takes approximately five minutes and saves you a lot of time when you actually write something, especially units.

#figure(
  kind: table,
  caption: [List of recommended snippets / commands in a Typst thesis],
  table(
    columns: (auto, 1fr),
    align: left,
    table.hline(stroke: 1pt),
    table.header(
      [Command], [Explanation],
      table.hline(stroke: 0.5pt),
    ),
    [`= Title <ch:label>`], [new chapter with label],
    [`== Title <sec:label>`], [new section with label],
    [`@label`], [reference with automatic supplement (Fig., Tab., …)],
    [`#Autoref(<label>, supplement: [Figure])`], [long-form reference at sentence start],
    [`@bibkey`], [parenthetical citation],
    [`#cite(<bibkey>, form: "prose")`], [textual citation],
    [`#cite(<bibkey>, supplement: [p. 221])`], [citation with page number],
    [`#ac("key")`], [abbreviation (expanded at first use)],
    [`#num(3.14)`], [number with locale decimal marker],
    [`#qty(8.314, "J/(mol K)")`], [number with unit],
    [`#qtyrange(4, 10, "K")`], [range with unit],
    [`#unit("kJ/mol")`], [upright unit],
    [`$ ... $ <eq:label>`], [numbered equation with label],
    [`#pder(f, x, n: 2)`], [partial derivative],
    [`#roundbrack(x)` / `#squarebrack(x)`], [brackets around argument],
    [`#figure(image("path.svg"), caption: [...]) <fig:label>`], [new figure],
    [`#figure(table(...), caption: [...]) <tab:label>`], [new table],
    [`#theoremenv(title: [...])[...] <thm:label>`], [new theorem],
    [`#lemmaenv(...)`], [new lemma],
    [`#remarkenv(...)`], [new remark],
    [`#definition(...)`], [new definition],
    [`#proof(...)`], [new proof],
    [`#algorithm-env(caption: [...])[...]`], [new algorithm],
    [`#code-listing(caption: [...], <raw block>)`], [new code listing (pass a raw block with a language tag)],
    [`#todo(color: red)[...]`], [new ToDo],
    [`#missingfigure[...]`], [placeholder for a missing figure],
    [`#index("term!subterm")`], [index entry],
    [`#footnote[...]`], [footnote],
    [`#link("url")[text]`], [hyperlink],
    [`#lorem(80)`], [blind text],
    table.hline(stroke: 1pt),
  ),
) <tab:auto_commands>
