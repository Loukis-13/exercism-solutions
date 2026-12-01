defmodule RomanNumerals do
  @roman %{1000 => "M", 900 => "CM", 500 => "D", 400 => "CD",
           100 => "C", 90 => "XC", 50 => "L", 40 => "XL",
           10 => "X", 9 => "IX", 5 => "V", 4 => "IV", 1 => "I"}

  @doc """
  Convert the number to a roman number.
  """
  @spec numeral(pos_integer) :: String.t()
  def numeral(number) do
    n = Enum.find(Map.keys(@roman) |> Enum.reverse(), &(&1 <= number)) 
    number = number - n

    @roman[n] <> if number > 0, do: numeral(number), else: ""
  end
end
