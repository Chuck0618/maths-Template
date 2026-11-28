# Maths Template — Orange Slides

A standalone 16:9 Typst slide template for mathematics lectures, seminars, and technical talks. It provides an automatic cover and section dividers, theorem environments, native content flow, and compact highlighted code panels.

![Template preview](images/preview.png)

## Features

- 16:9 pages with a cream surface, navy typography, and orange accents
- Automatic cover, section pages, running headers, footers, and page progress
- Numbered definitions, theorems, corollaries, propositions, and lemmas
- Unnumbered remarks, exercises, notation blocks, examples, and proofs
- Inline code plus multiline panels with syntax highlighting and line numbers
- Optional two-column slides with prose on the left and code on the right
- Whole-panel pagination: a listing that fits on one page moves intact to the next page when needed
- Safe continuation for genuinely oversized listings without losing boundary lines

## Requirements

- Typst 0.15.1 or a compatible newer 0.15 release
- Network access on the first build so Typst can download `ctheorems` 1.1.3
- Recommended fonts: Open Sans, Marcellus, Noto Sans CJK, and Noto Sans Mono; fallback stacks are included

## Quick start

```bash
git clone https://github.com/Chuck0618/maths-Template.git
cd maths-Template
typst compile --root . example.typ
```

The command creates `example.pdf`. To start a new presentation, copy `example.typ` and replace its content.

## Basic usage

A minimal presentation needs only an import and the `slides` show rule:

```typst
#import "template.typ": *
#show: slides

=== Introduction

#slide(title: "My first slide")[
  - Ordinary Typst lists and markup work as expected
  - Use #emph[emphasis] for an important concept
  - Use #code[`f(x)`] for an inline identifier
]
```

The cover is generated automatically. Each `=== Section title` heading creates a numbered section divider.

## Metadata and branding

Edit `metadata.typ` before compiling:

```typst
#let presentation_title = "My Lecture"
#let presentation_subtitle = "A concise subtitle"
#let author = "Your Name"
#let institution = "Your Institution"
#let date = "2026-11-29"
#let logo_path = "images/logo.svg"
```

The same file contains the color palette and font stacks. Replace `images/logo.svg` with your own SVG, or change `logo_path` to another local image. The line-art brace decoration is in `images/braces.svg`.

## Code

Use `#code` for source text and `#emph` for semantic emphasis. Multiline code automatically becomes a panel; C++ is detected from common tokens.

```typst
#slide(title: "A complete example")[
  #code[`#include <iostream>

int main() {
    std::cout << "Hello" << std::endl;
    return 0;
}`]
]
```

For another language, specify it explicitly:

```typst
#code(lang: "python")[`def square(x):
    return x * x`]
```

Use the optional `code` parameter for a two-column slide:

```typst
#slide(title: "Explanation and implementation", code: [
  #code(lang: "cpp")[`double square(double x) {
    return x * x;
}`]
])[
  - Explanation on the left
  - Complete code panel on the right
]
```

The editor palette is defined in `code-theme-orange.tmTheme`. Code uses a regular font weight and a thin accent strip rather than a tall textual header.

## Mathematics

Native Typst math needs no compatibility layer:

```typst
$ e^(i pi) + 1 = 0 $
```

Theorem environments are available after importing `template.typ`:

```typst
#definition[A group is a set equipped with an associative binary operation, an identity, and inverses.]

#theorem[Every finite group has a finite generating set.]
#proof[Take all elements of the group as the generating set.]
```

Available numbered environments: `definition`, `theorem`, `corollary`, `proposition`, and `lemma`. Available unnumbered environments: `remark`, `exercise`, `notation`, and `example`. Use `proof` for proofs.

## Pagination behavior

Slides use native breakable content flow rather than geometric scaling. Running headers and footers remain on continuation pages. Code-panel height is measured at the actual column width. Panels that fit within the full body height are kept together; oversized panels continue safely with sequential line numbers.

## Repository layout

```text
template.typ              Slide system and public API
metadata.typ              Metadata, palette, fonts, and asset paths
mathenv.typ               Theorem and proof environments
code-theme-orange.tmTheme Syntax highlighting palette
example.typ               Compilable usage example
example.pdf               Prebuilt example output
images/                   Logo, line art, and repository preview
```

## License

Released under the MIT License. See `LICENSE`.
