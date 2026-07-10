=begin
Write your code for the 'Pangram' exercise in this file. Make the tests in
`pangram_test.rb` pass.

To get started with TDD, see the `README.md` file in your
`ruby/pangram` directory.
=end

class Pangram
  def self.pangram?(sentence)
    abc = "thequickbrownfoxjumpsoverthelazydog"
    return false if sentence.length < 26
    sentence = sentence.downcase
    sentence.each_char do |val|
      if abc.include? val
      abc.delete! val
        end
    end
    
    return false if abc.length > 0
    true
  end
end