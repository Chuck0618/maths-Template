// Theorem environments powered by ctheorems 1.1.3.
// Typst downloads the package automatically on the first build.

#import "@preview/ctheorems:1.1.3": *
#import "@preview/mitex:0.2.7": *
#import "metadata.typ": theme_ink

// MiTeX provides #mi for inline LaTeX. #equ is the matching display alias.
#let equ(body) = mimath(body)

#let mythmplain = thmbox.with(
  padding: (top: 0em, bottom: 0em),
  breakable: true,
  inset: (top: 0em, left: 1.2em, right: 1.2em),
  namefmt: name => emph([(#name)]),
  titlefmt: name => emph(text(theme_ink)[#name]),
)

// Numbered vs. unnumbered environments.
#let numbered = ("definition", "theorem", "corollary", "proposition", "lemma")

// Bilingual label table: English label and Chinese label per kind.
#let env-defs = (
  definition: (en: "Definition", zh: "定义"),
  theorem: (en: "Theorem", zh: "定理"),
  corollary: (en: "Corollary", zh: "推论"),
  proposition: (en: "Proposition", zh: "命题"),
  lemma: (en: "Lemma", zh: "引理"),
  remark: (en: "Remark", zh: "注记"),
  exercise: (en: "Exercise", zh: "习题"),
  notation: (en: "Notation", zh: "记号"),
  example: (en: "Example", zh: "例"),
)

#let build-env(kind, tag) = {
  let numbering = if kind in numbered { "1" } else { none }
  mythmplain(kind, tag).with(numbering: numbering)
}

// --- Default environments: bilingual labels (English · 中文) ----------------
#let definition = build-env("definition", "Definition · 定义")
#let theorem = build-env("theorem", "Theorem · 定理")
#let corollary = build-env("corollary", "Corollary · 推论")
#let proposition = build-env("proposition", "Proposition · 命题")
#let lemma = build-env("lemma", "Lemma · 引理")

#let remark = build-env("remark", "Remark · 注记")
#let exercise = build-env("exercise", "Exercise · 习题")
#let notation = build-env("notation", "Notation · 记号")
#let example = build-env("example", "Example · 例")
#let proof = thmproof("proof", text(theme_ink)[Proof · 证明])

// --- English-only environments -------------------------------------------
#let definition-en = build-env("definition", "Definition")
#let theorem-en = build-env("theorem", "Theorem")
#let corollary-en = build-env("corollary", "Corollary")
#let proposition-en = build-env("proposition", "Proposition")
#let lemma-en = build-env("lemma", "Lemma")

#let remark-en = build-env("remark", "Remark")
#let exercise-en = build-env("exercise", "Exercise")
#let notation-en = build-env("notation", "Notation")
#let example-en = build-env("example", "Example")
#let proof-en = thmproof("proof", text(theme_ink)[Proof])

// --- Chinese-only environments --------------------------------------------
#let definition-zh = build-env("definition", "定义")
#let theorem-zh = build-env("theorem", "定理")
#let corollary-zh = build-env("corollary", "推论")
#let proposition-zh = build-env("proposition", "命题")
#let lemma-zh = build-env("lemma", "引理")

#let remark-zh = build-env("remark", "注记")
#let exercise-zh = build-env("exercise", "习题")
#let notation-zh = build-env("notation", "记号")
#let example-zh = build-env("example", "例")
#let proof-zh = thmproof("proof", text(theme_ink)[证明])
