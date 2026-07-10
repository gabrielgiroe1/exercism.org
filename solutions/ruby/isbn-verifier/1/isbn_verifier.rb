=begin
Write your code for the 'ISBN Verifier' exercise in this file. Make the tests in
`isbn_verifier_test.rb` pass.

To get started with TDD, see the `README.md` file in your
`ruby/isbn-verifier` directory.
=end

class IsbnVerifier
  def self.valid?(string)
    aux = 10
    result = 0
    isbn = string.delete("-")
      return false unless isbn.length == 10
    isbn.each_char.with_index do |val, ind|
      return false if (val < '0' or val > '9') && val != 'X'
      return false if val == 'X' && ind < 9
      val = (val == 'X') ? 10 : val.to_i
      result += (aux - ind) * val
    end
    result % 11 == 0
  end
end