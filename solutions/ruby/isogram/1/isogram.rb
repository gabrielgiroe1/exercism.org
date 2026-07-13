=begin
Write your code for the 'Isogram' exercise in this file. Make the tests in
`isogram_test.rb` pass.

To get started with TDD, see the `README.md` file in your
`ruby/isogram` directory.
=end

class Isogram
  def self.isogram?(input)
    hash = ('a'..'z').to_h { |letter| [letter, 0] }
    input.each_char do |chr|
      chr = chr.downcase
      if hash.has_key?(chr)
        hash[chr] += 1
        if hash[chr] > 1
          return false
        end
      end
    end
    true
  end
end
