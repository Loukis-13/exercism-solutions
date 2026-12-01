.strings as $strings
| [range($strings | length - 1)]
| map("For want of a \($strings[.]) the \($strings[. + 1]) was lost.")
| . + if $strings != [] then ["And all for the want of a \($strings[0])."] end
