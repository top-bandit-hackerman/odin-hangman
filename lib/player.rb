# frozen_string_literal: true

class Player # rubocop:disable Style/Documentation
  attr_accessor :victory, :defeat

  def initialize
    @alphabet = ('a'..'z').to_a
    @victory = false
    @defeat = false
  end

  def make_decision(correct_letters, wrong_letters)
    available_letters = available_letters(correct_letters, wrong_letters)
    player_input = nil
    until player_input == 'save' || available_letters.include?(player_input)
      puts "Enter one letter:                 type #{'save'.colorize(:green)} to save your game"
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
