defmodule AllYourBase do
  @doc """
  Given a number in input base, represented as a sequence of digits, converts it to output base,
  or returns an error tuple if either of the bases are less than 2
  """

  @spec convert(list, integer, integer) :: {:ok, list} | {:error, String.t()}
  def convert(digits, input_base, output_base) do
    cond do
      input_base < 2 ->
        {:error, "input base must be >= 2"}
      output_base < 2 ->
        {:error, "output base must be >= 2"}
      Enum.any?(digits, &(0 > &1 or &1 >= input_base)) ->
        {:error, "all digits must be >= 0 and < input base"}
      true ->
        {:ok, digits |> Integer.undigits(input_base) |> Integer.digits(output_base)}
    end
  end
end
