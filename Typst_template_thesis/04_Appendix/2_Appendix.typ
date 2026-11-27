// Port of 2_Appendix.tex — examples of tables spanning several pages.
// In Typst, every table breaks across pages automatically (no longtable
// package needed). A repeating header is defined with table.header(...).

#import "../01_Document_administration/b_Meta.typ": L

= Examples of Long Tables <app:longtable>

Especially in the appendix, it is common that long tables appear, which contain experimental or simulated data. In Typst, any `table` can span several pages; references with `@tab:label` work as usual (@tab:template_longtable).

#figure(
  kind: table,
  caption: [This is a long table, because it is a long table],
  table(
    columns: (auto, auto, auto, 2cm),
    align: (left, right, center, left),
    table.hline(stroke: 1pt),
    [Ragged \ right \ Result A], [Ragged \ left \ Result B], [Justified \ Result C], [Parbox \ Result D],
    table.hline(stroke: 0.5pt),
    ..range(8).map(_ => ([Text.], [Text.], [Text.], [Longer text to create line breaks.])).flatten(),
    table.hline(stroke: 1pt),
  ),
) <tab:template_longtable>

#figure(
  kind: table,
  caption: [A long table with a header repeated on every page],
  table(
    columns: (auto, auto, auto, 2cm),
    align: (left, right, center, left),
    table.hline(stroke: 1pt),
    table.header(
      [Ragged \ right \ Result A], [Ragged \ left \ Result B], [Justified \ Result C], [Parbox \ Result D],
      table.hline(stroke: 0.5pt),
    ),
    ..range(24).map(_ => ([Text.], [Text.], [Text.], [Longer text to create line breaks.])).flatten(),
    table.hline(stroke: 1pt),
  ),
) <tab:template_longtable_header>
