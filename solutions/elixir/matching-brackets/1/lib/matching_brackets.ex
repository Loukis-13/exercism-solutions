defmodule MatchingBrackets do
  @brackets %{
    ")" => "(",
    "]" => "[",
    "}" => "{"
  }
  
  @doc """
  Checks that all the brackets and braces in the string are matched correctly, and nested correctly
  """
  @spec check_brackets(String.t()) :: boolean
  def check_brackets(str) do
    str
    |> String.graphemes
    |> Enum.reduce_while(
      [],
      fn c, history ->
        cond do
          String.match?(c, ~r/[\(\[\{]/) ->
            {:cont, [c | history]}
          String.match?(c, ~r/[\)\]\}]/) ->
            if List.first(history) == @brackets[c] do
              {:cont, tl(history)}
            else
              {:halt, [false]}
            end
          true -> {:cont, history}
        end
      end
    )
    |> Enum.empty?
  end
end
