#show: doc => monash-exam(
$if(title)$
  title: [$title$],
$endif$
$if(unit-codes)$
  unit-codes: [$unit-codes$],
$endif$
$if(semester)$
  semester: [$semester$],
$endif$
$if(exam-type)$
  exam-type: [$exam-type$],
$endif$
$if(faculty)$
  faculty: [$faculty$],
$endif$
$if(duration)$
  duration: [$duration$],
$endif$
$if(questions)$
  questions: $questions$,
$endif$
$if(marks)$
  marks: $marks$,
$endif$
$if(solution)$
  solution: $solution$,
$endif$
$if(logo-file)$
  logo: "$logo-file$",
$endif$
$if(mainfont)$
  font: "$mainfont$",
$endif$
  doc,
)