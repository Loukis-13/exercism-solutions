-module(accumulate).
-export([accumulate/2]).

%%
%% given a fun and a list, apply fun to each list item replacing list item with fun's return value.
%%
-spec accumulate(fun((A) -> B), list(A)) -> list(B).
accumulate(Fn, List) -> do_accumulate(Fn, List, []).

do_accumulate(Fn, [First | Rest], List) ->
    do_accumulate(Fn, Rest, [Fn(First) | List]);
do_accumulate(_Fn, [], List) ->
    lists:reverse(List).
