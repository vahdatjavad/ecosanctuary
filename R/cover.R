#' Build an exam cover page
#'
#' Renders a one-page exam cover as a PDF with Quarto's Typst engine. Pass the
#' result to [build_quiz()] as `cover_file` (with `cover_page = "PDF"`) to put
#' it in front of the student and teacher PDFs.
#'
#' Every text field is optional; fields left as `NULL` are not printed. The
#' cover carries no institution branding unless you ask for it: the logo is off
#' by default and the default rules are generic.
#'
#' @param output_file Path of the PDF to write.
#' @param title Title of the paper.
#' @param unit_code,semester,exam_type,faculty,duration Optional text fields,
#'   such as `"ETC5521"`, `"Semester Two 2026"`, `"Mid-semester exam"`,
#'   `"Faculty of Business & Economics"` and `"1 hour 30 minutes"`.
#' @param questions,marks Optional number of questions and total marks. The
#'   sentence "There are ... questions and a total of ... marks" is printed
#'   only when both are supplied. The `nrow()` and `sum(marks)` of the value
#'   returned by `build_quiz(..., render = FALSE)` give these numbers.
#' @param solution If `TRUE`, adds "SOLUTION" under the exam type, for a
#'   teacher copy.
#' @param logo `FALSE` (the default) for no logo; `TRUE` for the Monash
#'   University logo shipped with the package; or the path to your own PNG,
#'   JPEG, GIF or SVG image.
#' @param rules Character vector of exam rules, one paragraph each (Markdown
#'   is allowed). Defaults to generic rules from [cover_rules()]. Use
#'   `cover_rules("monash")` for the Monash University wording, or `NULL` to
#'   leave the rules section out.
#' @param id_prompt Text printed above the space for the student's ID, or
#'   `NULL` to leave it out.
#' @param font Main font. If it is not installed, Arial, Helvetica or
#'   Liberation Sans is used.
#' @param overwrite Whether to replace an existing `output_file`.
#'
#' @return Invisibly, the normalised path of `output_file`.
#' @export
#'
#' @examples
#' \dontrun{
#' # A plain cover with no logo
#' build_cover_page(
#'   "cover.pdf",
#'   title = "Diving Deeper into Data Exploration",
#'   unit_code = "ETC5521",
#'   semester = "Semester Two 2026",
#'   exam_type = "Mid-semester exam",
#'   duration = "1 hour 30 minutes",
#'   questions = 11,
#'   marks = 25
#' )
#'
#' # The same cover with the Monash logo and Monash rules
#' build_cover_page(
#'   "monash-cover.pdf",
#'   title = "Diving Deeper into Data Exploration",
#'   unit_code = "ETC5521",
#'   faculty = "Faculty of Business & Economics",
#'   logo = TRUE,
#'   rules = cover_rules("monash"),
#'   id_prompt = "Write your Monash ID here:"
#' )
#' }
build_cover_page <- function(output_file, title = NULL, unit_code = NULL,
                             semester = NULL, exam_type = NULL,
                             faculty = NULL, duration = NULL,
                             questions = NULL, marks = NULL,
                             solution = FALSE, logo = FALSE,
                             rules = cover_rules(),
                             id_prompt = "Write your student ID here:",
                             font = "Fira Sans", overwrite = FALSE) {
  .check_scalar_string(output_file, "output_file")
  .check_flag(overwrite, "overwrite")
  if (file.exists(output_file) && !overwrite) {
    .quiz_abort(
      "`output_file` already exists: ", output_file,
      ". Use `overwrite = TRUE` to replace it."
    )
  }
  if (!requireNamespace("quarto", quietly = TRUE)) {
    .quiz_abort("Install the quarto package to build a cover page.")
  }

  build_dir <- tempfile("ecosanctuary-cover-")
  dir.create(build_dir)
  on.exit(unlink(build_dir, recursive = TRUE), add = TRUE)
  qmd <- .cover_write_source(
    build_dir,
    title = title, unit_code = unit_code, semester = semester,
    exam_type = exam_type, faculty = faculty, duration = duration,
    questions = questions, marks = marks, solution = solution, logo = logo,
    rules = rules, id_prompt = id_prompt, font = font
  )

  quarto::quarto_render(qmd, output_format = "typst", quiet = TRUE)
  rendered <- file.path(build_dir, "cover.pdf")
  if (!file.exists(rendered)) {
    .quiz_abort("Quarto did not produce a cover PDF.")
  }
  out_dir <- dirname(output_file)
  if (!dir.exists(out_dir)) {
    dir.create(out_dir, recursive = TRUE)
  }
  if (!file.copy(rendered, output_file, overwrite = TRUE)) {
    .quiz_abort("Could not write the cover PDF to ", output_file)
  }
  invisible(normalizePath(output_file, winslash = "/", mustWork = TRUE))
}

#' Exam rules for a cover page
#'
#' Ready-made rule sets for the `rules` argument of [build_cover_page()].
#'
#' @param style `"generic"` for institution-neutral rules, or `"monash"` for
#'   the Monash University wording.
#'
#' @return A character vector, one rule per element.
#' @export
#'
#' @examples
#' cover_rules()
#' cover_rules("monash")
cover_rules <- function(style = c("generic", "monash")) {
  style <- match.arg(style)
  switch(
    style,
    generic = c(
      "Write all answers on the exam script, in pen or pencil. All other devices must be out of reach.",
      "Follow any instructions given to you by exam staff.",
      "Complete this assessment honestly and on your own. Do not contact, or attempt to contact, anyone else during the exam.",
      "Failing to follow these instructions, or cheating or attempting to cheat, may be treated as academic misconduct."
    ),
    monash = c(
      "This is a closed book exam, however you may bring one one-sided page of notes equivalent to 12 point font.",
      "All answers are to be written on the exam script, in pen or pencil. All other devices need to be out of reach.",
      "You must comply with any instructions given to you by Monash exam staff.",
      "As a student, and under Monash University's Student Academic Integrity procedure, you must undertake all your assessments with honesty and integrity. You must not allow anyone else to do work for you and you must not do any work for others. You must not contact, or attempt to contact, another person in an attempt to gain unfair advantage during your assessment. Assessors may take reasonable steps to check that your work displays the expected standards of academic integrity.",
      "Failure to comply with the above instructions, or attempting to cheat or cheating in an assessment may constitute a breach of instructions under regulation 23 of the Monash University (Academic Board) Regulations or may constitute an act of academic misconduct under Part 7 of the Monash University (Council) Regulations."
    )
  )
}

.check_optional_string <- function(x, name) {
  if (!is.null(x)) {
    .check_scalar_string(x, name)
  }
  invisible(x)
}

.check_optional_count <- function(x, name) {
  if (!is.null(x) && (!is.numeric(x) || length(x) != 1L || is.na(x) ||
                      x < 0 || x != round(x))) {
    .quiz_abort("`", name, "` must be one non-negative whole number.")
  }
  invisible(x)
}

# Resolve `logo` to an image path, or NULL for no logo.
.cover_logo_path <- function(logo) {
  if (is.null(logo) || isFALSE(logo)) {
    return(NULL)
  }
  if (isTRUE(logo)) {
    return(system.file(
      "cover", "monash-logo.png", package = "ecosanctuary", mustWork = TRUE
    ))
  }
  if (!is.character(logo) || length(logo) != 1L || is.na(logo) ||
      !nzchar(logo)) {
    .quiz_abort("`logo` must be `TRUE`, `FALSE`, or the path to an image.")
  }
  if (!file.exists(logo)) {
    .quiz_abort("Logo file does not exist: ", logo)
  }
  if (!tolower(tools::file_ext(logo)) %in% c("png", "jpg", "jpeg", "gif", "svg")) {
    .quiz_abort("`logo` must be a PNG, JPEG, GIF or SVG image.")
  }
  normalizePath(logo, winslash = "/", mustWork = TRUE)
}

# Write the cover's Quarto source and template files into `dir`.
.cover_write_source <- function(dir, title, unit_code, semester, exam_type,
                                faculty, duration, questions, marks,
                                solution, logo, rules, id_prompt, font) {
  .check_optional_string(title, "title")
  .check_optional_string(unit_code, "unit_code")
  .check_optional_string(semester, "semester")
  .check_optional_string(exam_type, "exam_type")
  .check_optional_string(faculty, "faculty")
  .check_optional_string(duration, "duration")
  .check_optional_string(id_prompt, "id_prompt")
  .check_scalar_string(font, "font")
  .check_optional_count(questions, "questions")
  .check_optional_count(marks, "marks")
  .check_flag(solution, "solution")
  if (!is.null(rules) &&
      (!is.character(rules) || anyNA(rules) || !all(nzchar(rules)))) {
    .quiz_abort("`rules` must be `NULL` or a character vector of non-empty rules.")
  }
  logo_path <- .cover_logo_path(logo)

  template_dir <- system.file("cover", package = "ecosanctuary", mustWork = TRUE)
  partials <- c("typst-template.typ", "typst-show.typ")
  file.copy(file.path(template_dir, partials), dir, overwrite = TRUE)

  meta <- list(
    title = title,
    `unit-code` = unit_code,
    semester = semester,
    `exam-type` = exam_type,
    faculty = faculty,
    duration = duration,
    questions = if (!is.null(questions)) as.integer(questions),
    marks = if (!is.null(marks)) as.integer(marks),
    solution = if (isTRUE(solution)) TRUE,
    mainfont = font,
    rules = if (length(rules)) as.list(rules),
    `id-prompt` = id_prompt
  )
  if (!is.null(logo_path)) {
    logo_name <- paste0("cover-logo.", tolower(tools::file_ext(logo_path)))
    file.copy(logo_path, file.path(dir, logo_name), overwrite = TRUE)
    meta$`logo-file` <- logo_name
  }
  meta <- meta[!vapply(meta, is.null, logical(1))]
  meta$format <- list(typst = list(
    `keep-typ` = FALSE,
    `template-partials` = as.list(partials)
  ))

  qmd <- file.path(dir, "cover.qmd")
  writeLines(
    c("---", sub("\n$", "", .cover_yaml(meta)), "---", ""),
    qmd,
    useBytes = TRUE
  )
  qmd
}

# Quarto reads YAML 1.2, so logicals must be written as true/false.
.cover_yaml <- function(x) {
  yaml::as.yaml(x, handlers = list(logical = function(v) {
    out <- ifelse(v, "true", "false")
    class(out) <- "verbatim"
    out
  }))
}
