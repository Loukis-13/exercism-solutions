-module(grade_school).

-export([add/3, get/2, get/1, new/0]).


add(Name, Grade, School) ->
    case lists:any(fun({_, N}) -> N == Name end, School) of
        true -> School;
        false -> [{Grade, Name} | School]
    end.

get(Grade, School) -> [Name || {G, Name} <- School, G == Grade].

get(School) -> [Name || {_, Name} <- School].

new() -> [].
