class Game
    attr_accessor :human_player, :enemies
    
    def initialize(human_player_name)
        @human_player = HumanPlayer.new(human_player_name)
        @enemies = []
        @enemies << Player.new("Josiane")
        @enemies << Player.new("José")
        @enemies << Player.new("Joé")
        @enemies << Player.new("Joséphine")
        
    end
    
    def kill_player(player)
        @enemies.delete(player)
    end
    
    def is_still_ongoing?
        return true if @human_player.life_points > 0 && !@enemies.empty?
        return false
    end
    
    def show_players
        puts "Voici l'état de notre joueur :"
        @human_player.show_state
        puts "Il reste #{@enemies.size} ennemis."
    end
    
    def menu
        puts "Quelle action veux-tu effectuer ?"
        puts "a - chercher une meilleure arme"
        puts "s - chercher à se soigner"
        puts ""
        puts "attaquer un joueur en vue :"
        @enemies.each_with_index do |enemy, index|
        print "#{index} - "
        enemy.show_state
        end
    end
    
    def menu_choice(choice)
        case choice
        when "a"
        @human_player.search_weapon
        when "s"
        @human_player.search_health_pack
        else
        attack_index = choice.to_i
        if attack_index >= 0 && attack_index < @enemies.size
            @human_player.attacks(@enemies[attack_index])
            kill_player(@enemies[attack_index]) if @enemies[attack_index].life_points <= 0
        else
            puts "Choix invalide, veuillez réessayer."
        end
        end
    end

    def new_players_in_sight
        if @enemies.size < 4 && rand(1..6) <= 2
        new_enemy = Player.new("Ennemi#{rand(1..100)}")
        @enemies << new_enemy
        puts "Un nouvel ennemi apparaît : #{new_enemy.name} !"
        end
    end
    
    def enemies_attack
        @enemies.each do |enemy|
        if enemy.life_points > 0
            enemy.attacks(@human_player)
        end
        end
    end
    end