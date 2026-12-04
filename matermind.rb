class SecretCode
  def initialize
  colours = ["R", "G", "B", "Y"]
  @secret_code = Array.new(4) { colours.sample }
end

  def exact_match(guess)
    counter = 0
    @secret_code.each_with_index do |colour, index|
      if colour == guess[index]
        counter+= 1
      
        
      end
  end
    counter
  end

  def misplaced_match(guess)
    counter = 0
    remaining_secret = @secret_code.dup
    remaining_guess = guess.dup

    @secret_code.each_with_index do |colour, index|
  if colour == guess[index]
    remaining_secret[index] = nil
    remaining_guess[index] = nil
  end
end
   remaining_guess.each do |colour|
  next if colour.nil?

  if remaining_secret.include?(colour)
    counter += 1
    remaining_secret.delete_at(remaining_secret.index(colour))
  end
end
counter
end

def reveal_secret
@secret_code
end
end


class Mastermind
  def initialize
    @secret_code = SecretCode.new
    @attempts = 0
  end

  def play
    colours = ["R", "G", "B", "Y"]
    loop do
       break if @attempts == 12
      puts "Guess the secret code using four colours (R, G, B, Y):"
      guess = gets.chomp.upcase.chars
      if guess.length != 4
        puts "Enter four colours only E.g RGBA"
        next 
      end
      unless guess.all? { |colour| colours.include?(colour) }
  puts "Invalid colour. Use R, G, B or Y."
  next
end
@attempts += 1
exact = @secret_code.exact_match(guess)
misplaced = @secret_code.misplaced_match(guess)

puts "Exact matches: #{exact}"
puts "Misplaced matches: #{misplaced}"

if exact == 4
  puts " You Won!"
  break

end
if @attempts == 12
  puts "Game over! You've used all 12 attempts."
  puts "The secret code was: #{@secret_code.reveal_secret.join}"
  break
end
    end
    
    
  end
end

game = Mastermind.new
game.play