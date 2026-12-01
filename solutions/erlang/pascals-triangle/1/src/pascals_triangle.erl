-module(pascals_triangle).

-export([rows/1]).


rows(Count) -> lists:reverse(do_rows(Count)).

do_rows(0) -> [];
do_rows(1) -> [[1]];
do_rows(Count) ->
    [Middle | Top] = do_rows(Count - 1),
    Bottom = lists:zipwith(fun(X, Y) -> X+Y end, [0 | Middle], Middle ++ [0]),
    [Bottom | [Middle | Top]].
