defmodule BinarySearch do
  @doc """
    Searches for a key in the tuple using the binary search algorithm.
    It returns :not_found if the key is not in the tuple.
    Otherwise returns {:ok, index}.

    ## Examples

      iex> BinarySearch.search({}, 2)
      :not_found

      iex> BinarySearch.search({1, 3, 5}, 2)
      :not_found

      iex> BinarySearch.search({1, 3, 5}, 5)
      {:ok, 2}

  """

  @spec search(tuple, integer) :: {:ok, integer} | :not_found
  def search(numbers, key) do
    binary_search(0, tuple_size(numbers)-1, numbers, key)
  end

  defp binary_search(head, tail, numbers, key) when head <= tail do
    i = div(head + tail, 2)
    x = elem(numbers, i)

    cond do
      x == key -> {:ok, i}
      x > key -> binary_search(head, i-1, numbers, key)
      x < key -> binary_search(i+1, tail, numbers, key)
    end
  end
  defp binary_search(_, _, _, _), do: :not_found
end
