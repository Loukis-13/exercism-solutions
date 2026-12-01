defmodule Username do
  def sanitize(username) do
    # ä becomes ae
    # ö becomes oe
    # ü becomes ue
    # ß becomes ss

    username
    |> Enum.filter(&(&1 in ?a..?z or &1 in [?_, ?ä, ?ö, ?ü, ?ß]))
    |> Enum.map(
      &(case &1 do
        c when c == ?ä -> ~c"ae"
        c when c == ?ö -> ~c"oe"
        c when c == ?ü -> ~c"ue"
        c when c == ?ß -> ~c"ss"
        c -> c
      end))
    |> List.to_charlist()
  end
end
