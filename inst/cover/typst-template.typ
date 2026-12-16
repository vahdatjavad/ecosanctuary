
// Exam cover page used by ecosanctuary::build_cover_page().
// Every field is optional: fields left as `none` are not printed.

#let exam-cover(
  title: none,
  unit-code: none,
  semester: none,
  exam-type: none,
  faculty: none,
  duration: none,
  questions: none,
  marks: none,
  solution: false,
  logo: none,
  font: "Fira Sans",
  rules: (),
  id-prompt: none,
  doc,
) = {

  // ---------------- PAGE SETTINGS ----------------

  set page(
    paper: "a4",
    margin: (x: 2.3cm, top: 2cm, bottom: 2cm),
    numbering: none,
    footer: none,
  )

  set text(
    font: (font, "Arial", "Helvetica", "Liberation Sans"),
    size: 10pt,
  )

  set par(
    justify: false,
    leading: 0.45em,
    spacing: 0.45em,
  )

  show heading: set text(size: 12pt)

  // ---------------- COVER PAGE ----------------

  // Keep the entire cover together on one page.
  block(
    height: 25.7cm,
    width: 100%,
    breakable: false,
    clip: true,
  )[

    // Optional logo
    #if logo != none {
      image(logo, width: 7.5cm)
      v(1.3cm)
    } else {
      v(0.5cm)
    }

    // Examination details
    #align(center)[

      #text(size: 14pt, weight: "bold")[
        #if semester != none [#semester \ ]
        #if exam-type != none [#exam-type]
        #if solution [SOLUTION]
      ]

      #if faculty != none {
        v(0.8cm)
        text(size: 14pt, weight: "bold", faculty)
      }
    ]

    #v(0.8cm)

    // Paper information: only the rows that were supplied.
    #let field(x) = text(weight: "bold", size: 11pt, x)
    #let rows = ()
    #if unit-code != none {
      rows += (field[UNIT CODE:], field(unit-code))
    }
    #if title != none {
      rows += (field[TITLE OF PAPER:], field(title))
    }
    #if duration != none {
      rows += (field[EXAM DURATION:], text(size: 11pt, duration))
    }
    #if rows.len() > 0 {
      grid(columns: (4.6cm, 1fr), row-gutter: 0.5em, ..rows)
    }

    // Examination rules
    #if rules.len() > 0 {
      v(1.5cm)
      text(weight: "bold", size: 11pt)[RULES]
      v(0.3cm)
      for r in rules {
        r
        parbreak()
        v(0.3em)
      }
    }

    #v(0.5cm)

    // Number of questions and total marks
    #if questions != none and marks != none [
      There are #strong[#questions questions] and a #strong[total of #marks marks].
    ]

    #v(0.5cm)

    // Student identification
    #if id-prompt != none {
      strong(id-prompt)
    }
  ]

  doc
}
