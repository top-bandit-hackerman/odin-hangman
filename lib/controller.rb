# frozen_string_literal: true

class Controller # rubocop:disable Style/Documentation
  def initialize(hangman_stages)
    @game_over = false
    @dictionary = []
    @secret_word = nil
    @correct_letters = []
    @wrong_letters = []
    @display = Display.new(hangman_stages)
    @player = Player.new
  end

  def setup_game
    player_input = nil
    until %w[load new].include?(player_input)
      puts "Type #{'load'.colorize(:green)} to load saved game or #{'new'.colorize(:green)} to start new game"
      player_input = gets.chomp.downcase
    end

    if player_input == 'load'
      load_game
    else
      start_new_game
    end
  end

  def start_new_game
    @display.show_logo
    @display.show_new_game_msg
    load_dictionary
    select_secret_word
  end

  def run_game
    update_display
    until @game_over
      decision = @player.make_decision(@correct_letters, @wrong_letters)
      process_player_decision(decision)
    end

    declare_game_result
  end

  def save_game
    @game_over = true
    data = {
      correct_letters: @correct_letters,
      wrong_letters: @wrong_letters,
      secret_word: @secret_word
    }
    File.write('save.json', data.to_json)
  end

  def process_player_decision(decision)
    if decision == 'save'
      save_game
    else
      check_guess(decision)
      check_game_over
      update_display
    end
  end

  def declare_game_result
    if @player.victory
      @display.show_victory_msg
    elsif @player.defeat
      @display.show_defeat_msg
      @display.show_secret_word(@secret_word)
    else
      puts 'Game was saved and terminated. See you next time'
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

    @game_over = @player.victory || @player.defeat
  end

  def check_defeat
    defeat = (6 - @wrong_letters.size <= 0)
    @player.defeat = defeat
  end

  def check_victory
    victory = @secret_word.uniq.tally == @correct_letters.uniq.tally
    @player.victory = victory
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
