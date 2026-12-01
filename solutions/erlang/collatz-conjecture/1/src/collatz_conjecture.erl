-module(collatz_conjecture).

-export([steps/1]).


steps(N) when N < 1 -> error(badarg);
steps(N) -> do_steps(N, 0).

do_steps(1, Steps) -> Steps;
do_steps(N, Steps) when N rem 2 == 0 ->
    do_steps(N div 2, Steps + 1);
do_steps(N, Steps) ->
    do_steps(N * 3 + 1, Steps + 1).
