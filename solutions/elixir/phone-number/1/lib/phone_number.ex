defmodule PhoneNumber do
  @doc """
  Remove formatting from a phone number if the given number is valid. Return an error otherwise.
  """
  @spec clean(String.t()) :: {:ok, String.t()} | {:error, String.t()}
  def clean(raw) do
    number = Regex.replace(~r/(^\+?1)|[^\d]/, raw, "")
    cond do
      raw =~ ~r/[a-zA-Z]/ -> {:error, "must contain digits only"}
      raw =~ ~r/[^a-zA-Z0-9+\-.\(\) ]/ -> {:error, "must contain digits only"}
      String.length(number) < 10 -> {:error, "must not be fewer than 10 digits"}
      String.length(number) > 11 -> {:error, "must not be greater than 11 digits"}
      String.length(number) == 11 and number =~ ~r/^[^1]/ -> {:error, "11 digits must start with 1"}
      number =~ ~r/^0/ -> {:error, "area code cannot start with zero"}
      number =~ ~r/^1/ -> {:error, "area code cannot start with one"}
      number =~ ~r/^...0/ -> {:error, "exchange code cannot start with zero"}
      number =~ ~r/^...1/ -> {:error, "exchange code cannot start with one"}
      true -> {:ok, number}
    end
  end
end
