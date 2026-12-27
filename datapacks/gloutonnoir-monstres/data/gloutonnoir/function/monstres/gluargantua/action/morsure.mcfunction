# Gluargantua. Commence l'action « morsure ».
scoreboard players set @s moteur.action 1
execute store result score @s moteur.recharge run random value 44..58
scoreboard players operation @s moteur.recharge += #t moteur.var
execute on vehicle at @s run function moteur:deplacement/figer
function gloutonnoir:monstres/gluargantua/anim/morsure
