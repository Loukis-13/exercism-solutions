.moment
| if test("T") then
    strptime("%Y-%m-%dT%H:%M:%S")
  else
    strptime("%Y-%m-%d")
  end
| mktime
| . + 1000000000
| strftime("%Y-%m-%dT%H:%M:%S")