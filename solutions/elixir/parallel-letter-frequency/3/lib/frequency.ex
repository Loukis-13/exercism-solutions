defmodule Frequency do
  @doc """
  Count letter frequency in parallel.

  Returns a map of characters to frequencies.

  The number of worker processes to use can be set with 'workers'.
  """
  @spec frequency([String.t()], pos_integer) :: map
  def frequency(texts, workers) do
    texts
    |> Task.async_stream(
      fn text ->
        text
        |> String.replace(~r/[^\p{L}]/u, "")
        |> String.downcase()
        |> String.graphemes()
        |> Enum.frequencies()
      end,
      max_concurrency: workers
    )
    |> Enum.reduce(%{}, fn {:ok, x}, acc -> Map.merge(x, acc, fn _k, v1, v2 -> v1 + v2 end) end)
  end
end
