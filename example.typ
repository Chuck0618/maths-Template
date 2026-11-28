#import "template.typ": *
#show: slides

=== Getting Started

#slide(title: "A clean starting point")[
  - A 16:9 canvas for lectures, seminars, and short talks
  - Automatic cover, section dividers, running headers, and page progress
  - Native Typst mathematics and breakable theorem environments
  - Use #emph[emphasis] for ideas and #code[`expr`] for source code
]

#slide(title: "Lists and tables")[
  - Write ordinary Typst markup; no custom list syntax is required
  #table(
    columns: (auto, 1fr),
    [Feature], [Purpose],
    [#emph[Semantic emphasis]], [Highlight important concepts],
    [#code[`code`]], [Show inline or multiline source],
    [Native flow], [Continue long content without clipping],
  )
]

#slide(title: "Highlighted code")[
  #code[`#include <iostream>

int main() {
    std::cout << "Hello, Typst!" << std::endl;
    return 0;
}`]
  - Multiline listings receive line numbers and a compact accent strip
]

=== Mathematical Writing

#slide(title: "Native mathematics")[
  Euler's identity combines five fundamental constants:
  $ e^(i pi) + 1 = 0 $
  #theorem[If $f$ is continuous on $[a,b]$, then $f$ is bounded on $[a,b]$.]
  #proof[This follows from the extreme value theorem.]
]

#slide(title: "Explicit language selection")[
  #code(lang: "python")[`def squares(n):
    return [x * x for x in range(n)]

print(squares(5))`]
  - Specify a language when automatic C++ detection is not appropriate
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

#slide(title: "Ready for your content")[
  - Edit #code[`metadata.typ`] to set the title, author, institution, and date
  - Replace #code[`images/logo.svg`] with your own mark
  - Adjust the palette and font stacks in #code[`metadata.typ`]
  - Compile #code[`example.typ`] again to see your changes
]
