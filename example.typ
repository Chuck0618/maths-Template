#import "template.typ": *
#show: slides

=== Getting Started

#slide(title: "A clean starting point")[
  - A 16:9 canvas for lectures, seminars, and short talks
  - Automatic cover, section dividers, running headers, and page progress
  - Standard LaTeX mathematics with breakable theorem environments
  - Highlighted code panels with line numbers, plus optional two-column layout
]

#slide(title: "Lists and tables")[
  - Write ordinary Typst markup; no custom list syntax is required
  - Use #emph[emphasis] for key concepts and #code[`expr`] for identifiers
  - Panels keep together when they fit and continue safely when they do not

  #table(
    columns: (auto, 1fr, 1fr),
    [Feature], [Purpose], [Example],
    [#emph[Theorem]], [Numbered statement], [Theorem · 定理],
    [#emph[Definition]], [Numbered explanation], [Definition · 定义],
    [#emph[Code]], [Highlighted listing], [#code[`f(x)`]],
  )
]

=== Mathematics

#slide(title: "Inline and display LaTeX")[
  Inline LaTeX works directly: $e^{i\pi}+1=0$, and the sine ratio is $\sin x + \frac{a}{b}$.

  Display mathematics is written between #code[`\[`] and #code[`\]`]:

  \[
    \int_a^b f(x)\,dx = F(b)-F(a)
  \]

  Remarks and notation are unnumbered.
  #remark[Numbers are usually counted modulo the integers in the ambient ring.]
]

#slide(title: "Theorem and proof")[
  #theorem[If $f$ is continuous on a closed bounded interval $[a,b]$, then $f$ is bounded on $[a,b]$.]

  #proof[Partition the interval into fine enough subintervals; continuity on each subinterval bounds the value, and finitely many bounds give a global bound.]

  A corollary states the consequence once a theorem is established.
  #corollary[A continuous function on a compact set attains its maximum and minimum.]
]

#slide(title: "Definitions, propositions, lemmas")[
  #definition[A group is a set equipped with an associative binary operation, an identity, and inverses for every element.]

  #proposition[In a group, the identity element is unique.]

  #lemma[If $a\cdot b = a\cdot c$, then $b = c$ by left cancellation.]

  #notation[Write $G$ for the group and $e$ for its identity element.]
]

=== Code

#slide(title: "Highlighted C++ panel")[
  #code[`#include <iostream>

int main() {
    std::cout << "Hello, Typst!" << std::endl;
    return 0;
}`]
  - Multiline listings receive line numbers and a compact accent strip
  - C++ tokens are detected automatically from common keywords
]

#slide(title: "Explicit language selection")[
  #code(lang: "python")[`def squares(n):
    return [x * x for x in range(n)]

print(squares(5))`]
  - Specify a language when automatic detection does not match your source
]

#slide(title: "Prose and code side by side", code: [
  #code(lang: "cpp")[`double square(double x) {
    return x * x;
}`]
])[
  - Keep explanations in the left column
  - Place a complete code panel in the right column
  - Use the optional #code[`code`] parameter of #code[`slide`]
]

=== People

#slide(title: "Biographical card")[
  Introduce a mathematician with a portrait, or a monogram when no photo is available.

  #biography(initial: "G", name: "Carl Friedrich Gauss",
    latin: "Carolus Fridericus Gauss", life: "1777 – 1855, Brunswick",
    body: [
      - Known as the prince of mathematicians
      - Worked in number theory, analysis, astronomy, and geodesy
    ])
]

=== Wrap-up

#slide(title: "Ready for your content")[
  - Edit #code[`metadata.typ`] to set the title, author, institution, and date
  - Replace #code[`images/logo.svg`] with your own mark, and adjust the palette
  - Theorem labels are bilingual by default; add #code[`-en`] or #code[`-zh`] for a pure English or Chinese label
  - Compile #code[`example.typ`] again to see your changes
]
