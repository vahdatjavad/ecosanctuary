#show: doc => exam-cover(
$if(title)$
  title: [$title$],
$endif$
$if(unit-code)$
  unit-code: [$unit-code$],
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
  questions: [$questions$],
$endif$
$if(marks)$
  marks: [$marks$],
$endif$
$if(solution)$
  solution: true,
$endif$
$if(logo-file)$
  logo: "$logo-file$",
$endif$
$if(mainfont)$
  font: "$mainfont$",
$endif$
$if(rules)$
  rules: ($for(rules)$[$rules$], $endfor$),
$endif$
$if(id-prompt)$
  id-prompt: [$id-prompt$],
$endif$
  doc,
)
