defmodule Bob do
  @spec hey(String.t()) :: String.t()
  def hey(input) do
    cond do
      String.match?(input, ~r/^[^a-z]+[A-Z][^a-z?]+\?$/) -> "Calm down, I know what I'm doing!"
      String.match?(input, ~r/.+\?\s*$/) -> "Sure."
      String.match?(input, ~r/\p{Lu}/) and String.upcase(input) == input -> "Whoa, chill out!"
      String.match?(input, ~r/^\s*$/) -> "Fine. Be that way!"
      true -> "Whatever."
    end
  end
end
