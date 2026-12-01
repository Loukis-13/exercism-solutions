-module(bank_account).
-behaviour(gen_statem).

-export([balance/1, charge/2, close/1, create/0, deposit/2, withdraw/2]).
-export([terminate/3,code_change/4,init/1,callback_mode/0]).
-export([open/3, closed/3]).


create() ->
  {ok, Pid} = gen_statem:start(?MODULE, [], []),
  Pid.

close(Pid) ->
  gen_statem:call(Pid, close).

balance(Pid) ->
  gen_statem:call(Pid, balance).

charge(Pid, Amount) ->
  gen_statem:call(Pid, {charge, Amount}).

deposit(Pid, Amount) ->
  gen_statem:call(Pid, {deposit, Amount}).

withdraw(Pid, Amount) ->
  gen_statem:call(Pid, {withdraw, Amount}).


%% Mandatory callback functions
terminate(_Reason, _State, _Data) ->
    void.
code_change(_Vsn, State, Data, _Extra) ->
    {ok, State, Data}.
init([]) ->
    State = open, Data = 0,
    {ok, State, Data}.
callback_mode() -> state_functions.


%%% state callback(s)
open({call, From}, balance, Data) ->
    {keep_state, Data, [{reply, From, Data}]};

open({call, From}, {deposit, Amount}, Data) when Amount > 0 ->
    {keep_state, Data + Amount, [{reply, From, ok}]};
open({call, From}, {deposit, Amount}, Data) ->
    {keep_state, Data, [{reply, From, {fail, "Amount must be positive"}}]};

open({call, From}, {withdraw, Amount}, Data) when Amount < 0 ->
    {keep_state, Data, [{reply, From, 0}]};
open({call, From}, {withdraw, Amount}, Data) when Amount > Data ->
    {keep_state, 0, [{reply, From, Data}]};
open({call, From}, {withdraw, Amount}, Data) ->
    {keep_state, Data - Amount, [{reply, From, Amount}]};

open({call, From}, {charge, Amount}, Data) when Amount < 0; Amount > Data ->
    {keep_state, Data, [{reply, From, 0}]};
open({call, From}, {charge, Amount}, Data) ->
    {keep_state, Data - Amount, [{reply, From, Amount}]};

open({call, From}, close, Data) ->
    {next_state, closed, 0, [{reply, From, Data}]}.


closed({call, From}, _, Data) ->
    {keep_state, Data, [{reply, From, {error, account_closed}}]}.
