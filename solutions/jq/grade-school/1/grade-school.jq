.property as $property
| .input.desiredGrade as $dg
| .input.students
| unique_by(.[0])
| if $property == "grade" then map(select(.[1] == $dg)) end
| sort_by(.[1], .[0])
| map(.[0])