# 00_Arara_and_Latexindent

This folder contained `localSettings.yaml` for the LaTeX tools **arara** and
**latexindent** (automatic indenting of `.tex` source files). Both tools are
LaTeX-only and have no meaning for Typst, so the settings file was not ported.

## Typst equivalent: typstyle

The official opinionated Typst formatter is **typstyle**
(https://github.com/Enter-tainer/typstyle):

```bash
cargo install typstyle        # or download a release binary
typstyle -i main.typ          # format one file in place
typstyle -i 03_Content/       # format a whole folder in place
```

In VS Code, the Tinymist extension can run typstyle as format-on-save provider.
See Appendix C of the compiled template for the full instructions.
