-module(bob).

-export([response/1]).


response(String) ->
    Trimmed = string:trim(String),
    IsQuestion = lists:suffix("?", Trimmed),
    IsAlpha = string:uppercase(Trimmed) /= string:lowercase(Trimmed),
    IsUppercase = string:uppercase(Trimmed) == Trimmed,
    IsBlank = Trimmed == "",
    if
        IsBlank -> "Fine. Be that way!";
        IsAlpha and IsQuestion and IsUppercase -> "Calm down, I know what I'm doing!";
        IsAlpha and IsUppercase -> "Whoa, chill out!";
        IsQuestion -> "Sure.";
        true -> "Whatever."
    end.
