# Rendering quizzes and importing Moodle XML

## Rendering requirements

Install the optional R packages used by a complete build:

``` r

install.packages(c("moodlequiz", "quarto", "rmarkdown"))
```

HTML and PDF builds need the Quarto command-line application. PDF output
also needs a LaTeX distribution; TinyTeX is a convenient option:

``` r

install.packages("tinytex")
tinytex::install_tinytex()
```

These tools are not required for reading, validating, or selecting
questions, or for `build_quiz(..., render = FALSE)`.

## Select questions

Use explicit IDs for a curated assessment:

``` r

build_quiz(
  index_file = index_file,
  ids = c("easy-01", "medium-04", "hard-02")
)
```

The given order is retained. Duplicate or unknown IDs are rejected.

Use sampling for practice versions or variants:

``` r

build_quiz(
  index_file = index_file,
  n = 12,
  seed = 2026,
  topics = c("Wrangling", "Visualisation"),
  difficulties = c("easy", "medium"),
  shuffle = FALSE
)
```

Sampling is without replacement and stratified by topic. The allocation
is as even as topic capacities allow; if one topic has too few
questions, its unused slots are redistributed across the other topics. A
local seed makes selection reproducible without changing the caller’s
random-number state. Filters limit the pool before sampling.

With `shuffle = FALSE` (the default), topics appear in the order
supplied to `topics`, and questions within each topic retain index
order. If `topics` is omitted, all selected questions retain index
order. Set `shuffle = TRUE` to randomise the final question order.

## Build products

The default build writes:

    generated/
    ├── _quarto.yml
    ├── quiz-moodle.Rmd
    ├── quiz-student.qmd
    └── quiz-teacher.qmd

    output/
    ├── quiz-moodle.xml
    ├── quiz-student.html
    ├── quiz-student.pdf
    ├── quiz-teacher.html
    ├── quiz-teacher.pdf
    └── selected-questions.csv

With `cover_page = "PDF"`, `output/` also holds `cover.pdf`, a copy of
the cover put in front of both PDFs.

The student documents omit solution blocks and show blank answer
controls. The teacher documents retain worked solutions and display
correct answers. The HTML controls are for local practice only; they do
not submit or store answers. The Moodle XML is the gradable artifact.

When `generated/` does not already contain a `_quarto.yml`, the build
creates one that makes it an isolated default Quarto project. This
prevents a surrounding website, book, or other parent Quarto project
from contributing its files or resources to the quiz output. An existing
`_quarto.yml` is preserved.

Student and teacher HTML/PDF documents include a table of contents by
default. To omit it from their generated `.qmd` wrappers and rendered
outputs, use:

``` r

build_quiz(index_file = index_file, toc = FALSE)
```

## Exam papers: one question per page and a cover page

For a printed exam, start each question on a new page of the student and
teacher PDFs with `question_per_page = TRUE`. HTML and Moodle output are
not affected.

To put a cover page in front of both PDFs, first make the cover with
[`build_cover_page()`](https://vahdatjavad.github.io/ecosanctuary/reference/build_cover_page.md),
then pass it to
[`build_quiz()`](https://vahdatjavad.github.io/ecosanctuary/reference/build_quiz.md).
The cover has no logo and uses institution-neutral rules unless you ask
otherwise. A source-only build gives the number of questions and total
marks to print on the cover:

``` r

selected <- build_quiz(index_file = index_file, ids = ids, render = FALSE)

build_cover_page(
  "cover.pdf",
  title = "Diving Deeper into Data Exploration",
  unit_code = "ETC5521",
  semester = "Semester Two 2026",
  exam_type = "Mid-semester exam",
  duration = "1 hour 30 minutes",
  questions = nrow(selected),
  marks = sum(selected$marks)
)

build_quiz(
  index_file = index_file,
  ids = ids,
  toc = FALSE,
  question_per_page = TRUE,
  cover_page = "PDF",
  cover_file = "cover.pdf"
)
```

The `logo` argument turns a logo on or off:

- `logo = FALSE` (the default): no logo.
- `logo = TRUE`: the Monash University logo shipped with the package.
- `logo = "path/to/logo.png"`: your own PNG, JPEG, GIF or SVG image.

For a Monash cover, combine the logo with the Monash rules:

``` r

build_cover_page(
  "cover.pdf",
  title = "Diving Deeper into Data Exploration",
  unit_code = "ETC5521",
  faculty = "Faculty of Business & Economics",
  logo = TRUE,
  rules = cover_rules("monash"),
  id_prompt = "Write your Monash ID here:"
)
```

Any field left as `NULL` is not printed, and `rules = NULL` leaves the
rules out. Set `solution = TRUE` to print “SOLUTION” on a cover meant
for markers. Rendering a cover needs Quarto 1.4 or later (it uses
Quarto’s Typst engine, so LaTeX is not needed), and combining it with
the quiz PDFs needs the qpdf package. `cover_file` can also be any PDF
you made another way.

The manifest records question number, ID, path, title, topic,
difficulty, marks, type, and any extra index columns. Keep it with a
delivered assessment so the selection can be audited later.

## Moodle import

The Moodle interface varies by version and local configuration, but the
usual workflow is:

1.  Build the quiz and confirm that `quiz-moodle.xml` exists.
2.  Review `quiz-teacher.html` and the selection manifest.
3.  In Moodle’s question bank, choose the import action and Moodle XML
    format.
4.  Upload `quiz-moodle.xml` and import it into the intended category.
5.  Inspect the imported questions and preview grading before adding
    them to a live quiz.

The package checks that the produced XML contains the expected number of
cloze questions and no unexpected description-only questions. This is a
useful structural safeguard, not a replacement for Moodle preview and
teaching review.

## Replicates and categories

Pass `category` to choose the category metadata sent to `moodlequiz`.
Pass a positive integer `replicates` to request generated variants
supported by that package:

``` r

build_quiz(
  index_file = index_file,
  category = "STAT101 / Week 4",
  replicates = 3
)
```

If question code uses randomness, set or derive question-level seeds
inside the fragment when exact reproducibility is required. The `seed`
argument to
[`build_quiz()`](https://vahdatjavad.github.io/ecosanctuary/reference/build_quiz.md)
controls question selection, not calculations inside questions.

## Troubleshooting

- **An indexed file is missing:** resolve the `file` value relative to
  the index location and prefer forward slashes in committed CSV files.
- **A helper-type mismatch is reported:** use
  [`quiz_numeric()`](https://vahdatjavad.github.io/ecosanctuary/reference/answer_helpers.md)
  for `numerical`; the other type names match their helper suffixes.
- **Quarto cannot be found:** install the Quarto application and confirm
  that
  [`quarto::quarto_path()`](https://quarto-dev.github.io/quarto-r/reference/quarto_path.html)
  returns a path.
- **PDF rendering fails:** confirm LaTeX is installed by running
  [`tinytex::is_tinytex()`](https://rdrr.io/pkg/tinytex/man/is_tinytex.html)
  or checking your system TeX installation.
- **A build works only on one computer:** remove machine-specific
  absolute paths from the index and use paths relative to the index CSV.
