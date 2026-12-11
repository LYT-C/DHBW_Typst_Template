#import "../template.typ": index-entry
= Beispiel-Kapitel: Noch ein Kapitel

blabla

== Abschnitt mit Coding

Der folgende Quelltext wird auch im Quelltextverzeichnis#index-entry("Quelltext") referenziert:

#figure(
  raw("import numpy as np\nimport matplotlib.pyplot as plt\nimport pandas as pd\nfrom apyori import apriori\n\nmovie_data = pd.read_csv('./movie_dataset.csv', header = None)\nnum_records = len(movie_data)\nprint(num_records)", lang: "python", block: true),
  caption: [`PrintMovieDB.py`],
) <lst:movie>

== Noch ein Abschnitt mit Coding

Blabla
