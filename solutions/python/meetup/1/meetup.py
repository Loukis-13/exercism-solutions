import datetime

# subclassing the built-in ValueError to create MeetupDayException
class MeetupDayException(ValueError):
    """Exception raised when the Meetup weekday and count do not result in a valid date.

    message: explanation of the error.

    """

OFFSET = {"first": 1, "second": 8, "third": 15, "fourth": 22, "fifth": 29, "teenth": 13}

def meetup(year, month, week, day_of_week):
    offset = OFFSET.get(
        week,
        (datetime.date(year, month%12+1, 1) - datetime.timedelta(days=7)).day
    )

    for day in range(offset, offset+7):
        try:
            date = datetime.date(year, month, day)
            if date.strftime("%A") == day_of_week:
                return date
        except:
            break
    
    raise MeetupDayException("That day does not exist.")
