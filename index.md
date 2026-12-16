# ecosanctuary

`ecosanctuary` turns reusable Quarto or R Markdown question fragments
into a consistent set of assessment outputs:

- Moodle XML for import into a question bank;
- an interactive HTML practice quiz for students;
- an HTML answer key with worked solutions for teachers;
- matching printable student and teacher PDFs, optionally with one
  question per page and an exam cover page; and
- a CSV manifest recording the selected questions and their order.

The package contains the validation, selection, assembly, and rendering
code. Your questions and their metadata remain in a separate
question-bank project.

Browse the complete function reference and guides at
[vahdatjavad.github.io/ecosanctuary](https://vahdatjavad.github.io/ecosanctuary/).

## Installation

Install the development version from GitHub:

``` r

# install.packages("remotes")
remotes::install_github("vahdatjavad/ecosanctuary")
```

For local development, open `ecosanctuary.Rproj` and run:

``` r

devtools::install()
```

Full rendering also needs the suggested R packages `moodlequiz`,
`quarto`, and `rmarkdown`, a Quarto installation, and LaTeX for PDFs.
Validation, selection, and `render = FALSE` do not need Quarto or LaTeX.

| Task | Needs |
|----|----|
| Validate, select, `render = FALSE` | Only `ecosanctuary` |
| Moodle XML and HTML | `moodlequiz`, `quarto`, `rmarkdown`, Quarto |
| Student and teacher PDFs | The above, plus LaTeX (for example TinyTeX) |
| Exam cover page | Quarto 1.4 or later (uses Typst, not LaTeX) |
| Adding a cover to the PDFs | The `qpdf` package |

## Quick start

Use an index CSV as the entry point:

``` r

library(ecosanctuary)

index_file <- "/path/to/question-bank/question-index.csv"

validate_question_bank(index_file)

build_quiz(
  index_file = index_file,
  ids = c("week-01-question-03", "week-04-question-02")
)
```

To take a reproducible sample instead:

``` r

build_quiz(
  index_file = index_file,
  n = 10,
  seed = 2026,
  topics = c("Data exploration", "Joins"),
  difficulties = c("easy", "medium"),
  shuffle = FALSE,
  toc = FALSE
)
```

Sampling is stratified by topic, so the selected questions are spread as
evenly as possible across the eligible topics. With `shuffle = FALSE`,
topics appear in the order supplied to `topics`; set `shuffle = TRUE` to
randomise the final question order. Use `toc = FALSE` to omit the table
of contents from the student and teacher documents.

By default, generated sources go to `generated/` and completed products
to `output/`, both next to the index file.

## Printable exam papers

For a paper exam, start each question on a new page and put a cover page
in front of the student and teacher PDFs. Build the cover first with
[`build_cover_page()`](https://vahdatjavad.github.io/ecosanctuary/reference/build_cover_page.md);
a source-only build tells you how many questions and marks to print on
it:

``` r

ids <- c("week-01-question-03", "week-04-question-02")
selected <- build_quiz(index_file, ids = ids, render = FALSE)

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
  index_file,
  ids = ids,
  toc = FALSE,
  question_per_page = TRUE,
  cover_page = "PDF",
  cover_file = "cover.pdf"
)
```

The cover carries no branding unless you ask for it. The `logo` argument
turns a logo on or off:

| `logo =`             | Result                                              |
|----------------------|-----------------------------------------------------|
| `FALSE` (default)    | No logo                                             |
| `TRUE`               | The Monash University logo shipped with the package |
| `"path/to/logo.png"` | Your own PNG, JPEG, GIF or SVG image                |

The default rules are institution-neutral; use
`rules = cover_rules("monash")` for the Monash University wording, your
own character vector, or `NULL` for no rules. Any field left as `NULL`
is not printed, and `solution = TRUE` adds “SOLUTION” for a marker’s
copy. `cover_file` can also be any PDF you already have.

## Start from a questions folder

If you already have question fragments but no index, create a draft:

``` r

create_question_index(
  questions_dir = "/path/to/question-bank/questions",
  output_file = "/path/to/question-bank/question-index.csv"
)
```

The function safely infers file paths, IDs, and headings. Complete
`topic`, `difficulty`, `marks`, and `type` in the CSV, then validate it.
The index is the build input because those features cannot be inferred
reliably from folders or filenames.

## Main functions

| Function | Purpose |
|----|----|
| [`build_quiz()`](https://vahdatjavad.github.io/ecosanctuary/reference/build_quiz.md) | Validate, select, and render Moodle XML, HTML, and PDFs |
| [`build_cover_page()`](https://vahdatjavad.github.io/ecosanctuary/reference/build_cover_page.md), [`cover_rules()`](https://vahdatjavad.github.io/ecosanctuary/reference/cover_rules.md) | Make an exam cover page, with or without a logo |
| [`validate_question_bank()`](https://vahdatjavad.github.io/ecosanctuary/reference/validate_question_bank.md), [`validate_question()`](https://vahdatjavad.github.io/ecosanctuary/reference/validate_question.md) | Check an index and its question files |
| [`select_questions()`](https://vahdatjavad.github.io/ecosanctuary/reference/select_questions.md) | Choose questions by ID, filter, or stratified sample |
| [`create_question_index()`](https://vahdatjavad.github.io/ecosanctuary/reference/create_question_index.md), [`read_question_index()`](https://vahdatjavad.github.io/ecosanctuary/reference/read_question_index.md) | Draft or read a question index |
| [`quiz_numeric()`](https://vahdatjavad.github.io/ecosanctuary/reference/answer_helpers.md), [`quiz_shortanswer()`](https://vahdatjavad.github.io/ecosanctuary/reference/answer_helpers.md), [`quiz_singlechoice()`](https://vahdatjavad.github.io/ecosanctuary/reference/answer_helpers.md), [`quiz_multichoice()`](https://vahdatjavad.github.io/ecosanctuary/reference/answer_helpers.md) | Answer helpers used inside questions |

## Documentation

- [`vignette("getting-started", package = "ecosanctuary")`](https://vahdatjavad.github.io/ecosanctuary/articles/getting-started.md)
  explains the full workflow and package/project separation.
- [`vignette("authoring-question-banks", package = "ecosanctuary")`](https://vahdatjavad.github.io/ecosanctuary/articles/authoring-question-banks.md)
  defines the index schema and question-fragment contract.
- [`vignette("rendering-and-moodle", package = "ecosanctuary")`](https://vahdatjavad.github.io/ecosanctuary/articles/rendering-and-moodle.md)
  covers outputs, dependencies, selection, exam papers and cover pages,
  reproducibility, and Moodle import.

See `inst/examples/build-quiz.R` for a script that can be copied into a
question-bank project.

## Contributing

Bug reports and pull requests are welcome; please read
[CONTRIBUTING.md](https://vahdatjavad.github.io/ecosanctuary/CONTRIBUTING.md)
first. Thanks to Thiyanga Talagala for contributing the
one-question-per-page and cover-page options.

## License

MIT. See [LICENSE](https://vahdatjavad.github.io/ecosanctuary/LICENSE).
