class Display
  def initialize
    @artii = Artii::Base.new(font: 'doom')
    @hangman_stages = ['
  +---+
  |   |
  |
  |
  |
  |
============',
                       '
  +---+
  |   |
  |   O
  |
  |
  |
============',
                       '
  +---+
  |   |
  |   O
  |   |
  |
  |
============',
                       '
  +---+
  |   |
  |   O
  |  /|
  |
  |
============',
                       '
  +---+
  |   |
  |   O
  |  /|\
  |
  |
============',
                       '
  +---+
  |   |
  |   O
  |  /|\
  |  /
  |
============',
                       '
  +---+
  |   |
  |   O
  |  /|\
  |  / \
  |
============']
  end

  def show_logo
    puts @artii.asciify('HANGMAN').colorize(:green)
    sleep(1)
    system('clear')
  end

  def show_secret_word_progress(secret_word, correct_letters)
    puts 'Secret word progress: '.colorize(:green)
    secret_word.each do |letter|
      if correct_letters.include?(letter)
        print " #{letter} "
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
    puts '======================================'
  end

  def draw_hangman(wrong_letters_count)
    puts @hangman_stages[wrong_letters_count]
    # print_delimiter
  end
end
