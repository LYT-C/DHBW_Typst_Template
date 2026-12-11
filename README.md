# Typst-Template for Project and Bachelor Theses at DHBW Mannheim / Business Informatics

A local, package-free Typst adaptation of the supplied DHBW Mannheim LaTeX template (Prof. Dr. Bernhard Drabant, Prof. Dr. Dennis Pfisterer, Prof. Dr. Julian Reichwald).

> **Note:** This is an unofficial Typst adaptation. **The template is just a sample!** Please adapt it to the requirements agreed upon with your scientific advisor (e.g., citation style, page margins, declaration wording) before submission.

## General Notes
- The template is written for a thesis in **German (`"de"`)** by default, and can be switched to **English (`"en"`)** in `metadata.typ`.
- Basic familiarity with Typst markup (`= Heading`, `@label`, `#figure(...)`) is helpful, though all example chapters are ready to edit.
- Always check the generated `main.pdf` visually before submission.

## Quick Start (Windows / macOS / Linux)
1. Install the [Typst CLI](https://github.com/typst/typst) (e.g. `winget install Typst.Typst` on Windows, `brew install typst` on macOS).
2. Open this folder directly in VS Code (recommended: install the **Tinymist Typst** extension for live PDF preview).
3. Compile `main.typ` from the terminal (passing `--font-path fonts` to use the bundled Latin Modern Sans font):

```powershell
typst compile --font-path fonts main.typ
typst watch --font-path fonts main.typ
```

Or use `Ctrl+Shift+B` in VS Code for a single build, and `Tasks: Run Task → Typst: Watch` for continuous compilation. No network connection or external Typst packages are required.

## Explanation of the Template
- **`main.typ`**: The root file that brings together metadata, front matter, chapters, appendices, bibliography, and index.
- **`metadata.typ`**: Personal details (title, author, degree/program, specialization, company, supervisors, dates), language (`"de"` / `"en"`), and toggles for optional sections (confidentiality notice, acknowledgements, lists of figures/tables/code/algorithms, appendices, index). **Adapt all placeholders before submission!**
- **`template.typ`**: All layout, typography, header/footer, cover page, and helper functions (`#index-entry`, `#reset-chapter-counters`, etc.).
- **`img/firmenlogo.jpg`**: Replace this example company logo with your authorized company image. The DHBW logo is included unchanged from the original template.
- **`frontmatter/`**:
  - `declaration.typ`: Ehrenwörtliche Erklärung (check wording with your department).
  - `confidentiality.typ`: Sperrvermerk (only enable `confidential: true` in `metadata.typ` after agreement with your company).
  - `acknowledgements.typ`: Danksagung.
  - `abstract.typ`: Kurzfassung / Abstract.
- **`acronyms.typ`**: Alphabetical list of acronyms. Maintain the list manually and write out the long form on first use in the text.
- **`chapters/`**: Sample chapters (`01-introduction.typ` to `04-conclusion.typ`) preserving the original LaTeX template's examples and structure. Adapt or add new chapter files and include them in `main.typ` with `#pagebreak()` and `#reset-chapter-counters()`.
- **`appendices/`**: Sample appendices (`appendix-a.typ`, `appendix-b.typ`) numbered `A`, `B`, etc. Disable `appendices: false` in `metadata.typ` if not needed.
- **`bibliography.bib`**: BibTeX/BibLaTeX bibliography database with sample entries. Replace with your own references and cite using `@key`.
- **`main.pdf`**: Generated sample output; do not submit the sample as-is.

## Formatting Matched to `master.pdf`
A4, 159 mm text width, ~25.4/25.6 mm side margins, 12 pt sans-serif, KOMA-like three-level numbered headings (24.8/17.2/14.3 pt), justified text, ~18 pt main-body line pitch, no running header on chapter-opening pages, right-aligned page numbers, unnumbered cover followed by Roman front matter (`i`, `ii`, ...) and restarted Arabic body pages (`1`, `2`, ...). Figure, table, code, and equation numbers are chapter-based; algorithms are numbered sequentially.

## Known Differences from the LaTeX Template
- **Fonts**: Bundled Latin Modern Sans approximates CM-Super Sans; minor differences in character widths, line breaks, and pagination may occur.
- **Bibliography**: Uses Typst's built-in `ieee` numeric style (citation-order numbering rather than BibLaTeX's alphabetical numeric order). Adjust `style` in `main.typ` if your advisor requires another style.
- **Index & Acronyms**: `#index-entry("term")` marks terms manually for `#index-list()`; acronyms in `acronyms.typ` are maintained manually.
- **Confidentiality & AI Declaration**: `confidentiality.typ` keeps the sample text without the editorial warning box. AI declaration forms are not included in the original template—add your department's required form if applicable.

Original LaTeX template: https://github.com/pfisterer/DHBW_LaTeX_Template  
Latin Modern font subset: see `fonts/GUST-FONT-LICENSE.TXT`, `fonts/README-Latin-Modern.TXT`, and `fonts/MANIFEST-Latin-Modern.TXT`.
