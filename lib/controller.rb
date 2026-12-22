# frozen_string_literal: true

class Controller # rubocop:disable Style/Documentation
  def initialize
    @dictionary = []
    @secret_word = nil
  end

  def start_game
    load_dictionary
    select_secret_word
    p @secret_word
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
    @secret_word = @dictionary.sample
  end
end
