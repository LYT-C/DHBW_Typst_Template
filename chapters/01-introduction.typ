= Einleitung

Dieses Kapitel enthält die Einleitung mit ihren verschiedenen Abschnitten/Sections und Unterabschnitten.

== Beispiel Abschnitt: Typst-Installation

Zur Verwendung von Typst ist die Installation der Typst-CLI (z. B. über `winget`, `brew` oder `cargo`) sowie eines Editors (z. B. VS Code mit der Erweiterung *Tinymist Typst*) notwendig.

Installieren Sie zunächst Typst und anschließend den Editor. Beim Öffnen der Datei `main.typ` in VS Code wird automatisch eine Live-Vorschau des PDFs bereitgestellt.

Jetzt kann Typst verwendet werden. Um die Ausgabe eines Dokumentes als PDF zu erzeugen, wird das Dokument kompiliert (`typst compile main.typ`).

=== Beispiel Unterabschnitt: Aufbau eines Typst-Dokuments

Ein Typst-Dokument besteht in der Regel aus folgenden Komponenten:
- Präambel / Konfiguration (`metadata.typ`, `template.typ`)
- Titelseite (`#cover(thesis)`)
- Textteil (`chapters/*.typ`)

=== Beispiel Unterabschnitt auf zweiter Ebene: Präambel

In der Präambel von `main.typ` werden global die Einstellungen für das gesamte Dokument definiert. Hierbei können z. B. die Seitenränder, der Zeilenabstand oder auch die Sprache für die Silbentrennung festgelegt werden:

```typst
#import "metadata.typ": thesis
#import "template.typ": *
#set document(title: thesis.title, author: str(thesis.author.text))
#show: base-layout
#set text(lang: thesis.lang)
```

Im vorliegenden Fall werden die Layout-Funktionen in der Konfigurationsdatei `template.typ` und die persönlichen Angaben in `metadata.typ` festgelegt, deren Inhalte in das Hauptdokument `main.typ` importiert werden.

==== Beispiel Unterabschnitt auf zweiter Ebene: Titelseite

Nachdem die Konfigurationen und Metadaten geladen wurden, folgt die Titelseite über `#cover(thesis)`. Danach beginnen die Verzeichnisse und der eigentliche Textteil.

== Noch ein Beispiel-Abschnitt

Der Textteil beinhaltet nun den eigentlichen Text des Dokuments.
