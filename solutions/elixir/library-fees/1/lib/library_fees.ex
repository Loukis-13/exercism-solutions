defmodule LibraryFees do
  def datetime_from_string(string) do
    NaiveDateTime.from_iso8601!(string)
  end

  def before_noon?(datetime) do
    datetime.hour < 12
  end

  def return_date(checkout_datetime) do
    NaiveDateTime.to_date(checkout_datetime)
    |> Date.add(if before_noon?(checkout_datetime), do: 28, else: 29)
  end

  def days_late(planned_return_date, actual_return_datetime) do
    x = Date.diff(actual_return_datetime, planned_return_date)
    if x > 0, do: x, else: 0
  end

  def monday?(datetime) do
    Date.day_of_week(datetime) == 1
  end

  def calculate_late_fee(checkout, return, rate) do
    checkout = datetime_from_string(checkout)
    return = datetime_from_string(return)

    return_date(checkout)
    |> days_late(return)
    |> Kernel.*(if monday?(return), do: rate*0.5, else: rate)
    |> trunc
  end
end
