class Display
  def initialize
    @artii = Artii::Base.new(font: 'doom')
  end

  def show_logo
    puts @artii.asciify('HANGMAN').colorize(:green)
    sleep(1)
    system('clear')
  end
end
