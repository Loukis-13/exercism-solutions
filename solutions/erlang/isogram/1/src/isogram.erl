-module(isogram).

-export([is_isogram/1]).

is_isogram(Phrase) -> do_is_isogram(string:lowercase(Phrase)).

do_is_isogram([First | Rest]) when First >= $a, First =< $z ->
    case lists:member(First, Rest) of
        true -> false;
        false -> is_isogram(Rest)
    end;

do_is_isogram([_ | Rest]) ->
    is_isogram(Rest);

do_is_isogram([]) -> true.
