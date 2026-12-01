.number as $number
| $number
| tostring / ""
| length as $len
| map(pow(tonumber; $len))
| add == $number