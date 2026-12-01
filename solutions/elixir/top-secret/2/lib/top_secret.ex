defmodule TopSecret do
  def to_ast(string) do
    Code.string_to_quoted!(string)
  end

  def decode_secret_message_part({op, _, body} = ast, acc) when op in [:def, :defp] do
    {name, args} = case body do
      [{:when, _, [{name, _, args} | _]} | _] ->
        {name, args}
      [{name, _, args} | _] ->
        {name, args}
    end
      
    { ast, [String.slice(Atom.to_string(name), 0, Enum.count(args || [])) | acc] }
  end
  def decode_secret_message_part(ast, acc) do
    { ast, acc }
  end

  def decode_secret_message(string) do
    to_ast(string)
    |> Macro.prewalk([], &decode_secret_message_part/2)
    |> elem(1)
    |> Enum.reverse()
    |> Enum.join()
  end
end
