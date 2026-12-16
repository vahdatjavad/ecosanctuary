read_cover_meta <- function(dir) {
  lines <- readLines(file.path(dir, "cover.qmd"))
  yaml::yaml.load(paste(lines[2:(which(lines == "---")[2] - 1L)], collapse = "\n"))
}

write_cover <- function(...) {
  dir <- tempfile("cover-src-")
  dir.create(dir)
  args <- list(
    dir = dir, title = "Data Exploration", unit_code = NULL,
    semester = NULL, exam_type = NULL, faculty = NULL, duration = NULL,
    questions = NULL, marks = NULL, solution = FALSE, logo = FALSE,
    rules = cover_rules(), id_prompt = "Write your student ID here:",
    font = "Fira Sans"
  )
  extra <- list(...)
  # Assign one by one so that NULL values are kept rather than dropped.
  for (name in names(extra)) {
    args[name] <- list(extra[[name]])
  }
  do.call(.cover_write_source, args)
  dir
}

test_that("cover has no logo unless one is asked for", {
  dir <- write_cover()
  meta <- read_cover_meta(dir)
  expect_null(meta$`logo-file`)
  expect_false(any(grepl("^cover-logo", list.files(dir))))
  expect_true(all(
    c("typst-template.typ", "typst-show.typ") %in% list.files(dir)
  ))
  expect_identical(meta$format$typst$`keep-typ`, FALSE)
})

test_that("logo = TRUE uses the bundled Monash logo", {
  dir <- write_cover(logo = TRUE)
  expect_equal(read_cover_meta(dir)$`logo-file`, "cover-logo.png")
  expect_equal(
    unname(tools::md5sum(file.path(dir, "cover-logo.png"))),
    unname(tools::md5sum(system.file(
      "cover", "monash-logo.png", package = "ecosanctuary"
    )))
  )
})

test_that("logo can be a custom image and is validated", {
  img <- tempfile(fileext = ".svg")
  writeLines("<svg xmlns='http://www.w3.org/2000/svg'/>", img)
  dir <- write_cover(logo = img)
  expect_equal(read_cover_meta(dir)$`logo-file`, "cover-logo.svg")

  expect_error(write_cover(logo = "no-such-logo.png"), "does not exist")
  txt <- tempfile(fileext = ".txt")
  writeLines("x", txt)
  expect_error(write_cover(logo = txt), "PNG, JPEG, GIF or SVG")
  expect_error(write_cover(logo = 1), "`logo` must be")
})

test_that("cover metadata includes only supplied fields", {
  meta <- read_cover_meta(write_cover(
    unit_code = "ETC5521", questions = 11, marks = 25, solution = TRUE,
    rules = NULL, id_prompt = NULL
  ))
  expect_equal(meta$`unit-code`, "ETC5521")
  expect_equal(meta$questions, 11L)
  expect_equal(meta$marks, 25L)
  expect_true(meta$solution)
  expect_null(meta$rules)
  expect_null(meta$`id-prompt`)
  expect_null(meta$semester)

  meta <- read_cover_meta(write_cover())
  expect_null(meta$solution)
  expect_equal(meta$rules, cover_rules())
})

test_that("cover arguments are validated", {
  expect_error(write_cover(questions = -1), "non-negative whole number")
  expect_error(write_cover(marks = 2.5), "non-negative whole number")
  expect_error(write_cover(semester = 2026), "one non-empty character string")
  expect_error(write_cover(rules = c("ok", "")), "`rules` must be")
  expect_error(write_cover(solution = "yes"), "`solution` must be")
  out <- tempfile(fileext = ".pdf")
  writeLines("x", out)
  expect_error(build_cover_page(out, title = "x"), "already exists")
})

test_that("rule sets are available", {
  expect_true(length(cover_rules()) > 0)
  expect_false(any(grepl("Monash", cover_rules())))
  expect_true(any(grepl("Monash", cover_rules("monash"))))
  expect_error(cover_rules("other"))
})

test_that("cover page renders to a one-page PDF", {
  skip_on_cran()
  skip_if_not_installed("quarto")
  skip_if(is.null(quarto::quarto_path()), "Quarto is not installed")
  skip_if_not_installed("qpdf")
  out <- tempfile(fileext = ".pdf")
  build_cover_page(out, title = "Data Exploration", logo = TRUE, marks = 5,
                   questions = 2)
  expect_equal(qpdf::pdf_length(out), 1L)
})
