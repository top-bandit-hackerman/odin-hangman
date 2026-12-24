# frozen_string_literal: true

class State # rubocop:disable Style/Documentation
  attr_accessor :game_over, :secret_word, :correct_letters, :wrong_letters, :player, :play_again

  def initialize
    @dictionary = []
    @game_over = false
    @secret_word = nil
    @correct_letters = []
    @wrong_letters = []
    @player = Player.new
    @display = Display.new(HANGMAN_STAGES)
    @play_again = true
  end

  def reset_state
    load_dictionary
    @game_over = false
    @secret_word = select_secret_word
    @correct_letters = []
    @wrong_letters = []
    @player.defeat = false
    @player.victory = false
  end

  def save_game
    @game_over = true
    @play_again = false
    save = {
      correct_letters: @correct_letters,
      wrong_letters: @wrong_letters,
      secret_word: @secret_word
    }
    File.write('save.json', save.to_json)
  end

  def load_game
    save_file = File.read('save.json')
    save = JSON.parse(save_file, symbolize_names: true)

    @correct_letters = save[:correct_letters]
    @wrong_letters = save[:wrong_letters]
    @secret_word = save[:secret_word]

    @display.show_logo
    @display.show_load_game_msg
  end

  def delete_save
    File.delete('save.json') if File.exist?('save.json')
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
