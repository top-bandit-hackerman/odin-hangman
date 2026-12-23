class Display
  def initialize
    @artii = Artii::Base.new(font: 'doom')
    @hangman_stages = [
      '   +----+
          |    |
               |
               |
               |
               |
         =========',
      '   +----+
          |    |
          O    |
               |
               |
               |
         =========',
      '   +----+
          |    |
          O    |
          |    |
               |
               |
         =========',
      '   +----+
          |    |
          O    |
         /|    |
               |
               |
         =========',
      '   +----+
          |    |
          O    |
         /|\   |
               |
               |
         =========',
      '   +----+
          |    |
          O    |
         /|\   |
         /     |
               |
         =========',
      '   +----+
          |    |
          O    |
         /|\   |
         / \   |
               |
         =========',
            ]
  end

  def show_logo
    puts @artii.asciify('HANGMAN').colorize(:green)
    sleep(1)
    system('clear')
  end

  def show_secret_word_progress(secret_word, correct_letters)
    print 'Secret word progress => '.colorize(:green)
    secret_word.each do |letter|
      if correct_letters.include?(letter)
        print " #{letter} "
      else
        print ' _ '
      end
    end
    print_delimiter
  end

  def print_delimiter
    puts
    puts '========================================'
  end

  def draw_hangman
  end
end
