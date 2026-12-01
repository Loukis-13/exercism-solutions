.inputBase as $inputBase
| .outputBase as $outputBase
| if $inputBase < 2 then "input base must be >= 2" | halt_error end
| if $outputBase < 2 then "output base must be >= 2" | halt_error end
| if .digits | any(. < 0 or . >= $inputBase) then "all digits must satisfy 0 <= d < input base" | halt_error end
| .digits
| reverse
| to_entries
| map(.value * pow($inputBase; .key))
| add
| [while(. > 0; . / $outputBase | floor) // 0]
| map(. % $outputBase)
| reverse
