# frozen_string_literal: true

class Display # rubocop:disable Style/Documentation
  def initialize(hangman_stages)
    @artii = Artii::Base.new(font: 'doom')
    @hangman_stages = hangman_stages
  end

  def show_logo
    system('clear')
    puts @artii.asciify('HANGMAN').colorize(:green)
    sleep(1)
    system('clear')
  end

  def show_new_game_msg
    system('clear')
    puts 'Starting new game...'
    sleep(1)
    puts 'Selecting random secret word...'
    sleep(1)
  end

  def show_load_game_msg
    system('clear')
    puts 'Loading saved game...'
    sleep(1)
  end

  def show_error_load_msg
    puts 'No saved game. Starting new game...'
    sleep(1)
  end

  def show_secret_word_progress(secret_word, correct_letters)
    puts 'Secret word progress: '.colorize(:green)
    secret_word.each do |letter|
      if correct_letters.include?(letter)
        print " #{letter.colorize(:green)} "
      else
        print ' _ '
      end
    end
    puts
    print_delimiter
  end

  def show_lives(wrong_letters_count)
    (6 - wrong_letters_count).times do
      print '❤️'
    end
    puts
    print_delimiter
  end

  def print_delimiter
    puts '==================================================='
  end

  def draw_hangman(wrong_letters_count)
    puts @hangman_stages[wrong_letters_count]
    # print_delimiter
  end

  def show_letters(correct_letters, wrong_letters)
    available_letters = ('a'..'z').to_a
    first_row = available_letters.take(13)
    second_row = available_letters.drop(13)
    [first_row, second_row].each { |row| print_letter_row(row, correct_letters, wrong_letters) }
    print_delimiter
  end

  def print_letter_row(row, correct_letters, wrong_letters)
    row.each do |letter|
      letter = letter.colorize(:red) if wrong_letters.include?(letter)
      letter = letter.colorize(:green) if correct_letters.include?(letter)
      print "| #{letter} "
    end
    puts
  end

  def show_victory_msg
    victory_messages = [
      '🏆 You did it! You’re a Hangman master! 💪',
      '🏆 Fantastic! You’ve guessed it! 🎉',
      '🏆 Victory! Well played! 🥳',
      '🏆 Amazing! You cracked the code! 🤯',
      '🏆 Congratulations! You won! 🏆'
    ]
    puts victory_messages.sample
  end

  def show_defeat_msg
    defeat_messages = [
      '💀 Game over! Better luck next time! 😔',
      '💀 Oh no! You’ve been hanged! 😭',
      '💀 The hangman got you this time! 😭',
      '💀 That’s okay, you’ll get it next round! 💪',
      '💀 Bro, you\'re hanging there in style! 💪'
    ]
    puts defeat_messages.sample
    print_delimiter
  end

  def show_secret_word(secret_word)
    puts "Secret word => #{secret_word.join.colorize(:green)}"
  end
end
