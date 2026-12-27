# Collegoutte. Commence l'action « spawn ».
scoreboard players set @s moteur.action 1
execute store result score @s moteur.recharge run random value 22..32
scoreboard players operation @s moteur.recharge += #t moteur.var
execute on vehicle at @s run function moteur:deplacement/figer
function gloutonnoir:monstres/collegoutte/anim/spawn
