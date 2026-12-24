# frozen_string_literal: true

require 'artii'
require 'colorize'
require 'json'

require_relative 'lib/controller'
require_relative 'lib/display'
require_relative 'lib/hangman_stages'
require_relative 'lib/player'

hangman = Controller.new(HANGMAN_STAGES)
hangman.start_game
hangman.run_game
