#import "../template.typ": index-entry
= Beispiel-Kapitel: Gebrauchsanleitung LaTeX

In diesem Kapitel werden die Grundlagen von LaTeX#index-entry("LaTeX") vorgestellt.

== Übersicht über die Vorlage

Die Vorlage wurde im UTF-8 Encoding erstellt. Sollten daher z. B. Umlaute in Ihrem LaTeX-Editor nicht korrekt dargestellt werden, überprüfen Sie bitte die Encoding-Einstellungen des Editors. In seltenen Fällen müssen Sie die Vorlage danach noch einmal neu in den Editor einbinden.
Die Vorlage beinhaltet die folgenden, in @tab:dateien aufgelisteten Dateien:

#figure(
  table(
    columns: (auto, 10cm),
    stroke: none,
    table.hline(stroke: 0.8pt),
    table.header([*Dateiname*], [*Beschreibung*]),
    table.hline(stroke: 0.5pt),
    [`master.tex`], [Die Hauptdatei. Alle anderen Dateien werden von dieser Datei eingezogen.],
    [`abstract.tex`], [Die Kurzfassung der Arbeit.],
    [`config.tex`], [Konfigurationseinstellungen der einzelnen Pakete],
    [`acronyms.tex`], [Definition von Abkürzungen.],
    [`titlepage.tex`], [Titelseite der Arbeit. *Bitte Anpassen!*],
    [`anleitung.tex`], [Diese Anleitung],
    [`bibliography.bib`], [Die Literaturdatenbank -- hier können Sie die verwendete Literatur einpflegen.],
    [`ewerkl.tex`], [Ehrenwörtliche Erklärung. *Bitte Anpassen!*],
    [`appendix.tex`], [Anhang bzw. Anhänge],
    table.hline(stroke: 0.8pt),
  ),
  caption: [Übersicht über die Dateien der Vorlage],
) <tab:dateien>

Es werden -- unter anderem -- die folgenden Zusatzpakete von dieser Vorlage eingezogen und sollten daher in aktuellen Versionen installiert sein:
- `KOMA-Script` bzw. die Dokumentenklasse `scrreprt`
- `hyperref` für PDF-Informationen und Links
- `babel` für länderspezifische Einstellungen
- `csquotes` für sprachabhängige Anführungszeichen (Befehl: `\enquote`)
- `acronym` für das Erstellen des Abkürzungsverzeichnisses
- `booktabs` für das typografisch schöne Setzen von Tabellen
- `varioref` für einfaches Referenzieren
- `listings` für schöne Quelltexte
- `algorithm` für schöne Algorithmen
- `biblatex` und `biber` für die Erstellung des Literaturverzeichnisses.

Alle Konfigurationen dieser Vorlage#index-entry("Vorlage") können in der Datei `config.tex` eingesehen und ggf. verändert werden. Bitte schauen Sie sich die entsprechenden Dokumentationen der Pakete an (https://www.ctan.org), um deren Verwendung und Möglichkeiten jenseits der hier gezeigten Beispiele zu erlernen.

== Übersetzung von LaTeX-Dateien

Die Übersetzung von LaTeX-Dateien erfolgt in mehreren Schritten und unter der Zuhilfenahme unterschiedlicher Programme. Das Hauptdokument (hier die Datei `master.tex`) wird mittels `pdflatex` zu einem PDF übersetzt. Ggf. ist eine mehrfache Übersetzung notwendig, um z. B. das Inhaltsverzeichnis korrekt darzustellen.

Für die Einbindung des Literaturverzeichnisses#index-entry("Literaturverzeichnis") wird nicht mehr das ältere `bibtex`, sondern das neuere `biber` in Kombination mit `biblatex` verwendet. Bitte stellen Sie Ihren LaTeX-Editor so ein, dass die Verwendung von Biber beim Übersetzungsprozess erfolgt.

== Verwendung von Akronymen

Akronyme#index-entry("Akronym") müssen in der Datei `acronyms.tex` definiert werden (schauen Sie sich hierzu bitte die entsprechende Paket-Dokumentation an!). Ein definiertes Akronym kann dann mit dem Befehl `\ac` verwendet werden, so wird z. B. `\ac{DHBW}` zu Duale Hochschule Baden-Württemberg (DHBW). Im weiteren Verlauf wird das Akronym dann nur noch in der Kurzform dargestellt: DHBW. Die Aufnahme eines verwendeten Akronyms in das Abkürzungsverzeichnis erfolgt automatisch @TestOnlineQuelle, @ME12.

== Zitieren von Quellen

Mit dem Befehl `\cite` kann zitiert werden. Z. B. so: @ME12 oder Vgl. @ME12. Sollen mehrere Referenzen auf einmal gesetzt werden, können Sie dies mit dem Befehl `\cites` oder zum Teil wieder mit `\cite` erreichen. Z. B. so: @ME12 @TD15. Die Übernahme der Quellen in das Literaturverzeichnis erfolgt automatisch. Ein Beispiel für eine Online-Quelle ist ebenfalls enthalten @TestOnlineQuelle.

Wird `cite` konsequent verwendet, kann in der Datei `config.tex` der Zitierstil#index-entry("Zitierstil") umgeschaltet werden, ohne dass im Text Veränderungen vorgenommen werden müssen. Vorkonfigurierte Stile sind Numerisch (numeric), Alphabetisch (alphabetic), IEEE (ieee), Harvard (apa), Chicago (authoryear), etc. entweder im Text (inline) oder als Fußnoten (footnote).

Soll einer Abbildung eine Quellenangabe zugefügt werden, bietet es sich an, diese direkt in der jeweiligen Abbildungsbeschriftung zu hinterlegen. Hierfür kann der Befehl `\cite` verwendet werden, um eine ungewollte Fußnote zu vermeiden. Ein Beispiel ist in @fig:test zu sehen.

== Text in Anführungszeichen

Soll ein Text in Anführungszeichen gesetzt werden, kann dies über den Befehl `\enquote` „so erreicht werden“. Die Anführungszeichen ändern sich automatisch auf die jeweiligen Länderspezifika, wenn die Spracheinstellung des `babel`-Pakets geändert wird. Voreinstellung ist die deutsche Verwendung von Anführungszeichen.

== Verwendung eines Index

Wenn Sie einen Index#index-entry("Index") oder Stichwortverzeichnis#index-entry("Stichwortverzeichnis") erstellen wollen, de-kommentieren Sie den Befehl `"\makeindex"` in der LaTeX-Präambel#index-entry("Präambel"). Um Einträge Ihres Textes in den Index aufzunehmen, verwenden Sie an der entsprechenden Stelle im Text den Befehl `"\index{<Eintrag>}"`. Um einen Index zu erstellen, verwenden Sie den Befehl `makeindex.exe`, der ggf. auch in Ihrem LaTeX-Editor als Shortcut enthalten ist. Danach müssen Sie Ihre LaTeX-Datei erneut kompilieren. Der Index wird am Ende Ihres Dokuments eingefügt.

== Beispiele

Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Ut purus elit, vestibulum ut, placerat ac, adipiscing vitae, felis. Curabitur dictum gravida mauris. Nam arcu libero, nonummy eget, consectetuer id, vulputate a, magna. Donec vehicula augue eu neque. Pellentesque habitant morbi tristique senectus et netus et malesuada fames ac turpis egestas. Mauris ut leo. Cras viverra metus rhoncus sem. Nulla et lectus vestibulum urna fringilla ultrices. Phasellus eu tellus sit amet tortor gravida placerat. Integer sapien est, iaculis in, pretium quis, viverra ac, nunc. Praesent eget sem vel leo ultrices bibendum. Aenean faucibus. Morbi dolor nulla, malesuada eu, pulvinar at, mollis ac, nulla. Curabitur auctor semper nulla. Donec varius orci eget risus. Duis nibh mi, congue eu, accumsan eleifend, sagittis quis, diam. Duis eget orci sit amet orci dignissim rutrum.

=== Unterabschnitte

Es#index-entry("Unterabschnitte") gibt neben `\chapter` auch noch `\section`, `\subsection`, `\subsubsection` etc. Eine zu starke Untergliederung des Textes sollte jedoch vermieden werden (z. B. ein Abschnitt 3.4.2.5.3).

=== Tabellen und Abbildungen

Tabellen#index-entry("Tabelle") und Abbildungen#index-entry("Abbildung") sind sogenannte _Floating Objects_, d. h. LaTeX setzt diese Objekte an Positionen, die satztechnisch geeignet sind. Daher kann es vorkommen, dass Tabellen oder Abbildungen auf einer anderen Seite erscheinen, die dann referenziert werden müssen. Hier ein Beispiel dafür:

In @tab:tabelle1 ist eine Tabelle abgebildet, die referenziert wurde. Gleiches kann man auch mit Abbildungen machen, wie z. B. mit @fig:test. LaTeX kümmert sich darum, wo die Abbildungen gesetzt werden und passt den Text der Referenz entsprechend an. Abbildungen sollten -- falls möglich -- als Vektor-PDF eingebunden werden, da diese dann beliebig skalieren können.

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
    *procedure* Euclid($a, b$) #h(1fr) _// The g.c.d. of a and b_ \
    #h(1em) $r <- a mod b$ \
    #h(1em) *while* $r != 0$ *do* #h(1fr) _// We have the answer if r is 0_ \
    #h(2em) $a <- b$ \
    #h(2em) $b <- r$ \
    #h(2em) $r <- a mod b$ \
    #h(1em) *end while* \
    #h(1em) *return* $b$ #h(1fr) _// The gcd is b_ \
    *end procedure*
  ],
  kind: "algorithm",
  supplement: [Algorithm],
  numbering: "1",
  caption: [Euklidischer Algorithmus],
) <alg:euclid>

Im obigen Beispiel wird der Euklidische Algorithmus in Pseudocode dargestellt.
