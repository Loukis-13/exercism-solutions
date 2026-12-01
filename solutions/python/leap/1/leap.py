def leap_year(year):
    return not year % (400 if year % 100 == 0 else 4)
