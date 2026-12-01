defmodule BirdCount do
  def today(list) do
    if list == [] do
      nil
    else
      list |> hd
    end
  end

  def increment_day_count(list) do
    if list == [] do
      [1]
    else
      [head | tail] = list
      [head+1 | tail]
    end
  end

  def has_day_without_birds?(list) do
    if list == [] do
      false
    else
      hd(list) == 0 || has_day_without_birds?(tl(list))
    end
  end

  def total(list) do
    if list == [] do
      0
    else
      hd(list) + total(tl(list))
    end
  end

  def busy_days(list) do
    if list == [] do
      0
    else
      (if hd(list) >= 5, do: 1, else: 0) + busy_days(tl(list))
    end
  end
end
