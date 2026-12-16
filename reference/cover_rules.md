# Exam rules for a cover page

Ready-made rule sets for the `rules` argument of
[`build_cover_page()`](https://vahdatjavad.github.io/ecosanctuary/reference/build_cover_page.md).

## Usage

``` r
cover_rules(style = c("generic", "monash"))
```

## Arguments

- style:

  `"generic"` for institution-neutral rules, or `"monash"` for the
  Monash University wording.

## Value

A character vector, one rule per element.

## Examples

``` r
cover_rules()
#> [1] "Write all answers on the exam script, in pen or pencil. All other devices must be out of reach."                       
#> [2] "Follow any instructions given to you by exam staff."                                                                   
#> [3] "Complete this assessment honestly and on your own. Do not contact, or attempt to contact, anyone else during the exam."
#> [4] "Failing to follow these instructions, or cheating or attempting to cheat, may be treated as academic misconduct."      
cover_rules("monash")
#> [1] "This is a closed book exam, however you may bring one one-sided page of notes equivalent to 12 point font."                                                                                                                                                                                                                                                                                                                                                                                    
#> [2] "All answers are to be written on the exam script, in pen or pencil. All other devices need to be out of reach."                                                                                                                                                                                                                                                                                                                                                                                
#> [3] "You must comply with any instructions given to you by Monash exam staff."                                                                                                                                                                                                                                                                                                                                                                                                                      
#> [4] "As a student, and under Monash University's Student Academic Integrity procedure, you must undertake all your assessments with honesty and integrity. You must not allow anyone else to do work for you and you must not do any work for others. You must not contact, or attempt to contact, another person in an attempt to gain unfair advantage during your assessment. Assessors may take reasonable steps to check that your work displays the expected standards of academic integrity."
#> [5] "Failure to comply with the above instructions, or attempting to cheat or cheating in an assessment may constitute a breach of instructions under regulation 23 of the Monash University (Academic Board) Regulations or may constitute an act of academic misconduct under Part 7 of the Monash University (Council) Regulations."                                                                                                                                                             
```
