defmodule LogParser do
  def valid_line?(line) do
    line =~ ~r/^\[(DEBUG|INFO|WARNING|ERROR)\]/
  end

  def split_line(line) do
    Regex.split(~r/<[~*=-]*?>/, line)
  end

  def remove_artifacts(line) do
    Regex.replace(~r/end\-of\-line\d+/i, line, "")
  end

  def tag_with_user_name(line) do
    user = Regex.run(~r/User\s+(\S+)/u, line)
    (if user, do: "[USER] #{user |> Enum.at(1)} ", else: "") <> line
  end
end
