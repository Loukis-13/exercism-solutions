defmodule RemoteControlCar do
  @enforce_keys [:nickname]
  defstruct [:nickname, battery_percentage: 100, distance_driven_in_meters: 0]

  def new(nickname \\ "none") do
    %RemoteControlCar{nickname: nickname}
  end

  def display_distance(%RemoteControlCar{distance_driven_in_meters: distance} = remote_car) do
    "#{distance} meters"
  end

  def display_battery(%RemoteControlCar{battery_percentage: battery_percentage} = remote_car) do
    if battery_percentage > 0 do
      "Battery at #{battery_percentage}%"
    else
      "Battery empty"
    end
  end

  def drive(%RemoteControlCar{battery_percentage: battery_percentage} = remote_car) do
    if battery_percentage > 0 do
      remote_car
      |> Map.update!(:battery_percentage, &(&1 - 1))
      |> Map.update!(:distance_driven_in_meters, &(&1 + 20))
    else
      remote_car
    end
  end
end
