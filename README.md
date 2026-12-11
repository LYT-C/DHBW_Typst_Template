# DHBW Mannheim – Typst thesis template

A local, package-free Typst adaptation of the supplied DHBW Mannheim LaTeX sample (Drabant, Pfisterer, Reichwald).
This is not an officially approved Typst template. Confirm the formatting and declaration requirements with your supervisor before submission.

## Start (Windows, no admin access)
Open this extracted folder directly in VS Code. All commands run in the folder containing `main-dhbw-ma.typ`.
The compiler must already be installed and on your user PATH.

```powershell
typst compile --font-path fonts main-dhbw-ma.typ
typst watch --font-path fonts main-dhbw-ma.typ
```

Or use Ctrl+Shift+B for a single build, and Tasks: Run Task → Typst: Watch for continuous compilation.
The tasks and source files do not need a VS Code extension, Python, a registry package or a network connection.
The existing uv project can remain outside this folder. If opening the parent uv project in VS Code, adjust the parent tasks to use this folder as the working directory and pass `--font-path fonts`.

## Customize
- `metadata.typ`: title, author, degree/program, specialization, company, supervisors, dates, language and optional sections. Confirm the program and specialization with your department.
- `img/firmenlogo.jpg`: replace the example company logo with your authorized company image. The DHBW logo was copied unchanged from the supplied template.
- `frontmatter/`: write the abstract and acknowledgements; check the declaration wording. Enable confidentiality only if approved.
- `chapters/`: write your own chapters; add paths in the main file with a page break and `#reset-chapter-counters()` before each new chapter.
- `appendices/`: appendices use A, B, etc., and continue page numbers. Disable in metadata if unnecessary.
- `bibliography.bib`: directly reuse your old bibliography; delete the provided sample references before submission. Cite using `@key`.
- `acronyms.typ`: maintain the alphabetical list and manually define acronyms on first use.
- `template.typ`: all layout formatting. Font files are bundled and explicitly loaded by the VS Code tasks.
- `preview.pdf`: generated sample; do not submit it.

## Formatting matched to the supplied master.pdf and source
A4, 159 mm text width, approximately 25.4/25.6 mm side margins, 12 pt sans-serif, KOMA-like three-level numbered headings (24.8/17.2/14.3 pt), justified text, approximately 18 pt main-body line pitch, no chapter header on an opening page, right-aligned page numbers, unnumbered cover followed by Roman front matter and restarted Arabic body pages. Cover logo positions, cover text vertical anchors, metadata grid and declaration were measured against the supplied PDF. Figure/table/code/equation numbers are chapter-based; algorithms run sequentially. The order of appendix, bibliography and index matches the source.

## Known differences
The bundled Latin Modern Sans approximates the reference PDF's CM-Super Sans; letter widths, line breaks, hyphenation, heading weight, pagination, exact list spacing and cover wrapping are not identical. Very long metadata values should be checked visually. Bibliography uses the native IEEE numeric style rather than an identical BibLaTeX numeric style (citation-order numbering rather than the original alphabetical numbering; change the style to your advisor's requirements). The optional index is a simple index of manually marked terms; abbreviation expansion is manual. The confidentiality page omits the original sample's editorial warning box; the example text remains. AI declaration forms are not included in the source template—add your current department's required form if applicable. The original example chapters are replaced by short editable examples. English is the default for contents, bibliography and chapter-labels, following the original sample's language setup. Cover, declaration and certain front-matter labels remain German.

Original template: https://github.com/pfisterer/DHBW_LaTeX_Template
Latin Modern font subset: see fonts/GUST-FONT-LICENSE.TXT, fonts/README-Latin-Modern.TXT and fonts/MANIFEST-Latin-Modern.TXT. Fonts are unmodified.
