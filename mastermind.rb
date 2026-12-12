class SecretCode
  def initialize(secret_code)
  @secret_code = secret_code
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

end

class ComputerPlayer
  def initialize
    colours = ["R", "G", "B", "Y"]
    @possible_codes = colours.repeated_permutation(4).to_a
    @feedback_history = []
      @attempts = 0
    
  end

  def make_guess
  guess = @possible_codes.sample
  puts "This is the computer's guess: #{guess.join(" ")}"
  guess
end


  def record_feedback(guess, feedback)
    record = { guess: guess,
  feedback: feedback }
    @feedback_history << record
  end 
  def take_turn(secret)
    guess = make_guess
    @attempts += 1
    feedback = calculate_feedback(secret, guess)
    record_feedback(guess, feedback)
    eliminate_candidates
    feedback
  end

  def eliminate_candidates
    @possible_codes.select! do |candidate|
      @feedback_history.all? do |record|
        secret_code = SecretCode.new(candidate)
       exact = secret_code.exact_match(record[:guess])
       misplaced = secret_code.misplaced_match(record[:guess])
       exact == record[:feedback][0] &&
       misplaced == record[:feedback][1]
  end
end
end

def play
  puts "Welcome to Mastermind!"
  secret = get_secret_code

  won = false

  while @attempts < 12 && !@possible_codes.empty?
    feedback = take_turn(secret)

    puts "Exact matches: #{feedback[0]}"
    puts "Misplaced matches: #{feedback[1]}"

    if feedback[0] == 4
      won = true
      break
    end

    show_remaining
  end

  if won
    puts "The computer cracked your code!"
  elsif @possible_codes.empty?
    puts "Your feedback is inconsistent. No possible codes remain."
  else
    puts "The computer couldn't crack your code in 12 attempts."
  end
end
def get_secret_code
  colours = ["R", "G", "B", "Y"]

  loop do
    puts "Enter four colours (R, G, B, Y):"
    input = gets.chomp.upcase
    secret_code = input.chars

    if secret_code.length == 4 &&
       secret_code.all? { |colour| colours.include?(colour) }
      return secret_code
    else
      puts "Invalid code. Enter four valid colours."
    end
  end
end
def calculate_feedback(secret, guess)
  secret_code = SecretCode.new(secret)
  exact = secret_code.exact_match(guess)
  misplaced = secret_code.misplaced_match(guess)
  return [exact, misplaced]
end



def show_remaining
  puts "Remaining possible codes: #{@possible_codes.length}"
end
  
end

class HumanPlayer
  def initialize
    @colours = ["R", "G", "B", "Y"]
    @secret_code = @colours.sample(4)
    @attempts = 0
  end

  def get_guess
  loop do
    puts "Enter your four-colour guess (R, G, B, Y):"
    input = gets.chomp.upcase
    guess = input.chars

    if guess.length == 4 &&
       guess.all? { |colour| @colours.include?(colour) }
      return guess
    else
      puts "Invalid guess. Enter four valid colours."
    end
  end
end

def calculate_feedback(guess)
  secret = SecretCode.new(@secret_code)

  exact = secret.exact_match(guess)
  misplaced = secret.misplaced_match(guess)

  [exact, misplaced]
end

def play
  puts "Welcome to Mastermind!"
  won = false

  while @attempts < 12
    guess = get_guess
    @attempts += 1

    # Calculate feedback here
    feedback = calculate_feedback(guess)
    # Display feedback here
    puts "Exact matches: #{feedback[0]}"
    puts "Misplaced matches: #{feedback[1]}"  
    # Check whether the player has won
    if feedback[0] == 4
  won = true
  puts "Congratulations! You cracked the code!"
  break
end
    
  end
unless won
  puts "Game over! The secret code was: #{@secret_code.join(" ")}"
end
  # Display the final result
end
end

def start_game
  puts "Welcome to Mastermind!"
  puts "1. Guess the computer's code"
  puts "2. Let the computer guess your code"
  puts "Choose your game mode:"

  choice = gets.chomp

  case choice
  when "1"
    player = HumanPlayer.new
    player.play
  when "2"
    computer = ComputerPlayer.new
    computer.play
  else
    puts "Invalid choice."
  end
end

start_game

