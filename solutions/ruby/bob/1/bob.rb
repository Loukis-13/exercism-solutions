=begin
Write your code for the 'Bob' exercise in this file. Make the tests in
`bob_test.rb` pass.

To get started with TDD, see the `README.md` file in your
`ruby/bob` directory.
=end

module Bob
  def self.hey(remark)
    return "Calm down, I know what I'm doing!" if remark =~ /^[^a-z]+[A-Z][^a-z?]+\?$/
    return "Sure." if remark =~ /\?\s*\z/
    return "Whoa, chill out!" if remark =~ /^[^a-z]+[A-Z][^a-z?]+$/
    return "Fine. Be that way!" if remark =~ /\A\s*\z/
    return "Whatever."
  end
end
