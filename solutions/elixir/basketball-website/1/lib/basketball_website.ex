defmodule BasketballWebsite do
  def extract_from_path(data, path) do
    path
    |> String.split(".")
    |> Enum.reduce(data, fn x, map -> map && Map.get(map, x) end)
  end

  def get_in_path(data, path) do
    get_in(data, String.split(path, "."))
  end
end
