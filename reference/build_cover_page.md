# Build an exam cover page

Renders a one-page exam cover as a PDF with Quarto's Typst engine. Pass
the result to
[`build_quiz()`](https://vahdatjavad.github.io/ecosanctuary/reference/build_quiz.md)
as `cover_file` (with `cover_page = "PDF"`) to put it in front of the
student and teacher PDFs.

## Usage

``` r
build_cover_page(
  output_file,
  title = NULL,
  unit_code = NULL,
  semester = NULL,
  exam_type = NULL,
  faculty = NULL,
  duration = NULL,
  questions = NULL,
  marks = NULL,
  solution = FALSE,
  logo = FALSE,
  rules = cover_rules(),
  id_prompt = "Write your student ID here:",
  font = "Fira Sans",
  overwrite = FALSE
)
```

## Arguments

- output_file:

  Path of the PDF to write.

- title:

  Title of the paper.

- unit_code, semester, exam_type, faculty, duration:

  Optional text fields, such as `"ETC5521"`, `"Semester Two 2026"`,
  `"Mid-semester exam"`, `"Faculty of Business & Economics"` and
  `"1 hour 30 minutes"`.

- questions, marks:

  Optional number of questions and total marks. The sentence "There are
  ... questions and a total of ... marks" is printed only when both are
  supplied. The [`nrow()`](https://rdrr.io/r/base/nrow.html) and
  `sum(marks)` of the value returned by
  `build_quiz(..., render = FALSE)` give these numbers.

- solution:

  If `TRUE`, adds "SOLUTION" under the exam type, for a teacher copy.

- logo:

  `FALSE` (the default) for no logo; `TRUE` for the Monash University
  logo shipped with the package; or the path to your own PNG, JPEG, GIF
  or SVG image.

- rules:

  Character vector of exam rules, one paragraph each (Markdown is
  allowed). Defaults to generic rules from
  [`cover_rules()`](https://vahdatjavad.github.io/ecosanctuary/reference/cover_rules.md).
  Use `cover_rules("monash")` for the Monash University wording, or
  `NULL` to leave the rules section out.

- id_prompt:

  Text printed above the space for the student's ID, or `NULL` to leave
  it out.

- font:

  Main font. If it is not installed, Arial, Helvetica or Liberation Sans
  is used.

- overwrite:

  Whether to replace an existing `output_file`.

## Value

Invisibly, the normalised path of `output_file`.

## Details

Every text field is optional; fields left as `NULL` are not printed. The
cover carries no institution branding unless you ask for it: the logo is
off by default and the default rules are generic.

## Examples

``` r
if (FALSE) { # \dontrun{
# A plain cover with no logo
build_cover_page(
  "cover.pdf",
  title = "Diving Deeper into Data Exploration",
  unit_code = "ETC5521",
  semester = "Semester Two 2026",
  exam_type = "Mid-semester exam",
  duration = "1 hour 30 minutes",
  questions = 11,
  marks = 25
)

# The same cover with the Monash logo and Monash rules
build_cover_page(
  "monash-cover.pdf",
  title = "Diving Deeper into Data Exploration",
  unit_code = "ETC5521",
  faculty = "Faculty of Business & Economics",
  logo = TRUE,
  rules = cover_rules("monash"),
  id_prompt = "Write your Monash ID here:"
)
} # }
```
