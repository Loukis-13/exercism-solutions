-module(anagram).

-export([find_anagrams/2]).


find_anagrams(Subject, Candidates) ->
    Lower = string:lowercase(Subject),
    Sort = lists:sort(Lower),
    lists:filter(fun (X) ->
                     L = string:lowercase(X),
                     (L /= Lower) and (lists:sort(L) == Sort)
                 end,
                 Candidates).
