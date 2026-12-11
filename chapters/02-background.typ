#import "../template.typ": index-entry
= Theoretical Background
== Related Work
Example of a numeric citation using a sample entry from the original bibliography. @ME12

== Figures and Tables
#figure(
  image("../img/CRISP-DM.png", width: 67%),
  caption: [Example process diagram (replace with your properly referenced figure).],
) <fig:example>

See @fig:example.

#figure(
  table(
    columns: (1fr, 2fr),
    stroke: none,
    table.hline(stroke: 0.8pt),
    table.header([*Metric*], [*Description*]),
    table.hline(stroke: 0.5pt),
    [Precision], [Proportion of retrieved results that are relevant],
    [Recall], [Proportion of relevant results that are retrieved],
    table.hline(stroke: 0.8pt),
  ),
  caption: [Example table.],
) <tab:example>
#index-entry("Evaluation")
