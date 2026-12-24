# frozen_string_literal: true

require 'artii'
require 'colorize'
require 'json'

require_relative 'lib/controller'
require_relative 'lib/display'
require_relative 'lib/hangman_stages'
require_relative 'lib/player'
require_relative 'lib/state'

hangman = Controller.new(HANGMAN_STAGES)
game_mode = hangman.prompt_game_mode
hangman.setup_game(game_mode)
hangman.run_game
