require 'bundler'
Bundler.require

require_relative 'lib/player'
binding.pry

puts "--------------------------------"
puts "Bienvenue sur 'ILS VEULENT TOUS MA POO' !"
puts "Le but du jeu est d'être le dernier survivant !"
puts "--------------------------------"

puts "Quel est ton prénom ?"
print "> "
user_name = gets.chomp

user = HumanPlayer.new(user_name)

player1 = Player.new("Josiane")
player2 = Player.new("José")

enemies = [player1, player2]

while user.life_points > 0 && (player1.life_points > 0 || player2.life_points > 0)

  puts
  user.show_state
  puts

  puts "Quelle action veux-tu effectuer ?"
  puts "a - chercher une meilleure arme"
  puts "s - chercher à se soigner"
  puts
  puts "attaquer un joueur en vue :"

  puts "0 - #{player1.name} a #{player1.life_points} points de vie"
  puts "1 - #{player2.name} a #{player2.life_points} points de vie"

  print "> "
  choice = gets.chomp

  if choice == "a"
    user.search_weapon
  elsif choice == "s"
    user.search_health_pack
  elsif choice == "0"
    user.attacks(player1)
  elsif choice == "1"
    user.attacks(player2)
  end

  puts
  puts "Les autres joueurs t'attaquent !"

  enemies.each do |enemy|
    if enemy.life_points > 0
      enemy.attacks(user)
    end
  end

end

puts
puts "La partie est finie"

if user.life_points > 0
  puts "BRAVO ! TU AS GAGNE !"
else
  puts "Loser ! Tu as perdu !"
end