#import "../template.typ": index-entry
= Beispiel-Kapitel: Gebrauchsanleitung Typst

In diesem Kapitel werden die Grundlagen von Typst#index-entry("Typst") vorgestellt.

== Übersicht über die Vorlage

Die Vorlage wurde im UTF-8 Encoding erstellt.
Die Vorlage beinhaltet die folgenden, in @tab:dateien aufgelisteten Dateien:

#figure(
  table(
    columns: (auto, 10cm),
    stroke: none,
    table.hline(stroke: 0.8pt),
    table.header([*Dateiname*], [*Beschreibung*]),
    table.hline(stroke: 0.5pt),
    [`main.typ`], [Die Hauptdatei. Alle anderen Dateien werden von dieser Datei eingebunden.],
    [`metadata.typ`], [Persönliche Angaben und globale Optionen. *Bitte Anpassen!*],
    [`template.typ`], [Layout-, Formatierungs- und Hilfsfunktionen der Vorlage.],
    [`frontmatter/abstract.typ`], [Die Kurzfassung der Arbeit.],
    [`acronyms.typ`], [Definition von Abkürzungen.],
    [`bibliography.bib`], [Die Literaturdatenbank -- hier können Sie die verwendete Literatur einpflegen.],
    [`frontmatter/declaration.typ`], [Ehrenwörtliche Erklärung. *Bitte Anpassen!*],
    [`appendices/appendix-a.typ`], [Anhang bzw. Anhänge.],
    table.hline(stroke: 0.8pt),
  ),
  caption: [Übersicht über die Dateien der Vorlage],
) <tab:dateien>

Typst bringt die meisten Funktionen bereits nativ mit (ohne separate Zusatzpakete):
- `#set text(lang: ...)` für länderspezifische Einstellungen und Silbentrennung
- `#outline()` für Inhalts-, Abbildungs-, Tabellen-, Quelltext- und Algorithmenverzeichnis
- `#figure(...)` und `@label` für Abbildungen, Tabellen, Code und Referenzen
- `#bibliography("bibliography.bib", style: "ieee")` für die Erstellung des Literaturverzeichnisses
- `#index-entry("...")` und `#index-list()` (in `template.typ` definiert) für das Stichwortverzeichnis.

Alle Konfigurationen dieser Vorlage#index-entry("Vorlage") können in der Datei `template.typ` eingesehen und ggf. verändert werden. Weitere Informationen finden Sie in der offiziellen Dokumentation (https://typst.app/docs).

== Übersetzung von Typst-Dateien

Die Übersetzung von Typst-Dateien erfolgt direkt in einem einzigen Schritt. Das Hauptdokument (hier die Datei `main.typ`) wird mittels `typst compile main.typ` zu einem PDF übersetzt. Ein mehrfaches Kompilieren ist in Typst nicht nötig.

== Verwendung von Akronymen

Akronyme#index-entry("Akronym") werden in der Datei `acronyms.typ` gepflegt. Im Text wird bei der ersten Verwendung die Langform zusammen mit der Kurzform ausgeschrieben (z. B. Duale Hochschule Baden-Württemberg (DHBW)) und im weiteren Verlauf nur noch die Kurzform (DHBW) verwendet @TestOnlineQuelle @ME12.

== Zitieren von Quellen

Mit `@Key` (z. B. `@ME12`) oder `#cite(<ME12>)` kann zitiert werden. Sollen mehrere Referenzen auf einmal gesetzt werden, können sie direkt hintereinander geschrieben werden, z. B. `@ME12 @TD15`. Die Übernahme der Quellen in das Literaturverzeichnis erfolgt automatisch. Ein Beispiel für eine Online-Quelle ist ebenfalls enthalten @TestOnlineQuelle.

Wird `@Key` konsequent verwendet, kann in der Datei `main.typ` über den Parameter `style` in `#bibliography("bibliography.bib", title: none, style: "ieee")` der Zitierstil#index-entry("Zitierstil") umgeschaltet werden, ohne dass im Text Veränderungen vorgenommen werden müssen.

Soll einer Abbildung eine Quellenangabe zugefügt werden, kann diese direkt in der jeweiligen Abbildungsbeschriftung (`caption`) hinterlegt werden. Ein Beispiel ist in @fig:test zu sehen.

== Text in Anführungszeichen

Anführungszeichen werden in Typst direkt als typografische Zeichen (z. B. `„so erreicht werden“` oder über `"` mit automatischer Anpassung an `#set text(lang: ...)`) gesetzt.

== Verwendung eines Index

Wenn Sie einen Index#index-entry("Index") oder Stichwortverzeichnis#index-entry("Stichwortverzeichnis") erstellen wollen, aktivieren Sie `index: true` in `metadata.typ`. Um Einträge Ihres Textes in den Index aufzunehmen, verwenden Sie an der entsprechenden Stelle im Text `#index-entry("<Eintrag>")`. Der Index wird am Ende Ihres Dokuments automatisch über `#index-list()` eingefügt.

== Beispiele

Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Ut purus elit, vestibulum ut, placerat ac, adipiscing vitae, felis. Curabitur dictum gravida mauris. Nam arcu libero, nonummy eget, consectetuer id, vulputate a, magna. Donec vehicula augue eu neque. Pellentesque habitant morbi tristique senectus et netus et malesuada fames ac turpis egestas. Mauris ut leo. Cras viverra metus rhoncus sem. Nulla et lectus vestibulum urna fringilla ultrices. Phasellus eu tellus sit amet tortor gravida placerat. Integer sapien est, iaculis in, pretium quis, viverra ac, nunc. Praesent eget sem vel leo ultrices bibendum. Aenean faucibus. Morbi dolor nulla, malesuada eu, pulvinar at, mollis ac, nulla. Curabitur auctor semper nulla. Donec varius orci eget risus. Duis nibh mi, congue eu, accumsan eleifend, sagittis quis, diam. Duis eget orci sit amet orci dignissim rutrum.

=== Unterabschnitte

Es#index-entry("Unterabschnitte") gibt neben `=` (Kapitel) auch noch `==`, `===`, `====` etc. Eine zu starke Untergliederung des Textes sollte jedoch vermieden werden (z. B. ein Abschnitt 3.4.2.5.3).

=== Tabellen und Abbildungen

Tabellen#index-entry("Tabelle") und Abbildungen#index-entry("Abbildung") sind sogenannte _Floating Objects_, d. h. Typst setzt diese Objekte an Positionen, die satztechnisch geeignet sind. Daher kann es vorkommen, dass Tabellen oder Abbildungen auf einer anderen Seite erscheinen, die dann referenziert werden müssen. Hier ein Beispiel dafür:

In @tab:tabelle1 ist eine Tabelle abgebildet, die referenziert wurde. Gleiches kann man auch mit Abbildungen machen, wie z. B. mit @fig:test. Typst kümmert sich darum, wo die Abbildungen gesetzt werden und passt den Text der Referenz entsprechend an. Abbildungen sollten -- falls möglich -- als Vektor-SVG oder PDF eingebunden werden, da diese dann beliebig skalieren können.

#figure(
  table(
    columns: (3cm, auto, auto, auto),
    align: (left, center, right, left),
    stroke: none,
    table.hline(stroke: 0.8pt),
    table.header([*Spalte 1*], [*Spalte 2*], [*Spalte 3*], [*Spalte 4*]),
    table.hline(stroke: 0.5pt),
    [Zeile 1 Spalte 1], [Zeile 1 Spalte 2], [Zeile 1 Spalte 3], [Zeile 1 Spalte 4],
    [Zeile 2 Spalte 2], [Zeile 2 Spalte 2], [Zeile 2 Spalte 3], [Zeile 2 Spalte 4],
    table.hline(stroke: 0.5pt),
    [Zeile 3 Spalte 1], [Zeile 3 Spalte 2], [Zeile 3 Spalte 3], [Zeile 3 Spalte 4],
    [Zeile 4 Spalte 1], [Zeile 4 Spalte 2], [Zeile 4 Spalte 3], [Zeile 4 Spalte 4],
    table.hline(stroke: 0.8pt),
  ),
  caption: [Testtabelle],
) <tab:tabelle1>

#figure(
  image("../img/CRISP-DM.png", width: 67%),
  caption: [Demo-Abbildung, um zu verdeutlichen, wie gleitende Objekte gesetzt werden und wie entsprechend die Quelle zitiert wird. \ Quelle: @TD15 (S. 223)],
) <fig:test>

=== Mathematische Formeln

Auch#index-entry("mathematisch!Formel") mathematische Ausdrücke#index-entry("mathematisch!Ausdruck") können sehr gut gesetzt werden, wie man anhand der Gleichungen#index-entry("mathematisch!Gleichung") @eqn:e1 und @eqn:e2 sehen kann -- konsultieren Sie hierzu bitte entsprechende Dokumentationen, die Online zur Verfügung stehen.

$ abs(1/N sum_(n=1)^N gamma(u_n) - 1/(2 pi) integral_0^(2 pi) gamma(t) dif t) <= epsilon / 3 . $ <eqn:e1>

$ f(x) = x^2 $ <eqn:e2>

=== Algorithmen

Algorithmen#index-entry("Algorithmus") können als Pseudocodes dargestellt und referenziert werden, wie z. B. in @alg:euclid.

#figure(
  block(stroke: (top: 0.8pt, bottom: 0.8pt), inset: 8pt)[
    *procedure* Euclid($a, b$) #h(1fr) _\/\/ The g.c.d. of a and b_ \
    #h(1em) $r <- a mod b$ \
    #h(1em) *while* $r != 0$ *do* #h(1fr) _\/\/ We have the answer if r is 0_ \
    #h(2em) $a <- b$ \
    #h(2em) $b <- r$ \
    #h(2em) $r <- a mod b$ \
    #h(1em) *end while* \
    #h(1em) *return* $b$ #h(1fr) _\/\/ The gcd is b_ \
    *end procedure*
  ],
  kind: "algorithm",
  supplement: [Algorithm],
  numbering: "1",
  caption: [Euklidischer Algorithmus],
) <alg:euclid>

Im obigen Beispiel wird der Euklidische Algorithmus in Pseudocode dargestellt.
