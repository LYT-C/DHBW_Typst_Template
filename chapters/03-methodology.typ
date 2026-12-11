= Methodology
== Mathematical Notation
$ V = (I - gamma P)^(-1) R $ <eq:value>

@eq:value illustrates numbered mathematical notation.

== Code and Algorithms
#figure(
  raw("def example(x):\n    return x + 1", lang: "python", block: true),
  caption: [Example Python listing.],
) <lst:example>

#figure(
  block(stroke: (top: 0.8pt, bottom: 0.8pt), inset: 8pt)[
    *Input:* A sequence of records

    + Load the records.
    + Validate each record.
    + Return valid records.
  ],
  kind: "algorithm",
  supplement: [Algorithm],
  numbering: "1",
  caption: [Example validation algorithm.],
) <alg:example>
