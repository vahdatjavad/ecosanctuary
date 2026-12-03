
#let monash-exam(
  title: none,
  semester: none,
  exam-type: none,
  solution: false,
  faculty: [Faculty of Business & Economics],
  unit-codes: none,
  duration: none,
  questions: none,
  marks: none,
  logo: none,
  font: "Fira Sans",
  notes: [This is a closed book exam, however you may bring one one-sided page of notes equivalent to 12 point font.],
  doc,
) = {

  // ---------------- PAGE SETTINGS ----------------

  set page(
    paper: "a4",
    margin: (x: 2.3cm, top: 2cm, bottom: 2cm),
    footer: context align(right)[
      #text(style: "italic", size: 10pt)[
       Page 1 of 2
      ]
    ],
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

    // University logo
    #if type(logo) == str {
      image(logo, width: 7.5cm)
    } else {
      text(
        size: 20pt,
        weight: "bold",
        fill: rgb("#006DAE"),
      )[MONASH University]
    }

    #v(1.3cm)

    // Examination details
    #align(center)[

      #text(size: 14pt, weight: "bold")[
        #semester \
        #exam-type #if solution [SOLUTION]
      ]

      #v(0.8cm)

      #text(size: 14pt, weight: "bold")[
        #faculty
      ]
    ]

    #v(0.8cm)

    // Paper information
    #let field(x) = text(
      weight: "bold",
      size: 11pt,
      x,
    )

    #grid(
      columns: (4.6cm, 1fr),
      row-gutter: 0.5em,

      field[UNIT CODES:],
      field(unit-codes),

      field[TITLE OF PAPER:],
      field(title),

      field[EXAM DURATION:],
      text(size: 11pt, duration),
    )

    #v(1.5cm)

    // Examination rules
    #text(weight: "bold", size: 11pt)[RULES]

    #v(0.3cm)

    #let rules = (
      notes,

      [All answers are to be written on the exam script, in pen or pencil. All other devices need to be out of reach.],

      [You must comply with any instructions given to you by Monash exam staff.],

      [As a student, and under Monash University's Student Academic Integrity procedure, you must undertake all your assessments with honesty and integrity. You must not allow anyone else to do work for you and you must not do any work for others. You must not contact, or attempt to contact, another person in an attempt to gain unfair advantage during your assessment. Assessors may take reasonable steps to check that your work displays the expected standards of academic integrity.],

      [Failure to comply with the above instructions, or attempting to cheat or cheating in an assessment may constitute a breach of instructions under regulation 23 of the Monash University (Academic Board) Regulations or may constitute an act of academic misconduct under Part 7 of the Monash University (Council) Regulations.],
    )

    #for r in rules {
      r
      parbreak()
    }

    #v(0.5cm)

    // Number of questions and total marks
    #if questions != none and marks != none [
      There are #strong[#questions questions] and a #strong[total of #marks marks].
    ]

    #v(0.5cm)

    // Student identification
    #strong[Write your Monash ID here:]
  ]


}
