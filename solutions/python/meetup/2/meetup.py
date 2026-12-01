from datetime import date, timedelta

class MeetupDayException(ValueError):
    pass

OFFSET = {"first": 1, "second": 8, "third": 15, "fourth": 22, "fifth": 29, "teenth": 13}

def meetup(year, month, week, day_of_week):
    offset = OFFSET.get(week, (date(year, month%12+1, 1) - timedelta(days=7)).day)

    for day in range(offset, offset+7):
        try:
            if (d := date(year, month, day)).strftime("%A") == day_of_week:
                return d
        except:
            break
    
    raise MeetupDayException("That day does not exist.")
