# Gluargantua. Commence l'action « postillons ».
scoreboard players set @s moteur.action 1
execute store result score @s moteur.recharge run random value 78..98
scoreboard players operation @s moteur.recharge += #t moteur.var
execute on vehicle at @s run function moteur:deplacement/figer
function gloutonnoir:monstres/gluargantua/anim/postillons
