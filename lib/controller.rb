# frozen_string_literal: true

class Controller # rubocop:disable Style/Documentation
  def initialize(hangman_stages)
    @display = Display.new(hangman_stages)
    @state = State.new
    @result_checker = ResultChecker.new(@state)
  end

  def run_games
    while @state.play_again
      # system('clear')
      run_game

      next unless @state.play_again

      prompt_play_again
      break unless @state.play_again

      restart_game
    end
  end

  def restart_game
    @state.delete_save
    @display.show_new_game_msg
    @state.reset_state
  end

  def prompt_play_again
    user_input = nil
    puts "\n\n"
    until %w[y n].include?(user_input)
      puts 'Want to play again? Enter (y)es or (n)o'
      user_input = gets.chomp.downcase
    end

    @state.play_again = user_input == 'y'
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
    @state.delete_save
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
    @result_checker.check_game_over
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

  def update_display
    system('clear')
    @display.show_secret_word_progress(@state.secret_word, @state.correct_letters)
    @display.draw_hangman(@state.wrong_letters.size)
    @display.show_lives(@state.wrong_letters.size)
    @display.show_letters(@state.correct_letters, @state.wrong_letters)
  end
end
