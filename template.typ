#import "metadata.typ": *
#import "mathenv.typ": *

#let chapter-index = state("chapter-index", 0)

#let meta-state = state("template-meta", (
  title: presentation_title, subtitle: presentation_subtitle,
  author: author, institution: institution,
))

#let dot-grid(columns: 6, rows: 5, spacing: 13pt) = {
  for row in range(rows) {
    for column in range(columns) {
      place(left + top, dx: column * spacing, dy: row * spacing,
        circle(radius: 1.5pt, fill: theme_line))
    }
  }
}

#let flow-ornament() = block(width: 310pt, height: 125pt, {
  let node = (label, width: 78pt) => rect(width: width, height: 34pt, radius: 5pt,
    fill: theme_paper_high, stroke: 1pt + theme_ink,
    align(center + horizon, text(size: 14pt, fill: theme_ink, label)))
  place(left + top, dx: 0pt, dy: 0pt, node("Start"))
  place(left + top, dx: 110pt, dy: 0pt, node("Decide"))
  place(left + top, dx: 55pt, dy: 75pt, node("Process"))
  place(left + top, dx: 220pt, dy: 75pt, node("End"))
  place(left + top, dx: 78pt, dy: 15pt, text(size: 22pt, fill: theme_ink, "→"))
  place(left + top, dx: 145pt, dy: 38pt, text(size: 22pt, fill: theme_ink, "↙"))
  place(left + top, dx: 194pt, dy: 54pt, text(size: 22pt, fill: theme_accent, "→"))
  place(left + top, dx: 258pt, dy: 54pt, text(size: 22pt, fill: theme_ink, "↓"))
})

// Recursively flatten a title (content or string) into plain text for matching.
#let plain-text(it) = {
  if type(it) == str { it }
  else if it == [] { "" }
  else if it.has("children") { it.children.map(plain-text).join("") }
  else if it.has("body") { plain-text(it.body) }
  else if it.has("text") { if type(it.text) == str { it.text } else { plain-text(it.text) } }
  else { "" }
}

// A bare-coordinate dot: cx, cy are plain numbers treated as pt; r is a length.
#let dot(cx, cy, r, fill: theme_accent) = {
  let dx = cx * 1pt - r
  let dy = cy * 1pt - r
  place(left + top, dx: dx, dy: dy, circle(radius: r, fill: fill))
}

// A segment between two bare-coordinate points; a, b are plain (x, y) pairs.
#let seg(a, b, stroke) = {
  let x1 = a.at(0) * 1pt
  let y1 = a.at(1) * 1pt
  let dx = (b.at(0) - a.at(0)) * 1pt
  let dy = (b.at(1) - a.at(1)) * 1pt
  place(left + top, dx: x1, dy: y1, line(start: (0pt, 0pt), end: (dx, dy), stroke: stroke))
}

// Section-divider decoration chosen from the divider title. Add keyword branches
// that map a course-specific diagram; the default falls back to flow-ornament().
#let section-ornament(title) = {
  let t = plain-text(title)
  // if t.contains("...") { custom-art() } else { flow-ornament() }
  flow-ornament()
}

#let detect-language(text) = {
  let decisive = ("#include", "std::", "using namespace", "int main",
                  "public:", "private:", "protected:", "template",
                  "nullptr", "override")
  for token in decisive {
    if text.contains(token) { return "cpp" }
  }
  let score = 0
  for token in ("class ", "struct ", "cout", "cin", "virtual ", "void ",
                "int ", "double ", "return ", "const ", "->") {
    if text.contains(token) { score += 1 }
  }
  if score >= 2 { "cpp" } else { none }
}

#let inline-code(data, lang) = box(
  fill: theme_accent_soft, radius: 4pt,
  inset: (x: 4pt, y: 1pt), outset: (y: 2pt),
  {
    set raw(lang: lang, block: false, theme: none)
    data
  }
)

#let code-panel(data, lang) = {
  let source = raw(data.text, block: true, lang: lang,
                   theme: "code-theme-orange.tmTheme", tab-size: 4)
  let build = breakable => align(center,
    pad(bottom: 2pt,
      block(width: 88%, breakable: breakable, radius: 12pt, clip: not breakable,
        fill: code_background, stroke: 0.8pt + theme_line,
        {
          set align(left)
          // Use a thin accent strip instead of a textual header.
          rect(width: 100%, height: 6pt, fill: code_header, {
            place(left + top, rect(width: 64pt, height: 6pt, fill: theme_accent))
          })
          pad(x: 14pt, y: 4pt, {
            set text(
              font: ("Noto Sans Mono", "Noto Sans Mono CJK SC", "DejaVu Sans Mono"),
              fill: rgb("#f8f8f8"), size: 0.78em, weight: "regular"
            )
            set par(leading: 0.12em, spacing: 0.04em)
            source
          })
        }
      )
    )
  )
  layout(size => {
    let candidate = build(true)
    let full-height = beamer_format.at(1) * 2cm - 130pt - 58pt
    // Auto-width measurement can wrap long source lines spuriously.
    let panel-height = measure(candidate, width: size.width).height
    if panel-height <= full-height {
      // Unbreakable panels move to a fresh page instead of splitting early.
      build(false)
    } else {
      candidate
    }
  })
}

#let code(body, lang: auto, block: auto) = {
  let source = if type(body) == str { raw(body) } else { body }
  let language = if lang == auto { detect-language(source.text) } else { lang }
  let as_block = if block == auto {
    source.block or source.text.contains("\n") or (language != none and source.text.len() > 88)
  } else {
    block
  }
  if as_block { code-panel(source, language) } else { inline-code(source, language) }
}

#let running-header(title) = context {
  let headers = query(selector(heading).before(here()))
  let section = if headers == () { meta-state.get().title } else { headers.last().body }
  block(width: 100%, height: 96pt, {
    place(left + top, dx: 0pt, dy: 26pt,
      text(size: 28pt, font: font_display, fill: theme_ink, weight: "bold",
        if title == "" { section } else { title }))
    place(left + top, dx: 0pt, dy: 86pt,
      rect(width: 100%, height: 2pt, fill: theme_ink))
  })
}

#let running-footer() = context {
  let current = counter(page).get().at(0)
  let total = counter(page).final().at(0)
  let ratio = if total > 0 { current / total } else { 0 }
  grid(columns: (auto, 1fr, auto), gutter: 12pt, align: center + horizon,
    image(logo_path, height: 23pt),
    align(left, text(size: 8pt, font: font_mono, fill: theme_ink_soft, meta-state.get().title)),
    rect(width: 36pt, height: 27pt, radius: 4pt, fill: theme_accent_soft,
      align(center + horizon,
        text(size: 12pt, font: font_mono, fill: theme_accent, counter(page).display())))
  )
  v(7pt)
  rect(width: 100%, height: 2pt, fill: theme_line, {
    place(left + top, rect(width: ratio * 100%, height: 2pt, fill: theme_accent))
  })
}

#let content-page(content, title, width, height, code: none) = {
  pagebreak(weak: true)
  set page(
    width: width, height: height,
    margin: (top: 130pt, bottom: 58pt, left: 36pt, right: 36pt),
    header-ascent: 0%,
    footer-descent: 0%,
    fill: theme_paper,
    header: running-header(title),
    footer: running-footer(),
    background: {
      place(right + top, dx: 45pt, dy: -45pt,
        circle(radius: 75pt, fill: theme_accent_soft.transparentize(45%)))
      place(left + bottom, dx: 20pt, dy: -24pt, dot-grid(columns: 5, rows: 3))
    },
  )
  v(6pt)
  if code == none {
    block(width: 100%, breakable: true, content)
  } else {
    grid(columns: (0.62fr, 1.38fr), gutter: 28pt,
      block(width: 100%, breakable: true, content),
      block(width: 100%, breakable: true, code)
    )
  }
  pagebreak(weak: true)
}

#let section-page(title, width, height) = page(
  width: width, height: height, margin: 0pt, fill: theme_paper,
  header: none, footer: none,
  grid(columns: (34%, 66%),
    rect(width: 100%, height: 100%, fill: theme_paper, {
      place(left + top, dx: 36pt, dy: 40pt,
        text(size: 12pt, font: font_mono, fill: theme_accent,
          context {
            "SECTION " + str(chapter-index.get())
          }))
      place(left + horizon, dx: 36pt, {
        set align(left)
        text(size: 122pt, font: font_display, fill: theme_ink,
          context numbering("01", chapter-index.get()))
        v(0.3em)
        rect(width: 62pt, height: 3pt, fill: theme_ink)
      })
    }),
    rect(width: 100%, height: 100%, fill: theme_paper_high, {
      place(right + top, dx: -28pt, dy: 28pt, image(logo_path, height: 34pt))
      place(left + horizon, dx: 48pt,
        block(width: 84%, {
          set align(left)
          text(size: 39pt, font: font_display, fill: theme_ink, weight: "bold", title)
          v(0.6em)
          text(size: 18pt, fill: theme_ink_soft, meta-state.get().title)
        }))
      place(right + bottom, dx: -40pt, dy: -48pt, section-ornament(title))
      place(left + top, dx: 30pt, dy: 34pt, dot-grid(columns: 5, rows: 4))
    })
  )
)

#let slides(doc, meta: none) = {
  let m = if meta == none {
    (title: presentation_title, subtitle: presentation_subtitle,
      author: author, institution: institution)
  } else { meta }
  let title-size = if str(m.title).len() >= 12 { 34pt } else if str(m.title).len() >= 8 { 40pt } else { 50pt }
  if meta != none { meta-state.update(_ => meta) }
  show: thmrules.with(qed-symbol: $square$)
  show link: link => underline(link)
  let width = beamer_format.at(0) * 2cm
  let height = beamer_format.at(1) * 2cm

  set document(title: m.title, author: m.author)
  set text(font: font_body, size: 20pt, fill: theme_ink)
  set page(width: width, height: height, margin: 0pt, fill: theme_paper)
  set list(marker: ([•], [–], [·]))
  set table(stroke: 0.6pt + theme_line)
  show list.item: item => block(
    fill: theme_accent_soft, radius: 8pt,
    inset: (x: 12pt, y: 6pt), breakable: true, item
  )
  show strong: set text(fill: theme_accent.darken(10%), weight: "bold")
  show quote: set align(right)
  show quote: set text(font: font_quote, fill: theme_ink_soft)
  show raw.line: line => {
    if line.count > 1 {
      grid(
        columns: (2em, 1fr), gutter: 12pt,
        align(right, text(fill: rgb("#7f8a9c"),
          if line.number < 10 { "0" + str(line.number) } else { str(line.number) })),
        line.body
      )
    } else {
      line.body
    }
  }
  show raw: it => {
    if it.theme == "code-theme-orange.tmTheme" { return it }
    let lang = if it.lang == none { detect-language(it.text) } else { it.lang }
    let is_block = it.block or it.text.contains("\n") or (lang != none and it.text.len() > 88)
    if is_block { code-panel(it, lang) } else { inline-code(it, lang) }
  }

  show heading: title => {
    chapter-index.update(x => x + 1)
    section-page(title, width, height)
    counter(page).update(x => x - 1)
  }

  page(width: width, height: height, margin: 0pt, fill: theme_paper,
    header: none, footer: none,
    rect(width: 100%, height: 100%, fill: theme_paper, {
      place(left + top, dx: 48pt, dy: 42pt,
        text(size: 15pt, font: font_display, fill: theme_ink,
          m.institution))
      place(left + top, dx: 48pt, dy: 158pt,
        block(width: 61%, {
          set align(left)
          text(size: title-size, font: font_display, fill: theme_ink, weight: "bold", m.title)
          v(0.7em)
          rect(width: 65pt, height: 4pt, fill: theme_accent)
          v(0.9em)
          text(size: 23pt, fill: theme_ink_soft, m.subtitle)
        }))
      place(left + bottom, dx: 48pt, dy: -42pt, {
        set align(left)
        text(size: 18pt, fill: theme_ink, m.author)
        linebreak()
        v(0.3em)
        text(size: 12pt, font: font_mono, fill: theme_ink_soft, date)
      })
      place(right + top, dx: -38pt, dy: 32pt, image(logo_path, height: 36pt))
      place(right + horizon, dx: -42pt,
        image("./images/braces.svg", width: 330pt))
      place(right + top, dx: -30pt, dy: 38pt, dot-grid(columns: 7, rows: 5))
      place(left + bottom, dx: -80pt, dy: 80pt,
        circle(radius: 170pt, fill: theme_accent_soft.transparentize(40%)))
      place(right + bottom, dx: 90pt, dy: 90pt,
        circle(radius: 140pt, stroke: 1pt + theme_line, fill: none))
      place(left + top, dx: 58pt, dy: 66pt, rect(width: 86pt, height: 1pt, fill: theme_line))
    })
  )
  counter(page).update(1)
  doc
}

#let slide(title: "", code: none, content) = {
  let width = beamer_format.at(0) * 2cm
  let height = beamer_format.at(1) * 2cm
  content-page(content, title, width, height, code: code)
}

// Biographical card: an optional portrait or a monogram circle on the left,
// name, latin/historical name, lifespan or origin, and the body on the right.
#let biography(portrait: none, initial: "?", name: "", latin: "", life: "", body: []) = {
  grid(columns: (auto, 1fr), gutter: 26pt, align: center + horizon,
    block(width: 150pt, {
      if portrait != none {
        rect(width: 150pt, height: 150pt, stroke: 0.8pt + theme_line,
          image(portrait, width: 150pt, height: 150pt, fit: "cover"))
      } else {
        circle(radius: 75pt, fill: theme_accent_soft, stroke: 1.2pt + theme_accent,
          align(center + horizon, text(size: 46pt, font: font_display, fill: theme_accent, initial)))
      }
    }),
    block(width: 100%, {
      text(size: 23pt, weight: "bold", fill: theme_ink, name)
      v(5pt)
      text(size: 13pt, fill: theme_ink_soft, latin)
      v(2pt)
      text(size: 13pt, fill: theme_ink_soft, life)
      v(10pt)
      body
    })
  )
}

#let emph(body) = text(fill: theme_accent.darken(10%), weight: "bold", body)
