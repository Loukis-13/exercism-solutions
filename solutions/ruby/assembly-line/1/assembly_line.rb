class AssemblyLine
  CARS_PER_HOUR = 221
  
  def initialize(speed)
    @speed = speed

    @success_rate = case @speed
      when 1..4
        1
      when 5..8
        0.9
      when 9
        0.8
      when 10
        0.77
    end
  end

  def production_rate_per_hour
    CARS_PER_HOUR * @speed * @success_rate
  end

  def working_items_per_minute
    Integer(production_rate_per_hour / 60)
  end
end
