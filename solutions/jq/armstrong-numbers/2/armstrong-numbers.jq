.number == (.number
| tostring / ""
| length as $len
| map(pow(tonumber; $len))
| add)