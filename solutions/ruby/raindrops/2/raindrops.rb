=begin
Write your code for the 'Raindrops' exercise in this file. Make the tests in
`raindrops_test.rb` pass.

To get started with TDD, see the `README.md` file in your
`ruby/raindrops` directory.
=end
module Raindrops
  def self.convert(n)
    x = ""
    x += "Pling" if n % 3 == 0
    x += "Plang" if n % 5 == 0
    x += "Plong" if n % 7 == 0
    
    x.empty? ? n.to_s : x
  end
end