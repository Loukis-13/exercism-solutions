-module(diamond).

-export([rows/1]).

rows("A") ->
    ["A"];
rows([Letter]) ->
    Size = Letter * 2 - 129,
    FirstRow = diamond_row(Size, Size-2, Letter),
    do_loop(Size, Size-4, Letter-1, [FirstRow]).

center_string(String, Size) ->
    lists:flatten(io_lib:format("~ts", [string:pad(String, Size, both)])).

diamond_row(Size, Pad, Letter) ->
    Center = io_lib:format("~c~ts~c", [Letter, string:copies(" ", Pad), Letter]),
    center_string(Center, Size).

do_loop(Size, _Pad, $A, Diamond) ->
    Row = center_string("A", Size),
    [Row | Diamond ++ [Row]];
do_loop(Size, Pad, Letter, Diamond) ->
    Row = diamond_row(Size, Pad, Letter),
    do_loop(Size, Pad - 2, Letter-1, [Row | Diamond ++ [Row]]).
