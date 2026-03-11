require 'bundler'
Bundler.require

require_relative 'lib/player'
require_relative 'lib/game'

puts "------------------------------------------------"
puts "|Bienvenue sur 'ILS VEULENT TOUS MA POO' !     |"
puts "|Le but du jeu est d'être le dernier survivant!|"
puts "------------------------------------------------"

puts "Quel est ton prénom ?"
print "> "
name = gets.chomp

my_game = Game.new(name)

while my_game.is_still_ongoing?

  puts
  my_game.show_players

  # nouveaux ennemis qui arrivent
  my_game.new_players_in_sight

  puts
  my_game.menu

  print "> "
  choice = gets.chomp

  my_game.menu_choice(choice)

  puts
  puts "Les ennemis attaquent !"
  my_game.enemies_attack

  puts "--------------------------------"
end

my_game.end_game