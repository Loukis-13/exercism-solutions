defmodule Frequency do
  @doc """
  Count letter frequency in parallel.

  Returns a map of characters to frequencies.

  The number of worker processes to use can be set with 'workers'.
  """
  @spec frequency([String.t()], pos_integer) :: map
  def frequency(texts, _workers) do
    Enum.map(texts, &(&1 |> String.replace(~r/[^\p{L}]/u, "") |> String.downcase() |> String.graphemes() |> Enum.frequencies())) 
    |> Enum.reduce(%{}, fn x, acc -> Map.merge(x, acc, fn _k, v1, v2 -> v1 + v2 end) end)
  end
end
