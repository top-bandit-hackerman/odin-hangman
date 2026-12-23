# frozen_string_literal: true

require 'artii'
require 'colorize'

require_relative 'lib/controller'
require_relative 'lib/display'

hangman = Controller.new
hangman.start_game
hangman.run_game
