defmodule Strain do
  @doc """
  Given a `list` of items and a function `fun`, return the list of items where
  `fun` returns true.

  Do not use `Enum.filter`.
  """
  @spec keep(list :: list(any), fun :: (any -> boolean)) :: list(any)
  def keep([], _), do: []
  def keep([first | rest], fun) do
    if fun.(first) do
      [first | keep(rest, fun)]
    else
      keep(rest, fun)
    end
  end

  @doc """
  Given a `list` of items and a function `fun`, return the list of items where
  `fun` returns false.

  Do not use `Enum.reject`.
  """
  @spec discard(list :: list(any), fun :: (any -> boolean)) :: list(any)
  def discard([], _), do: []
  def discard([first | rest], fun) do
    if not fun.(first) do
      [first | discard(rest, fun)]
    else
      discard(rest, fun)
    end
  end
end
