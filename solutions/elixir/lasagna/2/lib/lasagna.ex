defmodule Lasagna do
  def expected_minutes_in_oven, do: 40

  def remaining_minutes_in_oven(passed_minutes), do: expected_minutes_in_oven() - passed_minutes

  def preparation_time_in_minutes(layers), do: layers * 2

  def total_time_in_minutes(layers, passed_minutes), do: passed_minutes + preparation_time_in_minutes(layers)

  def alarm, do: "Ding!"
end
