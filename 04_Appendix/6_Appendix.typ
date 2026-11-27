// Port of 6_Appendix.tex — large figures on DIN A3 pages.
// Typst switches the paper format per page with #page(paper: "a3", ...).

#import "../01_Document_administration/c_Commands.typ": dedication-env

= Large Figures <app:large_figures>

This appendix contains two examples of how to include a large figure, e.g., a P&I diagram, into the thesis when it is desirable to have it in DIN A3.

== Include as Figure
In this case, the page format is changed to DIN A3 and the figure is included as a float (see @fig:large_figure).

== Include as Page
In another approach, the page format is changed to DIN A3 and the figure covers the whole page (the SVG was converted from the PDF of the original). The disadvantage of this approach is having no caption to reference the figure in the text. This may be resolved with a reference to the page, here: #ref(<page:large_figure_2>, form: "page").

// ------------------------------
// DIN A3 LANDSCAPE: FIGURE WITH CAPTION
// ------------------------------
#page(paper: "a3", flipped: true, margin: (top: 30mm, bottom: 35mm, inside: 35mm, outside: 30mm))[
  #figure(
    kind: image,
    caption: [Example of a large figure for DIN A3; taken from #link("https://de.wikipedia.org/wiki/Datei:P%26ID.JPG")[Wikipedia]],
    image("../Figures/Example_large_figure.jpg", width: 90%),
  ) <fig:large_figure>
]

// Blank verso page (as in the original)
#page(paper: "a3", flipped: true)[
  #v(7cm)
  #dedication-env[This page intentionally left blank]
]

// ------------------------------
// DIN A3 LANDSCAPE: FULL-PAGE FIGURE
// ------------------------------
#page(paper: "a3", flipped: true, margin: 15mm, header: none, footer: none)[
  #image("../Figures/Example_large_figure_2.svg", width: 100%) <page:large_figure_2>
]

// Blank verso page (as in the original)
#page(paper: "a3", flipped: true)[
  #v(7cm)
  #dedication-env[This page intentionally left blank]
]
