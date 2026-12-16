# Changelog

## ecosanctuary (development version)

- [`build_quiz()`](https://vahdatjavad.github.io/ecosanctuary/reference/build_quiz.md)
  gains `question_per_page` to start each question on a new page of the
  student and teacher PDFs, and `cover_page`/`cover_file` to put a cover
  PDF in front of them (Thiyanga Talagala,
  [\#2](https://github.com/vahdatjavad/ecosanctuary/issues/2)).
- New
  [`build_cover_page()`](https://vahdatjavad.github.io/ecosanctuary/reference/build_cover_page.md)
  renders an exam cover page with Quarto’s Typst engine. The logo is
  optional (`logo = FALSE`, `TRUE` for the Monash University logo, or a
  path to your own image), and
  [`cover_rules()`](https://vahdatjavad.github.io/ecosanctuary/reference/cover_rules.md)
  provides generic or Monash rule sets.

## ecosanctuary 0.1.0

- Added a portable CSV question-index format and folder-to-index
  scaffolding.
- Added complete-bank validation for metadata, fragments, chunk labels,
  variable prefixes, solution blocks, and answer helpers.
- Added explicit, filtered, and reproducible random question selection.
- Added Moodle XML, student HTML/PDF, teacher HTML/PDF, and
  selection-manifest generation.
- Added numerical, short-answer, single-choice, and multiple-choice
  helpers.
- Added an example bank, reference documentation, vignettes, tests, and
  CI.
