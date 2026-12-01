-module(all_your_base).
-export([rebase/3]).


rebase(_Digits, InputBase, _OutputBase) when InputBase < 2 ->
    {error, "input base must be >= 2"};
rebase(_Digits, _InputBase, OutputBase) when OutputBase < 2 ->
    {error, "output base must be >= 2"};
rebase(Digits, InputBase, OutputBase) ->
    case to_base_10(Digits, InputBase, 0) of
        {ok, Number} -> from_base_10(Number, OutputBase, []);
        {error, _} = Error -> Error
    end.

to_base_10([], _InputBase, Acc) ->
    {ok, Acc};
to_base_10([Head | _Tail], InputBase, _Acc) when Head >= InputBase; Head < 0 ->
    {error, "all digits must satisfy 0 <= d < input base"};
to_base_10([Head | Tail], InputBase, Acc) ->
    to_base_10(Tail, InputBase, Acc * InputBase + Head).

from_base_10(0, _OutputBase, []) ->
    {ok, [0]};
from_base_10(0, _OutputBase, Acc) ->
    {ok, Acc};
from_base_10(Number, OutputBase, Acc) ->
    from_base_10(Number div OutputBase, OutputBase, [Number rem OutputBase | Acc]).
