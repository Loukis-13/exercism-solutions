class Lasagna
  EXPECTED_MINUTES_IN_OVEN = 40
  TIME_TO_PREPARE_ONE_LAYER = 2
  
  def remaining_minutes_in_oven(actual_minutes_in_oven)
    EXPECTED_MINUTES_IN_OVEN - actual_minutes_in_oven
  end

  def preparation_time_in_minutes(layers)
    layers * TIME_TO_PREPARE_ONE_LAYER
  end

  def total_time_in_minutes(number_of_layers:, actual_minutes_in_oven:)
    actual_minutes_in_oven + number_of_layers * TIME_TO_PREPARE_ONE_LAYER
  end
end
