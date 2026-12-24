# frozen_string_literal: true

class Controller # rubocop:disable Style/Documentation
  def initialize(hangman_stages)
    @display = Display.new(hangman_stages)
    @state = State.new
  end

  def setup_game(game_mode)
    if game_mode == 'load'
      begin
        @state.load_game
      rescue Errno::ENOENT
        @display.show_error_load_msg
        start_new_game
      end
    else
      start_new_game
    end
  end

  def prompt_game_mode
    game_mode = nil
    until %w[load new].include?(game_mode)
      puts "Type #{'load'.colorize(:green)} to load saved game or #{'new'.colorize(:green)} to start new game"
      game_mode = gets.chomp.downcase
    end
    game_mode
  end

  def start_new_game
    @display.show_logo
    @display.show_new_game_msg
    @state.load_dictionary
    @state.select_secret_word
  end

  def run_game
    update_display
    until @state.game_over
      decision = @state.player.make_decision(@state.correct_letters, @state.wrong_letters)
      process_player_decision(decision)
    end

    declare_game_result
  end

  def run_turn(guess)
    check_guess(guess)
    check_game_over
    update_display
  end

  def process_player_decision(decision)
    if decision == 'save'
      @state.save_game
    else
      run_turn(decision)
    end
  end

  def declare_game_result
    if @state.player.victory
      @display.show_victory_msg
    elsif @state.player.defeat
      @display.show_defeat_msg
      @display.show_secret_word(@state.secret_word)
    else
      puts 'Game was saved and terminated. See you next time'
    end
  end

  def check_guess(guess)
    if @state.secret_word.include?(guess)
      @state.correct_letters.push(guess)
    else
      @state.wrong_letters.push(guess)
    end
  end

  def check_game_over
    check_defeat
    check_victory

    @state.game_over = @state.player.victory || @state.player.defeat
  end

  def check_defeat
    defeat = (6 - @state.wrong_letters.size <= 0)
    @state.player.defeat = defeat
  end

  def check_victory
    victory = @state.secret_word.uniq.tally == @state.correct_letters.uniq.tally
    @state.player.victory = victory
  end

  def update_display
    system('clear')
    @display.show_secret_word_progress(@state.secret_word, @state.correct_letters)
    @display.draw_hangman(@state.wrong_letters.size)
    @display.show_lives(@state.wrong_letters.size)
    @display.show_letters(@state.correct_letters, @state.wrong_letters)
  end
end
