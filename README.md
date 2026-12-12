# Maths Template — Orange Slides

English · [中文](README-zh.md)

A standalone, self-contained 16:9 Typst slide template for mathematics lectures, seminars, and technical talks. It provides automatic covers and section dividers, theorem environments, standard LaTeX mathematics, bundled fonts, and compact highlighted code panels.

![Template preview](images/preview.png)

## Features

- 16:9 pages with a cream surface, navy typography, and orange accents
- Automatic cover, section pages, running headers, footers, and page progress
- **Standard LaTeX inline math with `$...$` and display math with `\[...\]`**
- Optional manual LaTeX entry points: `#mi` for inline and `#equ` for display
- Numbered definitions, theorems, corollaries, propositions, and lemmas
- Unnumbered remarks, exercises, notation blocks, examples, and proofs
- Inline code plus multiline panels with syntax highlighting and line numbers
- Optional two-column slides with prose on the left and code on the right
- Whole-panel pagination and safe continuation for genuinely oversized listings
- **All required fonts and their licenses included in `fonts/`**

## Requirements

- Python 3.9 or newer
- Either the Typst 0.15.x CLI or the Python package `typst==0.15.2`
- Network access on the first build so Typst can download `ctheorems` 1.1.3 and `mitex` 0.2.7

No system font installation is required. The build uses `fonts/` and disables system-font lookup so missing bundled fonts cannot be hidden by a local machine.

## Quick start

```bash
git clone https://github.com/Chuck0618/maths-Template.git
cd maths-Template

# Only needed when the Typst CLI is not installed:
python3 -m pip install typst==0.15.2

python3 build.py example.typ        # English deck
python3 build.py example-zh.typ     # Chinese deck
```

The command creates `example.pdf` (and `example-zh.pdf`). To start a new presentation, copy one of the example files, replace its content, and run the same builder on the new file.

```bash
python3 build.py talk.typ
python3 build.py talk.typ -o build/talk.pdf
```

**Use `build.py` rather than calling `typst compile` directly when writing LaTeX delimiters.** Typst's native `$...$` parser does not accept commands such as `\frac{a}{b}`; the builder translates those delimiters through MiTeX before compilation. Your source file is never modified.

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
#let date = "2026-12-02"
#let logo_path = "images/logo.svg"
```

The same file contains the color palette and font stacks. Replace `images/logo.svg` with your own SVG, or change `logo_path` to another local image. The line-art brace decoration is in `images/braces.svg`.

To override the cover copy from a source file (for example an English and a Chinese deck), pass a `meta` record to the `slides` show rule:

```typst
#import "template.typ": *
#show: slides.with(meta: (
  title: "数学课件模板（中文）",
  subtitle: "基于 Typst 的讲义与报告幻灯片",
  author: "你的姓名",
  institution: "你的单位 · 课程讲义",
))
```

## LaTeX mathematics

### Inline formulas

Use single dollar delimiters with standard LaTeX commands:

```typst
Euler's identity is $e^{i\pi}+1=0$, and this is $\sin x + \frac{a}{b}$.
```

The builder converts each inline formula to `#mi(...)`. `\(...\)` is also accepted.

### Display formulas

Use `\[` and `\]` for display mathematics:

```typst
\[
  \int_a^b f(x)\,dx = F(b)-F(a)
\]
```

The builder converts this to `#equ(...)`. `$$...$$` is supported as an additional display delimiter.

### Manual entry points

When a source file is compiled directly, or when explicit control is preferable, use:

```typst
Inline: #mi(`\sin x + \frac{a}{b}`)

#equ(`\int_a^b f(x)\,dx = F(b)-F(a)`)
```

A literal dollar sign must be escaped as `\$`. Raw code, quoted strings, and line or block comments are not transformed. Unterminated math delimiters produce a source line and column error.

### Theorem environments

```typst
#definition[A group is a set equipped with an associative binary operation, an identity, and inverses.]

#theorem[Every finite group $G$ has a finite generating set.]
#proof[Take all elements of $G$ as the generating set.]
```

Available numbered environments: `definition`, `theorem`, `corollary`, `proposition`, and `lemma`. Available unnumbered environments: `remark`, `exercise`, `notation`, and `example`. Use `proof` for proofs.

### Bilingual theorem labels

The default environments carry bilingual labels, for example `Theorem · 定理`, `Proof · 证明`, and `Corollary · 推论`. For a pure English label, append `-en` to the environment name (`theorem-en`, `proof-en`, …); for a pure Chinese label, append `-zh` (`theorem-zh`, `proof-zh`, …). Every environment is available in all three forms.

```typst
#theorem[Bilingual label by default: Theorem · 定理.]
#theorem-en[English-only label: Theorem.]
#theorem-zh[纯中文标签：定理。]
```

### Biographical cards

Introduce a mathematician with a card pairing an optional portrait with the name, latin/historical name, lifespan or origin, and a short body:

```typst
#biography(initial: "G", name: "Carl Friedrich Gauss",
  latin: "Carolus Fridericus Gauss", life: "1777 – 1855",
  body: [
    - Known as the prince of mathematicians
    - Contributions to number theory, analysis, and astronomy
  ])
```

Pass `portrait: "images/portrait.jpg"` to use a photo instead of the monogram circle.

### Section-divider decorations

The divider decoration is chosen from the divider title through `#section-ornament(title)`. By default it falls back to the built-in flow diagram. Add keyword branches in `template.typ` to match a course-specific diagram; the helpers `#plain-text`, `#dot`, and `#seg` build custom line art.

## Code

Use `#code` for source text and `#emph` for semantic emphasis. Multiline code automatically becomes a panel; C++ is detected from common tokens. Dollar signs inside raw code remain unchanged.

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

## Bundled fonts

The `fonts/` directory includes:

- Open Sans regular, bold, and italic
- Marcellus regular
- Noto Sans CJK regular and bold, including Noto Sans Mono CJK
- Noto Serif CJK regular and bold
- Noto Sans Mono regular and bold
- New Computer Modern Math Book for mathematical notation
- DejaVu Sans Mono regular, bold, italic, and bold italic as Typst's raw-text fallback

Font licenses are included beside the font files. The builder passes `--font-path fonts` (or the equivalent Python API option) and sets `ignore_system_fonts=True`, so a clean build verifies that the bundle is sufficient. Only concrete bundled font families are referenced; generic aliases such as `monospace`, `serif`, `Consolas`, and `Georgia` are intentionally omitted to prevent unknown-font warnings.

## Pagination behavior

Slides use native breakable content flow rather than geometric scaling. Running headers and footers remain on continuation pages. Code-panel height is measured at the actual column width. Panels that fit within the full body height are kept together; oversized panels continue safely with sequential line numbers.

## Test

```bash
make test
```

This runs delimiter and source-preservation unit tests, then compiles `example.typ` using only the bundled fonts. To build without running the tests, use `make example`.

## Repository layout

```text
template.typ              Slide system and public API
metadata.typ              Metadata, palette, fonts, and asset paths
mathenv.typ               Theorem, proof, and MiTeX environments
build.py                  LaTeX-aware build driver with bundled-font isolation
code-theme-orange.tmTheme Syntax highlighting palette
example.typ               English compilable usage example
example.pdf               Prebuilt English example output
example-zh.typ            Chinese compilable usage example
example-zh.pdf            Prebuilt Chinese example output
images/                   Logo, line art, and repository preview
fonts/                    Required font files and licenses
tests/test_latex.py       Math delimiter and source-preservation tests
Makefile                  Build and test commands
```

## License

Project code is released under the MIT License. See `LICENSE`. Bundled fonts retain their original licenses, including SIL OFL, DejaVu, and NewCM terms; see the license files in `fonts/`.
