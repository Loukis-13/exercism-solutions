defmodule KitchenCalculator do
  def get_volume({_, volume}) do
    volume
  end

  defp table(unit) do
    case unit do
      :milliliter  -> 1
      :cup         -> 240
      :fluid_ounce -> 30
      :teaspoon    -> 5
      :tablespoon  -> 15
    end
  end

  def to_milliliter({unit, volume}) do
    {:milliliter, volume * table(unit)}
  end

  def from_milliliter({_, volume}, unit) do
    {unit, volume / table(unit)}
  end

  def convert(volume_pair, unit) do
    from_milliliter(to_milliliter(volume_pair), unit)
  end
end
