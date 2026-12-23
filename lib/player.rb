# frozen_string_literal: true

class Player # rubocop:disable Style/Documentation
  def initialize
    @alphabet = ('a'..'z').to_a
  end

  def make_guess(correct_letters, wrong_letters)
    available_letters = available_letters(correct_letters, wrong_letters)
    p available_letters

    player_input = nil
    until available_letters.include?(player_input)
      puts 'Enter one letter:'
      player_input = gets.chomp.downcase
    end

    player_input
  end

  def available_letters(correct_letters, wrong_letters)
    @alphabet.select do |letter|
      !correct_letters.include?(letter) &&
        !wrong_letters.include?(letter)
    end
  end
end
