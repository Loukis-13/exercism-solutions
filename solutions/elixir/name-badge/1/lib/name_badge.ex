defmodule NameBadge do
  def print(id, name, department) do
    (if id, do: "[#{id}] - ", else: "") <> "#{name} - #{String.upcase(department || "owner")}"
  end
end
