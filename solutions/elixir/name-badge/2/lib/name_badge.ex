defmodule NameBadge do
  def print(id, name, department) do
    "#{id && "[#{id}] - "}#{name} - #{String.upcase(department || "owner")}"
  end
end
