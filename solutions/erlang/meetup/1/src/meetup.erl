-module(meetup).

-export([meetup/4]).

int_to_weekday(1) -> monday;
int_to_weekday(2) -> tuesday;
int_to_weekday(3) -> wednesday;
int_to_weekday(4) -> thursday;
int_to_weekday(5) -> friday;
int_to_weekday(6) -> saturday;
int_to_weekday(7) -> sunday.

start_day(Week) ->
    maps:get(Week,
            #{first => 1, second => 8, third => 15, fourth => 22, fifth => 29, teenth => 13}).

meetup(Year, Month, DayOfWeek, last) ->
    Days = calendar:date_to_gregorian_days(Year, (Month rem 12) + 1, 1),
    Date = calendar:gregorian_days_to_date(Days - 7),
    Day = element(3, Date),
    iter_days(Year, Month, Day, DayOfWeek);
meetup(Year, Month, DayOfWeek, Week) ->
    Day = start_day(Week),
    iter_days(Year, Month, Day, DayOfWeek).

iter_days(Year, Month, Day, DayOfWeek) ->
    WeekDay = calendar:day_of_the_week(Year, Month, Day),
    case int_to_weekday(WeekDay) =:= DayOfWeek of
        true -> {Year, Month, Day};
        false -> iter_days(Year, Month, Day + 1, DayOfWeek)
    end.
