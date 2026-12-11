defmodule PerfectNumbers do
  @doc """
  Determine the aliquot sum of the given `number`, by summing all the factors
  of `number`, aside from `number` itself.

  Based on this sum, classify the number as:

  :perfect if the aliquot sum is equal to `number`
  :abundant if the aliquot sum is greater than `number`
  :deficient if the aliquot sum is less than `number`
  """
  @spec classify(number :: integer) :: {:ok, atom} | {:error, String.t()}
  def classify(number) do
    sum = 1..max(div(number, 2), 1)
    |> Enum.filter(&Integer.mod(number, &1) == 0)
    |> Enum.sum()

    cond do
      number < 1 -> {:error, "Classification is only possible for natural numbers."}
      number == 1 -> {:ok, :deficient}
      sum == number -> {:ok, :perfect}
      sum > number -> {:ok, :abundant}
      sum < number -> {:ok, :deficient}
    end
  end
end
