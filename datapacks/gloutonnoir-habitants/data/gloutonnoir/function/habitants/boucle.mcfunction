# Deux fois par seconde. Trois apparitions au plus par passage, pour ne jamais ralentir le jeu.
schedule function gloutonnoir:habitants/boucle 10t replace
execute if score #montage gloutonnoir.var matches 1 run return 0
scoreboard players add #tour gloutonnoir.var 1
execute if score #tour gloutonnoir.var matches 10.. run scoreboard players set #tour gloutonnoir.var 0
scoreboard players set #budget gloutonnoir.var 3
execute store result score #difficulte gloutonnoir.var run difficulty
execute unless score #difficulte gloutonnoir.var matches 0 run function gloutonnoir:habitants/apparitions
execute if score #tour gloutonnoir.var matches 0 run function gloutonnoir:habitants/absents/compter
execute if score #tour gloutonnoir.var matches 1 run function gloutonnoir:habitants/absents/constater
function gloutonnoir:habitants/chef/surveiller
