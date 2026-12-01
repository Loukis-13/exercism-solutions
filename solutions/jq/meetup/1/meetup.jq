def last_week(month; year):
  if month == 2 then
    year % 100 == 0 and year % 400 == 0 or year % 4 == 0
    | 22 + if . then 1 else 0 end
  elif month <= 7 and month % 2 == 1 or month % 2 == 0 then
    25
  else
    24
  end
;

.year as $year
| .month as $month
| .dayofweek as $dayofweek
| {
    first:1,
    second:8,
    third: 15,
    fourth: 22,
    teenth: 13,
    last: last_week(.month; .year)
  }[.week] as $r
| reduce range($r; $r+7) as $day ( 
  null;
  ("\($year)-\($month)-\($day)"
  | strptime("%Y-%m-%d")
  | if strftime("%A") == $dayofweek then
    strftime("%Y-%m-%d")
  else
    null
  end) // .
)