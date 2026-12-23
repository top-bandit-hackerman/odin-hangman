# frozen_string_literal: true

class Controller # rubocop:disable Style/Documentation
  def initialize(hangman_stages)
    @dictionary = []
    @secret_word = nil
    @correct_letters = []
    @wrong_letters = []
    @display = Display.new(hangman_stages)
    @player = Player.new
  end

  def start_game
    @display.show_logo
    load_dictionary
    select_secret_word
  end

  def run_game
    update_display
    until check_game_over
      guess = @player.make_guess(@correct_letters, @wrong_letters)
      check_guess(guess)
      update_display
    end

    declare_game_result
  end

  def declare_game_result
    if @player.victory
      @display.show_victory_msg
    else
      @display.show_defeat_msg
      @display.show_secret_word(@secret_word)
    end
  end

  def check_guess(guess)
    if @secret_word.include?(guess)
      @correct_letters.push(guess)
    else
      @wrong_letters.push(guess)
    end
  end

  def check_game_over
    check_defeat
    check_victory

    @player.victory || @player.defeat
  end

  def check_defeat
    @player.defeat = (6 - @wrong_letters.size <= 0)
  end

  def check_victory
    @player.victory = (@secret_word.uniq.tally == @correct_letters.uniq.tally)
  end

  def update_display
    system('clear')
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
