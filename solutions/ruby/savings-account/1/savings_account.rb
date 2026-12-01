module SavingsAccount
  def self.interest_rate(balance)
    if balance >= 5000 then
      2.475
    elsif balance >= 1000 then
      1.621
    elsif balance >= 0 then
      0.5
    else
      3.213
    end
  end

  def self.annual_balance_update(balance)
    balance * (self.interest_rate(balance)/100 + 1)
  end

  def self.years_before_desired_balance(current_balance, desired_balance)
    years = 0
    
    while current_balance < desired_balance
      current_balance = self.annual_balance_update(current_balance)
      years += 1
    end

    years
  end
end
