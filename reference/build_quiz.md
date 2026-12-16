# Build a quiz from a question-bank index

Validates a complete bank, selects questions, writes wrapper sources and
an ordered manifest, and optionally renders Moodle XML plus student and
teacher HTML/PDF documents. Relative question paths are resolved from
`index_file`. Relative output directories are also resolved from the
index's folder.

## Usage

``` r
build_quiz(
  index_file,
  title = "Question Bank Quiz",
  ids = NULL,
  n = NULL,
  seed = NULL,
  topics = NULL,
  difficulties = NULL,
  category = "Question bank",
  replicates = 1,
  generated_dir = NULL,
  output_dir = NULL,
  render = TRUE,
  shuffle = FALSE,
  toc = TRUE,
  cover_page = c("None", "PDF"),
  cover_file = NULL,
  question_per_page = FALSE
)

build_question_bank(
  index_file,
  title = "Question Bank Quiz",
  ids = NULL,
  n = NULL,
  seed = NULL,
  topics = NULL,
  difficulties = NULL,
  category = "Question bank",
  replicates = 1,
  generated_dir = NULL,
  output_dir = NULL,
  render = TRUE,
  shuffle = FALSE,
  toc = TRUE,
  cover_page = c("None", "PDF"),
  cover_file = NULL,
  question_per_page = FALSE
)
```

## Arguments

- index_file:

  Path to the authoritative question-index CSV. This is deliberately
  required; see
  [`vignette("getting-started")`](https://vahdatjavad.github.io/ecosanctuary/articles/getting-started.md)
  for the design rationale and
  [`create_question_index()`](https://vahdatjavad.github.io/ecosanctuary/reference/create_question_index.md)
  for folder-based setup.

- title:

  Quiz title.

- ids:

  Optional ordered vector of question IDs.

- n:

  Optional topic-stratified sample size. Do not combine with `ids`.

- seed:

  Optional seed for reproducible selection and shuffling.

- topics, difficulties:

  Optional filters applied before sampling.

- category:

  Moodle question-bank category.

- replicates:

  Number of Moodle variants requested from `moodlequiz`.

- generated_dir:

  Folder for generated `.qmd` and `.Rmd` wrappers. `NULL` uses
  `generated` next to the index.

- output_dir:

  Folder for the manifest and rendered outputs. `NULL` uses `output`
  next to the index.

- render:

  If `FALSE`, create and validate sources without running Quarto,
  Pandoc, or LaTeX.

- shuffle:

  Whether to shuffle the selected question order. When `FALSE`,
  questions follow the supplied `ids` or `topics` order, or index order
  when neither is supplied.

- toc:

  Whether generated student and teacher HTML/PDF documents should
  include a table of contents.

- cover_page:

  `"None"` (the default) adds no cover page. `"PDF"` puts the PDF given
  in `cover_file` in front of the student and teacher PDFs. Combining
  PDFs needs the qpdf package.

- cover_file:

  Path to the cover PDF, required when `cover_page = "PDF"`. Make one
  with
  [`build_cover_page()`](https://vahdatjavad.github.io/ecosanctuary/reference/build_cover_page.md),
  with or without a logo, or use any existing PDF.

- question_per_page:

  If `TRUE`, start each question on a new page in the student and
  teacher PDFs. HTML and Moodle output are unchanged.

## Value

Invisibly, the selected rows of the question index.

## Examples

``` r
root <- tempfile("ecosanctuary-example-")
dir.create(root)
selected <- build_quiz(
  index_file = example_question_index(),
  ids = "example-numeric",
  generated_dir = file.path(root, "generated"),
  output_dir = file.path(root, "output"),
  render = FALSE
)
#> Selected questions: example-numeric
selected$id
#> [1] "example-numeric"
```
