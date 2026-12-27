# Un habitant meurt : son poste reste vide. En mode paisible, il reviendra (appelé par #gardes:vaincu).
execute unless entity @s[tag=gloutonnoir.habitant] run return 0
execute store result storage gloutonnoir:tmp n int 1 run scoreboard players get @s gardes.poste
execute store result score #difficulte gloutonnoir.var run difficulty
data modify storage gloutonnoir:tmp etat set value 2
execute if score #difficulte gloutonnoir.var matches 0 run data modify storage gloutonnoir:tmp etat set value 0
function gloutonnoir:habitants/noter with storage gloutonnoir:tmp
execute if entity @s[tag=gardes.chef] unless score #difficulte gloutonnoir.var matches 0 run function gloutonnoir:habitants/chef/victoire
