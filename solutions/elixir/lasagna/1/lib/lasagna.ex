defmodule Lasagna do
  def expected_minutes_in_oven, do: 40

  def remaining_minutes_in_oven(passed_minutes), do: 40 - passed_minutes

  def preparation_time_in_minutes(layers), do: layers * 2

  def total_time_in_minutes(layers, passed_minutes), do: passed_minutes + layers * 2

  def alarm, do: "Ding!"
end
