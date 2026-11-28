// Theorem environments powered by ctheorems 1.1.3.
// Typst downloads the package automatically on the first build.

#import "@preview/ctheorems:1.1.3": *
#import "metadata.typ": theme_ink

#let mythmplain = thmbox.with(
  padding: (top: 0em, bottom: 0em),
  breakable: true,
  inset: (top: 0em, left: 1.2em, right: 1.2em),
  namefmt: name => emph([(#name)]),
  titlefmt: name => emph(text(theme_ink)[#name]),
)

#let definition = mythmplain("definition", "Definition").with(numbering: "1")
#let theorem = mythmplain("theorem", "Theorem").with(numbering: "1")
#let corollary = mythmplain("corollary", "Corollary").with(numbering: "1")
#let proposition = mythmplain("proposition", "Proposition").with(numbering: "1")
#let lemma = mythmplain("lemma", "Lemma").with(numbering: "1")

#let remark = mythmplain("remark", "Remark").with(numbering: none)
#let exercise = mythmplain("exercise", "Exercise").with(numbering: none)
#let notation = mythmplain("notation", "Notation").with(numbering: none)
#let example = mythmplain("example", "Example").with(numbering: none)
#let proof = thmproof("proof", text(theme_ink)[Proof])
