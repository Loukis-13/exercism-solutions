defmodule Darts do
  @type position :: {number, number}

  @doc """
  Calculate the score of a single dart hitting a target
  """
  @spec score(position) :: integer
  def score({x, y}) do
    v = x*x + y*y
    cond do
      v > 100 -> 0
      v > 25  -> 1
      v > 1   -> 5
      :else   -> 10
    end
  end
end
