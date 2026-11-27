// Port of f_CodeLanguageSpecifications.tex
// Code listings (replaces the listings package).
//
// Typst highlights many languages out of the box (matlab, latex, python,
// java, c, ... — see the Typst documentation of `raw`). AMPL is not part of
// the built-in highlighter and is shown without coloring.
//
// Usage:
//   #code-listing(caption: [Code example for Matlab], ```matlab
//   clc
//   clear
//   ```)
//
// The listing is a float of kind "code", numbered per chapter, referenceable
// with @code:label and collected in the List of Codes.

#import "b_Meta.typ": L

// Colors of the original template (kept for reference / custom highlighting)
#let commentgreen = rgb(34, 139, 34)
#let emphblue = rgb(0, 0, 255)
#let keywordlila = rgb(160, 32, 240)
#let commentgrey = rgb(96, 96, 96)

// Global style of all code (replaces basicstyle=\footnotesize\ttfamily)
#let code-style(body) = {
  show raw: set text(font: "Courier New", size: 9pt)
  body
}

// A framed, captioned code float (replaces \begin{lstlisting}[caption=...])
#let code-listing(caption: none, code) = figure(
  kind: "code",
  supplement: L([Code], [Code]),
  caption: caption,
  block(
    width: 100%,
    stroke: 0.5pt + luma(120),
    inset: 8pt,
    code,
  ),
)
