class DndCharacter
  attr_reader :strength, :dexterity, :constitution, :intelligence, :wisdom, :charisma, :hitpoints
  
  def self.modifier(n)
    (n - 10) / 2
  end

  private def dice_result
    4.times.map{ Random.rand(1..6) }.sort[1..].sum
  end

  def initialize
    @strength = dice_result
    @dexterity = dice_result
    @constitution = dice_result
    @intelligence = dice_result
    @wisdom = dice_result
    @charisma = dice_result
    @hitpoints = 10 + DndCharacter.modifier(@constitution)
  end
end
