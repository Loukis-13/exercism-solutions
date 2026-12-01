defmodule TopSecret do
  def to_ast(string) do
    {:ok, ast} = Code.string_to_quoted(string)
    ast
  end

  def decode_secret_message_part(ast, acc) do
    {name, args} = case ast do
      {op, _, [{:when, _, [{name, _, args} | _]} | _]} when op in [:def, :defp] ->
        {name, args}
      {op, _, [{name, _, args} | _]} when op in [:def, :defp] ->
        {name, args}
      _ -> {nil, nil}
    end

    acc = case name do
      nil -> acc
      _ -> [String.slice(Atom.to_string(name), 0, Enum.count(args || [])) | acc]
    end
      
    { ast, acc }
  end

  defp decode_secret_message_({:__block__, _, ast}) do
    Enum.into(ast, [], &decode_secret_message_/1)
  end
  defp decode_secret_message_({:defmodule, _, [_, [do: ast]]}) do
    decode_secret_message_(ast)
  end
  defp decode_secret_message_(ast) do
    decode_secret_message_part(ast, []) |> elem(1)
  end
  def decode_secret_message(string) do
    to_ast(string)
    |> decode_secret_message_()
    |> Enum.join()
  end
end
