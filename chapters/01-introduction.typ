= Einleitung

Dieses Kapitel enthält die Einleitung mit ihren verschiedenen Abschnitten/Sections und Unterabschnitten.

== Beispiel Abschnitt: LaTeX-Installation

Zur Verwendung von LaTeX ist die Installation einer Distribution z. B. TeXLive, MikTex etc. sowie eines Editors z. B. TeXStudio, TeXnicCenter etc. notwendig.

Installieren Sie zunächst die Distribution und anschließend den Editor. Beim ersten Start des Editors öffnet sich ein Konfigurationsassistent, der zunächst nach dem Pfad der installierten Distribution fragt.

Nach der Installation können Einstellungen z. B. für einen PostScript-Viewer gemacht werden. Dieser Schritt kann ohne Weiteres übersprungen werden. Entscheidend sind die Einstellungen für den pdf-Viewer.

Jetzt kann LaTeX verwendet werden. Um die Ausgabe eines Dokumentes zu erzeugen, muss das Dokument kompiliert werden (Ausgabe > Aktives Dokument > Erstellen und betrachten).

=== Beispiel Unterabschnitt: Aufbau eines LaTeX-Dokuments

Ein LaTeX-Dokument besteht in der Regel aus folgenden Komponenten:
- Präambel
- Titelseite
- Textteil

=== Beispiel Unterabschnitt auf zweiter Ebene: Präambel

In der Präambel werden global die Einstellungen für das gesamte Dokument definiert. Hierbei können z. B. die Seitenränder, der Zeilenabstand oder auch die Sprache für die Silbentrennung festgelegt werden. In der ersten Zeile eines jeden Dokumentes wird dabei immer die zu verwendende Klasse festgelegt. Standardmäßig kann hier die Artikel-Klasse gewählt werden:

`\documentclass[12pt,titlepage]{article}`

In den eckigen Klammern wird dabei u.a. die Standardschriftgröße für das gesamte Dokument festgelegt.

Außerdem werden in der Präambel die für das Dokument benötigten Pakete festgelegt. Gebräuchlich sind vor allem folgende Pakete:
- `\usepackage[ngerman]{babel}`
- `\usepackage[latin1]{inputenc}`
- `\usepackage{color}`
- `\usepackage[a4paper]{geometry}`
- `\usepackage{amssymb}`
- `\usepackage{amsthm}`
- `\usepackage{graphicx}`

Im vorliegenden Fall werden die Pakete in der Konfigurationsdatei `config.tex` festgelegt, deren Inhalt durch `\input{config}` in das Hauptdokument `master.tex` inkludiert wird.

==== Beispiel Unterabschnitt auf zweiter Ebene: Titelseite

Nachdem die Dokumenten-Klasse und die zu verwendenden Pakete festgelegt worden sind, folgt die Titelseite. Da die Titelseite bereits Teil des eigentlichen Dokuments ist, muss ihr unbedingt der Befehl `\begin{document}` vorausgehen. Am Ende des Dokuments sollte der Befehl `\end{document}` gesetzt werden. Alles was nach diesem Befehl steht, wird vom Compiler nicht mehr beachtet.

== Noch ein Beispiel-Abschnitt

Der Textteil beinhaltet nun den eigentlichen Text des Dokuments.
