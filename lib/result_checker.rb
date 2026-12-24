# frozen_string_literal: true

class ResultChecker # rubocop:disable Style/Documentation
  def initialize(state)
    @state = state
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
end
