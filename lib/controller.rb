# frozen_string_literal: true

class Controller # rubocop:disable Style/Documentation
  def initialize
    @dictionary = []
    @secret_word = nil
    @correct_letters = []
    @wrong_letters = []
    @display = Display.new
  end

  def start_game
    @display.show_logo
    load_dictionary
    select_secret_word
  end

  def run_game
    update_display
  end

  def update_display
    @display.show_secret_word_progress(@secret_word, @correct_letters)
    @display.draw_hangman(@wrong_letters.size)
    @display.show_lives(@wrong_letters.size)
    @display.show_letters(@correct_letters, @wrong_letters)
  end

  def load_dictionary
    dictionary = File.open('dictionary.txt')
    while (word = dictionary.gets)
      word = word.chomp
      @dictionary.push(word) if word.length.between?(5, 12)
    end
    dictionary.close
  end

  def select_secret_word
    @secret_word = @dictionary.sample.split('')
  end
end
