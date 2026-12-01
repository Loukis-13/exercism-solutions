-module(difference_of_squares).

-export([difference_of_squares/1, square_of_sum/1, sum_of_squares/1]).


difference_of_squares(Number) ->
    square_of_sum(Number) - sum_of_squares(Number).

square_of_sum(Number) ->
    Seq = lists:seq(1, Number),
    Sum = lists:sum(Seq),
    round(math:pow(Sum, 2)).

sum_of_squares(Number) ->
    Seq = lists:seq(1, Number),
    Map = lists:map(fun(X) -> math:pow(X, 2) end, Seq),
    round(lists:sum(Map)).
