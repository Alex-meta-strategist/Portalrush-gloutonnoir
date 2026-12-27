# Gluargantua. Commence l'action « avale ».
scoreboard players set @s moteur.action 1
execute store result score @s moteur.recharge run random value 110..130
scoreboard players operation @s moteur.recharge += #t moteur.var
execute on vehicle at @s run function moteur:deplacement/figer
function gloutonnoir:monstres/gluargantua/anim/avale
