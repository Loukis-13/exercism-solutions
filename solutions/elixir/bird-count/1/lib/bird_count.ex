defmodule BirdCount do
  def today(list) do
    List.first(list)
  end

  def increment_day_count(list) do
    if Enum.empty? list do
      [1]
    else
      List.update_at(list, 0, &(&1 + 1))
    end
  end

  def has_day_without_birds?(list) do
    if Enum.empty?(list) do
      false
    else
      List.first(list) == 0 || has_day_without_birds?(tl(list))
    end
  end

  def total(list) do
    if Enum.empty?(list) do
      0
    else
      hd(list) + total(tl(list))
    end
  end

  def busy_days(list) do
    if Enum.empty?(list) do
      0
    else
      (if hd(list) >= 5, do: 1, else: 0) + busy_days(tl(list))
    end
  end
end
