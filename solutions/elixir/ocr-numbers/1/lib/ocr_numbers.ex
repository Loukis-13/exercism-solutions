defmodule OcrNumbers do
  @doc """
  Given a 3 x 4 grid of pipes, underscores, and spaces, determine which number is represented, or
  whether it is garbled.
  """
  @spec convert([String.t()]) :: {:ok, String.t()} | {:error, String.t()}
  def convert(input) when rem(length(input), 4) != 0 do
    {:error, "invalid line count"}
  end
  def convert(input) when length(input) > 4 do
    input
    |> Enum.chunk_every(4)
    |> Enum.map(&convert/1)
    |> Enum.map(fn {:ok, num} -> num end)
    |> Enum.join(",")
    |> then(&({:ok, &1}))
  end
  def convert(input) do
    input
    |> Enum.map(&String.to_charlist/1)
    |> Enum.zip()
    |> Enum.map(&Tuple.to_list/1)
    |> Enum.chunk_every(3)
    |> do_convert([])
  end

  defp do_convert([], acc), do: {:ok, acc |> Enum.reverse() |> Enum.join()}
  defp do_convert([ head | tail ], acc) do
    case ocr_number(head) do
      {:error, err} -> {:error, err}
      x -> do_convert(tail, [x | acc])
    end
  end

  defp ocr_number([~c" || ", ~c"_ _ ", ~c" || "]), do: "0"
  defp ocr_number([~c"    ", ~c"    ", ~c" || "]), do: "1"
  defp ocr_number([~c"  | ", ~c"___ ", ~c" |  "]), do: "2"
  defp ocr_number([~c"    ", ~c"___ ", ~c" || "]), do: "3"
  defp ocr_number([~c" |  ", ~c" _  ", ~c" || "]), do: "4"
  defp ocr_number([~c" |  ", ~c"___ ", ~c"  | "]), do: "5"
  defp ocr_number([~c" || ", ~c"___ ", ~c"  | "]), do: "6"
  defp ocr_number([~c"    ", ~c"_   ", ~c" || "]), do: "7"
  defp ocr_number([~c" || ", ~c"___ ", ~c" || "]), do: "8"
  defp ocr_number([~c" |  ", ~c"___ ", ~c" || "]), do: "9"
  defp ocr_number([[_,_,_,_], [_,_,_,_], [_,_,_,_]]), do: "?"
  defp ocr_number(_), do: {:error, "invalid column count"}
end
