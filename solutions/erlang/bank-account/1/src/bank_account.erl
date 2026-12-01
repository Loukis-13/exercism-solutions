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
open({call, From}, {withdraw, Amount}, Data) ->
    {NewBalace, Withdraw} = if
        Amount < 0 -> {Data, 0};
        Amount > Data -> {0, Data};
        true -> {Data - Amount, Amount}
    end,
    {keep_state, NewBalace, [{reply, From, Withdraw}]};
open({call, From}, {charge, Amount}, Data) ->
    {NewBalace, Withdraw} = if
        Amount < 0 -> {Data, 0};
        Amount > Data -> {Data, 0};
        true -> {Data - Amount, Amount}
    end,
    {keep_state, NewBalace, [{reply, From, Withdraw}]};
open({call, From}, close, Data) ->
    {next_state, closed, 0, [{reply, From, Data}]};
open(EventType, EventContent, Data) ->
    handle_event(EventType, EventContent, Data).

closed({call, From}, _, Data) ->
    {keep_state, Data, [{reply, From, {error, account_closed}}]}.

%% Handle events common to all states
handle_event(_, _, Data) ->
    {keep_state, Data}.
