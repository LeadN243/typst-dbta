// Port of 3_Appendix.tex — automatic indenting.
// The original described arara + latexindent for LaTeX; the Typst
// equivalent is typstyle. The arara screenshot is kept for reference.

#import "../01_Document_administration/f_CodeLanguageSpecifications.typ": code-listing
#import "../01_Document_administration/c_Commands.typ": index

= Automatic Formatting with typstyle <ch:automatic_indenting_arara>

In the following, the instructions on using `typstyle`#index("Scripts!typstyle") for automatic formatting are shown. `typstyle` is the official opinionated formatter for Typst source code and is platform independent (Windows, macOS, Linux). It is the equivalent of the `arara` + `latexindent` workflow of the original LaTeX template.

*Setup:*
+ Install typstyle: `cargo install typstyle`, or download a release binary from GitHub#footnote[#link("https://github.com/Enter-tainer/typstyle"), November 2026], or use your package manager.
+ Add a user command / task in your editor that runs the command in @code:typstyle_appendix on the current file or the whole project. In VS Code, Tinymist can format on save with typstyle as the formatter.
+ Execute the command (or simply save, if format-on-save is enabled).
+ Your source code should now be nicely indented.

#code-listing(caption: [Setting up typstyle for automatic formatting], ```bash
typstyle -i main.typ 03_Content/ 04_Appendix/
```) <code:typstyle_appendix>

#figure(
  kind: image,
  caption: [Directives for arara execution for automatic indenting in the original LaTeX template (historical reference — Typst uses typstyle instead)],
  image("../Figures/Example_arara_40_latexindent.JPG", width: 100%),
) <fig:arara_40_latexindent>

*Note:* Unlike `arara` 4.0, `typstyle` works with subdirectories out of the box — just pass the folder.
